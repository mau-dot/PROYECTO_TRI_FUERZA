@extends('layouts.modulo', ['modulo' => 'economia'])

@section('title', 'Detalle de verificación')
@section('titulo_modulo', 'Detalle de verificación económica')

@section('modulo')

{{-- ENCABEZADO --}}

<div class="d-flex justify-content-between
            align-items-center flex-wrap gap-2 mb-4">

    <div>

        <h4 class="fw-bold mb-1">

            Verificación #{{ $verificacion->id }}

        </h4>

        <div class="text-body-secondary small">

            Registrada el
            {{ $verificacion->created_at?->format('d/m/Y H:i:s') }}

        </div>

    </div>

    <a href="{{ route('economia.verificacion.historial') }}"
       class="btn btn-outline-secondary">

        <i class="fa-solid fa-arrow-left me-1"></i>
        Volver al historial

    </a>

</div>

<div class="alert alert-info">

    <i class="fa-solid fa-clock-rotate-left me-2"></i>

    Este reporte contiene los datos históricos almacenados.
    Los valores no se recalculan con la información actual.

</div>

@if ($verificacion->provisional)

    <div class="alert alert-warning">

        <i class="fa-solid fa-triangle-exclamation me-2"></i>

        Esta verificación fue realizada con datos provisionales.
        No constituye una validación definitiva de la empresa.

    </div>

@endif

