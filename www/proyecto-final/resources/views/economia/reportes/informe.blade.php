@extends('layouts.modulo', ['modulo' => 'economia'])

@section('title', 'Informe técnico - Sistema Integrador')
@section('titulo_modulo', 'Informe técnico de evaluación económica')

@section('modulo')

<style>
    .tabla-informe th {
        white-space: nowrap;
    }

    .tabla-informe td {
        vertical-align: middle;
    }

    @media print {
        .no-imprimir {
            display: none !important;
        }

        #informe-economico {
            color: #000 !important;
            background: #fff !important;
        }

        #informe-economico .card {
            background: #fff !important;
            color: #000 !important;
            box-shadow: none !important;
            border: 1px solid #ccc !important;
        }

        #informe-economico * {
            color: #000 !important;
        }

        #informe-economico .table {
            --bs-table-bg: #fff;
            --bs-table-color: #000;
            --bs-table-border-color: #ccc;
        }

        #informe-economico .table-responsive {
            overflow: visible !important;
        }

        #informe-economico thead {
            display: table-header-group;
        }

        #informe-economico tr {
            break-inside: avoid;
        }

        #informe-economico h5,
        #informe-economico h6 {
            break-after: avoid;
        }

        .salto-pagina {
            break-before: page;
        }
    }

/* Configuración del documento impreso */

@page {
    size: A4 portrait;
    margin: 12mm;
}

@media print {

    html,
    body {
        background: #fff !important;
        color: #000 !important;
        height: auto !important;
        overflow: visible !important;
    }

    /* Ocultar navegación y menú lateral */

    body:has(#informe-economico) header.sticky-top,
    body:has(#informe-economico) .modulo-sidebar,
    body:has(#informe-economico) .modulo-contenido > .d-flex,
    body:has(#informe-economico) .no-imprimir {
        display: none !important;
    }

    /* Eliminar restricciones del layout */

    .modulo,
    .modulo-contenido,
    .modulo-pagina {
        display: block !important;
        width: 100% !important;
        max-width: none !important;
        height: auto !important;
        margin: 0 !important;
        padding: 0 !important;
        overflow: visible !important;
        transform: none !important;
        opacity: 1 !important;
    }

    #informe-economico {
        font-size: 10pt !important;
        line-height: 1.4;
    }

    #informe-economico .card {
        border: none !important;
        border-radius: 0 !important;
        box-shadow: none !important;
        margin-bottom: 10pt !important;
    }

    #informe-economico .card-body {
        padding: 6pt !important;
    }

    #informe-economico h3 {
        font-size: 18pt !important;
    }

    #informe-economico h5 {
        font-size: 14pt !important;
        border-bottom: 1px solid #aaa;
        padding-bottom: 5pt;
        margin-top: 10pt;
    }

    #informe-economico h6 {
        font-size: 11pt !important;
        margin-top: 10pt;
    }

    #informe-economico .row {
        display: flex !important;
        flex-wrap: wrap !important;
        --bs-gutter-x: 8px;
        --bs-gutter-y: 8px;
    }

    #informe-economico .col-md-6,
    #informe-economico .col-md-4,
    #informe-economico .col-xl-4 {
        flex: 0 0 33.333% !important;
        width: 33.333% !important;
    }

    #informe-economico .col-md-3 {
        flex: 0 0 25% !important;
        width: 25% !important;
    }

    #informe-economico .p-3 {
        padding: 6pt !important;
    }

    #informe-economico .table {
        width: 100% !important;
        font-size: 8.5pt !important;
        border-collapse: collapse !important;
    }

    #informe-economico .table th,
    #informe-economico .table td {
        padding: 4pt !important;
        white-space: normal !important;
        overflow-wrap: anywhere;
        border: 1px solid #aaa !important;
    }

    #informe-economico .table th {
        background: #eeeeee !important;
        print-color-adjust: exact;
    }

    #informe-economico .table-responsive {
        overflow: visible !important;
    }

    #informe-economico thead {
        display: table-header-group;
    }

    #informe-economico tr {
        break-inside: avoid;
    }

    #informe-economico .alert {
        background: #f4f4f4 !important;
        border: 1px solid #aaa !important;
        padding: 8pt !important;
        break-inside: avoid;
    }

    #informe-economico a {
        text-decoration: none !important;
        color: #000 !important;
    }

    .salto-pagina {
        break-before: page;
    }
}

</style>

