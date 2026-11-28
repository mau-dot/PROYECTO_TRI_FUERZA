<?php

namespace App\Services\Economia;

use App\Models\Decision;
use App\Models\Empresa;
use App\Models\Periodo;
use App\Models\VerificacionEconomica;

class VigenciaVerificacion
{
    public const ETIQUETAS = [
        'vigente' => 'Datos económicos sin cambios detectados',
        'desactualizada' => 'Datos modificados: requiere nueva verificación',
        'no_comprobable' => 'No se pudo comprobar la vigencia',
    ];

    public static function evaluar(
        VerificacionEconomica $registro,
        Decision $decision,
        ?Empresa $empresa = null,
        ?Periodo $periodo = null
    ): string
    {
        $original = $registro->calculo;
        $contexto = $registro->contexto ?? [];

        if (
            ! $registro->alternativa_id ||
            ! $registro->decision_id ||
            (int) $registro->decision_id !== (int) $decision->id
        ) {
            return 'no_comprobable';
        }

        $alternativa = $decision->alternativas()
            ->find($registro->alternativa_id);

        if (! $alternativa) {
            return 'no_comprobable';
        }

        // Comprobar el contexto contable.
        foreach ([
            'empresa_id' => $empresa?->id,
            'periodo_id' => $periodo?->id,
        ] as $campo => $valor) {

            if (! array_key_exists($campo, $contexto)) {
                return 'no_comprobable';
            }

            if (
                (string) $contexto[$campo] !== (string) $valor
            ) {
                return 'desactualizada';
            }
        }

        // Verificar que estén disponibles los parámetros originales.
        foreach ([
            'despues_impuestos',
            'metodo',
            'anio',
            'escudo_fiscal',
            'perdida_valor',
            'crecimiento_costo',
            'tmar',
            'tasa_isr',
            'provisional',
            'origen_costo',
            'datos',
            'valores',
        ] as $campo) {

            if (! array_key_exists($campo, $original)) {
                return 'no_comprobable';
            }
        }

        // Comprobar si el año original todavía es aplicable.
        if (
            $original['anio'] < 1 ||
            $original['anio'] > $alternativa->vida_util
        ) {
            return 'desactualizada';
        }

        // Recalcular usando los parámetros históricos.
        try {

            $actual = VerificacionManual::calcular(
                $alternativa,
                (bool) $original['despues_impuestos'],
                $original['metodo'],
                (int) $original['anio'],
                (bool) $original['escudo_fiscal'],
                (float) $original['perdida_valor'],
                (float) $original['crecimiento_costo']
            );

        } catch (\InvalidArgumentException $e) {

            return 'no_comprobable';
        }

        $actual['provisional'] = (bool) (
            $actual['provisional']
            || ! $empresa
            || ! $periodo
        );

        // Comparar las tasas principales.
        foreach (['tmar', 'tasa_isr'] as $campo) {

            if (! self::iguales(
                $original[$campo],
                $actual[$campo]
            )) {
                return 'desactualizada';
            }
        }

        // Comparar los datos económicos y resultados.
        foreach (['datos', 'valores'] as $grupo) {

            foreach ($actual[$grupo] as $campo => $valor) {

                if (! array_key_exists(
                    $campo,
                    $original[$grupo]
                )) {
                    return 'no_comprobable';
                }

                if (! self::iguales(
                    $original[$grupo][$campo],
                    $valor
                )) {
                    return 'desactualizada';
                }
            }
        }

        if (
            $original['origen_costo'] !== $actual['origen_costo']
            || (bool) $original['provisional']
                !== (bool) $actual['provisional']
        ) {
            return 'desactualizada';
        }

        return 'vigente';
    }

    private static function iguales(
        mixed $anterior,
        mixed $actual
    ): bool
    {
        if ($anterior === null || $actual === null) {

            return $anterior === $actual;
        }

        if (is_numeric($anterior) && is_numeric($actual)) {

            return abs(
                (float) $anterior - (float) $actual
            ) <= 0.0000001;
        }

        return $anterior === $actual;
    }
}
