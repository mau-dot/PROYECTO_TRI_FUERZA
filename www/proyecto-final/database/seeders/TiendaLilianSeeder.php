<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Schema;

/**
 * Caso Tienda Lilian: carga en la base TODO lo registrado en la aplicación.
 *
 *  - Empresa, catálogo de cuentas, periodos y las partidas de los 3 periodos
 *    (enero - marzo, abril - julio y agosto - noviembre de 2026), con sus ajustes.
 *  - Costeos, alternativas, flujos, decisión de inversión y verificaciones manuales.
 *  - Evidencias (facturas, entrevista, carta, libros) con sus vínculos y sus archivos.
 *
 * Los datos salen de la app con el script exportar_datos.sh y quedan en:
 *   database/seeders/datos/tienda_lilian/tablas/<tabla>.json   (una tabla por archivo)
 *   database/seeders/datos/tienda_lilian/archivos/             (copia de storage/app)
 *
 * Deja cada tabla incluida exactamente como estaba al exportar: la vacía y la vuelve
 * a llenar con los mismos id, y luego ajusta los contadores de id.
 *
 * Uso:
 *   php artisan migrate:fresh --seed                 (DatabaseSeeder lo llama al final)
 *   php artisan db:seed --class=TiendaLilianSeeder   (solo este seeder)
 */
class TiendaLilianSeeder extends Seeder
{
    private string $dir;

    public function run(): void
    {
        $this->dir = database_path('seeders/datos/tienda_lilian');
        $archivos = glob($this->dir.'/tablas/*.json') ?: [];

        if ($archivos === []) {
            $this->command?->warn('TiendaLilianSeeder: no hay datos en database/seeders/datos/tienda_lilian/tablas.');

            return;
        }

        // 1. Leer cada tabla y quedarse solo con las columnas que existen hoy en la base.
        $datos = [];
        foreach ($archivos as $archivo) {
            $tabla = basename($archivo, '.json');

            if (! Schema::hasTable($tabla)) {
                $this->command?->warn("TiendaLilianSeeder: la tabla {$tabla} no existe; se omite.");

                continue;
            }

            $columnas = array_flip(Schema::getColumnListing($tabla));
            $filas = json_decode(File::get($archivo), true, 512, JSON_THROW_ON_ERROR) ?? [];

            $datos[$tabla] = array_map(
                fn (array $fila) => $this->preparar(array_intersect_key($fila, $columnas)),
                $filas
            );
        }

        $orden = $this->ordenPorLlaves(array_keys($datos));
        $pg = DB::getDriverName() === 'pgsql';

        // 2. Vaciar y volver a llenar en una sola transacción: si algo falla, no cambia nada.
        DB::transaction(function () use ($datos, $orden, $pg) {
            if ($pg) {
                if ($this->esSuperusuario()) {
                    // Evita fallos por llaves foráneas que se apuntan a la misma tabla.
                    DB::statement("SET LOCAL session_replication_role = 'replica'");
                }

                $lista = implode(', ', array_map(fn ($t) => '"'.$t.'"', $orden));
                DB::statement("TRUNCATE TABLE {$lista} RESTART IDENTITY CASCADE");
            } else {
                Schema::disableForeignKeyConstraints();

                foreach (array_reverse($orden) as $tabla) {
                    DB::table($tabla)->delete();
                }
            }

            foreach ($orden as $tabla) {
                foreach (array_chunk($datos[$tabla], 200) as $lote) {
                    DB::table($tabla)->insert($lote);
                }
            }

            if ($pg) {
                foreach ($orden as $tabla) {
                    $this->ajustarSecuencia($tabla);
                }
            } else {
                Schema::enableForeignKeyConstraints();
            }
        });

        // 3. Archivos de las evidencias (fotos de facturas, PDF, Excel).
        $copiados = $this->copiarArchivos();

        $filas = array_sum(array_map('count', $datos));
        $this->command?->info("Tienda Lilian: {$filas} filas en ".count($datos)." tablas y {$copiados} archivos de evidencias.");
    }

    /** Convierte cada valor a algo que la base acepta tal cual. */
    private function preparar(array $fila): array
    {
        $pg = DB::getDriverName() === 'pgsql';

        foreach ($fila as $columna => $valor) {
            $fila[$columna] = match (true) {
                is_array($valor) => json_encode($valor, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
                is_bool($valor) => $pg ? ($valor ? 'true' : 'false') : (int) $valor,
                // json_encode da el decimal exacto más corto (evita 0.1000000000000000055…).
                is_float($valor) => json_encode($valor),
                default => $valor,
            };
        }

        return $fila;
    }

    /** Ordena las tablas para insertar primero las que otras referencian. */
    private function ordenPorLlaves(array $tablas): array
    {
        $padres = [];
        foreach ($tablas as $tabla) {
            $padres[$tabla] = [];

            foreach (Schema::getForeignKeys($tabla) as $llave) {
                $padre = $llave['foreign_table'];

                if ($padre !== $tabla && in_array($padre, $tablas, true)) {
                    $padres[$tabla][] = $padre;
                }
            }
        }

        $orden = [];
        $visitando = [];
        $visitar = function (string $tabla) use (&$visitar, &$orden, &$visitando, $padres) {
            if (isset($orden[$tabla]) || isset($visitando[$tabla])) {
                return;
            }

            $visitando[$tabla] = true;
            foreach ($padres[$tabla] as $padre) {
                $visitar($padre);
            }
            $orden[$tabla] = true;
        };

        sort($tablas);
        foreach ($tablas as $tabla) {
            $visitar($tabla);
        }

        return array_keys($orden);
    }

    private function esSuperusuario(): bool
    {
        $fila = DB::selectOne('SELECT rolsuper FROM pg_roles WHERE rolname = current_user');

        return (bool) ($fila->rolsuper ?? false);
    }

    /** Deja el contador de id en el siguiente número libre. */
    private function ajustarSecuencia(string $tabla): void
    {
        if (! Schema::hasColumn($tabla, 'id')) {
            return;
        }

        $secuencia = DB::selectOne('SELECT pg_get_serial_sequence(?, ?) AS s', ['"'.$tabla.'"', 'id'])->s ?? null;

        if ($secuencia) {
            DB::statement(
                "SELECT setval(?, COALESCE((SELECT MAX(id) FROM \"{$tabla}\"), 0) + 1, false)",
                [$secuencia]
            );
        }
    }

    /** Copia archivos/ a storage/app respetando las mismas rutas. */
    private function copiarArchivos(): int
    {
        $origen = $this->dir.'/archivos';

        if (! File::isDirectory($origen)) {
            return 0;
        }

        $total = 0;
        foreach (File::allFiles($origen, true) as $archivo) {
            $destino = storage_path('app/'.$archivo->getRelativePathname());
            File::ensureDirectoryExists(dirname($destino));
            File::copy($archivo->getPathname(), $destino);
            $total++;
        }

        return $total;
    }
}
