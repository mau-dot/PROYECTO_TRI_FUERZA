<?php

namespace App\Services\Economia;

use App\Models\Decision;
use App\Models\Empresa;
use App\Models\Alternativa;

class FuentesEconomicas
{
    public static function recoger(
        Decision $decision,
        ?Empresa $empresa = null,
        ?Alternativa $alternativa = null
    ): array
    {
        $fuentes = [];

        $agregar = function (
            $modelo,
            string $origen
        ) use (&$fuentes) {

            if (
                ! $modelo
                || ! method_exists($modelo, 'evidencias')
            ) {
                return;
            }

            $modelo->loadMissing('evidencias');

            foreach ($modelo->evidencias as $e) {

                $tipo = $e->tipo;

                $fuentes[] = [

                    'id' => $e->id,

                    'titulo' => $e->titulo,

                    'descripcion' => $e->descripcion,

                    'tipo' => $tipo instanceof \BackedEnum
                        ? $tipo->value
                        : ($tipo instanceof \UnitEnum
                            ? $tipo->name
                            : $tipo),

                    'fecha' =>
                        $e->fecha?->format('Y-m-d'),

                    'fuente' => $e->fuente,

                    'cargo' => $e->cargo,

                    'origen' => $origen,

                    'campo' =>
                        $e->pivot->campo
                        ?: 'Registro completo',

                    'archivo_disponible' =>
                        $e->tieneArchivo(),
                ];
            }
        };

        // Evidencias de la empresa.
        $agregar(
            $empresa,
            'Empresa'
        );

        // Evidencias de la decisión, TMAR e ISR.
        $agregar(
            $decision,
            'Decisión de inversión'
        );

        // Si se recibe una alternativa, recuperar
        // solamente las fuentes de esa evaluación.
        $alternativas = $alternativa
            ? collect([$alternativa])
            : $decision->alternativas()->get();

        foreach ($alternativas as $a) {

            $agregar(
                $a,
                $a->nombre
            );

            $a->loadMissing([
                'costeo.elementos.cuenta',
            ]);

            if (! $a->costeo) {
                continue;
            }

            $agregar(
                $a->costeo,
                $a->nombre.' / Costeo: '.$a->costeo->nombre
            );

            foreach ($a->costeo->elementos as $elemento) {

                $agregar(
                    $elemento,
                    $a->nombre.' / Costo: '.$elemento->concepto
                );

                // Evidencias de la cuenta contable
                // asociada al elemento del costo.
                $agregar(
                    $elemento->cuenta,
                    $a->nombre.' / Cuenta asociada al costo: '
                        .$elemento->concepto
                );
            }
        }

        return collect($fuentes)
            ->unique(fn ($f) => json_encode([
                $f['id'],
                $f['origen'],
                $f['campo'],
            ]))
            ->values()
            ->all();
    }
}
