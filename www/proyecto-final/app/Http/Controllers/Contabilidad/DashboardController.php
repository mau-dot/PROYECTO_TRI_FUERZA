<?php

namespace App\Http\Controllers\Contabilidad;

use App\Http\Controllers\Controller;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Services\Contabilidad\BalanzaComprobacion;
use App\Services\Contabilidad\EstadosFinancieros;

class DashboardController extends Controller
{
    public function __invoke()
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();
        $numPartidas = $periodo ? $periodo->partidas()->count() : 0;

        $balanza = $resultados = $balance = null;

        if ($periodo && $numPartidas) {
            $balanza = BalanzaComprobacion::generar($periodo, true);
            $resultados = EstadosFinancieros::resultados($periodo);
            $balance = EstadosFinancieros::balance($periodo, $resultados['utilidad_neta']);
        }

        return view('contabilidad.dashboard', compact('empresa', 'periodo', 'numPartidas', 'balanza', 'resultados', 'balance'));
    }
}