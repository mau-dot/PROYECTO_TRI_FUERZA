<?php

namespace App\Filament\Resources\Partidas;

use App\Enums\TipoPartida;
use App\Filament\Resources\Partidas\Pages\ManagePartidas;
use App\Models\Partida;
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
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use UnitEnum;

/**
 * Libro diario en el panel. Solo consulta: las partidas se registran en
 * Contabilidad > Libro diario, que revisa que cuadren y que el periodo esté abierto.
 */
class PartidaResource extends Resource
{
    protected static ?string $model = Partida::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedBookOpen;

    protected static string|UnitEnum|null $navigationGroup = 'Contabilidad';

    protected static ?string $modelLabel = 'partida';

    protected static ?string $pluralModelLabel = 'partidas';

    protected static ?int $navigationSort = 2;

    public static function table(Table $table): Table
    {
        return $table
            ->modifyQueryUsing(fn (Builder $query) => $query->with('periodo'))
            ->columns([
                TextColumn::make('periodo.nombre')->label('Periodo'),
                TextColumn::make('numero')->label('N.º')->sortable(),
                TextColumn::make('fecha')->label('Fecha')->date('d/m/Y')->sortable(),
                TextColumn::make('tipo')->label('Tipo')
                    ->formatStateUsing(fn ($state) => $state->label()),
                TextColumn::make('concepto')->label('Concepto')->searchable()->limit(50),
                TextColumn::make('detalles_sum_debe')->label('Monto')
                    ->sum('detalles', 'debe')
                    ->formatStateUsing(fn ($state) => Dinero::formato(Dinero::centavos($state)))
                    ->alignEnd(),
            ])
            ->defaultSort(fn (Builder $query) => $query->orderBy('periodo_id')->orderBy('numero'))
            ->filters([
                SelectFilter::make('periodo_id')->label('Periodo')
                    ->relationship('periodo', 'nombre'),
                SelectFilter::make('tipo')->label('Tipo')
                    ->options(collect(TipoPartida::cases())->mapWithKeys(fn ($t) => [$t->value => $t->label()])),
            ])
            ->recordActions([
                ViewAction::make()->modalWidth('4xl'),
            ]);
    }

    public static function infolist(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('periodo.nombre')->label('Periodo'),
                TextEntry::make('numero')->label('Número'),
                TextEntry::make('fecha')->label('Fecha')->date('d/m/Y'),
                TextEntry::make('tipo')->label('Tipo')->formatStateUsing(fn ($state) => $state->label()),
                TextEntry::make('concepto')->label('Concepto')->columnSpanFull(),
                RepeatableEntry::make('detalles')->label('Movimientos')
                    ->table([
                        TableColumn::make('Cuenta'),
                        TableColumn::make('Debe'),
                        TableColumn::make('Haber'),
                    ])
                    ->schema([
                        TextEntry::make('cuenta.nombre')
                            ->formatStateUsing(fn ($record) => $record->cuenta->etiqueta()),
                        TextEntry::make('debe')
                            ->formatStateUsing(fn ($state) => Dinero::celda(Dinero::centavos($state))),
                        TextEntry::make('haber')
                            ->formatStateUsing(fn ($state) => Dinero::celda(Dinero::centavos($state))),
                    ])
                    ->columnSpanFull(),
                TextEntry::make('usuario.username')->label('Registrada por')->placeholder('—'),
            ])
            ->columns(2);
    }

    public static function getPages(): array
    {
        return [
            'index' => ManagePartidas::route('/'),
        ];
    }
}
