<?php

namespace App\Http\Controllers\Economia;

use App\Http\Controllers\Controller;
use App\Models\Decision;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Models\VerificacionEconomica;
use App\Services\Economia\Depreciacion;
use App\Services\Economia\VerificacionManual;
use App\Services\Economia\FuentesEconomicas;
use Illuminate\Http\Request;

class VerificacionController extends Controller
{
    public function __invoke(Request $request)
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();
        $decision = Decision::actual();

        // Verificar que exista una decisión.
        if (! $decision) {

            return redirect()
                ->route('economia.decision.edit')
                ->with(
                    'warning',
                    'Registra primero la decisión de inversión.'
                );
        }

        // Obtener las alternativas disponibles.
        $alternativas = $decision->alternativas()->get();

        if ($alternativas->isEmpty()) {

            return redirect()
                ->route('economia.alternativas.index')
                ->with(
                    'warning',
                    'Registra al menos una alternativa.'
                );
        }

        // Validación de los parámetros recibidos.
        $reglas = [
            'alternativa' => [
                'nullable',
                'integer',
            ],

            'despues_impuestos' => [
                'nullable',
                'boolean',
            ],

            'metodo' => [
                'nullable',
                'in:lr,sda,sdd',
            ],

            'anio' => [
                'nullable',
                'integer',
                'min:1',
            ],

            'escudo_fiscal' => [
                'nullable',
                'boolean',
            ],

            'perdida_valor' => [
                'nullable',
                'numeric',
                'min:0',
                'max:100',
            ],

            'crecimiento_costo' => [
                'nullable',
                'numeric',
                'min:0',
                'max:100',
            ],

            'manual' => [
                'nullable',
                'array:'.implode(
                    ',',
                    array_keys(
                        VerificacionManual::INDICADORES
                    )
                ),
            ],
        ];

        // Validar cada resultado manual.
        foreach (
            VerificacionManual::INDICADORES as $clave => $config
        ) {

            $reglas['manual.'.$clave] = [
                'nullable',
                'numeric',
            ];
        }

        $reglas['manual.vida_economica'] = [
            'nullable',
            'integer',
            'min:1',
        ];

        $reglas['observaciones'] = [
            'nullable',
            'string',
            'max:2000',
        ];
        $datos = $request->validate($reglas);

        // Seleccionar la alternativa.
        $alternativa = $request->filled('alternativa')

            ? $alternativas->firstWhere(
                'id',
                (int) $request->input('alternativa')
            )

            : $alternativas->first();

        abort_unless($alternativa, 404);

        // Configuración de la evaluación.
        $despuesImpuestos = $request->boolean(
            'despues_impuestos',
            false
        );

        $metodo = $datos['metodo'] ?? 'lr';

        $anio = (int) ($datos['anio'] ?? 1);

        $escudoFiscal = $request->boolean(
            'escudo_fiscal',
            true
        );

        $perdidaValor = (float) (
            $datos['perdida_valor'] ?? 15
        );

        $crecimientoCosto = (float) (
            $datos['crecimiento_costo'] ?? 8
        );

        // Verificar que el año sea válido.
        $request->validate([
            'anio' => [
                'nullable',
                'integer',
                'min:1',
                'max:'.$alternativa->vida_util,
            ],
        ]);

        // Métodos de depreciación disponibles.
        $metodos = Depreciacion::METODOS;

        // Valores ingresados manualmente.
        $manual = $datos['manual'] ?? [];

        // Ejecutar los cálculos del sistema.
        try {

            $calculo = VerificacionManual::calcular(
                $alternativa,
                $despuesImpuestos,
                $metodo,
                $anio,
                $escudoFiscal,
                $perdidaValor / 100,
                $crecimientoCosto / 100
            );

        } catch (\InvalidArgumentException $e) {

            return redirect()
                ->route('economia.alternativas.index')
                ->with('warning', $e->getMessage());
        }

        
        // Mantener como provisional si falta la empresa
        // o el período contable.
        $calculo['provisional'] = (bool) (
            $calculo['provisional']
            || ! $empresa
            || ! $periodo
        );

        // Comparar resultados.
        $verificacion = VerificacionManual::comparar(
            $calculo,
            $manual
        );

        // Guardar únicamente cuando el usuario
        // presione el botón Guardar verificación.
        if ($request->routeIs('economia.verificacion.guardar')) {

            // Parámetros para regresar a la misma evaluación.
            $parametros = [
                'alternativa' => $alternativa->id,
                'despues_impuestos' => $despuesImpuestos ? 1 : 0,
                'metodo' => $metodo,
                'anio' => $anio,
                'escudo_fiscal' => $escudoFiscal ? 1 : 0,
                'perdida_valor' => $perdidaValor,
                'crecimiento_costo' => $crecimientoCosto,
            ];

    // No almacenar verificaciones incompletas.
    if (
        ! $verificacion['completa']
        || $verificacion['invalidos'] > 0
    ) {

        return redirect()
            ->route('economia.verificacion', $parametros)
            ->withErrors([
                'manual' =>
                    'Complete todos los indicadores aplicables '
                    .'antes de guardar la verificación.',
            ])
            ->withInput();
    }

    // Conservar los valores manuales normalizados.
    $manualGuardado = [];

    foreach ($verificacion['filas'] as $fila) {

        if ($fila['manual'] !== null) {

            $manualGuardado[$fila['clave']] =
                $fila['manual'];
        }
    }

    // Crear el registro histórico.
    $registro = VerificacionEconomica::create([

        'decision_id' => $decision->id,

        'alternativa_id' => $alternativa->id,

        'user_id' => $request->user()->id,

        // Copia de los datos y resultados automáticos.
        'calculo' => $calculo,

        // Copia de los resultados manuales.
        'manual' => $manualGuardado,

        // Diferencias, estados y tolerancias.
        'resultado' => $verificacion,

        // Contexto de la evaluación.
        'contexto' => [

            'empresa_id' => $empresa?->id,

            'empresa' =>
                $empresa?->nombre_comercial
                ?: $empresa?->nombre,

            'periodo_id' => $periodo?->id,

            'periodo' => $periodo?->nombre,

            'usuario' => $request->user()->username,

            'fecha_verificacion' =>
                now()->toDateTimeString(),
            // Referencias documentales al momento de verificar.
            'evidencias' => FuentesEconomicas::recoger(
                $decision,
                $empresa,
                $alternativa
            ),
        ],

                'porcentaje' =>
                    $verificacion['porcentaje'],

                'completa' =>
                    $verificacion['completa'],

                'coinciden_todos' =>
                    $verificacion['coinciden_todos'],

                'provisional' =>
                    $verificacion['provisional'],

                'observaciones' =>
                    $datos['observaciones'] ?? null,
            ]);

            return redirect()
                ->route('economia.verificacion', $parametros)
                ->with(
                    'verificacion_guardada',
                    'Verificación #'.$registro->id
                    .' almacenada correctamente.'
                );
        }


        // Enviar los datos a la vista.
        return view(
            'economia.reportes.verificacion',
            compact(
                'empresa',
                'periodo',
                'decision',
                'alternativas',
                'alternativa',
                'despuesImpuestos',
                'metodo',
                'metodos',
                'anio',
                'escudoFiscal',
                'perdidaValor',
                'crecimientoCosto',
                'manual',
                'calculo',
                'verificacion'
            )
        );
    }
}
