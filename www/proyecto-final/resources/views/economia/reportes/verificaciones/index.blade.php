@extends('layouts.modulo', ['modulo' => 'economia'])

@section('title', 'Historial de verificaciones')
@section('titulo_modulo', 'Historial de verificaciones económicas')

@section('modulo')

<div class="alert alert-info">
    <i class="fa-solid fa-circle-info me-2"></i>

    Consulte las verificaciones económicas almacenadas.
    Cada registro conserva los datos, parámetros y resultados
    originales de la evaluación.
</div>

{{-- BOTÓN PARA REGRESAR --}}

<div class="mb-4">

    <a href="{{ route('economia.verificacion') }}"
       class="btn btn-success">

        <i class="fa-solid fa-plus me-1"></i>
        Nueva verificación

    </a>

</div>

{{-- TARJETAS DE RESUMEN --}}

<div class="row g-3 mb-4">

    @foreach ([
        [
            'nombre' => 'Total de verificaciones',
            'valor' => $resumen['total'],
            'icono' => 'fa-solid fa-folder-open',
            'color' => 'text-body',
        ],
        [
            'nombre' => 'Coincidencias completas',
            'valor' => $resumen['correctas'],
            'icono' => 'fa-solid fa-circle-check',
            'color' => 'text-success-emphasis',
        ],
        [
            'nombre' => 'Con diferencias',
            'valor' => $resumen['diferentes'],
            'icono' => 'fa-solid fa-circle-exclamation',
            'color' => 'text-danger-emphasis',
        ],
        [
            'nombre' => 'Provisionales',
            'valor' => $resumen['provisionales'],
            'icono' => 'fa-solid fa-triangle-exclamation',
            'color' => 'text-warning-emphasis',
        ],
    ] as $tarjeta)

        <div class="col-6 col-xl-3">

            <div class="card border-0 shadow-sm rounded-4 h-100">

                <div class="card-body p-4">

                    <div class="small text-body-secondary mb-2">

                        <i class="{{ $tarjeta['icono'] }} me-1"></i>

                        {{ $tarjeta['nombre'] }}

                    </div>

                    <div class="fs-2 fw-bold {{ $tarjeta['color'] }}">

                        {{ $tarjeta['valor'] }}

                    </div>

                </div>

            </div>

        </div>

    @endforeach

</div>

{{-- TABLA DE VERIFICACIONES --}}

<div class="card border-0 shadow-sm rounded-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-4">

            <i class="fa-solid fa-clock-rotate-left me-2"></i>
            Verificaciones registradas

        </h5>

        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Alternativa</th>
                        <th>Evaluación</th>
                        <th>Fecha</th>
                        <th>Responsable</th>
                        <th>Coincidencia</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse ($verificaciones as $v)

                        <tr>

                            <td class="fw-bold">
                                #{{ $v->id }}
                            </td>

                            <td>

                                <div class="fw-semibold">

                                    {{ $v->calculo['alternativa'] ?? 'Sin nombre' }}

                                </div>

                                <div class="small text-body-secondary">

                                    {{ $v->calculo['decision'] ?? 'Sin decisión' }}

                                </div>

                            </td>

                            <td>

                                {{ ($v->calculo['despues_impuestos'] ?? false)
                                    ? 'Después de impuestos'
                                    : 'Antes de impuestos' }}

                                <div class="small text-body-secondary">

                                    {{ $v->calculo['nombre_metodo'] ?? '—' }}

                                </div>

                            </td>

                            <td class="text-nowrap">

                                {{ $v->created_at?->format('d/m/Y') }}

                                <div class="small text-body-secondary">

                                    {{ $v->created_at?->format('H:i:s') }}

                                </div>

                            </td>

                            <td>

                                {{ $v->contexto['usuario']
                                    ?? ($v->user_id
                                        ? 'Usuario #'.$v->user_id
                                        : 'Sin identificar') }}

                            </td>

                            <td>

                                <strong class="{{ $v->coinciden_todos
                                    ? 'text-success-emphasis'
                                    : 'text-danger-emphasis' }}">

                                    {{ number_format((float) $v->porcentaje, 2) }} %

                                </strong>

                            </td>

                            <td>

                                @if ($v->coinciden_todos)

                                    <span class="badge text-bg-success">
                                        Coincidente
                                    </span>

                                @elseif ($v->completa)

                                    <span class="badge text-bg-danger">
                                        Con diferencias
                                    </span>

                                @else

                                    <span class="badge text-bg-secondary">
                                        Incompleta
                                    </span>

                                @endif

                                @if ($v->provisional)

                                    <div class="mt-1">

                                        <span class="badge text-bg-warning">
                                            Provisional
                                        </span>

                                    </div>

                                @endif

                            </td>

                            <td>

                                <a href="{{ route('economia.verificacion.detalle', $v) }}"
                                   class="btn btn-sm btn-outline-success text-nowrap">

                                    <i class="fa-solid fa-eye me-1"></i>
                                    Ver detalle

                                </a>

                            </td>

                        </tr>

                    @empty

                        <tr>

                            <td colspan="8"
                                class="text-center text-body-secondary py-5">

                                <i class="fa-solid fa-folder-open fs-2 d-block mb-3"></i>

                                Todavía no existen verificaciones guardadas.

                            </td>

                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <div class="mt-3">

            {{ $verificaciones->links('pagination::bootstrap-5') }}

        </div>

    </div>

</div>

@endsection