@php
    $dinero = fn ($valor) =>
        $valor === null
            ? 'N/D'
            : '$'.number_format((float) $valor, 2);

    $tasa = fn ($valor) =>
        $valor === null
            ? 'N/D'
            : number_format($valor * 100, 2).' %';

    $razon = fn ($valor) =>
        $valor === null
            ? 'N/D'
            : number_format($valor, 3);
@endphp

{{-- CONFIGURACIÓN --}}

<div class="card border-0 shadow-sm rounded-4 mb-4 no-imprimir">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            Configuración del informe
        </h5>

        @if ($errors->any())
            <div class="alert alert-danger">
                @foreach ($errors->all() as $error)
                    <div>{{ $error }}</div>
                @endforeach
            </div>
        @endif

        <form method="GET"
              action="{{ route('economia.informe') }}">

            <div class="row g-3">

                <div class="col-md-6 col-xl-3">

                    <label class="form-label">
                        Método fiscal
                    </label>

                    <select name="metodo" class="form-select">

                        @foreach ($metodos as $clave => $nombre)

                            <option value="{{ $clave }}"
                                @selected($metodo === $clave)>

                                {{ $nombre }}

                            </option>

                        @endforeach

                    </select>

                </div>

                <div class="col-md-6 col-xl-3">

                    <label class="form-label">
                        Escudo fiscal
                    </label>

                    <select name="escudo_fiscal"
                            class="form-select">

                        <option value="1"
                            @selected($escudoFiscal)>Sí</option>

                        <option value="0"
                            @selected(! $escudoFiscal)>No</option>

                    </select>

                </div>

                <div class="col-md-6 col-xl-3">

                    <label class="form-label">
                        Pérdida de valor (%)
                    </label>

                    <input type="number"
                           name="perdida_valor"
                           class="form-control"
                           min="0" max="100" step="0.01"
                           value="{{ $perdidaValor }}"
                           required>

                </div>

                <div class="col-md-6 col-xl-3">

                    <label class="form-label">
                        Crecimiento de costos (%)
                    </label>

                    <input type="number"
                           name="crecimiento_costo"
                           class="form-control"
                           min="0" max="100" step="0.01"
                           value="{{ $crecimientoCosto }}"
                           required>

                </div>

            </div>

            {{-- CONFIGURACIÓN DEL REEMPLAZO --}}

            <hr class="my-4">

            <h6 class="fw-bold mb-3">

                <i class="fa-solid fa-rotate me-2"></i>
                Configuración del análisis de reemplazo

            </h6>

            <input type="hidden"
                name="incluir_reemplazo"
                value="0">

            <div class="form-check form-switch mb-3">

                <input class="form-check-input"
                    type="checkbox"
                    id="incluir_reemplazo"
                    name="incluir_reemplazo"
                    value="1"
                    @checked($configReemplazo['incluir'])>

                <label class="form-check-label"
                    for="incluir_reemplazo">

                    Incluir análisis de retiro y reemplazo

                </label>

            </div>

            <p class="small text-body-secondary">

                Active esta opción si dispone de información
                del activo que posee actualmente la empresa.

                Los datos introducidos se tratarán como
                un escenario pendiente de validación.

            </p>

            <div class="row g-3">

                <div class="col-md-12">

                    <label class="form-label"
                        for="retador_id">

                        Activo retador

                    </label>

                    <select name="retador_id"
                            id="retador_id"
                            class="form-select">

                        @foreach ($informe['alternativas'] as $a)

                            <option value="{{ $a['id'] }}"
                                @selected(
                                    $configReemplazo['retador_id']
                                    == $a['id']
                                )>

                                {{ $a['nombre'] }}

                            </option>

                        @endforeach

                    </select>

                </div>

                @foreach ([
                    [
                        'campo' => 'valor_mercado',
                        'nombre' => 'Valor de mercado del defensor ($)',
                        'step' => '0.01',
                        'min' => 0,
                        'max' => 999999999,
                    ],
                    [
                        'campo' => 'costo_defensor',
                        'nombre' => 'Costo anual de operación ($)',
                        'step' => '0.01',
                        'min' => 0,
                        'max' => 999999999,
                    ],
                    [
                        'campo' => 'vida_restante',
                        'nombre' => 'Vida útil restante (años)',
                        'step' => '1',
                        'min' => 1,
                        'max' => 100,
                    ],
                    [
                        'campo' => 'perdida_defensor',
                        'nombre' => 'Pérdida anual de valor (%)',
                        'step' => '0.01',
                        'min' => 0,
                        'max' => 100,
                    ],
                    [
                        'campo' => 'crecimiento_defensor',
                        'nombre' => 'Crecimiento anual del costo (%)',
                        'step' => '0.01',
                        'min' => 0,
                        'max' => 100,
                    ],
                ] as $campo)

                    <div class="col-md-6 col-xl-4">

                        <label class="form-label"
                            for="{{ $campo['campo'] }}">

                            {{ $campo['nombre'] }}

                        </label>

                        <input type="number"
                            id="{{ $campo['campo'] }}"
                            name="{{ $campo['campo'] }}"
                            class="form-control"
                            min="{{ $campo['min'] }}"
                            max="{{ $campo['max'] }}"
                            step="{{ $campo['step'] }}"
                            value="{{ $configReemplazo[$campo['campo']] }}"
                            placeholder="Ingresar valor">

                    </div>

                @endforeach

            </div>

            <div class="small text-body-secondary mt-3">

                Las tasas de proyección del retador corresponden
                a las seleccionadas en la configuración general
                del informe.

            </div>


            <div class="d-flex flex-wrap gap-2 mt-3">

                <button class="btn btn-success"
                        type="submit">

                    <i class="fa-solid fa-arrows-rotate me-1"></i>
                    Actualizar informe

                </button>

                <button class="btn btn-primary"
                        type="button"
                        onclick="window.print()">

                    <i class="fa-solid fa-print me-1"></i>
                    Imprimir / Guardar PDF

                </button>

            </div>

        </form>

    </div>

