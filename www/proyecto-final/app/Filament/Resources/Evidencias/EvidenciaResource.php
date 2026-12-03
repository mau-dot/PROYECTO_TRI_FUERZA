<?php

namespace App\Filament\Resources\Evidencias;

use App\Enums\TipoEvidencia;
use App\Filament\Resources\Evidencias\Pages\ManageEvidencias;
use App\Models\Evidencia;
use App\Models\Vinculo;
use BackedEnum;
use Filament\Actions\Action;
use Filament\Actions\ViewAction;
use Filament\Infolists\Components\RepeatableEntry;
use Filament\Infolists\Components\TextEntry;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;
use UnitEnum;

/**
 * Evidencias (fuentes de los datos) en el panel. Solo consulta: se suben y
 * vinculan en la sección Evidencias de la aplicación.
 */
class EvidenciaResource extends Resource
{
    protected static ?string $model = Evidencia::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedPaperClip;

    protected static ?string $modelLabel = 'evidencia';

    protected static ?string $pluralModelLabel = 'evidencias';

    protected static ?int $navigationSort = 2;

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('titulo')->label('Título')->searchable()->limit(40),
                TextColumn::make('tipo')->label('Tipo')
                    ->formatStateUsing(fn ($state) => $state->label()),
                TextColumn::make('fuente')->label('Fuente')->searchable()->placeholder('—'),
                TextColumn::make('fecha')->label('Fecha')->date('d/m/Y')->sortable()->placeholder('—'),
                TextColumn::make('vinculos_count')->label('Datos que respalda')->counts('vinculos'),
            ])
            ->defaultSort('fecha', 'desc')
            ->filters([
                SelectFilter::make('tipo')->label('Tipo')
                    ->options(collect(TipoEvidencia::cases())->mapWithKeys(fn ($t) => [$t->value => $t->label()])),
            ])
            ->recordActions([
                ViewAction::make(),
                Action::make('archivo')->label('Archivo')
                    ->url(fn (Evidencia $record) => route('evidencias.archivo', $record))
                    ->openUrlInNewTab()
                    ->visible(fn (Evidencia $record) => filled($record->archivo_ruta)),
            ]);
    }

    public static function infolist(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('titulo')->label('Título')->columnSpanFull(),
                TextEntry::make('tipo')->label('Tipo')->formatStateUsing(fn ($state) => $state->label()),
                TextEntry::make('fecha')->label('Fecha')->date('d/m/Y')->placeholder('—'),
                TextEntry::make('fuente')->label('Fuente')->placeholder('—'),
                TextEntry::make('cargo')->label('Cargo')->placeholder('—'),
                TextEntry::make('descripcion')->label('Descripción')->placeholder('—')->columnSpanFull(),
                TextEntry::make('archivo_nombre')->label('Archivo')->placeholder('Sin archivo'),
                RepeatableEntry::make('vinculos')->label('Datos que respalda')
                    ->schema([
                        TextEntry::make('dato')->hiddenLabel()
                            ->state(fn (Vinculo $record) => $record->descripcionDato()),
                    ])
                    ->contained(false)
                    ->placeholder('No respalda ningún dato todavía')
                    ->columnSpanFull(),
            ])
            ->columns(2);
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageEvidencias::route('/'),
        ];
    }
}
