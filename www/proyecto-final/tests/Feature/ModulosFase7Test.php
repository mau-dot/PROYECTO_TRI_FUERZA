<?php

namespace Tests\Feature;

use App\Models\Alternativa;
use App\Models\Decision;
use App\Models\User;
use App\Services\Economia\Indicadores;
use App\Services\Economia\EvaluacionFiscal;
use App\Services\Economia\VidaEconomica;
use App\Services\Economia\Comparacion;
use App\Services\Economia\Reemplazo;
use App\Support\CatalogoBaseComercial;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;


class ModulosFase7Test extends TestCase
{
    use RefreshDatabase;

    private User $user;

    // Protección antes de refrescar la base de datos.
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

    private function alternativa(string $letra): Alternativa
    {
        return Alternativa::where(
            'nombre',
            'like',
            "Alternativa $letra:%"
        )->firstOrFail();
    }

    private function cargarEjemplo(): Decision
    {
        self::crearAlternativas();

        return Decision::actual();
    }

    // PRUEBA 1: Protección de las rutas.
    public function test_rutas_fase7_requieren_autenticacion(): void
    {
        $rutas = [
            'economia.indicadores',
            'economia.impuestos',
            'economia.vida-economica',
            'economia.reemplazo',
            'economia.comparacion',
        ];

        foreach ($rutas as $ruta) {
            $this->get(route($ruta))
                ->assertRedirect(route('login'));
        }
    }

    // PRUEBA 2: Indicadores de la alternativa A.
    public function test_indicadores_alternativa_a(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $r = Indicadores::evaluar(
            $a,
            $decision->i()
        );

        $this->assertEqualsWithDelta(
            811.02, $r['vpn'], 0.01
        );

        $this->assertEqualsWithDelta(
            25.78, $r['tir'] * 100, 0.01
        );

        $this->assertEqualsWithDelta(
            161.60, $r['caue'], 0.01
        );

        $this->assertEqualsWithDelta(
            1.193, $r['bc'], 0.001
        );

        $this->assertGreaterThan(0, $r['vpn']);
        $this->assertGreaterThan(0.15, $r['tir']);
        $this->assertGreaterThan(1, $r['bc']);
    }

    // PRUEBA 3: Alternativa B no rentable.
    public function test_indicadores_alternativa_b(): void
    {
        $decision = $this->cargarEjemplo();

        $b = $this->alternativa('B');

        $r = Indicadores::evaluar(
            $b,
            $decision->i()
        );

        $this->assertEqualsWithDelta(
            -472.88, $r['vpn'], 0.01
        );

        $this->assertEqualsWithDelta(
            -9.50, $r['tir'] * 100, 0.01
        );

        $this->assertEqualsWithDelta(
            -141.07, $r['caue'], 0.01
        );

        $this->assertEqualsWithDelta(
            0.858, $r['bc'], 0.001
        );

        $this->assertLessThan(0, $r['vpn']);
        $this->assertLessThan(1, $r['bc']);
    }

    // PRUEBA 4: Indicadores de la alternativa C.
    public function test_indicadores_alternativa_c(): void
    {
        $decision = $this->cargarEjemplo();

        $c = $this->alternativa('C');

        $r = Indicadores::evaluar(
            $c,
            $decision->i()
        );

        $this->assertEqualsWithDelta(
            395.25, $r['vpn'], 0.01
        );

        $this->assertEqualsWithDelta(
            25.15, $r['tir'] * 100, 0.01
        );

        $this->assertEqualsWithDelta(
            95.00, $r['caue'], 0.01
        );

        $this->assertEqualsWithDelta(
            1.111, $r['bc'], 0.001
        );
    }

    // PRUEBA 5: Verificación independiente del VPN.
    public function test_vpn_coincide_con_formula_manual(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $i = 0.15;
        $n = 10;

        $inversion = 1800;
        $flujo = 510.40;
        $salvamento = 200;

        $factorPa = (
            1 - pow(1 + $i, -$n)
        ) / $i;

        $factorPf = pow(1 + $i, -$n);

        $vpnManual = -$inversion
            + ($flujo * $factorPa)
            + ($salvamento * $factorPf);

        $r = Indicadores::evaluar(
            $a,
            $decision->i()
        );

        $this->assertEqualsWithDelta(
            $vpnManual,
            $r['vpn'],
            0.01
        );
    }

    // PRUEBA 6: Evaluación después de impuestos.
    public function test_evaluacion_fiscal_linea_recta(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $r = EvaluacionFiscal::evaluar(
            $a,
            $decision->i(),
            $decision->t(),
            'lr'
        );

        $this->assertCount(11, $r['filas']);

        $this->assertEqualsWithDelta(
            422.80,
            $r['filas'][1]['fedi'],
            0.01
        );

        $this->assertEqualsWithDelta(
            622.80,
            $r['filas'][10]['fedi'],
            0.01
        );

        $this->assertEqualsWithDelta(
            371.37, $r['vpn'], 0.01
        );

        $this->assertEqualsWithDelta(
            20.08, $r['tir'] * 100, 0.01
        );

        $this->assertEqualsWithDelta(
            74.00, $r['caue'], 0.01
        );

        $this->assertEqualsWithDelta(
            1.080, $r['bc'], 0.001
        );
    }

