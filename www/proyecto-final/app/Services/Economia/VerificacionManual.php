<?php

namespace App\Services\Economia;

use App\Models\Alternativa;
use InvalidArgumentException;

class VerificacionManual
{
    /**
     * Indicadores que serán verificados.
     */
    public const INDICADORES = [
        'vpn' => [
            'nombre' => 'Valor presente neto (VPN)',
            'unidad' => '$',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],

        'tir' => [
            'nombre' => 'Tasa interna de rendimiento (TIR)',
            'unidad' => '%',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],

        'caue' => [
            'nombre' => 'Valor anual equivalente neto',
            'unidad' => '$',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],

        'bc' => [
            'nombre' => 'Relación beneficio/costo',
            'unidad' => '',
            'decimales' => 3,
            'tolerancia' => 0.001,
        ],

        'depreciacion' => [
            'nombre' => 'Depreciación del año seleccionado',
            'unidad' => '$',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],

        'valor_libros' => [
            'nombre' => 'Valor en libros',
            'unidad' => '$',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],

        'fedi' => [
            'nombre' => 'Flujo de efectivo después de impuestos',
            'unidad' => '$',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],

        'vida_economica' => [
            'nombre' => 'Vida económica óptima',
            'unidad' => 'años',
            'decimales' => 0,
            'tolerancia' => 0,
        ],

        'caue_minimo' => [
            'nombre' => 'CAUE mínimo de vida económica',
            'unidad' => '$',
            'decimales' => 2,
            'tolerancia' => 0.01,
        ],
    ];

    /**
     * Obtiene los valores calculados por el sistema.
     */
    public static function calcular(
        Alternativa $alternativa,
        bool $despuesImpuestos = false,
        string $metodo = 'lr',
        int $anio = 1,
        bool $escudoFiscal = true,
        float $perdidaValor = 0.15,
        float $crecimientoCosto = 0.08
    ): array
    {
        $decision = $alternativa->decision;

        if (! $decision) {
            throw new InvalidArgumentException(
                'La alternativa no tiene una decisión asociada.'
            );
        }

        if ($anio < 1 || $anio > $alternativa->vida_util) {
            throw new InvalidArgumentException(
                'El año debe estar dentro de la vida útil.'
            );
        }

        if (! array_key_exists(
            $metodo,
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
                'Las tasas de proyección deben estar entre 0 y 100 %.'
            );
        }

        $i = $decision->i();
        $t = $decision->t();

        // Evaluación antes de impuestos.
        $antes = Indicadores::evaluar(
            $alternativa,
            $i
        );

        // Evaluación después de impuestos.
        $fiscal = EvaluacionFiscal::evaluar(
            $alternativa,
            $i,
            $t,
            $metodo,
            $escudoFiscal
        );

        // Indicadores según el escenario seleccionado.
        $indicadores = $despuesImpuestos
            ? $fiscal
            : $antes;

        // Depreciación y FEDI del año seleccionado.
        $filaFiscal = $fiscal['filas'][$anio];

        // Evaluación de la vida económica.
        $vida = VidaEconomica::evaluar(
            $alternativa,
            $i,
            $perdidaValor,
            $crecimientoCosto
        );

        $valores = [
            'vpn' => $indicadores['vpn'],

            'tir' => $indicadores['tir'] !== null
                ? $indicadores['tir'] * 100
                : null,

            'caue' => $indicadores['caue'],

            'bc' => $indicadores['bc'],

            'depreciacion' =>
                $filaFiscal['depreciacion'],

            'valor_libros' =>
                $filaFiscal['valor_libros'],

            'fedi' =>
                $filaFiscal['fedi'],

            'vida_economica' =>
                $vida['vida_economica'],

            'caue_minimo' =>
                $vida['caue_minimo'],
        ];

        return [
            'alternativa_id' => $alternativa->id,

            'alternativa' => $alternativa->nombre,

            'decision_id' => $decision->id,

            'decision' => $decision->titulo,

            'tmar' => $i,

            'tasa_isr' => $t,

            'despues_impuestos' => $despuesImpuestos,

            'metodo' => $metodo,

            'nombre_metodo' =>
                Depreciacion::METODOS[$metodo],

            'anio' => $anio,

            'escudo_fiscal' => $escudoFiscal,

            'perdida_valor' => $perdidaValor,

            'crecimiento_costo' => $crecimientoCosto,

            'origen_costo' =>
                $alternativa->origenCosto(),

            'provisional' =>
                (bool) ($antes['provisional']
                    || $fiscal['provisional']),

            'vida_economica_proyectada' => true,

            'datos' => [
                'inversion' =>
                    (float) $alternativa->inversion,

                'vida_util' =>
                    (int) $alternativa->vida_util,

                'valor_salvamento' =>
                    (float) $alternativa->valor_salvamento,

                'beneficio_anual' =>
                    (float) $alternativa->beneficio_anual,

                'costo_operacion' =>
                    $alternativa->costoOperacion(),

                'flujo_anual' =>
                    $alternativa->flujoAnual(),
            ],

            'valores' => $valores,
        ];
    }

