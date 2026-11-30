@extends('layouts.modulo', ['modulo' => 'economia'])

@section('title', 'Verificación manual - Sistema Integrador')
@section('titulo_modulo', 'Verificación manual de resultados')

@section('modulo')

<div class="d-flex justify-content-end mb-3">

    <a href="{{ route('economia.verificacion.historial') }}"
       class="btn btn-outline-success">

        <i class="fa-solid fa-clock-rotate-left me-1"></i>

        Historial de verificaciones

    </a>

</div>

@if (session('verificacion_guardada'))

    <div class="alert alert-success">

        <i class="fa-solid fa-circle-check me-2"></i>

        {{ session('verificacion_guardada') }}

    </div>

@endif

{{-- MENSAJE INFORMATIVO --}}

<div class="alert alert-info">
    <i class="fa-solid fa-circle-info me-2"></i>

    Compare los resultados obtenidos mediante cálculos
    manuales independientes con los resultados generados
    automáticamente por el sistema.
</div>

@if ($calculo['provisional'])

    <div class="alert alert-warning">
        <i class="fa-solid fa-triangle-exclamation me-2"></i>

        Esta evaluación utiliza datos provisionales.
        La verificación definitiva deberá realizarse
        con información real de la empresa y sus evidencias.
    </div>

@endif

{{-- ERRORES DE VALIDACIÓN --}}

@if ($errors->any())

    <div class="alert alert-danger">

        <strong>Revise los siguientes datos:</strong>

        <ul class="mb-0 mt-2">

            @foreach ($errors->all() as $error)

                <li>{{ $error }}</li>

            @endforeach

        </ul>

    </div>

@endif