    // PRUEBA 7: Los tres métodos de depreciación fiscal.
    public function test_evaluacion_fiscal_tres_metodos(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $resultados = [];

        foreach (['lr', 'sda', 'sdd'] as $metodo) {

            $r = EvaluacionFiscal::evaluar(
                $a,
                $decision->i(),
                $decision->t(),
                $metodo
            );

            $this->assertCount(11, $r['filas']);

            $this->assertArrayHasKey('vpn', $r);
            $this->assertArrayHasKey('tir', $r);
            $this->assertArrayHasKey('caue', $r);
            $this->assertArrayHasKey('bc', $r);

            $resultados[$metodo] =
                $r['filas'][1]['fedi'];
        }

        // La depreciación modifica el flujo fiscal.
        $this->assertGreaterThan(
            $resultados['lr'],
            $resultados['sda']
        );

        $this->assertGreaterThan(
            $resultados['sda'],
            $resultados['sdd']
        );
    }

    // PRUEBA 8: Determinar la vida económica.
    public function test_vida_economica_alternativa_a(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $r = VidaEconomica::evaluar(
            $a,
            $decision->i(),
            0.15,
            0.08
        );

        $this->assertCount(10, $r['filas']);

        $this->assertSame(
            6,
            $r['vida_economica']
        );

        $this->assertEqualsWithDelta(
            978.30,
            $r['caue_minimo'],
            0.01
        );

        $this->assertEqualsWithDelta(
            678.87,
            $r['valor_mercado_optimo'],
            0.01
        );

        $this->assertEqualsWithDelta(
            719.38,
            $r['costo_operacion_optimo'],
            0.01
        );

        $this->assertEqualsWithDelta(
            min(array_column($r['filas'], 'caue_total')),
            $r['caue_minimo'],
            0.0001
        );

        $optimos = collect($r['filas'])
            ->where('optimo', true);

        $this->assertCount(1, $optimos);

        $this->assertSame(
            6,
            $optimos->first()['anio']
        );
    }

    // PRUEBA 9: Comparación antes de impuestos.
    public function test_comparacion_recomienda_alternativa_a(): void
    {
        $decision = $this->cargarEjemplo();

        $r = Comparacion::evaluar(
            $decision,
            false,
            'lr',
            true
        );

        $this->assertCount(3, $r['ranking']);

        $this->assertNotNull($r['recomendada']);

        $this->assertEquals(
            $this->alternativa('A')->id,
            $r['recomendada']['id']
        );

        $this->assertStringContainsString(
            'Alternativa A:',
            $r['ranking'][0]['nombre']
        );

        $this->assertStringContainsString(
            'Alternativa C:',
            $r['ranking'][1]['nombre']
        );

        $this->assertStringContainsString(
            'Alternativa B:',
            $r['ranking'][2]['nombre']
        );

        $this->assertTrue($r['provisional']);
    }

    // PRUEBA 10: Comparación después de impuestos.
    public function test_comparacion_despues_de_impuestos(): void
    {
        $decision = $this->cargarEjemplo();

        $r = Comparacion::evaluar(
            $decision,
            true,
            'lr',
            true
        );

        $this->assertNotNull($r['recomendada']);

        $this->assertEquals(
            $this->alternativa('A')->id,
            $r['recomendada']['id']
        );

        $this->assertEqualsWithDelta(
            371.37,
            $r['recomendada']['vpn'],
            0.01
        );

        $this->assertEqualsWithDelta(
            74.00,
            $r['recomendada']['caue'],
            0.01
        );
    }

    // PRUEBA 11: Ninguna alternativa rentable.
    public function test_comparacion_recomienda_no_invertir(): void
    {
        $decision = $this->cargarEjemplo();

        $decision->alternativas()->update([
            'beneficio_anual' => 0,
        ]);

        $r = Comparacion::evaluar(
            $decision->fresh(),
            false,
            'lr',
            true
        );

        $this->assertNull($r['recomendada']);

        foreach ($r['ranking'] as $alternativa) {

            $this->assertLessThan(
                0,
                $alternativa['caue']
            );
        }

        $this->actingAs($this->user)
            ->get(route('economia.dashboard'))
            ->assertOk()
            ->assertSee('No invertir');
    }

    // PRUEBA 12: Dashboard con datos provisionales.
    public function test_dashboard_muestra_recomendacion(): void
    {
        $this->cargarEjemplo();

        $this->actingAs($this->user)
            ->get(route('economia.dashboard'))
            ->assertOk()
            ->assertSee('Resumen de la inversión recomendada')
            ->assertSee('Alternativa A: estantes metálicos nuevos')
            ->assertSee('811.02')
            ->assertSee('25.78')
            ->assertSee('161.60')
            ->assertSee('1.193')
            ->assertSee('Provisional');
    }

