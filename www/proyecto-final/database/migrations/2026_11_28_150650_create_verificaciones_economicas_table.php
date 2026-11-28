<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create(
            'verificaciones_economicas',
            function (Blueprint $table) {

                $table->id();

                // Decisión de inversión evaluada.
                $table->foreignId('decision_id')
                    ->nullable()
                    ->constrained('decisiones')
                    ->nullOnDelete();

                // Alternativa evaluada.
                $table->foreignId('alternativa_id')
                    ->nullable()
                    ->constrained('alternativas')
                    ->nullOnDelete();

                // Usuario responsable.
                $table->foreignId('user_id')
                    ->nullable()
                    ->constrained('users')
                    ->nullOnDelete();

                // Copia de los datos y resultados
                // utilizados durante la verificación.
                $table->json('calculo');

                $table->json('manual');

                $table->json('resultado');

                // Empresa y período al momento
                // de realizar la verificación.
                $table->json('contexto')->nullable();

                // Resumen de la comparación.
                $table->decimal('porcentaje', 5, 2)
                    ->default(0);

                $table->boolean('completa')
                    ->default(false);

                $table->boolean('coinciden_todos')
                    ->default(false);

                $table->boolean('provisional')
                    ->default(true);

                // Comentarios adicionales.
                $table->text('observaciones')
                    ->nullable();

                $table->timestamps();

                // Facilitar las consultas del historial.
                $table->index([
                    'decision_id',
                    'alternativa_id',
                    'created_at',
                ], 'verif_decision_alt_fecha_idx');

                $table->index([
                    'provisional',
                    'coinciden_todos',
                ], 'verif_estado_idx');
            }
        );
    }

    public function down(): void
    {
        Schema::dropIfExists(
            'verificaciones_economicas'
        );
    }
};
