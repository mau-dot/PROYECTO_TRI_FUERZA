<?php

namespace App\Http\Controllers\Economia;

use App\Http\Controllers\Controller;
use App\Models\Decision;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Services\Economia\FuentesEconomicas;
use App\Services\Economia\Reemplazo;
use App\Services\Economia\Depreciacion;
use App\Services\Economia\InformeTecnico;
use App\Services\Economia\VigenciaVerificacion;
use Illuminate\Http\Request;

class InformeController extends Controller
{
    public function __invoke(Request $request)
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();
        $decision = Decision::actual();

        if (! $decision) {
            return redirect()
                ->route('economia.decision.edit')
                ->with('warning',
                    'Registra primero la decisión de inversión.');
        }

        if (! $decision->alternativas()->exists()) {
            return redirect()
                ->route('economia.alternativas.index')
                ->with('warning',
                    'Registra al menos una alternativa.');
        }

        // Validar la configuración del informe.
       
        $datos = $request->validate([
            'metodo' => 'nullable|in:lr,sda,sdd',
            'escudo_fiscal' => 'nullable|boolean',
            'perdida_valor' => 'nullable|numeric|min:0|max:100',
            'crecimiento_costo' => 'nullable|numeric|min:0|max:100',
            'incluir_reemplazo' => 'nullable|boolean',
            'retador_id' => 'required_if:incluir_reemplazo,1|nullable|integer',
            'valor_mercado' => 'required_if:incluir_reemplazo,1|nullable|numeric|min:0|max:999999999',
            'costo_defensor' => 'required_if:incluir_reemplazo,1|nullable|numeric|min:0|max:999999999',
            'vida_restante' => 'required_if:incluir_reemplazo,1|nullable|integer|min:1|max:100',
            'perdida_defensor' => 'nullable|numeric|min:0|max:100',
            'crecimiento_defensor' => 'nullable|numeric|min:0|max:100',
        ]);


        $metodo = $datos['metodo'] ?? 'lr';

        $metodos = Depreciacion::METODOS;

        $escudoFiscal = $request->boolean(
            'escudo_fiscal', true
        );

        $perdidaValor = (float) (
            $datos['perdida_valor'] ?? 15
        );

        $crecimientoCosto = (float) (
            $datos['crecimiento_costo'] ?? 8
        );

        // Generar los resultados económicos.
        $informe = InformeTecnico::generar(
            $decision,
            $metodo,
            $escudoFiscal,
            $perdidaValor / 100,
            $crecimientoCosto / 100
        );

        // No considerar definitiva una evaluación
        // sin empresa o período contable.
        $informe['provisional'] = (bool) (
            $informe['provisional']
            || ! $empresa
            || ! $periodo
        );

        // Configuración del análisis de reemplazo.
        $incluirReemplazo = $request->boolean(
            'incluir_reemplazo', false
        );

        $configReemplazo = [
            'incluir' => $incluirReemplazo,

            'retador_id' =>
                $datos['retador_id']
                ?? $informe['recomendada_antes']['id']
                ?? $decision->alternativas()->first()->id,

            'valor_mercado' =>
                $datos['valor_mercado'] ?? '',

            'costo_defensor' =>
                $datos['costo_defensor'] ?? '',

            'vida_restante' =>
                $datos['vida_restante'] ?? '',

            'perdida_defensor' =>
                $datos['perdida_defensor'] ?? 15,

            'crecimiento_defensor' =>
                $datos['crecimiento_defensor'] ?? 8,
        ];

        // Ejecutar únicamente si el usuario solicita
        // incorporar el análisis de reemplazo.
        if ($incluirReemplazo) {

            // El retador debe pertenecer a la decisión actual.
            $retador = $decision->alternativas()
                ->findOrFail($configReemplazo['retador_id']);

            $resultadoReemplazo = Reemplazo::evaluar(
                $retador,
                $decision->i(),
                (float) $configReemplazo['valor_mercado'],
                (float) $configReemplazo['costo_defensor'],
                (int) $configReemplazo['vida_restante'],
                (float) $configReemplazo['perdida_defensor'] / 100,
                (float) $configReemplazo['crecimiento_defensor'] / 100,
                $perdidaValor / 100,
                $crecimientoCosto / 100
            );

            $informe['reemplazo'] = [
                'retador' => $retador->nombre,

                'retador_id' => $retador->id,

                'parametros' => $configReemplazo,

                'resultado' => $resultadoReemplazo,

                'provisional' => true,
            ];

            // Los datos del defensor se introducen
            // manualmente y aún no cuentan con validación documental.
            $informe['provisional'] = true;
        }
            // Recuperar las fuentes documentales.
            $fuentes = FuentesEconomicas::recoger(
                $decision,
                $empresa
            );
            // Comprobar la vigencia económica de los registros históricos.
            $vigencias = [];

            foreach ($informe['verificaciones'] as $registro) {

                $vigencias[$registro->id] =
                    VigenciaVerificacion::evaluar(
                        $registro,
                        $decision,
                        $empresa,
                        $periodo
                    );
            }

            $etiquetasVigencia = VigenciaVerificacion::ETIQUETAS;

        return view(
            'economia.reportes.informe',
            compact(
                'empresa',
                'periodo',
                'decision',
                'informe',
                'metodo',
                'metodos',
                'escudoFiscal',
                'perdidaValor',
                'crecimientoCosto',
                'fuentes',
                'configReemplazo',
                'vigencias',
                'etiquetasVigencia'
            )
        );
    }
}