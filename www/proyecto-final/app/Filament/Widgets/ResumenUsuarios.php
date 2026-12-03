<?php

namespace App\Filament\Widgets;

use App\Models\Alternativa;
use App\Models\Cuenta;
use App\Models\Evidencia;
use App\Models\Partida;
use App\Models\User;
use Filament\Widgets\StatsOverviewWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;

/**
 * Tarjetas del escritorio de /admin: usuarios y totales de contabilidad y economía.
 */
class ResumenUsuarios extends StatsOverviewWidget
{
    protected static ?int $sort = 2;

    protected function getStats(): array
    {
        return [
            Stat::make('Usuarios registrados', User::count()),
            Stat::make('Administradores', User::where('is_admin', true)->count()),
            Stat::make('Cuentas del catálogo', Cuenta::count()),
            Stat::make('Partidas registradas', Partida::count()),
            Stat::make('Evidencias', Evidencia::count()),
            Stat::make('Alternativas de inversión', Alternativa::count()),
        ];
    }
}
