<?php

namespace App\Http\Controllers\Economia;

use App\Http\Controllers\Controller;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Models\Decision;
use App\Models\VerificacionEconomica;
use App\Services\Economia\Comparacion;
use App\Services\Economia\VigenciaVerificacion;

class DashboardController extends Controller
{
    public function __invoke()
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();
        $decision = Decision::actual();

        // FASE 6: Datos económicos.
        $numAlternativas = $decision
            ? $decision->alternativas()->count()
            : 0;

        // FASE 7: Evaluación económica.
        $resultadoComparacion = null;
        $recomendada = null;
        $evaluacionRealizada = false;

        $provisional = (bool) (
            $decision?->provisional ?? false
        );

        if ($decision && $numAlternativas > 0) {

            $resultadoComparacion = Comparacion::evaluar(
                $decision,
                false,
                'lr',
                true
            );

            $recomendada =
                $resultadoComparacion['recomendada'];

            $provisional =
                $resultadoComparacion['provisional'];

            $evaluacionRealizada = true;
        }

        $provisional = (bool) (
            $decision
            && ($provisional || ! $empresa || ! $periodo)
        );

        // FASE 8: Verificación e informe técnico.
        $resumenVerificaciones = [
            'total' => 0,
            'correctas' => 0,
            'diferentes' => 0,
            'provisionales' => 0,
        ];

        $ultimaVerificacion = null;

        $estadoVigencia = null;

        $etiquetasVigencia =
            VigenciaVerificacion::ETIQUETAS;

        if ($decision) {

            $consulta = VerificacionEconomica::query()
                ->where('decision_id', $decision->id);

            $resumenVerificaciones = [

                'total' => (clone $consulta)->count(),

                'correctas' => (clone $consulta)
                    ->where('coinciden_todos', true)
                    ->count(),

                'diferentes' => (clone $consulta)
                    ->where('completa', true)
                    ->where('coinciden_todos', false)
                    ->count(),

                'provisionales' => (clone $consulta)
                    ->where('provisional', true)
                    ->count(),
            ];

            $ultimaVerificacion = (clone $consulta)
                ->latest('id')
                ->first();

            if ($ultimaVerificacion) {

                $estadoVigencia =
                    VigenciaVerificacion::evaluar(
                        $ultimaVerificacion,
                        $decision,
                        $empresa,
                        $periodo
                    );
            }
        }

        // Avance del componente económico.
        $avance = [
            [
                'texto' => 'Datos contables del periodo (módulo de Contabilidad)',
                'hecho' => (bool) ($empresa && $periodo),
                'fase' => 1,
            ],
            [
                'texto' => 'Decisión de inversión, TMAR y tasa de ISR',
                'hecho' => (bool) $decision,
                'fase' => 6,
            ],
            [
                'texto' => 'Alternativas y flujos de caja',
                'hecho' => $numAlternativas >= 2,
                'fase' => 6,
            ],
            [
                'texto' => 'Depreciación (mínimo 2 métodos)',
                'hecho' => $numAlternativas >= 2,
                'fase' => 6,
            ],
            [
                'texto' => 'VPN, TIR, CAUE y B/C por alternativa',
                'hecho' => $evaluacionRealizada,
                'fase' => 7,
            ],
            [
                'texto' => 'Herramientas de vida económica, retiro y reemplazo disponibles',
                'hecho' => true,
                'fase' => 7,
            ],
            [
                'texto' => 'Comparación y alternativa recomendada',
                'hecho' => $evaluacionRealizada
                    && $numAlternativas >= 2,
                'fase' => 7,
            ],
            [
                'texto' => 'Herramienta de verificación contra el cálculo manual disponible',
                'hecho' => true,
                'fase' => 8,
            ],
            [
                'texto' => 'Almacenamiento e historial de verificaciones disponibles',
                'hecho' => true,
                'fase' => 8,
            ],
            [
                'texto' => 'Registro de verificación completo',
                'hecho' => (bool) (
                    $ultimaVerificacion?->completa
                ),
                'fase' => 8,
            ],
            [
                'texto' => 'Última verificación sin diferencias y sin cambios económicos detectados',
                'hecho' => $estadoVigencia === 'vigente'
                    && (bool) (
                        $ultimaVerificacion?->coinciden_todos
                    ),
                'fase' => 8,
            ],
            [
                'texto' => 'Informe técnico disponible',
                'hecho' => true,
                'fase' => 8,
            ],
            [
                'texto' => 'Validación independiente con datos reales y evidencias',
                'hecho' => false,
                'fase' => 8,
            ],
        ];

        return view('economia.dashboard', compact(
            'empresa',
            'periodo',
            'decision',
            'numAlternativas',
            'avance',
            'resultadoComparacion',
            'recomendada',
            'evaluacionRealizada',
            'provisional',
            'resumenVerificaciones',
            'ultimaVerificacion',
            'estadoVigencia',
            'etiquetasVigencia'
        ));
    }
}
