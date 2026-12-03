<?php

namespace App\Filament\Resources\Alternativas;

use App\Filament\Resources\Alternativas\Pages\ManageAlternativas;
use App\Models\Alternativa;
use App\Support\Dinero;
use BackedEnum;
use Filament\Actions\ViewAction;
use Filament\Infolists\Components\TextEntry;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use UnitEnum;

/**
 * Alternativas de inversión en el panel. Solo consulta: se editan en Economía > Alternativas.
 */
class AlternativaResource extends Resource
{
    protected static ?string $model = Alternativa::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedScale;

    protected static string|UnitEnum|null $navigationGroup = 'Ingeniería económica';

    protected static ?string $modelLabel = 'alternativa';

    protected static ?string $pluralModelLabel = 'alternativas';

    protected static ?int $navigationSort = 1;

    /** Monto con el formato de los reportes: 1,234.50 */
    private static function dinero($valor): string
    {
        return Dinero::formato(Dinero::centavos($valor));
    }

    public static function table(Table $table): Table
    {
        return $table
            ->modifyQueryUsing(fn (Builder $query) => $query->with(['decision', 'costeo.elementos']))
            ->columns([
                TextColumn::make('nombre')->label('Alternativa')->searchable(),
                TextColumn::make('inversion')->label('Inversión')
                    ->formatStateUsing(fn ($state) => self::dinero($state))->alignEnd(),
                TextColumn::make('vida_util')->label('Vida útil (años)')->alignEnd(),
                TextColumn::make('valor_salvamento')->label('Salvamento')
                    ->formatStateUsing(fn ($state) => self::dinero($state))->alignEnd(),
                TextColumn::make('beneficio_anual')->label('Beneficio anual')
                    ->formatStateUsing(fn ($state) => self::dinero($state))->alignEnd(),
                TextColumn::make('costo_anual')->label('Costo anual')
                    ->state(fn (Alternativa $record) => self::dinero($record->costoOperacion()))->alignEnd(),
            ])
            ->recordActions([
                ViewAction::make(),
            ]);
    }

    public static function infolist(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('nombre')->label('Alternativa'),
                TextEntry::make('decision.titulo')->label('Decisión'),
                TextEntry::make('descripcion')->label('Descripción')->placeholder('—')->columnSpanFull(),
                TextEntry::make('inversion')->label('Inversión inicial')->formatStateUsing(fn ($state) => self::dinero($state)),
                TextEntry::make('vida_util')->label('Vida útil')->suffix(' años'),
                TextEntry::make('valor_salvamento')->label('Valor de salvamento')->formatStateUsing(fn ($state) => self::dinero($state)),
                TextEntry::make('beneficio_anual')->label('Beneficio anual')->formatStateUsing(fn ($state) => self::dinero($state)),
                TextEntry::make('costo_anual')->label('Costo anual de operación')
                    ->state(fn (Alternativa $record) => self::dinero($record->costoOperacion())),
                TextEntry::make('origen')->label('Origen del costo')
                    ->state(fn (Alternativa $record) => $record->origenCosto()),
                TextEntry::make('flujo')->label('Flujo anual antes de impuestos')
                    ->state(fn (Alternativa $record) => self::dinero($record->flujoAnual())),
            ])
            ->columns(2);
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageAlternativas::route('/'),
        ];
    }
}
