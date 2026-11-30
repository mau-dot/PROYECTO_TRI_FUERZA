<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class VerificacionEconomica extends Model
{
    protected $table = 'verificaciones_economicas';

    protected $fillable = [
        'decision_id',
        'alternativa_id',
        'user_id',
        'calculo',
        'manual',
        'resultado',
        'contexto',
        'porcentaje',
        'completa',
        'coinciden_todos',
        'provisional',
        'observaciones',
    ];

    protected $attributes = [
        'porcentaje' => 0,
        'completa' => false,
        'coinciden_todos' => false,
        'provisional' => true,
    ];

    protected function casts(): array
    {
        return [
            'calculo' => 'array',

            'manual' => 'array',

            'resultado' => 'array',

            'contexto' => 'array',

            'porcentaje' => 'decimal:2',

            'completa' => 'boolean',

            'coinciden_todos' => 'boolean',

            'provisional' => 'boolean',
        ];
    }

    public function decision(): BelongsTo
    {
        return $this->belongsTo(
            Decision::class
        );
    }

    public function alternativa(): BelongsTo
    {
        return $this->belongsTo(
            Alternativa::class
        );
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(
            User::class
        );
    }
}
