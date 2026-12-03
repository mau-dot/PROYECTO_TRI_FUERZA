@extends('layouts.modulo', ['modulo' => 'contabilidad'])

@section('title', 'Contabilidad - Sistema Integrador')
@section('titulo_modulo', 'Dashboard de Contabilidad')

@section('modulo')

@unless ($empresa)
    <div class="alert alert-warning d-flex align-items-center justify-content-between flex-wrap gap-2">
        <span><i class="fa-solid fa-triangle-exclamation me-2"></i>Todavía no está registrada la empresa del caso. Es el primer paso.</span>
        <a href="{{ route('contabilidad.empresa.edit') }}" class="btn btn-warning btn-sm">Registrar empresa</a>
    </div>
@endunless

<div class="row g-3 mb-4">
    <div class="col-md-6 col-xl-3">
        <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">
            <div class="card-body">
                <div class="text-body-secondary small mb-1"><i class="fa-solid fa-store me-1"></i>Empresa</div>
                <div class="fw-bold text-truncate">{{ $empresa?->nombre_comercial ?: $empresa?->nombre ?: '—' }}</div>
                <div class="small text-body-secondary">{{ $empresa?->clasificacion->label() ?? 'Sin clasificar' }}</div>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">
            <div class="card-body">
                <div class="text-body-secondary small mb-1"><i class="fa-regular fa-calendar me-1"></i>Periodo activo</div>
                @if ($periodo)
                    <div class="fw-bold">{{ $periodo->nombre }}
                        <span class="badge text-bg-{{ $periodo->estado->color() }} ms-1">{{ $periodo->estado->label() }}</span>
                    </div>
                    <div class="small text-body-secondary">{{ $periodo->rango() }}</div>
                @else
                    <div class="fw-bold">—</div>
                    <a href="{{ route('contabilidad.periodos.create') }}" class="small">Crear periodo</a>
                @endif
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">
            <div class="card-body">
                <div class="text-body-secondary small mb-1"><i class="fa-solid fa-book-open me-1"></i>Partidas del periodo</div>
                <div class="valor">{{ $numPartidas }}</div>
                <a href="{{ route('contabilidad.partidas.index') }}" class="small">Ver libro diario</a>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card h-100 border-0 shadow-sm rounded-4 tarjeta-dato">
            <div class="card-body">
                <div class="text-body-secondary small mb-1"><i class="fa-solid fa-scale-balanced me-1"></i>Balanza de comprobación</div>
                                @if ($balanza)
                    <div class="valor">$ {{ \App\Support\Dinero::formato($balanza['totales']['deudor']) }}</div>
                    <span class="badge text-bg-{{ $balanza['cuadra'] ? 'success' : 'danger' }}">{{ $balanza['cuadra'] ? 'Cuadra' : 'No cuadra' }}</span>
                    <a href="{{ route('contabilidad.balanza', ['ajustada' => 1]) }}" class="small ms-1">Ver balanza</a>
                @else
                    <div class="valor text-body-secondary">—</div>
                    <div class="small text-body-secondary">Sin partidas en el periodo</div>
                @endif
            </div>
        </div>
    </div>
</div>



@endsection