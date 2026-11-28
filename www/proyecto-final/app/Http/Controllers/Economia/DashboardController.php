<?php

namespace App\Http\Controllers\Economia;

use App\Http\Controllers\Controller;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Models\Decision;
use App\Services\Economia\Comparacion;

class DashboardController extends Controller
{
    public function __invoke()
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();

        // Fase 6: datos del componente económico.
        $decision = Decision::actual();

        $numAlternativas = $decision
            ? $decision->alternativas()->count()
            : 0;

        // Fase 7: evaluación económica.
        $resultadoComparacion = null;
        $recomendada = null;
        $evaluacionRealizada = false;
        $provisional = (bool) ($decision?->provisional ?? false);

        // Comparar cuando existan alternativas registradas.
        if ($decision && $numAlternativas > 0) {

            $resultadoComparacion = Comparacion::evaluar(
                $decision,
                false,
                'lr',
                true
            );

            $recomendada = $resultadoComparacion['recomendada'];

            $provisional = $resultadoComparacion['provisional'];

            $evaluacionRealizada = true;
        }

        // Avance del componente económico.
        $avance = [
            [
                'texto' => 'Datos contables del periodo (módulo de Contabilidad)',
                'hecho' => (bool) $periodo,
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
                'hecho' => $evaluacionRealizada && $numAlternativas >= 2,
                'fase' => 7,
            ],
            [
                'texto' => 'Verificación contra el cálculo manual',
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
            'provisional'
        ));
    }
}
