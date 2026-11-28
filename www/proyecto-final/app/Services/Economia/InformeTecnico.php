<?php

namespace App\Services\Economia;

use App\Models\Decision;
use App\Models\VerificacionEconomica;
use InvalidArgumentException;

class InformeTecnico
{
    /**
     * Consolidar los resultados del componente económico.
     */
    public static function generar(
        Decision $decision,
        string $metodoFiscal = 'lr',
        bool $escudoFiscal = true,
        float $perdidaValor = 0.15,
        float $crecimientoCosto = 0.08
    ): array
    {
        if (! array_key_exists(
            $metodoFiscal,
            Depreciacion::METODOS
        )) {
            throw new InvalidArgumentException(
                'Método de depreciación no válido.'
            );
        }

        if (
            $perdidaValor < 0 ||
            $perdidaValor > 1 ||
            $crecimientoCosto < 0 ||
            $crecimientoCosto > 1
        ) {
            throw new InvalidArgumentException(
                'Las tasas deben estar entre 0 y 100 %.'
            );
        }

        $i = $decision->i();
        $t = $decision->t();

        // Recuperar las alternativas de inversión.
        $alternativas = $decision->alternativas()
            ->with(['costeo', 'decision'])
            ->get();

        if ($alternativas->isEmpty()) {
            throw new InvalidArgumentException(
                'Registra al menos una alternativa.'
            );
        }

        $resultados = [];

        $provisional = (bool) $decision->provisional;

        // Evaluar cada alternativa.
        foreach ($alternativas as $a) {

            // Indicadores antes de impuestos.
            $indicadores = Indicadores::evaluar(
                $a,
                $i
            );

            // Flujos de caja.
            $flujos = FlujosCaja::generar($a);

            // Tres métodos de depreciación.
            $depreciaciones = Depreciacion::todas(
                (float) $a->inversion,
                (float) $a->valor_salvamento,
                (int) $a->vida_util
            );

            // Evaluación después de impuestos.
            $fiscal = EvaluacionFiscal::evaluar(
                $a,
                $i,
                $t,
                $metodoFiscal,
                $escudoFiscal
            );

            // Comparación de métodos fiscales.
            $metodosFiscales = EvaluacionFiscal::todos(
                $a,
                $i,
                $t,
                $escudoFiscal
            );

            // Vida económica del activo.
            $vida = VidaEconomica::evaluar(
                $a,
                $i,
                $perdidaValor,
                $crecimientoCosto
            );

            // Identificar datos provisionales.
            $esProvisional = (bool) (
                $indicadores['provisional']
                || $fiscal['provisional']
            );

            $provisional = $provisional
                || $esProvisional;

            $resultados[] = [

                'id' => $a->id,

                'nombre' => $a->nombre,

                'descripcion' => $a->descripcion,

                'provisional' => $esProvisional,

                'datos' => [

                    'inversion' =>
                        (float) $a->inversion,

                    'vida_util' =>
                        (int) $a->vida_util,

                    'valor_salvamento' =>
                        (float) $a->valor_salvamento,

                    'beneficio_anual' =>
                        (float) $a->beneficio_anual,

                    'costo_operacion' =>
                        $a->costoOperacion(),

                    'flujo_anual' =>
                        $a->flujoAnual(),

                    'origen_costo' =>
                        $a->origenCosto(),

                    'costeo_id' =>
                        $a->costeo_id,
                ],

                'factores' =>
                    $indicadores['factores'],

                'flujos' => $flujos,

                'depreciaciones' => $depreciaciones,

                'indicadores' => $indicadores,

                'fiscal' => $fiscal,

                'metodos_fiscales' => $metodosFiscales,

                'vida_economica' => $vida,
            ];
        }

        // Comparación antes de impuestos.
        $comparacionAntes = Comparacion::evaluar(
            $decision,
            false,
            $metodoFiscal,
            $escudoFiscal
        );

        // Comparación después de impuestos.
        $comparacionDespues = Comparacion::evaluar(
            $decision,
            true,
            $metodoFiscal,
            $escudoFiscal
        );

        // Recuperar el historial correspondiente
        // a la decisión de inversión actual.
        $consultaVerificaciones =
            VerificacionEconomica::query()
                ->where('decision_id', $decision->id);

        $resumenVerificaciones = [

            'total' =>
                (clone $consultaVerificaciones)
                    ->count(),

            'correctas' =>
                (clone $consultaVerificaciones)
                    ->where('coinciden_todos', true)
                    ->count(),

            'diferentes' =>
                (clone $consultaVerificaciones)
                    ->where('completa', true)
                    ->where('coinciden_todos', false)
                    ->count(),

            'provisionales' =>
                (clone $consultaVerificaciones)
                    ->where('provisional', true)
                    ->count(),
        ];

        // Mostrar hasta los 20 reportes más recientes.
        $verificaciones = $consultaVerificaciones
            ->latest('id')
            ->limit(20)
            ->get();

        // Consolidar el informe.
        return [

            'fecha_generacion' =>
                now()->toDateTimeString(),

            'decision_id' =>
                $decision->id,

            'decision' =>
                $decision->titulo,

            'descripcion' =>
                $decision->descripcion,

            'tmar' => $i,

            'tasa_isr' => $t,

            'metodo_fiscal' =>
                $metodoFiscal,

            'nombre_metodo' =>
                Depreciacion::METODOS[$metodoFiscal],

            'escudo_fiscal' =>
                $escudoFiscal,

            'perdida_valor' =>
                $perdidaValor,

            'crecimiento_costo' =>
                $crecimientoCosto,

            'provisional' =>
                $provisional,

            'vida_economica_proyectada' =>
                true,

            'total_alternativas' =>
                $alternativas->count(),

            'alternativas' =>
                $resultados,

            'comparacion_antes' =>
                $comparacionAntes,

            'comparacion_despues' =>
                $comparacionDespues,

            'recomendada_antes' =>
                $comparacionAntes['recomendada'],

            'recomendada_despues' =>
                $comparacionDespues['recomendada'],

            'verificaciones' =>
                $verificaciones,

            'resumen_verificaciones' =>
                $resumenVerificaciones,

            // Pendiente de incorporar los datos
            // específicos del activo existente.
            'reemplazo' => null,
        ];
    }
}
