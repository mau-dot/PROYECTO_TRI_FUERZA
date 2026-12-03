<?php

namespace App\Filament\Resources\Cuentas;

use App\Enums\TipoCuenta;
use App\Filament\Resources\Cuentas\Pages\ManageCuentas;
use App\Models\Cuenta;
use BackedEnum;
use Filament\Actions\ViewAction;
use Filament\Infolists\Components\IconEntry;
use Filament\Infolists\Components\TextEntry;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\IconColumn;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Filters\TernaryFilter;
use Filament\Tables\Table;
use UnitEnum;

/**
 * Catálogo de cuentas en el panel. Solo consulta: las cuentas se crean y
 * editan en Contabilidad > Catálogo, donde están las validaciones.
 */
class CuentaResource extends Resource
{
    protected static ?string $model = Cuenta::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedListBullet;

    protected static string|UnitEnum|null $navigationGroup = 'Contabilidad';

    protected static ?string $modelLabel = 'cuenta';

    protected static ?string $pluralModelLabel = 'cuentas';

    protected static ?string $navigationLabel = 'Catálogo de cuentas';

    protected static ?int $navigationSort = 1;

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('codigo')->label('Código')->searchable()->sortable(),
                TextColumn::make('nombre')->label('Nombre')->searchable(),
                TextColumn::make('tipo')->label('Tipo')
                    ->formatStateUsing(fn ($state) => $state->label()),
                TextColumn::make('naturaleza')->label('Naturaleza')
                    ->formatStateUsing(fn ($state) => $state->label()),
                TextColumn::make('nivel')->label('Nivel')->sortable(),
                IconColumn::make('activa')->label('Activa')->boolean(),
            ])
            ->defaultSort('codigo')
            ->filters([
                SelectFilter::make('tipo')->label('Tipo')
                    ->options(collect(TipoCuenta::cases())->mapWithKeys(fn ($t) => [$t->value => $t->label()])),
                SelectFilter::make('nivel')->label('Nivel')
                    ->options([1 => '1', 2 => '2', 3 => '3', 4 => '4']),
                TernaryFilter::make('activa')->label('Activa'),
            ])
            ->recordActions([
                ViewAction::make(),
            ]);
    }

    public static function infolist(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('codigo')->label('Código'),
                TextEntry::make('nombre')->label('Nombre'),
                TextEntry::make('padre.nombre')->label('Cuenta padre')->placeholder('—'),
                TextEntry::make('nivel')->label('Nivel'),
                TextEntry::make('tipo')->label('Tipo')->formatStateUsing(fn ($state) => $state->label()),
                TextEntry::make('naturaleza')->label('Naturaleza')->formatStateUsing(fn ($state) => $state->label()),
                TextEntry::make('rubro')->label('Rubro')->formatStateUsing(fn ($state) => $state->label())->placeholder('—'),
                IconEntry::make('activa')->label('Activa')->boolean(),
            ])
            ->columns(2);
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageCuentas::route('/'),
        ];
    }
}