    /**
     * Compara los resultados automáticos
     * con los ingresados manualmente.
     */
    public static function comparar(
        array $calculo,
        array $manual = []
    ): array
    {
        $filas = [];

        $coincidentes = 0;
        $diferentes = 0;
        $pendientes = 0;
        $noDisponibles = 0;
        $invalidos = 0;

        foreach (self::INDICADORES as $clave => $config) {

            $sistema = $calculo['valores'][$clave];

            $entrada = $manual[$clave] ?? null;

            $valorManual = null;

            $diferencia = null;

            $errorRelativo = null;

            if ($sistema === null) {

                $estado = 'no_disponible';

                $noDisponibles++;

            } elseif (
                $entrada === null ||
                (is_string($entrada)
                    && trim($entrada) === '')
            ) {

                $estado = 'pendiente';

                $pendientes++;

            } elseif (
                ! is_numeric($entrada) ||
                ! is_finite((float) $entrada)
            ) {

                $estado = 'invalido';

                $invalidos++;

            } else {

                $valorManual = (float) $entrada;

                $diferencia = abs(
                    $sistema - $valorManual
                );

                if (abs($sistema) > 0.000000001) {

                    $errorRelativo = (
                        $diferencia / abs($sistema)
                    ) * 100;
                }

                if (
                    $diferencia <=
                    $config['tolerancia'] + 0.000000001
                ) {

                    $estado = 'coincide';

                    $coincidentes++;

                } else {

                    $estado = 'difiere';

                    $diferentes++;
                }
            }

            $filas[] = [
                'clave' => $clave,

                'nombre' => $config['nombre'],

                'unidad' => $config['unidad'],

                'decimales' => $config['decimales'],

                'sistema' => $sistema,

                'manual' => $valorManual,

                'diferencia' => $diferencia,

                'error_relativo' => $errorRelativo,

                'tolerancia' =>
                    $config['tolerancia'],

                'estado' => $estado,
            ];
        }

        $total = count(self::INDICADORES);

        $aplicables = $total - $noDisponibles;

        $evaluados = $coincidentes + $diferentes;

        $porcentaje = $aplicables > 0
            ? ($coincidentes / $aplicables) * 100
            : 0;

        $completa = $aplicables > 0
            && $evaluados === $aplicables;

        $coincidenTodos = $completa
            && $coincidentes === $aplicables;

        return [
            'filas' => $filas,

            'total' => $total,

            'aplicables' => $aplicables,

            'evaluados' => $evaluados,

            'coincidentes' => $coincidentes,

            'diferentes' => $diferentes,

            'pendientes' => $pendientes,

            'no_disponibles' => $noDisponibles,

            'invalidos' => $invalidos,

            'porcentaje' => $porcentaje,

            'completa' => $completa,

            'coinciden_todos' => $coincidenTodos,

            'provisional' => $calculo['provisional'],
        ];
    }
}