{{-- CONFIGURACIÓN DE LA EVALUACIÓN --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">
            <i class="fa-solid fa-sliders me-2"></i>
            Configuración de la evaluación
        </h5>

        <p class="text-body-secondary small">

            Decisión de inversión:
            <strong>{{ $decision->titulo }}</strong>

        </p>

        <form method="GET"
              action="{{ route('economia.verificacion') }}">

            <div class="row g-3">

                {{-- ALTERNATIVA --}}

                <div class="col-md-12">

                    <label class="form-label">
                        Alternativa de inversión
                    </label>

                    <select name="alternativa"
                            class="form-select">

                        @foreach ($alternativas as $a)

                            <option value="{{ $a->id }}"
                                @selected($alternativa->id == $a->id)>

                                {{ $a->nombre }}

                            </option>

                        @endforeach

                    </select>

                </div>

                {{-- TIPO DE EVALUACIÓN --}}

                <div class="col-md-6 col-xl-4">

                    <label class="form-label">
                        Tipo de evaluación
                    </label>

                    <select name="despues_impuestos"
                            class="form-select">

                        <option value="0"
                            @selected(! $despuesImpuestos)>

                            Antes de impuestos

                        </option>

                        <option value="1"
                            @selected($despuesImpuestos)>

                            Después de impuestos

                        </option>

                    </select>

                </div>

                {{-- MÉTODO DE DEPRECIACIÓN --}}

                <div class="col-md-6 col-xl-4">

                    <label class="form-label">
                        Método de depreciación
                    </label>

                    <select name="metodo"
                            class="form-select">

                        @foreach ($metodos as $clave => $nombre)

                            <option value="{{ $clave }}"
                                @selected($metodo === $clave)>

                                {{ $nombre }}

                            </option>

                        @endforeach

                    </select>

                </div>

                {{-- AÑO --}}

                <div class="col-md-6 col-xl-4">

                    <label class="form-label">
                        Año seleccionado
                    </label>

                    <input type="number"
                           name="anio"
                           class="form-control"
                           min="1"
                           value="{{ $anio }}"
                           required>

                    <div class="form-text">

                        Debe estar dentro de la vida útil
                        de la alternativa seleccionada.

                    </div>

                </div>

                {{-- ESCUDO FISCAL --}}

                <div class="col-md-6 col-xl-4">

                    <label class="form-label">
                        Aplicar escudo fiscal por pérdidas
                    </label>

                    <select name="escudo_fiscal"
                            class="form-select">

                        <option value="1"
                            @selected($escudoFiscal)>

                            Sí

                        </option>

                        <option value="0"
                            @selected(! $escudoFiscal)>

                            No

                        </option>

                    </select>

                </div>

                {{-- PÉRDIDA DE VALOR --}}

                <div class="col-md-6 col-xl-4">

                    <label class="form-label">
                        Pérdida anual de valor (%)
                    </label>

                    <input type="number"
                           name="perdida_valor"
                           class="form-control"
                           step="0.01"
                           min="0"
                           max="100"
                           value="{{ $perdidaValor }}"
                           required>

                </div>

                {{-- CRECIMIENTO DE COSTOS --}}

                <div class="col-md-6 col-xl-4">

                    <label class="form-label">
                        Crecimiento anual del costo (%)
                    </label>

                    <input type="number"
                           name="crecimiento_costo"
                           class="form-control"
                           step="0.01"
                           min="0"
                           max="100"
                           value="{{ $crecimientoCosto }}"
                           required>

                </div>

            </div>

            <div class="mt-4">

                <button type="submit"
                        class="btn btn-success">

                    <i class="fa-solid fa-calculator me-1"></i>
                    Actualizar evaluación

                </button>

            </div>

        </form>

    </div>

</div>

{{-- DATOS BASE PARA EL CÁLCULO MANUAL --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">

            <i class="fa-solid fa-database me-2"></i>
            Datos utilizados en la evaluación

        </h5>

        <div class="row g-3">

            @foreach ([
                'Inversión inicial' =>
                    '$'.number_format($calculo['datos']['inversion'], 2),

                'Vida útil' =>
                    $calculo['datos']['vida_util'].' años',

                'Valor de salvamento' =>
                    '$'.number_format($calculo['datos']['valor_salvamento'], 2),

                'Beneficio anual' =>
                    '$'.number_format($calculo['datos']['beneficio_anual'], 2),

                'Costo anual de operación' =>
                    '$'.number_format($calculo['datos']['costo_operacion'], 2),

                'Flujo anual antes de impuestos' =>
                    '$'.number_format($calculo['datos']['flujo_anual'], 2),

                'TMAR' =>
                    number_format($calculo['tmar'] * 100, 4).' %',

                'Tasa de ISR' =>
                    number_format($calculo['tasa_isr'] * 100, 2).' %',

                'Origen del costo' =>
                    $calculo['origen_costo'],

            ] as $nombre => $valor)

                <div class="col-md-6 col-xl-4">

                    <div class="border rounded-3 p-3 h-100">

                        <div class="text-body-secondary small mb-1">

                            {{ $nombre }}

                        </div>

                        <div class="fw-bold fs-5">

                            {{ $valor }}

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

        <div class="d-flex flex-wrap gap-2 mt-4">

            <a href="{{ route('economia.alternativas.show', $alternativa) }}"
               class="btn btn-outline-secondary">

                <i class="fa-solid fa-paperclip me-1"></i>
                Consultar alternativa y evidencias

            </a>

            <a href="{{ route('economia.decision.edit') }}"
               class="btn btn-outline-secondary">

                <i class="fa-solid fa-file-lines me-1"></i>
                Consultar fuentes de TMAR e ISR

            </a>

            @if ($alternativa->costeo)

                <a href="{{ route('contabilidad.costeos.show', $alternativa->costeo) }}"
                   class="btn btn-outline-secondary">

                    <i class="fa-solid fa-coins me-1"></i>
                    Consultar sistema de costos

                </a>

            @endif

        </div>

    </div>

</div>

{{-- FORMULARIO DE VERIFICACIÓN --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">

            <i class="fa-solid fa-list-check me-2"></i>
            Verificación cruzada de resultados

        </h5>

        <div class="alert alert-secondary small">

            <strong>Alternativa:</strong>
            {{ $alternativa->nombre }}

            <br>

            <strong>Indicadores económicos:</strong>
            {{ $despuesImpuestos
                ? 'Después de impuestos'
                : 'Antes de impuestos' }}

            <br>

            <strong>Depreciación:</strong>
            {{ $calculo['nombre_metodo'] }}

            · Año {{ $anio }}

            <br>

            <strong>Nota:</strong>
            El FEDI siempre corresponde a la evaluación
            después de impuestos. La vida económica
            corresponde a una proyección antes de impuestos.

        </div>

        <form method="POST"
              action="{{ route('economia.verificacion.comparar') }}">

            @csrf

            {{-- CONSERVAR LOS PARÁMETROS DE LA EVALUACIÓN --}}

            <input type="hidden"
                   name="alternativa"
                   value="{{ $alternativa->id }}">

            <input type="hidden"
                   name="despues_impuestos"
                   value="{{ $despuesImpuestos ? 1 : 0 }}">

            <input type="hidden"
                   name="metodo"
                   value="{{ $metodo }}">

            <input type="hidden"
                   name="anio"
                   value="{{ $anio }}">

            <input type="hidden"
                   name="escudo_fiscal"
                   value="{{ $escudoFiscal ? 1 : 0 }}">

            <input type="hidden"
                   name="perdida_valor"
                   value="{{ $perdidaValor }}">

            <input type="hidden"
                   name="crecimiento_costo"
                   value="{{ $crecimientoCosto }}">

            <div class="table-responsive">

                <table class="table table-hover align-middle">

                    <thead>

                        <tr>

                            <th>Indicador</th>

                            <th class="text-end">
                                Sistema
                            </th>

                            <th style="min-width: 145px;">
                                Cálculo manual
                            </th>

                            <th class="text-end">
                                Diferencia
                            </th>

                            <th class="text-end">
                                Error relativo
                            </th>

                            <th class="text-end">
                                Tolerancia
                            </th>

                            <th>Estado</th>

                        </tr>

                    </thead>

                    <tbody>

                        @foreach ($verificacion['filas'] as $fila)

                            <tr>

                                {{-- NOMBRE --}}

                                <td class="fw-semibold">

                                    {{ $fila['nombre'] }}

                                    @if ($fila['unidad'])

                                        <div class="small text-body-secondary">

                                            Unidad: {{ $fila['unidad'] }}

                                        </div>

                                    @endif

                                </td>

                                {{-- VALOR DEL SISTEMA --}}

                                <td class="text-end font-monospace text-nowrap">

                                    {{ $fila['sistema'] !== null
                                        ? number_format(
                                            $fila['sistema'],
                                            $fila['decimales']
                                        )
                                        : 'N/D' }}

                                </td>

                                {{-- VALOR MANUAL --}}

                                <td>

                                    <input type="number"
                                           name="manual[{{ $fila['clave'] }}]"
                                           class="form-control form-control-sm"
                                           step="{{ $fila['clave'] === 'vida_economica' ? '1' : 'any' }}"
                                           value="{{ old('manual.'.$fila['clave'], $manual[$fila['clave']] ?? '') }}"
                                           placeholder="Ingresar"
                                           @if ($fila['clave'] === 'vida_economica')
                                               min="1"
                                           @endif
                                           @disabled($fila['sistema'] === null)>

                                </td>

                                {{-- DIFERENCIA ABSOLUTA --}}

                                <td class="text-end font-monospace">

                                    {{ $fila['diferencia'] !== null
                                        ? number_format(
                                            $fila['diferencia'],
                                            6
                                        )
                                        : '—' }}

                                </td>

                                {{-- ERROR RELATIVO --}}

                                <td class="text-end font-monospace text-nowrap">

                                    {{ $fila['error_relativo'] !== null
                                        ? number_format(
                                            $fila['error_relativo'],
                                            4
                                        ).' %'
                                        : '—' }}

                                </td>

                                {{-- TOLERANCIA --}}

                                <td class="text-end font-monospace">

                                    {{ number_format(
                                        $fila['tolerancia'],
                                        $fila['decimales']
                                    ) }}

                                </td>

                                {{-- ESTADO --}}

                                <td>

                                    @switch($fila['estado'])

                                        @case('coincide')

                                            <span class="badge text-bg-success">

                                                <i class="fa-solid fa-check me-1"></i>
                                                Coincide

                                            </span>

                                            @break

                                        @case('difiere')

                                            <span class="badge text-bg-danger">

                                                <i class="fa-solid fa-xmark me-1"></i>
                                                Difiere

                                            </span>

                                            @break

                                        @case('no_disponible')

                                            <span class="badge text-bg-secondary">

                                                No disponible

                                            </span>

                                            @break

                                        @case('invalido')

                                            <span class="badge text-bg-danger">

                                                Inválido

                                            </span>

                                            @break

                                        @default

                                            <span class="badge text-bg-warning">

                                                Pendiente

                                            </span>

                                    @endswitch

                                </td>

                            </tr>

                        @endforeach

                    </tbody>

                </table>

            </div>

            <div class="small text-body-secondary mb-3">

                La diferencia se calcula utilizando la precisión
                interna del sistema. Los valores presentados
                en la tabla están redondeados.

            </div>

        {{-- OBSERVACIONES DEL RESPONSABLE --}}

        <div class="mb-4">

            <label for="observaciones"
                class="form-label fw-semibold">

                <i class="fa-solid fa-pen-to-square me-1"></i>

                Observaciones de la verificación

            </label>

            <textarea id="observaciones"
                    name="observaciones"
                    class="form-control"
                    rows="4"
                    maxlength="2000"
                    placeholder="Describa el procedimiento manual, las fuentes utilizadas o las diferencias encontradas.">{{ old('observaciones', request('observaciones', '')) }}</textarea>

            <div class="form-text">

                Puede incluir referencias a hojas de cálculo,
                procedimientos manuales y números de anexos.

            </div>

        </div>


            <div class="d-flex flex-wrap gap-2">

                <button type="submit"
                        class="btn btn-success">

                    <i class="fa-solid fa-list-check me-1"></i>
                    Verificar resultados

                </button>

            @if ($verificacion['completa'])

                <button type="submit"
                        formaction="{{ route('economia.verificacion.guardar') }}"
                        class="btn btn-primary">

                    <i class="fa-solid fa-floppy-disk me-1"></i>

                    Guardar verificación

                </button>

            @endif


                <a href="{{ route('economia.verificacion', [
                    'alternativa' => $alternativa->id,
                    'despues_impuestos' => $despuesImpuestos ? 1 : 0,
                    'metodo' => $metodo,
                    'anio' => $anio,
                    'escudo_fiscal' => $escudoFiscal ? 1 : 0,
                    'perdida_valor' => $perdidaValor,
                    'crecimiento_costo' => $crecimientoCosto,
                ]) }}"
                   class="btn btn-outline-secondary">

                    <i class="fa-solid fa-eraser me-1"></i>
                    Limpiar valores manuales

                </a>

            </div>

        </form>

    </div>

</div>

{{-- RESUMEN DE LA VERIFICACIÓN --}}

<div class="card border-0 shadow-sm rounded-4 mb-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-4">

            <i class="fa-solid fa-chart-pie me-2"></i>
            Resumen de la verificación

        </h5>

        <div class="row g-3 mb-4">

            @foreach ([
                [
                    'nombre' => 'Coincidentes',
                    'valor' => $verificacion['coincidentes'],
                    'color' => 'text-success-emphasis',
                ],
                [
                    'nombre' => 'Diferentes',
                    'valor' => $verificacion['diferentes'],
                    'color' => 'text-danger-emphasis',
                ],
                [
                    'nombre' => 'Pendientes',
                    'valor' => $verificacion['pendientes'],
                    'color' => 'text-warning-emphasis',
                ],
                [
                    'nombre' => 'No disponibles',
                    'valor' => $verificacion['no_disponibles'],
                    'color' => 'text-body-secondary',
                ],
                [
                    'nombre' => 'Inválidos',
                    'valor' => $verificacion['invalidos'],
                    'color' => 'text-danger-emphasis',
                ],
                [
                    'nombre' => 'Indicadores evaluados',
                    'valor' => $verificacion['evaluados'],
                    'color' => 'text-body',
                ],
            ] as $tarjeta)

                <div class="col-6 col-md-4 col-xl-2">

                    <div class="border rounded-3 p-3 h-100">

                        <div class="small text-body-secondary">

                            {{ $tarjeta['nombre'] }}

                        </div>

                        <div class="fs-2 fw-bold {{ $tarjeta['color'] }}">

                            {{ $tarjeta['valor'] }}

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

        <div class="d-flex justify-content-between mb-2">

            <span class="fw-semibold">
                Porcentaje de coincidencia
            </span>

            <strong>

                {{ number_format($verificacion['porcentaje'], 2) }} %

            </strong>

        </div>

        <div class="progress mb-4"
             style="height: 18px;">

            <div class="progress-bar bg-success"
                 role="progressbar"
                 style="width: {{ $verificacion['porcentaje'] }}%;"
                 aria-valuenow="{{ $verificacion['porcentaje'] }}"
                 aria-valuemin="0"
                 aria-valuemax="100">

            </div>

        </div>

        @if ($verificacion['coinciden_todos'])

            <div class="alert alert-success mb-0">

                <i class="fa-solid fa-circle-check me-2"></i>

                <strong>Verificación exitosa.</strong>

                Todos los indicadores aplicables coinciden
                dentro de las tolerancias establecidas.

                @if ($calculo['provisional'])

                    Los resultados corresponden
                    a una evaluación provisional.

                @endif

            </div>

        @elseif ($verificacion['diferentes'] > 0)

            <div class="alert alert-danger mb-0">

                <i class="fa-solid fa-circle-exclamation me-2"></i>

                Se encontraron diferencias superiores a
                las tolerancias establecidas. Revise las
                fórmulas, los datos utilizados y el redondeo.

            </div>

        @elseif ($verificacion['invalidos'] > 0)

            <div class="alert alert-danger mb-0">

                Existen valores inválidos que deben corregirse.

            </div>

        @else

            <div class="alert alert-warning mb-0">

                La verificación todavía está incompleta.
                Ingrese los resultados obtenidos manualmente.

            </div>

        @endif

    </div>

</div>

{{-- METODOLOGÍA DE VERIFICACIÓN --}}

<div class="card border-0 shadow-sm rounded-4">

    <div class="card-body p-4">

        <h5 class="fw-bold mb-3">

            <i class="fa-solid fa-book me-2"></i>
            Metodología de verificación

        </h5>

        <p>

            La diferencia absoluta corresponde al valor
            absoluto de la resta entre el resultado
            automático y el resultado manual.

        </p>

        <div class="border rounded-3 p-3 mb-3 font-monospace">

            Diferencia = | Sistema - Manual |

        </div>

        <p>

            El error relativo expresa la diferencia
            como porcentaje del valor absoluto
            calculado por el sistema.

        </p>

        <div class="border rounded-3 p-3 mb-3 font-monospace">

            Error relativo = (Diferencia / |Sistema|) × 100

        </div>

        <p class="small text-body-secondary">

            Cuando el resultado del sistema es cero,
            el error relativo no se encuentra definido.
            La coincidencia se evalúa mediante
            la diferencia absoluta y la tolerancia.

        </p>

        <p class="mb-0">

            Los cálculos manuales deben respaldarse
            con sus procedimientos, documentos y evidencias.
            Esta pantalla comprueba coincidencias numéricas,
            pero no certifica por sí sola la autenticidad
            de los datos utilizados.

        </p>

    </div>

</div>

@endsection
