<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        User::factory()->create([
            'username' => 'admin',
            'email' => 'admin@example.com',
            'password' => 'admin123',   // se encripta sola (cast "hashed")
            'is_admin' => true,
        ]);

        // Caso Tienda Lilian: deja la base igual que la app al exportar (va al final).
        $this->call(TiendaLilianSeeder::class);
    }
}
