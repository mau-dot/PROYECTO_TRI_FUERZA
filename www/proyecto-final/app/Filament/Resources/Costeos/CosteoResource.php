<?php

namespace App\Filament\Resources\Costeos;

use App\Filament\Resources\Costeos\Pages\ManageCosteos;
use App\Models\Costeo;
use App\Support\Dinero;
use BackedEnum;
use Filament\Actions\ViewAction;
use Filament\Infolists\Components\RepeatableEntry;
use Filament\Infolists\Components\RepeatableEntry\TableColumn;
use Filament\Infolists\Components\TextEntry;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;
use UnitEnum;

/**
 * Sistema de costos en el panel. Solo consulta: se edita en Contabilidad > Costos.
 */
class CosteoResource extends Resource
{
    protected static ?string $model = Costeo::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedCalculator;

    protected static string|UnitEnum|null $navigationGroup = 'Contabilidad';

    protected static ?string $modelLabel = 'costeo';

    protected static ?string $pluralModelLabel = 'costeos';

    protected static ?int $navigationSort = 3;

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('nombre')->label('Nombre')->searchable(),
                TextColumn::make('sistema')->label('Sistema')
                    ->formatStateUsing(fn ($state) => $state->label()),
                TextColumn::make('unidad')->label('Unidad de costeo'),
                TextColumn::make('elementos_count')->label('Elementos')->counts('elementos'),
                TextColumn::make('costo_total')->label('Costo anual')
                    ->state(fn (Costeo $record) => Dinero::formato($record->resumen()['total']))
                    ->alignEnd(),
            ])
            ->recordActions([
                ViewAction::make()->modalWidth('5xl'),
            ]);
    }

    public static function infolist(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('nombre')->label('Nombre'),
                TextEntry::make('sistema')->label('Sistema')->formatStateUsing(fn ($state) => $state->label()),
                TextEntry::make('unidad')->label('Unidad de costeo'),
                TextEntry::make('volumen_anual')->label('Volumen anual'),
                TextEntry::make('descripcion')->label('Descripción')->placeholder('—')->columnSpanFull(),
                RepeatableEntry::make('elementos')->label('Elementos del costo')
                    ->table([
                        TableColumn::make('Elemento'),
                        TableColumn::make('Concepto'),
                        TableColumn::make('Comportamiento'),
                        TableColumn::make('Cantidad'),
                        TableColumn::make('Costo unitario'),
                        TableColumn::make('Estimado'),
                    ])
                    ->schema([
                        TextEntry::make('elemento')->formatStateUsing(fn ($state) => $state->label()),
                        TextEntry::make('concepto'),
                        TextEntry::make('comportamiento')->formatStateUsing(fn ($state) => $state->label()),
                        TextEntry::make('cantidad')
                            ->formatStateUsing(fn ($state, $record) => trim($state.' '.$record->unidad_medida)),
                        TextEntry::make('costo_unitario')
                            ->formatStateUsing(fn ($state) => Dinero::formato(Dinero::centavos($state))),
                        TextEntry::make('estimado')->formatStateUsing(fn ($state) => $state ? 'Sí' : 'No'),
                    ])
                    ->columnSpanFull(),
                TextEntry::make('costo_total')->label('Costo anual')
                    ->state(fn (Costeo $record) => Dinero::formato($record->resumen()['total'])),
                TextEntry::make('costo_unitario')->label('Costo por unidad')
                    ->state(fn (Costeo $record) => Dinero::formato($record->resumen()['unitario'])),
            ])
            ->columns(2);
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageCosteos::route('/'),
        ];
    }
}