    // PRUEBA 13: Dashboard sin datos económicos.
    public function test_dashboard_sin_alternativas(): void
    {
        $this->assertSame(
            0,
            Alternativa::count()
        );

        $this->actingAs($this->user)
            ->get(route('economia.dashboard'))
            ->assertOk()
            ->assertViewHas('numAlternativas', 0)
            ->assertViewHas('recomendada', null);
    }

    // PRUEBA 14: Recomendación dinámica.
    public function test_dashboard_actualiza_recomendacion(): void
    {
        $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $a->update([
            'beneficio_anual' => 0,
        ]);

        $response = $this->actingAs($this->user)
            ->get(route('economia.dashboard'));

        $response->assertOk();

        $recomendada = $response->viewData(
            'recomendada'
        );

        $this->assertNotNull($recomendada);

        $this->assertEquals(
            $this->alternativa('C')->id,
            $recomendada['id']
        );
    }

    // PRUEBA 15: Funcionamiento de las interfaces.
    public function test_pantallas_fase7_cargan(): void
    {
        $this->cargarEjemplo();

        $this->actingAs($this->user);

        $rutas = [
            'economia.indicadores',
            'economia.impuestos',
            'economia.vida-economica',
            'economia.reemplazo',
            'economia.comparacion',
        ];

        foreach ($rutas as $ruta) {

            $this->get(route($ruta))
                ->assertOk();
        }

        $this->get(route('economia.indicadores'))
            ->assertOk()
            ->assertSee('811.02');

        $this->get(route('economia.comparacion'))
            ->assertOk()
            ->assertSee('Alternativa A: estantes metálicos nuevos');
    }

    // PRUEBA 16: Conviene reemplazar el activo.
    public function test_conviene_reemplazar_activo(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $r = Reemplazo::evaluar(
            $a,
            $decision->i(),
            800,
            1000,
            4,
            0.15,
            0.08,
            0.15,
            0.08
        );

        $this->assertSame(
            'reemplazar',
            $r['decision']
        );

        $this->assertEqualsWithDelta(
            1240.00,
            $r['caue_defensor'],
            0.01
        );

        $this->assertEqualsWithDelta(
            978.30,
            $r['caue_retador'],
            0.01
        );

        $this->assertEqualsWithDelta(
            261.70,
            $r['ahorro_anual'],
            0.01
        );

        $this->assertGreaterThan(
            $r['caue_retador'],
            $r['caue_defensor']
        );

        $this->assertGreaterThan(
            0,
            $r['porcentaje_ahorro']
        );

        $this->assertTrue($r['provisional']);
    }

    // PRUEBA 17: Conviene conservar el activo.
    public function test_conviene_conservar_activo(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $r = Reemplazo::evaluar(
            $a,
            $decision->i(),
            800,
            300,
            4,
            0.15,
            0.08,
            0.15,
            0.08
        );

        $this->assertSame(
            'conservar',
            $r['decision']
        );

        $this->assertEqualsWithDelta(
            530.04,
            $r['caue_defensor'],
            0.01
        );

        $this->assertEqualsWithDelta(
            978.30,
            $r['caue_retador'],
            0.01
        );

        $this->assertEqualsWithDelta(
            -448.26,
            $r['ahorro_anual'],
            0.01
        );

        $this->assertLessThan(
            $r['caue_retador'],
            $r['caue_defensor']
        );

        $this->assertLessThan(
            0,
            $r['ahorro_anual']
        );
    }

    // PRUEBA 18: Indiferencia entre ambos activos.
    public function test_reemplazo_indiferente(): void
    {
        $decision = $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $r = Reemplazo::evaluar(
            $a,
            $decision->i(),
            1800,
            489.60,
            10,
            0.15,
            0.08,
            0.15,
            0.08
        );

        $this->assertSame(
            'indiferente',
            $r['decision']
        );

        $this->assertEqualsWithDelta(
            $r['caue_defensor'],
            $r['caue_retador'],
            0.01
        );

        $this->assertEqualsWithDelta(
            0,
            $r['ahorro_anual'],
            0.01
        );
    }

    // PRUEBA 19: Formulario de reemplazo.
    public function test_formulario_reemplazo_procesa_parametros(): void
    {
        $this->cargarEjemplo();

        $a = $this->alternativa('A');

        $parametros = [
            'alternativa' => $a->id,
            'valor_mercado' => 800,
            'costo_defensor' => 1000,
            'vida_restante' => 4,
            'perdida_defensor' => 15,
            'crecimiento_defensor' => 8,
            'perdida_retador' => 15,
            'crecimiento_retador' => 8,
        ];

        $this->actingAs($this->user);

        $response = $this->get(
            route('economia.reemplazo', $parametros)
        );

        $response->assertOk();

        $resultado = $response->viewData('resultado');

        $this->assertSame(
            'reemplazar',
            $resultado['decision']
        );

        // Cambiar el costo de operación del defensor.
        $parametros['costo_defensor'] = 300;

        $response = $this->get(
            route('economia.reemplazo', $parametros)
        );

        $response->assertOk();

        $resultado = $response->viewData('resultado');

        $this->assertSame(
            'conservar',
            $resultado['decision']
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