</div>

<article id="informe-economico">

{{-- PORTADA Y DATOS GENERALES --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <div class="text-center mb-4">

            <div class="text-body-secondary">
                SISTEMA INTEGRADOR ECONÓMICO-CONTABLE
            </div>

            <h3 class="fw-bold mt-2">
                Informe técnico de evaluación económica
            </h3>

            <div>
                {{ $informe['fecha_generacion'] }}
            </div>

        </div>

        @if ($informe['provisional'])

            <div class="alert alert-warning">

                <strong>Informe provisional.</strong>

                Pendiente de validación con información
                real de la empresa y evidencias.

            </div>

        @endif

        <h5 class="fw-bold mb-3">
            1. Información general
        </h5>

        <div class="row g-3">

            @foreach ([
                'Empresa' =>
                    $empresa?->nombre_comercial
                    ?: $empresa?->nombre
                    ?: 'Sin registrar',

                'Período contable' =>
                    $periodo?->nombre ?? 'Sin período',

                'Decisión de inversión' =>
                    $informe['decision'],

                'TMAR' =>
                    $tasa($informe['tmar']),

                'ISR' =>
                    $tasa($informe['tasa_isr']),

                'Alternativas evaluadas' =>
                    $informe['total_alternativas'],

                'Método fiscal' =>
                    $informe['nombre_metodo'],

                'Escudo fiscal por pérdidas' =>
                    $informe['escudo_fiscal'] ? 'Sí' : 'No',

                'Pérdida anual de valor' =>
                    $tasa($informe['perdida_valor']),

                'Crecimiento anual del costo' =>
                    $tasa($informe['crecimiento_costo']),

            ] as $nombre => $valor)

                <div class="col-md-6 col-xl-4">

                    <div class="border rounded-3 p-3 h-100">

                        <div class="small text-body-secondary">
                            {{ $nombre }}
                        </div>

                        <strong>{{ $valor }}</strong>

                    </div>

                </div>

            @endforeach

        </div>

        <h6 class="fw-bold mt-4">
            Descripción de la decisión
        </h6>

        <p class="mb-0">
            {{ $informe['descripcion'] ?: 'Sin descripción.' }}
        </p>

    </div>

</div>

{{-- ALTERNATIVAS --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            2. Alternativas de inversión
        </h5>

        <div class="table-responsive">

            <table class="table table-bordered tabla-informe">

                <thead>
                    <tr>
                        <th>Alternativa</th>
                        <th>Inversión</th>
                        <th>Vida útil</th>
                        <th>Salvamento</th>
                        <th>Beneficio anual</th>
                        <th>Costo anual</th>
                        <th>Flujo anual</th>
                    </tr>
                </thead>

                <tbody>

                    @foreach ($informe['alternativas'] as $a)

                        <tr>

                            <td>{{ $a['nombre'] }}</td>

                            <td>{{ $dinero($a['datos']['inversion']) }}</td>

                            <td>{{ $a['datos']['vida_util'] }} años</td>

                            <td>{{ $dinero($a['datos']['valor_salvamento']) }}</td>

                            <td>{{ $dinero($a['datos']['beneficio_anual']) }}</td>

                            <td>{{ $dinero($a['datos']['costo_operacion']) }}</td>

                            <td>{{ $dinero($a['datos']['flujo_anual']) }}</td>

                        </tr>

                    @endforeach

                </tbody>

            </table>

        </div>

        @foreach ($informe['alternativas'] as $a)

            <div class="border-bottom py-3">

                <strong>{{ $a['nombre'] }}</strong>

                <p class="mb-1">
                    {{ $a['descripcion'] ?: 'Sin descripción.' }}
                </p>

                <div class="small">
                    Origen del costo:
                    {{ $a['datos']['origen_costo'] }}
                </div>

                @if ($a['provisional'])
                    <span class="badge text-bg-warning">
                        Provisional
                    </span>
                @endif

            </div>

        @endforeach

    </div>

</div>

{{-- INDICADORES Y ANÁLISIS INCREMENTAL --}}

@foreach ([
    '3. Evaluación antes de impuestos' =>
        $informe['comparacion_antes'],

    '4. Evaluación después de impuestos' =>
        $informe['comparacion_despues'],

] as $titulo => $comparacion)

    <div class="card border-0 shadow-sm rounded-4 mb-4">

        <div class="card-body p-4">

            <h5 class="fw-bold mb-3">
                {{ $titulo }}
            </h5>

            <div class="table-responsive">

                <table class="table table-bordered tabla-informe">

                    <thead>
                        <tr>
                            <th>Alternativa</th>
                            <th>VPN</th>
                            <th>TIR</th>
                            <th>VA neto</th>
                            <th>B/C</th>
                            <th>Evaluación</th>
                        </tr>
                    </thead>

                    <tbody>

                        @foreach ($comparacion['ranking'] as $a)

                            <tr>

                                <td>{{ $a['nombre'] }}</td>

                                <td>{{ $dinero($a['vpn']) }}</td>

                                <td>{{ $tasa($a['tir']) }}</td>

                                <td>{{ $dinero($a['caue']) }}</td>

                                <td>{{ $razon($a['bc']) }}</td>

                                <td>

                                    @if (($comparacion['recomendada']['id'] ?? null) === $a['id'])

                                        <span class="badge text-bg-success">
                                            Recomendada
                                        </span>

                                    @elseif ($a['aceptable'])

                                        Aceptable

                                    @else

                                        No aceptable

                                    @endif

                                </td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            <h6 class="fw-bold mt-4">
                Análisis incremental
            </h6>

            <div class="table-responsive">

                <table class="table table-bordered tabla-informe">

                    <thead>
                        <tr>
                            <th>Defensor</th>
                            <th>Retador</th>
                            <th>Inversión incremental</th>
                            <th>TIR incremental</th>
                            <th>VA incremental</th>
                            <th>Decisión</th>
                        </tr>
                    </thead>

                    <tbody>

                        @foreach ($comparacion['pasos'] as $p)

                            <tr>

                                <td>{{ $p['defensor'] }}</td>

                                <td>{{ $p['retador'] }}</td>

                                <td>{{ $dinero($p['inversion_incremental']) }}</td>

                                <td>{{ $tasa($p['tir_incremental']) }}</td>

                                <td>{{ $dinero($p['caue_incremental']) }}</td>

                                <td>{{ ucfirst($p['decision']) }}</td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            <p class="fw-semibold text-success-emphasis">
                {{ $comparacion['mensaje'] }}
            </p>

            <p class="small mb-1">
                Criterio: {{ $comparacion['criterio'] }}
            </p>

            <p class="small mb-0">
                Supuesto: {{ $comparacion['supuesto'] }}
            </p>

        </div>

    </div>

@endforeach

{{-- DESARROLLO POR ALTERNATIVA --}}

@foreach ($informe['alternativas'] as $a)

    <div class="card border-0 shadow-sm rounded-4 mb-4 salto-pagina">

        <div class="card-body p-4">

            <h5 class="fw-bold mb-4">
                5. Desarrollo económico: {{ $a['nombre'] }}
            </h5>

            {{-- FACTORES --}}

            <h6 class="fw-bold">
                5.1. Factores y equivalencias
            </h6>

            <div class="table-responsive mb-4">

                <table class="table table-bordered">

                    <thead>
                        <tr>
                            <th>P/A</th>
                            <th>P/F</th>
                            <th>A/P</th>
                            <th>A/F</th>
                        </tr>
                    </thead>

                    <tbody>
                        <tr>

                            @foreach (['pa','pf','ap','af'] as $f)

                                <td>
                                    {{ number_format($a['factores'][$f], 6) }}
                                </td>

                            @endforeach

                        </tr>
                    </tbody>

                </table>

            </div>

            {{-- FLUJOS --}}

            <h6 class="fw-bold">
                5.2. Flujos de caja
            </h6>

            <div class="table-responsive mb-4">

                <table class="table table-bordered tabla-informe">

                    <thead>
                        <tr>
                            <th>Año</th>
                            <th>Flujo antes de ISR</th>
                            <th>Flujo después de ISR</th>
                        </tr>
                    </thead>

                    <tbody>

                        @foreach ($a['indicadores']['flujos'] as $anioFlujo => $flujo)

                            <tr>

                                <td>{{ $anioFlujo }}</td>

                                <td>{{ $dinero($flujo) }}</td>

                                <td>{{ $dinero($a['fiscal']['flujos'][$anioFlujo] ?? null) }}</td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            {{-- DEPRECIACIÓN --}}

            <h6 class="fw-bold">
                5.3. Métodos de depreciación
            </h6>

            <div class="table-responsive mb-4">

                <table class="table table-bordered tabla-informe">

                    <thead>

                        <tr>
                            <th rowspan="2">Año</th>
                            <th colspan="2">Línea recta</th>
                            <th colspan="2">Suma de dígitos</th>
                            <th colspan="2">Saldo doble decreciente</th>
                        </tr>

                        <tr>

                            @foreach (['lr','sda','sdd'] as $m)
                                <th>Depreciación</th>
                                <th>Valor en libros</th>
                            @endforeach

                        </tr>

                    </thead>

                    <tbody>

                        @for ($j = 0; $j < $a['datos']['vida_util']; $j++)

                            <tr>

                                <td>{{ $j + 1 }}</td>

                                @foreach (['lr','sda','sdd'] as $m)

                                    <td>
                                        {{ $dinero($a['depreciaciones'][$m][$j]['depreciacion']) }}
                                    </td>

                                    <td>
                                        {{ $dinero($a['depreciaciones'][$m][$j]['libros']) }}
                                    </td>

                                @endforeach

                            </tr>

                        @endfor

                    </tbody>

                </table>

            </div>

            {{-- EVALUACIÓN FISCAL --}}

            <h6 class="fw-bold">
                5.4. Evaluación fiscal y FEDI
            </h6>

            <p class="small">
                Método utilizado: {{ $informe['nombre_metodo'] }}
            </p>

            <div class="table-responsive mb-4">

                <table class="table table-bordered tabla-informe">

                    <thead>
                        <tr>
                            <th>Año</th>
                            <th>Depreciación</th>
                            <th>Utilidad gravable</th>
                            <th>ISR</th>
                            <th>Utilidad neta</th>
                            <th>Salvamento neto</th>
                            <th>FEDI</th>
                        </tr>
                    </thead>

                    <tbody>

                        @foreach ($a['fiscal']['filas'] as $f)

                            <tr>

                                <td>{{ $f['anio'] }}</td>

                                <td>{{ $dinero($f['depreciacion']) }}</td>

                                <td>{{ $dinero($f['utilidad_gravable']) }}</td>

                                <td>{{ $dinero($f['isr']) }}</td>

                                <td>{{ $dinero($f['utilidad_neta']) }}</td>

                                <td>{{ $dinero($f['salvamento_neto']) }}</td>

                                <td>{{ $dinero($f['fedi']) }}</td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            <h6 class="fw-bold">
                5.5. Comparación de métodos fiscales
            </h6>

            <div class="table-responsive mb-4">

                <table class="table table-bordered">

                    <thead>
                        <tr>
                            <th>Método</th>
                            <th>VPN</th>
                            <th>TIR</th>
                            <th>VA neto</th>
                            <th>B/C</th>
                        </tr>
                    </thead>

                    <tbody>

                        @foreach ($a['metodos_fiscales'] as $f)

                            <tr>

                                <td>{{ $f['nombre_metodo'] }}</td>

                                <td>{{ $dinero($f['vpn']) }}</td>

                                <td>{{ $tasa($f['tir']) }}</td>

                                <td>{{ $dinero($f['caue']) }}</td>

                                <td>{{ $razon($f['bc']) }}</td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            {{-- VIDA ECONÓMICA --}}

            <h6 class="fw-bold">
                5.6. Vida económica proyectada
            </h6>

            <div class="table-responsive mb-3">

                <table class="table table-bordered tabla-informe">

                    <thead>
                        <tr>
                            <th>Año</th>
                            <th>Valor de mercado</th>
                            <th>Costo de operación</th>
                            <th>CAUE de capital</th>
                            <th>CAUE de operación</th>
                            <th>CAUE total</th>
                        </tr>
                    </thead>

                    <tbody>

                        @foreach ($a['vida_economica']['filas'] as $f)

                            <tr class="{{ $f['optimo'] ? 'table-success' : '' }}">

                                <td>{{ $f['anio'] }}</td>

                                <td>{{ $dinero($f['valor_mercado']) }}</td>

                                <td>{{ $dinero($f['costo_operacion']) }}</td>

                                <td>{{ $dinero($f['caue_capital']) }}</td>

                                <td>{{ $dinero($f['caue_operacion']) }}</td>

                                <td>{{ $dinero($f['caue_total']) }}</td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            <div class="alert alert-info mb-0">

                Vida económica óptima:
                <strong>
                    {{ $a['vida_economica']['vida_economica'] }} años.
                </strong>

                CAUE mínimo:
                <strong>
                    {{ $dinero($a['vida_economica']['caue_minimo']) }}
                </strong>

                <div class="small mt-1">
                    Resultado proyectado según las tasas seleccionadas.
                </div>

            </div>

        </div>

    </div>

@endforeach


{{-- REEMPLAZO --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            6. Retiro y reemplazo
        </h5>

        @if ($informe['reemplazo'])

            @php
                $reemplazo = $informe['reemplazo'];
                $r = $reemplazo['resultado'];
                $p = $reemplazo['parametros'];
            @endphp

            <div class="alert alert-warning">

                Escenario de reemplazo pendiente
                de validación documental.

            </div>

            <p>

                Se compara el activo existente
                (defensor) con una alternativa
                de inversión nueva (retador),
                mediante sus costos anuales
                equivalentes mínimos.

            </p>

            <h6 class="fw-bold mt-4">
                6.1. Datos utilizados
            </h6>

            <div class="table-responsive">

                <table class="table table-bordered">

                    <tbody>

                        @foreach ([
                            'Activo retador' =>
                                $reemplazo['retador'],

                            'Valor de mercado del defensor' =>
                                $dinero($p['valor_mercado']),

                            'Costo anual de operación' =>
                                $dinero($p['costo_defensor']),

                            'Vida útil restante' =>
                                $p['vida_restante'].' años',

                            'Pérdida anual de valor del defensor' =>
                                number_format(
                                    $p['perdida_defensor'], 2
                                ).' %',

                            'Crecimiento del costo del defensor' =>
                                number_format(
                                    $p['crecimiento_defensor'], 2
                                ).' %',

                            'Pérdida anual de valor del retador' =>
                                $tasa($informe['perdida_valor']),

                            'Crecimiento del costo del retador' =>
                                $tasa($informe['crecimiento_costo']),

                            'TMAR' =>
                                $tasa($informe['tmar']),

                        ] as $nombre => $valor)

                            <tr>
                                <th>{{ $nombre }}</th>
                                <td>{{ $valor }}</td>
                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            <h6 class="fw-bold mt-4 mb-3">
                6.2. Resultados del análisis
            </h6>

            <div class="row g-3 mb-4">

                @foreach ([
                    'CAUE mínimo del defensor' =>
                        $dinero($r['caue_defensor']),

                    'CAUE mínimo del retador' =>
                        $dinero($r['caue_retador']),

                    'Ahorro anual al reemplazar' =>
                        $dinero($r['ahorro_anual']),

                ] as $nombre => $valor)

                    <div class="col-md-4">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">
                                {{ $nombre }}
                            </div>

                            <div class="fs-3 fw-bold">
                                {{ $valor }}
                            </div>

                        </div>

                    </div>

                @endforeach

            </div>

            @switch($r['decision'])

                @case('reemplazar')

                    <div class="alert alert-success">

                        <strong>
                            Decisión: reemplazar el activo.
                        </strong>

                        <div>

                            El retador presenta un menor
                            costo anual equivalente.

                            El ahorro anual estimado es de
                            {{ $dinero($r['ahorro_anual']) }}.

                        </div>

                    </div>

                    @break

                @case('conservar')

                    <div class="alert alert-info">

                        <strong>
                            Decisión: conservar el activo.
                        </strong>

                        <div>

                            El defensor presenta un menor
                            costo anual equivalente.

                            Reemplazarlo representaría un
                            costo anual adicional de
                            {{ $dinero(abs($r['ahorro_anual'])) }}.

                        </div>

                    </div>

                    @break

                @default

                    <div class="alert alert-secondary">

                        <strong>
                            Decisión: indiferente.
                        </strong>

                        <div>

                            La diferencia entre los costos
                            equivalentes se encuentra dentro
                            de la tolerancia establecida.

                        </div>

                    </div>

            @endswitch

            <p class="small">

                El análisis supone que ambos activos
                proporcionan un servicio equivalente.
                Los resultados dependen de las
                proyecciones y de los datos registrados.

            </p>

        @else

            <div class="alert alert-secondary">

                No se ha incluido un escenario de reemplazo.

                Active la opción correspondiente en la
                configuración del informe e introduzca
                los datos del activo existente.

            </div>

        @endif

        <a href="{{ route('economia.reemplazo') }}"
           class="btn btn-outline-success no-imprimir">

            Consultar herramienta de reemplazo

        </a>

    </div>

</div>


{{-- VERIFICACIONES HISTÓRICAS --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            7. Verificación cruzada de resultados
        </h5>

        <div class="row g-3 mb-4">

            @foreach ([
                'Total' =>
                    $informe['resumen_verificaciones']['total'],

                'Coincidentes' =>
                    $informe['resumen_verificaciones']['correctas'],

                'Con diferencias' =>
                    $informe['resumen_verificaciones']['diferentes'],

                'Provisionales' =>
                    $informe['resumen_verificaciones']['provisionales'],

            ] as $nombre => $valor)

                <div class="col-6 col-md-3">

                    <div class="border rounded-3 p-3">

                        <div class="small">{{ $nombre }}</div>

                        <div class="fs-2 fw-bold">{{ $valor }}</div>

                    </div>

                </div>

            @endforeach

        </div>

        <div class="table-responsive">

            <table class="table table-bordered tabla-informe">

                <thead>
                    <tr>
                        <th>Registro</th>
                        <th>Alternativa</th>
                        <th>Fecha</th>
                        <th>Coincidencia</th>
                        <th>Estado</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse ($informe['verificaciones'] as $v)

                        <tr>

                            <td>

                                <a href="{{ route('economia.verificacion.detalle', $v) }}">

                                    #{{ $v->id }}

                                </a>

                            </td>

                            <td>
                                {{ $v->calculo['alternativa'] ?? '—' }}
                            </td>

                            <td>
                                {{ $v->created_at->format('d/m/Y H:i') }}
                            </td>

                            <td>
                                {{ number_format((float) $v->porcentaje, 2) }} %
                            </td>

                            <td>

                                {{ $v->coinciden_todos
                                    ? 'Coincidente'
                                    : 'Con diferencias' }}

                                @if ($v->provisional)
                                    · Provisional
                                @endif
                                <div class="small mt-2">

                                    {{ $etiquetasVigencia[$vigencias[$v->id] ?? 'no_comprobable'] }}

                                </div>

                            </td>

                        </tr>

                    @empty

                        <tr>
                            <td colspan="5" class="text-center">
                                No existen verificaciones guardadas.
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <p class="small text-body-secondary">

            Se muestran hasta 20 registros recientes.
            Las verificaciones corresponden a datos
            históricos y no certifican automáticamente
            los resultados actuales del informe.

        </p>

        <a href="{{ route('economia.verificacion.historial') }}"
           class="btn btn-outline-success no-imprimir">

            Consultar historial completo

        </a>

    </div>

</div>


{{-- EVIDENCIAS --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            8. Fuentes y evidencias documentales
        </h5>

        <p class="small text-body-secondary">

            Referencias documentales vinculadas a la empresa,
            decisión de inversión, alternativas, sistema de
            costos y cuentas asociadas a sus elementos.

        </p>

        <div class="mb-3">

            <strong>
                Referencias encontradas: {{ count($fuentes) }}
            </strong>

        </div>

        <div class="table-responsive">

            <table class="table table-bordered align-middle">

                <thead>
                    <tr>
                        <th>Evidencia</th>
                        <th>Origen y campo</th>
                        <th>Fuente y fecha</th>
                        <th>Archivo</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse ($fuentes as $f)

                        <tr>

                            <td>

                                <a href="{{ route('evidencias.show', $f['id']) }}"
                                   class="fw-semibold">

                                    #{{ $f['id'] }} —
                                    {{ $f['titulo'] }}

                                </a>

                                <div class="small text-body-secondary">

                                    {{ $f['tipo'] }}

                                </div>

                                <div class="small mt-1">

                                    {{ $f['descripcion'] ?: 'Sin descripción.' }}

                                </div>

                            </td>

                            <td>

                                {{ $f['origen'] }}

                                <div class="small text-body-secondary">

                                    Campo: {{ $f['campo'] }}

                                </div>

                            </td>

                            <td>

                                {{ $f['fuente'] ?: 'Sin especificar' }}

                                <div class="small">

                                    {{ $f['cargo'] ?: '' }}

                                </div>

                                <div class="small">

                                    {{ $f['fecha'] ?? 'Sin fecha' }}

                                </div>

                            </td>

                            <td>

                                @if ($f['archivo_disponible'])

                                    <span class="badge text-bg-success">
                                        Disponible
                                    </span>

                                    <div class="mt-2 no-imprimir">

                                        <a href="{{ route('evidencias.archivo', $f['id']) }}"
                                           class="btn btn-sm btn-outline-success">

                                            Ver archivo

                                        </a>

                                    </div>

                                @else

                                    <span class="badge text-bg-secondary">

                                        Sin archivo disponible

                                    </span>

                                @endif

                            </td>

                        </tr>

                    @empty

                        <tr>

                            <td colspan="4"
                                class="text-center py-4">

                                No existen evidencias vinculadas
                                a las fuentes consultadas.

                            </td>

                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        @if (empty($fuentes))

            <div class="alert alert-warning">

                La evaluación todavía requiere respaldo
                documental de los datos económicos utilizados.

            </div>

        @endif

        <p class="small text-body-secondary">

            La existencia de una evidencia vinculada no
            certifica por sí sola la exactitud del dato.

            Las fuentes deben ser revisadas por el
            responsable del análisis.

        </p>

        <a href="{{ route('evidencias.index') }}"
           class="btn btn-outline-success no-imprimir">

            <i class="fa-solid fa-paperclip me-1"></i>
            Consultar evidencias

        </a>

    </div>

</div>


{{-- RECOMENDACIÓN FINAL --}}

<div class="card border-0 shadow-sm rounded-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            9. Recomendación económica
        </h5>

        @foreach ([
            'Antes de impuestos' =>
                $informe['recomendada_antes'],

            'Después de impuestos' =>
                $informe['recomendada_despues'],

        ] as $titulo => $recomendada)

            <div class="border rounded-3 p-3 mb-3">

                <div class="small text-body-secondary">
                    {{ $titulo }}
                </div>

                @if ($recomendada)

                    <h6 class="fw-bold text-success-emphasis mt-2">
                        {{ $recomendada['nombre'] }}
                    </h6>

                    <div class="row g-3 mt-1">

                        @foreach ([
                            'VPN' => $dinero($recomendada['vpn']),
                            'TIR' => $tasa($recomendada['tir']),
                            'VA neto' => $dinero($recomendada['caue']),
                            'B/C' => $razon($recomendada['bc']),
                        ] as $nombre => $valor)

                            <div class="col-6 col-md-3">

                                <div class="small">{{ $nombre }}</div>

                                <div class="fs-4 fw-bold">
                                    {{ $valor }}
                                </div>

                            </div>

                        @endforeach

                    </div>

                @else

                    <strong>No invertir</strong>

                    <p class="mb-0">

                        Ninguna alternativa presenta un valor
                        anual equivalente neto positivo.

                    </p>

                @endif

            </div>

        @endforeach

        <p>

            La recomendación se fundamenta en el mayor
            valor anual equivalente neto positivo a la TMAR,
            bajo el supuesto de alternativas repetibles
            en condiciones equivalentes.

        </p>

        @if ($informe['provisional'])

            <div class="alert alert-warning mb-0">

                La recomendación es provisional y no debe
                considerarse una decisión definitiva hasta
                verificar los datos contables, las proyecciones,
                los cálculos manuales y las evidencias.

            </div>

        @endif

    </div>

</div>

</article>

@endsection
