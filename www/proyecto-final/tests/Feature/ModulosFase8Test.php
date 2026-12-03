<?php

namespace Tests\Feature;

use App\Models\Alternativa;
use App\Models\Decision;
use App\Models\User;
use App\Models\VerificacionEconomica;
use App\Services\Economia\VerificacionManual;
use App\Services\Economia\InformeTecnico;
use App\Services\Economia\FuentesEconomicas;
use App\Support\CatalogoBaseComercial;
use Illuminate\Foundation\Testing\RefreshDatabase;
use App\Models\Evidencia;
use App\Services\Economia\VigenciaVerificacion;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class ModulosFase8Test extends TestCase
{
    use RefreshDatabase;

    private User $user;

    // Protección de la base de datos de trabajo.
    protected function beforeRefreshingDatabase(): void
    {
        $this->assertSame(
            'sqlite',
            config('database.default')
        );

        $this->assertSame(
            ':memory:',
            config('database.connections.sqlite.database')
        );

        $this->assertSame(
            ':memory:',
            \DB::connection()->getDatabaseName()
        );
    }

    protected function setUp(): void
    {
        parent::setUp();

        $this->user = User::factory()->create();

        CatalogoBaseComercial::cargar();
    }

    private function cargarEjemplo(): Decision
    {
        self::crearAlternativas();

        return Decision::actual();
    }

    private function alternativaA(): Alternativa
    {
        return Alternativa::where(
            'nombre',
            'like',
            'Alternativa A:%'
        )->firstOrFail();
    }

    private function valoresManuales(): array
    {
        return [
            'vpn' => 811.02,
            'tir' => 25.78,
            'caue' => 161.60,
            'bc' => 1.193,
            'depreciacion' => 160,
            'valor_libros' => 1640,
            'fedi' => 422.80,
            'vida_economica' => 6,
            'caue_minimo' => 978.30,
        ];
    }

    private function parametros(): array
    {
        return [
            'alternativa' => $this->alternativaA()->id,
            'despues_impuestos' => 0,
            'metodo' => 'lr',
            'anio' => 1,
            'escudo_fiscal' => 1,
            'perdida_valor' => 15,
            'crecimiento_costo' => 8,
            'manual' => $this->valoresManuales(),
            'observaciones' =>
                'Prueba automatizada de verificación provisional.',
        ];
    }

    private function guardarVerificacion(): VerificacionEconomica
    {
        $this->actingAs($this->user)
            ->post(
                route('economia.verificacion.guardar'),
                $this->parametros()
            )
            ->assertRedirect()
            ->assertSessionHas('verificacion_guardada');

        return VerificacionEconomica::latest('id')
            ->firstOrFail();
    }

    // PRUEBA 1: Protección de las rutas.
    public function test_rutas_fase8_requieren_autenticacion(): void
    {
        $rutas = [
            'economia.verificacion',
            'economia.verificacion.historial',
            'economia.informe',
        ];

        foreach ($rutas as $ruta) {

            $this->get(route($ruta))
                ->assertRedirect(route('login'));
        }

        foreach ([
            'economia.verificacion.comparar',
            'economia.verificacion.guardar',
        ] as $ruta) {

            $this->post(route($ruta), [])
                ->assertRedirect(route('login'));
        }
    }

    // PRUEBA 2: Cálculos correctos.
    public function test_verificacion_coincidencia_completa(): void
    {
        $this->cargarEjemplo();

        $calculo = VerificacionManual::calcular(
            $this->alternativaA()
        );

        $r = VerificacionManual::comparar(
            $calculo,
            $this->valoresManuales()
        );

        $this->assertSame(9, $r['coincidentes']);
        $this->assertSame(0, $r['diferentes']);
        $this->assertSame(0, $r['pendientes']);

        $this->assertEqualsWithDelta(
            100,
            $r['porcentaje'],
            0.01
        );

        $this->assertTrue($r['completa']);
        $this->assertTrue($r['coinciden_todos']);
    }

    // PRUEBA 3: Detectar diferencias.
    public function test_verificacion_detecta_diferencias(): void
    {
        $this->cargarEjemplo();

        $calculo = VerificacionManual::calcular(
            $this->alternativaA()
        );

        $manual = $this->valoresManuales();

        $manual['vpn'] = 900;

        $r = VerificacionManual::comparar(
            $calculo,
            $manual
        );

        $this->assertSame(8, $r['coincidentes']);
        $this->assertSame(1, $r['diferentes']);

        $this->assertEqualsWithDelta(
            88.89,
            $r['porcentaje'],
            0.01
        );

        $this->assertSame(
            'difiere',
            $r['filas'][0]['estado']
        );

        $this->assertTrue($r['completa']);
        $this->assertFalse($r['coinciden_todos']);
    }

    // PRUEBA 4: Verificación incompleta.
    public function test_verificacion_incompleta(): void
    {
        $this->cargarEjemplo();

        $calculo = VerificacionManual::calcular(
            $this->alternativaA()
        );

        $r = VerificacionManual::comparar(
            $calculo,
            ['vpn' => 811.02]
        );

        $this->assertSame(1, $r['coincidentes']);
        $this->assertSame(8, $r['pendientes']);

        $this->assertFalse($r['completa']);
        $this->assertFalse($r['coinciden_todos']);
    }

    // PRUEBA 5: Evaluación fiscal desde la web.
    public function test_verificacion_despues_de_impuestos(): void
    {
        $this->cargarEjemplo();

        $response = $this->actingAs($this->user)
            ->get(route('economia.verificacion', [
                'alternativa' => $this->alternativaA()->id,
                'despues_impuestos' => 1,
                'metodo' => 'lr',
                'anio' => 1,
                'escudo_fiscal' => 1,
            ]));

        $response->assertOk();

        $calculo = $response->viewData('calculo');

        $this->assertTrue(
            $calculo['despues_impuestos']
        );

        $this->assertEqualsWithDelta(
            371.37,
            $calculo['valores']['vpn'],
            0.01
        );

        $this->assertEqualsWithDelta(
            20.08,
            $calculo['valores']['tir'],
            0.01
        );

        $this->assertEqualsWithDelta(
            74.00,
            $calculo['valores']['caue'],
            0.01
        );

        $this->assertEqualsWithDelta(
            1.080,
            $calculo['valores']['bc'],
            0.001
        );
    }

    // PRUEBA 6: Comparar desde la interfaz
    // sin almacenar automáticamente.
    public function test_comparar_no_guarda_registro(): void
    {
        $this->cargarEjemplo();

        $response = $this->actingAs($this->user)
            ->post(
                route('economia.verificacion.comparar'),
                $this->parametros()
            );

        $response->assertOk();

        $r = $response->viewData('verificacion');

        $this->assertTrue($r['coinciden_todos']);

        $this->assertDatabaseCount(
            'verificaciones_economicas',
            0
        );
    }

    // PRUEBA 7: Almacenar una verificación.
    public function test_guardar_verificacion_completa(): void
    {
        $decision = $this->cargarEjemplo();

        $v = $this->guardarVerificacion();

        $this->assertDatabaseCount(
            'verificaciones_economicas',
            1
        );

        $this->assertEquals(
            $decision->id,
            $v->decision_id
        );

        $this->assertEquals(
            $this->alternativaA()->id,
            $v->alternativa_id
        );

        $this->assertEquals(
            $this->user->id,
            $v->user_id
        );

        $this->assertTrue($v->completa);
        $this->assertTrue($v->coinciden_todos);
        $this->assertTrue($v->provisional);

        $this->assertEqualsWithDelta(
            100,
            (float) $v->porcentaje,
            0.01
        );

        $this->assertEqualsWithDelta(
            811.02,
            $v->manual['vpn'],
            0.01
        );

        $this->assertSame(
            $this->user->username,
            $v->contexto['usuario']
        );

        $this->assertArrayHasKey(
            'evidencias',
            $v->contexto
        );

        $this->assertSame(
            'Prueba automatizada de verificación provisional.',
            $v->observaciones
        );
    }

    // PRUEBA 8: Impedir guardar registros incompletos.
    public function test_no_guarda_verificacion_incompleta(): void
    {
        $this->cargarEjemplo();

        $datos = $this->parametros();

        $datos['manual'] = [
            'vpn' => 811.02,
        ];

        $this->actingAs($this->user)
            ->post(
                route('economia.verificacion.guardar'),
                $datos
            )
            ->assertRedirect()
            ->assertSessionHasErrors('manual');

        $this->assertDatabaseCount(
            'verificaciones_economicas',
            0
        );
    }

    // PRUEBA 9: Guardar una verificación con diferencias.
    public function test_guarda_verificacion_con_diferencias(): void
    {
        $this->cargarEjemplo();

        $datos = $this->parametros();

        $datos['manual']['vpn'] = 900;

        $this->actingAs($this->user)
            ->post(
                route('economia.verificacion.guardar'),
                $datos
            )
            ->assertRedirect()
            ->assertSessionHas('verificacion_guardada');

        $v = VerificacionEconomica::firstOrFail();

        $this->assertTrue($v->completa);
        $this->assertFalse($v->coinciden_todos);

        $this->assertSame(
            1,
            $v->resultado['diferentes']
        );

        $this->assertEqualsWithDelta(
            88.89,
            (float) $v->porcentaje,
            0.01
        );
    }

    // PRUEBA 10: Historial y detalle.
    public function test_historial_y_detalle_de_verificacion(): void
    {
        $this->cargarEjemplo();

        $v = $this->guardarVerificacion();

        $response = $this->actingAs($this->user)
            ->get(route('economia.verificacion.historial'));

        $response->assertOk();

        $resumen = $response->viewData('resumen');

        $this->assertSame(1, $resumen['total']);
        $this->assertSame(1, $resumen['correctas']);

        $this->get(
            route('economia.verificacion.detalle', $v)
        )
            ->assertOk()
            ->assertSee('811.02')
            ->assertSee('Referencias documentales históricas');
    }

    // PRUEBA 11: Conservar los datos históricos.
    public function test_historial_no_cambia_al_modificar_alternativa(): void
    {
        $this->cargarEjemplo();

        $v = $this->guardarVerificacion();

        $vpnOriginal = $v->calculo['valores']['vpn'];

        $a = $this->alternativaA();

        // Modificación exclusiva de la base
        // de datos temporal de pruebas.
        $a->update([
            'beneficio_anual' => 0,
        ]);

        $nuevo = VerificacionManual::calcular(
            $a->fresh()
        );

        $this->assertLessThan(
            0,
            $nuevo['valores']['vpn']
        );

        $this->assertEqualsWithDelta(
            $vpnOriginal,
            $v->fresh()->calculo['valores']['vpn'],
            0.000001
        );

        $response = $this->actingAs($this->user)
            ->get(
                route('economia.verificacion.detalle', $v)
            );

        $response->assertOk();

        $calculoHistorico = $response->viewData(
            'calculo'
        );

        $this->assertEqualsWithDelta(
            $vpnOriginal,
            $calculoHistorico['valores']['vpn'],
            0.000001
        );

        $response->assertSee('811.02');
    }

    // PRUEBA 12: Generación del informe técnico.
    public function test_servicio_genera_informe_tecnico(): void
    {
        $decision = $this->cargarEjemplo();

        $this->guardarVerificacion();

        $r = InformeTecnico::generar($decision);

        $this->assertSame(
            3,
            $r['total_alternativas']
        );

        $this->assertCount(
            3,
            $r['alternativas']
        );

        $this->assertEquals(
            $this->alternativaA()->id,
            $r['recomendada_antes']['id']
        );

        $this->assertEquals(
            $this->alternativaA()->id,
            $r['recomendada_despues']['id']
        );

        $this->assertSame(
            1,
            $r['resumen_verificaciones']['total']
        );

        $this->assertTrue($r['provisional']);
    }

    // PRUEBA 13: Pantalla del informe técnico.
    public function test_pantalla_informe_tecnico_carga(): void
    {
        $this->cargarEjemplo();

        $this->guardarVerificacion();

        $this->actingAs($this->user)
            ->get(route('economia.informe'))
            ->assertOk()
            ->assertSee('Informe técnico de evaluación económica')
            ->assertSee('811.02')
            ->assertSee('371.37')
            ->assertSee('Fuentes y evidencias documentales')
            ->assertSee('Informe provisional');
    }

    // PRUEBA 14: Reemplazo integrado en el informe.
    public function test_informe_escenarios_de_reemplazo(): void
    {
        $this->cargarEjemplo();

        $escenarios = [
            [
                'valor' => 800,
                'costo' => 1000,
                'vida' => 4,
                'decision' => 'reemplazar',
                'ahorro' => 261.70,
            ],
            [
                'valor' => 800,
                'costo' => 300,
                'vida' => 4,
                'decision' => 'conservar',
                'ahorro' => -448.26,
            ],
            [
                'valor' => 1800,
                'costo' => 489.60,
                'vida' => 10,
                'decision' => 'indiferente',
                'ahorro' => 0,
            ],
        ];

        $this->actingAs($this->user);

        foreach ($escenarios as $e) {

            $response = $this->get(
                route('economia.informe', [
                    'incluir_reemplazo' => 1,
                    'retador_id' => $this->alternativaA()->id,
                    'valor_mercado' => $e['valor'],
                    'costo_defensor' => $e['costo'],
                    'vida_restante' => $e['vida'],
                    'perdida_defensor' => 15,
                    'crecimiento_defensor' => 8,
                    'perdida_valor' => 15,
                    'crecimiento_costo' => 8,
                ])
            );

            $response->assertOk();

            $informe = $response->viewData(
                'informe'
            );

            $r = $informe['reemplazo']['resultado'];

            $this->assertSame(
                $e['decision'],
                $r['decision']
            );

            $this->assertEqualsWithDelta(
                $e['ahorro'],
                $r['ahorro_anual'],
                0.02
            );

            $this->assertTrue(
                $informe['provisional']
            );
        }
    }

    // PRUEBA 15: Fuentes sin evidencias vinculadas.
    public function test_fuentes_sin_evidencias(): void
    {
        $decision = $this->cargarEjemplo();

        $fuentes = FuentesEconomicas::recoger(
            $decision
        );

        $this->assertIsArray($fuentes);
        $this->assertEmpty($fuentes);
    }

    // PRUEBA 16: Sistema sin decisión de inversión.
    public function test_fase8_sin_decision_de_inversion(): void
    {
        $this->assertNull(
            Decision::actual()
        );

        $this->actingAs($this->user)
            ->get(route('economia.verificacion'))
            ->assertRedirect(
                route('economia.decision.edit')
            );

        $this->get(route('economia.informe'))
            ->assertRedirect(
                route('economia.decision.edit')
            );
    }

    // PRUEBA 17: Verificación económicamente vigente.
    public function test_verificacion_vigente(): void
    {
        $decision = $this->cargarEjemplo();

        $v = $this->guardarVerificacion();

        $estado = VigenciaVerificacion::evaluar(
            $v,
            $decision,
            \App\Models\Empresa::actual(),
            \App\Models\Periodo::activo()
        );

        $this->assertSame('vigente', $estado);

        // Vigente no significa definitiva.
        $this->assertTrue($v->provisional);
    }

    // PRUEBA 18: Detectar cambios en los datos originales.
    public function test_verificacion_desactualizada(): void
    {
        $decision = $this->cargarEjemplo();

        $v = $this->guardarVerificacion();

        $this->alternativaA()->update([
            'beneficio_anual' => 2000,
        ]);

        $estado = VigenciaVerificacion::evaluar(
            $v,
            $decision,
            \App\Models\Empresa::actual(),
            \App\Models\Periodo::activo()
        );

        $this->assertSame(
            'desactualizada',
            $estado
        );

        // El registro original conserva su resultado.
        $this->assertTrue(
            $v->fresh()->coinciden_todos
        );

        $this->assertEqualsWithDelta(
            811.02,
            $v->fresh()->calculo['valores']['vpn'],
            0.01
        );

        // El informe debe mostrar la advertencia.
        $this->actingAs($this->user)
            ->get(route('economia.informe'))
            ->assertOk()
            ->assertSee('Datos modificados: requiere nueva verificación');
    }

    // PRUEBA 19: Dashboard con información de fase 8.
    public function test_dashboard_muestra_verificaciones(): void
    {
        $this->cargarEjemplo();

        $this->guardarVerificacion();

        $response = $this->actingAs($this->user)
            ->get(route('economia.dashboard'));

        $response->assertOk();

        $resumen = $response->viewData(
            'resumenVerificaciones'
        );

        $this->assertSame(1, $resumen['total']);
        $this->assertSame(1, $resumen['correctas']);
        $this->assertSame(1, $resumen['provisionales']);

        $this->assertSame(
            'vigente',
            $response->viewData('estadoVigencia')
        );

        $response->assertSee('Verificación e informe técnico');
        $response->assertSee('Generar informe técnico');
    }

    // PRUEBA 20: Evidencias vinculadas y referencias históricas.
    public function test_evidencias_en_informe_y_verificacion(): void
    {
        Storage::fake('local');

        $decision = $this->cargarEjemplo();

        $a = $this->alternativaA();

        // Crear una evidencia exclusivamente de prueba.
        $this->actingAs($this->user)
            ->post('/evidencias', [
                'tipo' => 'cotizacion',
                'titulo' => 'Cotización de estantería de prueba',
                'fuente' => 'Proveedor de prueba',
                'fecha' => '2026-11-28',
                'archivo' => UploadedFile::fake()->create(
                    'cotizacion-prueba.pdf',
                    100,
                    'application/pdf'
                ),
            ])
            ->assertSessionHasNoErrors();

        $e = Evidencia::firstOrFail();

        // Vincular la evidencia a la inversión.
        $a->evidencias()->attach(
            $e->id,
            ['campo' => 'inversion']
        );

        $fuentes = FuentesEconomicas::recoger(
            $decision,
            null,
            $a->fresh()
        );

        $fuente = collect($fuentes)
            ->firstWhere('id', $e->id);

        $this->assertNotNull($fuente);

        $this->assertSame(
            'Cotización de estantería de prueba',
            $fuente['titulo']
        );

        $this->assertSame(
            'inversion',
            $fuente['campo']
        );

        $this->assertTrue(
            $fuente['archivo_disponible']
        );

        // Guardar la referencia histórica.
        $v = $this->guardarVerificacion();

        $historica = collect(
            $v->contexto['evidencias']
        )->firstWhere('id', $e->id);

        $this->assertNotNull($historica);

        $this->assertSame(
            'Cotización de estantería de prueba',
            $historica['titulo']
        );

        // Comprobar la evidencia dentro del informe.
        $this->get(route('economia.informe'))
            ->assertOk()
            ->assertSee('Cotización de estantería de prueba');

        // Modificar la evidencia en la base temporal.
        $e->update([
            'titulo' => 'Cotización modificada',
        ]);

        $historica = collect(
            $v->fresh()->contexto['evidencias']
        )->firstWhere('id', $e->id);

        // La referencia histórica debe permanecer intacta.
        $this->assertSame(
            'Cotización de estantería de prueba',
            $historica['titulo']
        );
    }

    
    /**
     * Prueba
     */
    private static function crearCosteos(): int
    {
        $costeos = [
            ['Alternativa A: estantes metálicos nuevos', 12, [
                ['mod', 'fijo', 'Reposición y orden de mercadería en estantes', 208, 'horas', 1.70, '420201'],
                ['cif', 'fijo', 'Mantenimiento (pintura y tornillería)', 1, 'año', 40, null],
                ['cif', 'fijo', 'Limpieza e insumos de los estantes', 12, 'meses', 5, null],
                ['mpd', 'variable', 'Mercadería dañada por exhibición (merma)', 12, 'unidades', 3, '4101'],
            ]],
            ['Alternativa B: estantes metálicos usados', 10, [
                ['mod', 'fijo', 'Reposición y orden de mercadería en estantes', 260, 'horas', 1.70, '420201'],
                ['cif', 'fijo', 'Mantenimiento (soldadura, pintura y tornillería)', 1, 'año', 120, null],
                ['cif', 'fijo', 'Limpieza e insumos de los estantes', 12, 'meses', 5, null],
                ['mpd', 'variable', 'Mercadería dañada por exhibición (merma)', 36, 'unidades', 3, '4101'],
            ]],
            ['Alternativa C: estantes de madera a la medida', 12, [
                ['mod', 'fijo', 'Reposición y orden de mercadería en estantes', 208, 'horas', 1.70, '420201'],
                ['cif', 'fijo', 'Mantenimiento (barniz y reparaciones)', 1, 'año', 90, null],
                ['cif', 'fijo', 'Limpieza e insumos de los estantes', 12, 'meses', 5, null],
                ['mpd', 'variable', 'Mercadería dañada por exhibición (merma)', 24, 'unidades', 3, '4101'],
            ]],
        ];

        $creados = 0;
        foreach ($costeos as [$nombre, $volumen, $elementos]) {
            if (\App\Models\Costeo::where('nombre', $nombre)->exists()) {
                continue;
            }
            $costeo = \App\Models\Costeo::create([
                'nombre' => $nombre, 'sistema' => 'estandar', 'unidad' => 'metro lineal de exhibición',
                'volumen_anual' => $volumen, 'provisional' => true,
            ]);
            foreach ($elementos as [$elemento, $comportamiento, $concepto, $cantidad, $unidad, $costo, $codigo]) {
                $costeo->elementos()->create([
                    'elemento' => $elemento, 'comportamiento' => $comportamiento, 'concepto' => $concepto,
                    'cantidad' => $cantidad, 'unidad_medida' => $unidad, 'costo_unitario' => $costo,
                    'cuenta_id' => $codigo ? \App\Models\Cuenta::where('codigo', $codigo)->value('id') : null,
                    'estimado' => true,
                ]);
            }
            $creados++;
        }

        return $creados;
    }


    
    /** Prueba */
    private static function crearAlternativas(): int
    {
        self::crearCosteos();

        $decision = \App\Models\Decision::actual() ?? \App\Models\Decision::create([
            'titulo' => 'Renovar la estantería de la tienda', 'tmar' => 15, 'tasa_isr' => 25, 'provisional' => true,
        ]);

        $alternativas = [
            // [nombre, inversión, vida útil, salvamento, beneficio anual]
            ['Alternativa A: estantes metálicos nuevos', 1800, 10, 200, 1000],
            ['Alternativa B: estantes metálicos usados', 900, 5, 50, 850],
            ['Alternativa C: estantes de madera a la medida', 1200, 7, 100, 950],
        ];

        $creadas = 0;
        foreach ($alternativas as [$nombre, $inversion, $vida, $salvamento, $beneficio]) {
            if ($decision->alternativas()->where('nombre', $nombre)->exists()) {
                continue;
            }
            $decision->alternativas()->create([
                'nombre' => $nombre, 'inversion' => $inversion, 'vida_util' => $vida,
                'valor_salvamento' => $salvamento, 'beneficio_anual' => $beneficio,
                'costeo_id' => \App\Models\Costeo::where('nombre', $nombre)->value('id'), 'provisional' => true,
            ]);
            $creadas++;
        }

        return $creadas;
    }


}
