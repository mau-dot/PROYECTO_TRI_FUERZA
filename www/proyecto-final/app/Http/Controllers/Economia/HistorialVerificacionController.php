<?php

namespace App\Http\Controllers\Economia;

use App\Http\Controllers\Controller;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Models\VerificacionEconomica;

class HistorialVerificacionController extends Controller
{
    /**
     * Mostrar el historial de verificaciones.
     */
    public function index()
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();

        $verificaciones = VerificacionEconomica::query()
            ->latest('id')
            ->paginate(15);

        $resumen = [
            'total' => VerificacionEconomica::count(),

            'correctas' => VerificacionEconomica::where(
                'coinciden_todos', true
            )->count(),

            'diferentes' => VerificacionEconomica::where(
                'completa', true
            )->where(
                'coinciden_todos', false
            )->count(),

            'provisionales' => VerificacionEconomica::where(
                'provisional', true
            )->count(),
        ];

        return view(
            'economia.reportes.verificaciones.index',
            compact(
                'empresa',
                'periodo',
                'verificaciones',
                'resumen'
            )
        );
    }

    /**
     * Mostrar una verificación histórica.
     */
    public function show(
        VerificacionEconomica $verificacion
    )
    {
        $empresa = Empresa::actual();
        $periodo = Periodo::activo();

        // Recuperar los datos originales almacenados.
        // No volver a calcular con los datos actuales.
        $calculo = $verificacion->calculo;

        $manual = $verificacion->manual;

        $resultado = $verificacion->resultado;

        $contexto = $verificacion->contexto ?? [];

        return view(
            'economia.reportes.verificaciones.show',
            compact(
                'empresa',
                'periodo',
                'verificacion',
                'calculo',
                'manual',
                'resultado',
                'contexto'
            )
        );
    }
}