{{-- INFORMACIÓN GENERAL --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-4">

            <i class="fa-solid fa-file-lines me-2"></i>
            Información de la verificación

        </h5>

        <div class="row g-3">

            @foreach ([
                'Empresa' =>
                    $contexto['empresa'] ?? 'Sin registrar',

                'Período contable' =>
                    $contexto['periodo'] ?? 'Sin período',

                'Decisión' =>
                    $calculo['decision'] ?? '—',

                'Alternativa' =>
                    $calculo['alternativa'] ?? '—',

                'Usuario responsable' =>
                    $contexto['usuario']
                    ?? ($verificacion->user_id
                        ? 'Usuario #'.$verificacion->user_id
                        : 'Sin identificar'),

                'Tipo de evaluación' =>
                    ($calculo['despues_impuestos'] ?? false)
                        ? 'Después de impuestos'
                        : 'Antes de impuestos',

                'TMAR' =>
                    number_format($calculo['tmar'] * 100, 4).' %',

                'ISR' =>
                    number_format($calculo['tasa_isr'] * 100, 2).' %',

                'Método de depreciación' =>
                    $calculo['nombre_metodo'],

                'Año evaluado' =>
                    $calculo['anio'],

                'Escudo fiscal' =>
                    $calculo['escudo_fiscal'] ? 'Sí' : 'No',

                'Pérdida anual de valor' =>
                    number_format($calculo['perdida_valor'] * 100, 2).' %',

                'Crecimiento anual del costo' =>
                    number_format($calculo['crecimiento_costo'] * 100, 2).' %',

                'Origen del costo' =>
                    $calculo['origen_costo'],

            ] as $nombre => $valor)

                <div class="col-md-6 col-xl-4">

                    <div class="border rounded-3 p-3 h-100">

                        <div class="small text-body-secondary mb-1">

                            {{ $nombre }}

                        </div>

                        <div class="fw-bold">

                            {{ $valor }}

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

    </div>

</div>

{{-- DATOS ECONÓMICOS ORIGINALES --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-4">

            <i class="fa-solid fa-database me-2"></i>
            Datos económicos utilizados

        </h5>

        <div class="row g-3">

            @foreach ([
                'Inversión inicial' =>
                    '$'.number_format($calculo['datos']['inversion'], 2),

                'Vida útil' =>
                    $calculo['datos']['vida_util'].' años',

                'Valor de salvamento' =>
                    '$'.number_format($calculo['datos']['valor_salvamento'], 2),

                'Beneficio anual' =>
                    '$'.number_format($calculo['datos']['beneficio_anual'], 2),

                'Costo de operación' =>
                    '$'.number_format($calculo['datos']['costo_operacion'], 2),

                'Flujo anual' =>
                    '$'.number_format($calculo['datos']['flujo_anual'], 2),

            ] as $nombre => $valor)

                <div class="col-md-6 col-xl-4">

                    <div class="border rounded-3 p-3 h-100">

                        <div class="small text-body-secondary mb-1">

                            {{ $nombre }}

                        </div>

                        <div class="fs-5 fw-bold">

                            {{ $valor }}

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

    </div>

</div>

{{-- RESULTADOS HISTÓRICOS --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-4">

            <i class="fa-solid fa-list-check me-2"></i>
            Resultados de la verificación cruzada

        </h5>

        <p class="small text-body-secondary">

            El FEDI corresponde a la evaluación fiscal
            y la vida económica a una proyección
            antes de impuestos.

        </p>

        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>Indicador</th>
                        <th class="text-end">Sistema</th>
                        <th class="text-end">Manual</th>
                        <th class="text-end">Diferencia</th>
                        <th class="text-end">Error relativo</th>
                        <th class="text-end">Tolerancia</th>
                        <th>Estado</th>
                    </tr>
                </thead>

                <tbody>

                    @foreach ($resultado['filas'] as $fila)

                        <tr>

                            <td class="fw-semibold">

                                {{ $fila['nombre'] }}

                                <div class="small text-body-secondary">

                                    {{ $fila['unidad'] }}

                                </div>

                            </td>

                            <td class="text-end font-monospace">

                                {{ $fila['sistema'] !== null
                                    ? number_format(
                                        $fila['sistema'],
                                        $fila['decimales']
                                    )
                                    : 'N/D' }}

                            </td>

                            <td class="text-end font-monospace">

                                {{ $fila['manual'] !== null
                                    ? number_format(
                                        $fila['manual'],
                                        $fila['decimales']
                                    )
                                    : '—' }}

                            </td>

                            <td class="text-end font-monospace">

                                {{ $fila['diferencia'] !== null
                                    ? number_format($fila['diferencia'], 6)
                                    : '—' }}

                            </td>

                            <td class="text-end font-monospace text-nowrap">

                                {{ $fila['error_relativo'] !== null
                                    ? number_format($fila['error_relativo'], 4).' %'
                                    : '—' }}

                            </td>

                            <td class="text-end font-monospace">

                                {{ number_format(
                                    $fila['tolerancia'],
                                    $fila['decimales']
                                ) }}

                            </td>

                            <td>

                                @if ($fila['estado'] === 'coincide')

                                    <span class="badge text-bg-success">
                                        Coincide
                                    </span>

                                @elseif ($fila['estado'] === 'difiere')

                                    <span class="badge text-bg-danger">
                                        Difiere
                                    </span>

                                @else

                                    <span class="badge text-bg-secondary">

                                        {{ ucfirst(str_replace('_', ' ', $fila['estado'])) }}

                                    </span>

                                @endif

                            </td>

                        </tr>

                    @endforeach

                </tbody>

            </table>

        </div>

    </div>

</div>

{{-- RESUMEN --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-4">

            <i class="fa-solid fa-chart-pie me-2"></i>
            Resumen histórico

        </h5>

        <div class="row g-3 mb-4">

            @foreach ([
                'Coincidentes' => $resultado['coincidentes'],
                'Diferentes' => $resultado['diferentes'],
                'Pendientes' => $resultado['pendientes'],
                'No disponibles' => $resultado['no_disponibles'],
                'Evaluados' => $resultado['evaluados'],
            ] as $nombre => $valor)

                <div class="col-6 col-md">

                    <div class="border rounded-3 p-3 h-100">

                        <div class="small text-body-secondary">

                            {{ $nombre }}

                        </div>

                        <div class="fs-2 fw-bold">

                            {{ $valor }}

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

        <div class="d-flex justify-content-between mb-2">

            <strong>Porcentaje de coincidencia</strong>

            <strong>

                {{ number_format((float) $verificacion->porcentaje, 2) }} %

            </strong>

        </div>

        <div class="progress mb-3"
             style="height: 18px;">

            <div class="progress-bar bg-success"
                 role="progressbar"
                 style="width: {{ $verificacion->porcentaje }}%;"
                 aria-valuenow="{{ $verificacion->porcentaje }}"
                 aria-valuemin="0"
                 aria-valuemax="100">

            </div>

        </div>

        @if ($verificacion->coinciden_todos)

            <div class="alert alert-success mb-0">

                <i class="fa-solid fa-circle-check me-2"></i>

                Todos los indicadores aplicables coinciden
                dentro de las tolerancias registradas.

            </div>

        @else

            <div class="alert alert-warning mb-0">

                La verificación contiene diferencias
                o indicadores pendientes de revisión.

            </div>

        @endif

    </div>

</div>

{{-- EVIDENCIAS HISTÓRICAS --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">

            <i class="fa-solid fa-paperclip me-2"></i>
            Referencias documentales históricas

        </h5>

        @if (! array_key_exists('evidencias', $contexto))

            <div class="alert alert-secondary mb-0">

                Este registro fue creado antes de
                implementar el almacenamiento de
                referencias documentales.

            </div>

        @else

            <div class="table-responsive">

                <table class="table table-bordered align-middle">

                    <thead>
                        <tr>
                            <th>Evidencia</th>
                            <th>Origen</th>
                            <th>Campo respaldado</th>
                            <th>Fuente</th>
                            <th>Fecha</th>
                        </tr>
                    </thead>

                    <tbody>

                        @forelse ($contexto['evidencias'] as $e)

                            <tr>

                                <td>
                                    #{{ $e['id'] }} —
                                    {{ $e['titulo'] }}
                                </td>

                                <td>{{ $e['origen'] }}</td>

                                <td>{{ $e['campo'] }}</td>

                                <td>
                                    {{ $e['fuente'] ?: 'Sin especificar' }}
                                </td>

                                <td>
                                    {{ $e['fecha'] ?? 'Sin fecha' }}
                                </td>

                            </tr>

                        @empty

                            <tr>

                                <td colspan="5" class="text-center">

                                    No existían referencias documentales
                                    vinculadas al guardar esta verificación.

                                </td>

                            </tr>

                        @endforelse

                    </tbody>

                </table>

            </div>

        @endif

        <p class="small text-body-secondary mt-3 mb-0">

            Esta sección conserva las referencias
            registradas durante la verificación.

            No constituye una copia de los archivos
            originales.

        </p>

    </div>

</div>


{{-- OBSERVACIONES --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">

            <i class="fa-solid fa-pen-to-square me-2"></i>
            Observaciones del responsable

        </h5>

        <div style="white-space: pre-wrap;">{{ $verificacion->observaciones ?: 'No se registraron observaciones.' }}</div>

    </div>

</div>

<div class="d-flex flex-wrap gap-2">

    <a href="{{ route('economia.verificacion.historial') }}"
       class="btn btn-outline-secondary">

        <i class="fa-solid fa-arrow-left me-1"></i>
        Volver al historial

    </a>

    <a href="{{ route('economia.verificacion') }}"
       class="btn btn-success">

        <i class="fa-solid fa-plus me-1"></i>
        Nueva verificación

    </a>

</div>

@endsection
