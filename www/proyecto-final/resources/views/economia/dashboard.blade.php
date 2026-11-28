@extends('layouts.modulo', ['modulo' => 'economia'])

@section('title', 'Economía - Sistema Integrador')
@section('titulo_modulo', 'Dashboard de Economía')

@section('modulo')

    {{-- INFORMACION GENERAL --}}

    <div class="alert alert-info">
        <i class="fa-solid fa-circle-info me-2"></i>

        Los resultados de este módulo deben utilizar datos
        verificados del módulo de Contabilidad
        (sistema de costos, cuentas del mayor y evidencias),
        como exige la guía del proyecto.
    </div>

    @if ($provisional)

        <div class="alert alert-warning">

            <i class="fa-solid fa-triangle-exclamation me-2"></i>

            La evaluación económica contiene datos provisionales.
            Los resultados deberán verificarse con información real
            antes de presentar una decisión definitiva.

        </div>

    @endif

    {{-- TARJETAS PRINCIPALES --}}

    <div class="row g-3 mb-4">

        {{-- EMPRESA --}}

        <div class="col-md-6 col-xl-3">

            <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">

                <div class="card-body">

                    <div class="text-body-secondary small mb-1">

                        <i class="fa-solid fa-store me-1"></i>
                        Empresa

                    </div>

                    <div class="fw-bold text-truncate">

                        {{ $empresa?->nombre_comercial ?: $empresa?->nombre ?: 'Sin registrar' }}

                    </div>

                    <div class="small text-body-secondary">

                        {{ $periodo ? 'Periodo: '.$periodo->nombre : 'Sin periodo contable' }}

                    </div>

                </div>

            </div>

        </div>

        {{-- ALTERNATIVAS --}}

        <div class="col-md-6 col-xl-3">

            <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">

                <div class="card-body">

                    <div class="text-body-secondary small mb-1">

                        <i class="fa-solid fa-code-compare me-1"></i>
                        Alternativas

                    </div>

                    <div class="valor">

                        {{ $numAlternativas }}

                    </div>

                    <a href="{{ route('economia.alternativas.index') }}"
                       class="small">

                        Ver alternativas

                    </a>

                </div>

            </div>

        </div>

        {{-- TMAR E ISR --}}

        <div class="col-md-6 col-xl-3">

            <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">

                <div class="card-body">

                    <div class="text-body-secondary small mb-1">

                        <i class="fa-solid fa-percent me-1"></i>
                        TMAR

                    </div>

                    @if ($decision)

                        <div class="valor">

                            {{ rtrim(rtrim(number_format($decision->tmar, 4), '0'), '.') }} %

                        </div>

                        <div class="small text-body-secondary">

                            ISR {{ rtrim(rtrim(number_format($decision->tasa_isr, 2), '0'), '.') }} %

                            @if ($decision->provisional)

                                <span class="badge text-bg-warning">

                                    Provisional

                                </span>

                            @endif

                        </div>

                        <a href="{{ route('economia.decision.edit') }}"
                           class="small">

                            Modificar decisión

                        </a>

                    @else

                        <div class="valor text-body-secondary">

                            —

                        </div>

                        <a href="{{ route('economia.decision.edit') }}"
                           class="small">

                            Registrar la decisión

                        </a>

                    @endif

                </div>

            </div>

        </div>

        {{-- ALTERNATIVA RECOMENDADA --}}

        <div class="col-md-6 col-xl-3">

            <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">

                <div class="card-body">

                    <div class="text-body-secondary small mb-2">

                        <i class="fa-solid fa-ranking-star me-1"></i>
                        Alternativa recomendada

                    </div>

                    @if ($recomendada)

                        <div class="fw-bold fs-5 text-success-emphasis mb-2">

                            {{ $recomendada['nombre'] }}

                        </div>

                        <div class="small text-body-secondary">

                            Evaluación antes de impuestos

                        </div>

                        @if ($provisional)

                            <span class="badge text-bg-warning mt-2">

                                Provisional

                            </span>

                        @endif

                        <div class="mt-2">

                            <a href="{{ route('economia.comparacion') }}"
                               class="small">

                                Ver comparación

                            </a>

                        </div>

                    @elseif ($evaluacionRealizada)

                        <div class="fw-bold text-warning-emphasis">

                            No invertir

                        </div>

                        <div class="small text-body-secondary">

                            Ninguna alternativa genera valor anual
                            neto positivo.

                        </div>

                        <a href="{{ route('economia.comparacion') }}"
                           class="small">

                            Consultar evaluación

                        </a>

                    @else

                        <div class="valor text-body-secondary">

                            —

                        </div>

                        <div class="small text-body-secondary">

                            Registra la decisión y las alternativas
                            de inversión.

                        </div>

                    @endif

                </div>

            </div>

        </div>

    </div>

    {{-- RESUMEN DE LA INVERSION RECOMENDADA --}}

    @if ($recomendada)

        <div class="card border-0 shadow-sm rounded-4 mb-4">

            <div class="card-body p-4">

                <div class="d-flex justify-content-between
                            align-items-center flex-wrap gap-2 mb-3">

                    <h5 class="fw-bold mb-0">

                        <i class="fa-solid fa-trophy me-2"></i>
                        Resumen de la inversión recomendada

                    </h5>

                    @if ($provisional)

                        <span class="badge text-bg-warning">

                            Datos provisionales

                        </span>

                    @endif

                </div>

                <h6 class="text-success-emphasis fw-bold mb-3">

                    {{ $recomendada['nombre'] }}

                </h6>

                <div class="row g-3">

                    {{-- INVERSION --}}

                    <div class="col-md-6 col-xl-3">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Inversión inicial

                            </div>

                            <div class="fs-3 fw-bold">

                                ${{ number_format($recomendada['inversion'], 2) }}

                            </div>

                        </div>

                    </div>

                    {{-- VIDA UTIL --}}

                    <div class="col-md-6 col-xl-3">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Vida útil

                            </div>

                            <div class="fs-3 fw-bold">

                                {{ $recomendada['vida_util'] }} años

                            </div>

                        </div>

                    </div>

                    {{-- VPN --}}

                    <div class="col-md-6 col-xl-3">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Valor presente neto (VPN)

                            </div>

                            <div class="fs-3 fw-bold text-success-emphasis">

                                ${{ number_format($recomendada['vpn'], 2) }}

                            </div>

                        </div>

                    </div>

                    {{-- TIR --}}

                    <div class="col-md-6 col-xl-3">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Tasa interna de rendimiento

                            </div>

                            <div class="fs-3 fw-bold text-success-emphasis">

                                {{ $recomendada['tir'] !== null
                                    ? number_format($recomendada['tir'] * 100, 2).' %'
                                    : 'N/D' }}

                            </div>

                        </div>

                    </div>

                    {{-- VALOR ANUAL NETO --}}

                    <div class="col-md-6 col-xl-3">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Valor anual neto

                            </div>

                            <div class="fs-3 fw-bold text-success-emphasis">

                                ${{ number_format($recomendada['caue'], 2) }}

                            </div>

                        </div>

                    </div>

                    {{-- BENEFICIO COSTO --}}

                    <div class="col-md-6 col-xl-3">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Relación beneficio/costo

                            </div>

                            <div class="fs-3 fw-bold text-success-emphasis">

                                {{ $recomendada['bc'] !== null
                                    ? number_format($recomendada['bc'], 3)
                                    : 'N/D' }}

                            </div>

                        </div>

                    </div>

                    {{-- ORIGEN DE LOS COSTOS --}}

                    <div class="col-md-6 col-xl-6">

                        <div class="border rounded-3 p-3 h-100">

                            <div class="small text-body-secondary">

                                Origen del costo de operación

                            </div>

                            <div class="fs-5 fw-bold">

                                {{ $recomendada['origen_costo'] }}

                            </div>

                            <div class="small text-body-secondary mt-2">

                                Criterio: mayor valor anual equivalente
                                neto positivo a la TMAR.

                            </div>

                        </div>

                    </div>

                </div>

                <div class="d-flex flex-wrap gap-2 mt-4">

                    <a href="{{ route('economia.comparacion') }}"
                       class="btn btn-success">

                        <i class="fa-solid fa-chart-column me-1"></i>
                        Ver evaluación completa

                    </a>

                    <a href="{{ route('economia.alternativas.show', $recomendada['id']) }}"
                       class="btn btn-outline-secondary">

                        <i class="fa-solid fa-paperclip me-1"></i>
                        Consultar alternativa y evidencias

                    </a>

                </div>

            </div>

        </div>

    @endif

    {{-- CLASIFICACION DE ALTERNATIVAS --}}

    @if ($evaluacionRealizada)

        <div class="card border-0 shadow-sm rounded-4 mb-4">

            <div class="card-body p-4">

                <h5 class="fw-bold mb-3">

                    <i class="fa-solid fa-chart-column me-2"></i>
                    Clasificación económica de alternativas

                </h5>

                <p class="small text-body-secondary">

                    Resultados antes de impuestos, ordenados
                    por valor anual equivalente neto.

                </p>

                <div class="table-responsive">

                    <table class="table table-hover align-middle mb-0">

                        <thead>

                            <tr>

                                <th>Posición</th>
                                <th>Alternativa</th>
                                <th class="text-end">VPN</th>
                                <th class="text-end">TIR</th>
                                <th class="text-end">VA neto</th>
                                <th>Evaluación</th>

                            </tr>

                        </thead>

                        <tbody>

                            @foreach ($resultadoComparacion['ranking'] as $indice => $a)

                                <tr>

                                    <td>

                                        {{ $indice + 1 }}

                                    </td>

                                    <td>

                                        <a href="{{ route('economia.alternativas.show', $a['id']) }}"
                                           class="fw-semibold">

                                            {{ $a['nombre'] }}

                                        </a>

                                        @if ($a['provisional'])

                                            <span class="badge text-bg-warning">

                                                Provisional

                                            </span>

                                        @endif

                                    </td>

                                    <td class="text-end font-monospace">

                                        {{ number_format($a['vpn'], 2) }}

                                    </td>

                                    <td class="text-end font-monospace text-nowrap">

                                        {{ $a['tir'] !== null
                                            ? number_format($a['tir'] * 100, 2).' %'
                                            : 'N/D' }}

                                    </td>

                                    <td class="text-end font-monospace fw-bold
                                        {{ $a['caue'] >= 0
                                            ? 'text-success-emphasis'
                                            : 'text-danger-emphasis' }}">

                                        {{ number_format($a['caue'], 2) }}

                                    </td>

                                    <td>

                                        @if (($recomendada['id'] ?? null) === $a['id'])

                                            <span class="badge text-bg-success">

                                                Recomendada

                                            </span>

                                        @elseif ($a['aceptable'])

                                            <span class="badge text-bg-secondary">

                                                Aceptable

                                            </span>

                                        @else

                                            <span class="badge text-bg-danger">

                                                No aceptable

                                            </span>

                                        @endif

                                    </td>

                                </tr>

                            @endforeach

                        </tbody>

                    </table>

                </div>

                <div class="mt-3 small text-body-secondary">

                    {{ $resultadoComparacion['supuesto'] }}

                </div>

            </div>

        </div>

    @endif

    {{-- ACCESOS RAPIDOS --}}

    <div class="card border-0 shadow-sm rounded-4 mb-4">

        <div class="card-body p-4">

            <h5 class="fw-bold mb-3">

                <i class="fa-solid fa-calculator me-2"></i>
                Herramientas de evaluación económica

            </h5>

            <div class="row g-3">

                @foreach ([
                    [
                        'texto' => 'Indicadores económicos',
                        'descripcion' => 'VPN, TIR, CAUE y B/C',
                        'icono' => 'fa-solid fa-calculator',
                        'ruta' => 'economia.indicadores',
                    ],
                    [
                        'texto' => 'Después de impuestos',
                        'descripcion' => 'ISR, depreciación y FEDI',
                        'icono' => 'fa-solid fa-receipt',
                        'ruta' => 'economia.impuestos',
                    ],
                    [
                        'texto' => 'Vida económica',
                        'descripcion' => 'Determinación del año óptimo',
                        'icono' => 'fa-solid fa-clock',
                        'ruta' => 'economia.vida-economica',
                    ],
                    [
                        'texto' => 'Retiro y reemplazo',
                        'descripcion' => 'Evaluación del defensor y retador',
                        'icono' => 'fa-solid fa-rotate',
                        'ruta' => 'economia.reemplazo',
                    ],
                    [
                        'texto' => 'Comparación de alternativas',
                        'descripcion' => 'Análisis incremental y recomendación',
                        'icono' => 'fa-solid fa-chart-column',
                        'ruta' => 'economia.comparacion',
                    ],
                ] as $herramienta)

                    <div class="col-md-6 col-xl-4">

                        <a href="{{ route($herramienta['ruta']) }}"
                           class="text-decoration-none text-body">

                            <div class="border rounded-3 p-3 h-100">

                                <div class="fw-bold mb-2">

                                    <i class="{{ $herramienta['icono'] }} me-2 text-success-emphasis"></i>

                                    {{ $herramienta['texto'] }}

                                </div>

                                <div class="small text-body-secondary">

                                    {{ $herramienta['descripcion'] }}

                                </div>

                            </div>

                        </a>

                    </div>

                @endforeach

            </div>

        </div>

    </div>

    {{-- AVANCE DEL COMPONENTE ECONOMICO --}}

    <div class="card border-0 shadow-sm rounded-4">

        <div class="card-body p-4">

            <h5 class="fw-bold mb-3">

                Avance del componente económico

            </h5>

            <ul class="list-group list-group-flush">

                @foreach ($avance as $paso)

                    <li class="list-group-item d-flex align-items-center
                               bg-transparent px-0 gap-2">

                        @if ($paso['hecho'])

                            <i class="fa-solid fa-circle-check
                                      text-success fa-fw"></i>

                        @else

                            <i class="fa-regular fa-circle
                                      text-body-tertiary fa-fw"></i>

                        @endif

                        <span class="{{ $paso['hecho']
                            ? ''
                            : 'text-body-secondary' }}">

                            {{ $paso['texto'] }}

                        </span>

                        <span class="badge rounded-pill text-bg-light
                                     ms-auto text-nowrap">

                            Fase {{ $paso['fase'] }}

                        </span>

                    </li>

                @endforeach

            </ul>

            <div class="small text-body-secondary mt-3">

                Los indicadores de avance representan la disponibilidad
                de datos y evaluaciones en el sistema. No sustituyen
                la verificación manual ni la revisión de evidencias.

            </div>

        </div>

    </div>

@endsection
