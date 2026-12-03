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

@if ($resultados)
@php
    $d = fn (int $c) => \App\Support\Dinero::formato($c);
    $g = $balance['grupos'];
@endphp

<div class="row g-3 mb-4">
    <div class="col-lg-6">
        <div class="card h-100 border-0 shadow-sm rounded-4">
            <div class="card-body">
                <h6 class="fw-bold">Estado de resultados</h6>
                <table class="table table-sm mb-2">
                    <tr><td>Ventas</td><td class="text-end">{{ $d($resultados['secciones']['ventas']['total']) }}</td></tr>
                    <tr><td>Costo de venta</td><td class="text-end">{{ $d($resultados['secciones']['costo']['total']) }}</td></tr>
                    <tr><td>Utilidad bruta</td><td class="text-end">{{ $d($resultados['utilidad_bruta']) }}</td></tr>
                    <tr><td>Utilidad de operación</td><td class="text-end">{{ $d($resultados['utilidad_operacion']) }}</td></tr>
                    <tr class="fw-bold"><td>Utilidad neta</td><td class="text-end">{{ $d($resultados['utilidad_neta']) }}</td></tr>
                </table>
                <a href="{{ route('contabilidad.estados') }}" class="small">Ver estado de resultados</a>
            </div>
        </div>
    </div>
    <div class="col-lg-6">
        <div class="card h-100 border-0 shadow-sm rounded-4">
            <div class="card-body">
                <h6 class="fw-bold">Balance general</h6>
                <table class="table table-sm mb-2">
                    <tr><td>Activo</td><td class="text-end">{{ $d($g['activo']['total']) }}</td></tr>
                    <tr><td>Pasivo</td><td class="text-end">{{ $d($g['pasivo']['total']) }}</td></tr>
                    <tr><td>Patrimonio</td><td class="text-end">{{ $d($g['patrimonio']['total']) }}</td></tr>
                    <tr class="fw-bold"><td>Pasivo + patrimonio</td><td class="text-end">{{ $d($balance['pasivo_mas_patrimonio']) }}</td></tr>
                </table>
                <a href="{{ route('contabilidad.estados', ['estado' => 'balance']) }}" class="small">Ver balance general</a>
            </div>
        </div>
    </div>
</div>
@endif

@endsection
