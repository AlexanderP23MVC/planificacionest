<?php
require '../auth_check.php';
require '../conexion.php';

// Fetch data for cuadro 1 only if there is preloaded data for the selected month
$selected_mes = isset($_POST['mes']) ? $_POST['mes'] : 'SEPTIEMBRE';
$cuadro1_data = [];

// Check if there is data for the selected month
$check_stmt = $conn->prepare("SELECT COUNT(*) as count FROM capacitacion WHERE mes = ?");
$check_stmt->bind_param("s", $selected_mes);
$check_stmt->execute();
$check_result = $check_stmt->get_result();
$count_row = $check_result->fetch_assoc();
$check_stmt->close();

if ($count_row['count'] > 0) {
    // Fetch data only if there is preloaded data
    $stmt = $conn->prepare("SELECT nombre_programa, tipo_formacion, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana FROM capacitacion WHERE mes = ? LIMIT 9");
    $stmt->bind_param("s", $selected_mes);
    $stmt->execute();
    $result = $stmt->get_result();
    while ($row = $result->fetch_assoc()) {
        $cuadro1_data[] = $row;
    }
    $stmt->close();
}

// Fetch data for cuadro 2 only if there is preloaded data for the selected month
$cuadro2_data = [];

// Check if there is data for the selected month in capacitacion2
$check_stmt2 = $conn->prepare("SELECT COUNT(*) as count FROM capacitacion2 WHERE mes = ?");
$check_stmt2->bind_param("s", $selected_mes);
$check_stmt2->execute();
$check_result2 = $check_stmt2->get_result();
$count_row2 = $check_result2->fetch_assoc();
$check_stmt2->close();

if ($count_row2['count'] > 0) {
    // Fetch data only if there is preloaded data for the selected month
    $stmt2 = $conn->prepare("SELECT actividades, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana FROM capacitacion2 WHERE mes = ? LIMIT 12");
    $stmt2->bind_param("s", $selected_mes);
    $stmt2->execute();
    $result2 = $stmt2->get_result();
    while ($row2 = $result2->fetch_assoc()) {
        $cuadro2_data[] = $row2;
    }
    $stmt2->close();
}
?>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <title>Cuadro N°1. Programas formativos</title>
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <style>
    :root{
      --bg:#eef5fa;
      --grid:#e0e8ef;
      --line:#d6dfe8;
      --text:#1f2d3a;
      --muted:#6b7a86;
      --header-bg:#dfeaf2;
    }

    body{
      margin:0;
      font-family: "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
      background: white;
      color:var(--text);
      -webkit-font-smoothing:antialiased;
    }

    .slide {
      max-width:1200px;
      margin:24px auto;
      padding:20px;
      box-sizing:border-box;
    }

    .title {
      text-align:center;
      font-weight:600;
      font-size:18px;
      color:var(--muted);
      margin-bottom:10px;
    }

    .panel {
      background: linear-gradient(#ffffff, #fbfdff);
      border: 1px solid var(--line);
      border-radius:4px;
      padding:12px;
      box-shadow: 0 1px 0 rgba(0,0,0,0.03);
    }

    table.programs {
      width:100%;
      border-collapse:collapse;
      table-layout:fixed;
      font-size:12px;
      color:var(--text);
    }

    /* header rows */
    thead th {
      border:1px solid var(--line);
      background: var(--header-bg);
      padding:8px 6px;
      font-weight:600;
      text-align:center;
      color:var(--muted);
    }

    thead th.group {
      background:var(--bg);
      font-weight:600;
      padding:6px;
    }

    /* body rows */
    tbody td {
      border:1px solid var(--grid);
      padding:8px 6px;
      vertical-align:middle;
      background: #fff;
    }

    tbody tr:nth-child(odd) td {
      background: #fbfdff;
    }

    .col-name { width: 30%; text-align:left; padding-left:12px; }
    .col-type { width: 20%; text-align:left; padding-left:12px; }
    .col-week { width: 10%; text-align:center; }

    /* small caption row above weeks */
    .month-header {
      text-align:center;
      font-weight:700;
      color:var(--muted);
      font-size:11px;
      background:transparent;
      border:none;
      padding:6px 0;
    }

    input[type="text"] {
      width: 100%;
      border: none;
      background: transparent;
      padding: 0;
      margin: 0;
      font-size: inherit;
      color: inherit;
      box-sizing: border-box;
    }

    .message {
      padding: 10px;
      margin: 10px 0;
      border-radius: 4px;
      font-weight: bold;
      text-align: center;
    }

    .success {
      background-color: #d4edda;
      color: #155724;
      border: 1px solid #c3e6cb;
    }

    .error {
      background-color: #f8d7da;
      color: #721c24;
      border: 1px solid #f5c6cb;
    }

    /* responsive */
    @media(max-width:800px){
      .col-name { width: 40%; }
      .col-type { width: 30%; }
      .col-week { width: 6%; font-size:11px; padding:6px; }
      thead th { font-size:11px; padding:6px; }
    }
  </style>
</head>
<body>
    <!-- Header -->
    <header class="dashboard-header" style="background: #dfeaf2; padding: 10px;">
        <div class="header-content" style="display: flex; justify-content: space-between; align-items: center; max-width: 1200px; margin: 0 auto;">
            <div class="logo-container" style="display: flex; align-items: center;">
                <img src="../logoigt.png" alt="Logo IGT" class="header-logo" style="height: 40px; margin-right: 10px;">
                <h1 style="margin: 0; font-size: 18px; color: #1f2d3a;">Sistema de Planificación</h1>
            </div>
            <div class="user-info" style="font-size: 14px; color: #1f2d3a;">
                <span>Bienvenido, <?php echo $_SESSION['nombre']; ?></span>
                <a href="../logout.php" style="margin-left: 15px;">Cerrar Sesión</a>
                <?php if ($_SESSION['rol'] == 'administrador'): ?>
                    | <a href="../dashboard.php" style="margin-left: 10px;">Dashboard</a>
                <?php endif; ?>
            </div>
        </div>
    </header>
  <div class="slide">
    <div class="title">Cuadro N°1. Programas formativos</div>

    <form method="post" action="" id="form-mes">
      <input type="hidden" name="change_mes" value="1">
      <select name="mes" onchange="this.form.submit()" style="width:100%; border:none; background:transparent; font-weight:600; color:var(--muted); text-align:center;">
        <option value="ENERO" <?php if ($selected_mes == 'ENERO') echo 'selected'; ?>>ENERO</option>
        <option value="FEBRERO" <?php if ($selected_mes == 'FEBRERO') echo 'selected'; ?>>FEBRERO</option>
        <option value="MARZO" <?php if ($selected_mes == 'MARZO') echo 'selected'; ?>>MARZO</option>
        <option value="ABRIL" <?php if ($selected_mes == 'ABRIL') echo 'selected'; ?>>ABRIL</option>
        <option value="MAYO" <?php if ($selected_mes == 'MAYO') echo 'selected'; ?>>MAYO</option>
        <option value="JUNIO" <?php if ($selected_mes == 'JUNIO') echo 'selected'; ?>>JUNIO</option>
        <option value="JULIO" <?php if ($selected_mes == 'JULIO') echo 'selected'; ?>>JULIO</option>
        <option value="AGOSTO" <?php if ($selected_mes == 'AGOSTO') echo 'selected'; ?>>AGOSTO</option>
        <option value="SEPTIEMBRE" <?php if ($selected_mes == 'SEPTIEMBRE') echo 'selected'; ?>>SEPTIEMBRE</option>
        <option value="OCTUBRE" <?php if ($selected_mes == 'OCTUBRE') echo 'selected'; ?>>OCTUBRE</option>
        <option value="NOVIEMBRE" <?php if ($selected_mes == 'NOVIEMBRE') echo 'selected'; ?>>NOVIEMBRE</option>
        <option value="DICIEMBRE" <?php if ($selected_mes == 'DICIEMBRE') echo 'selected'; ?>>DICIEMBRE</option>
      </select>
    </form>

    <form method="post" action="proceso_capacitacion.php" id="form-cuadro1">
      <input type="hidden" name="cuadro" value="1">
      <input type="hidden" name="mes" value="<?php echo htmlspecialchars($selected_mes); ?>">
      <div class="panel" role="region" aria-label="Cuadro N°1 Programas formativos">
        <table class="programs" aria-describedby="table-desc">
          <caption id="table-desc" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">
            Plantilla: complete el nombre del programa y tipo de formación, marque las semanas en el mes correspondiente.
          </caption>

          <thead>
            <tr>
              <th rowspan="2" class="col-name">Nombre del programa</th>
              <th rowspan="2" class="col-type">Tipo de formación</th>
              <th colspan="5" class="group">
                <?php echo $selected_mes; ?>
              </th>
            </tr>
            <tr>
              <th class="col-week">primera_semana</th>
              <th class="col-week">segunda_semana</th>
              <th class="col-week">tercera_semana</th>
              <th class="col-week">cuarta_semana</th>
              <th class="col-week">quinta_semana</th>
            </tr>
          </thead>

          <tbody>
            <?php
            $count = count($cuadro1_data);
            for ($i = 0; $i < 9; $i++) {
                $row = $i < $count ? $cuadro1_data[$i] : null;
                $nombre = $row ? htmlspecialchars($row['nombre_programa']) : '';
                $tipo = $row ? htmlspecialchars($row['tipo_formacion']) : '';
                $p1 = $row ? htmlspecialchars($row['primera_semana']) : '';
                $p2 = $row ? htmlspecialchars($row['segunda_semana']) : '';
                $p3 = $row ? htmlspecialchars($row['tercera_semana']) : '';
                $p4 = $row ? htmlspecialchars($row['cuarta_semana']) : '';
                $p5 = $row ? htmlspecialchars($row['quinta_semana']) : '';
                echo "<tr>
                  <td class='col-name'><input type='text' name='nombre_programa[]' value='$nombre'></td>
                  <td class='col-type'><input type='text' name='tipo_formacion[]' value='$tipo'></td>
                  <td class='col-week'><input type='text' name='primera_semana[]' value='$p1'></td>
                  <td class='col-week'><input type='text' name='segunda_semana[]' value='$p2'></td>
                  <td class='col-week'><input type='text' name='tercera_semana[]' value='$p3'></td>
                  <td class='col-week'><input type='text' name='cuarta_semana[]' value='$p4'></td>
                  <td class='col-week'><input type='text' name='quinta_semana[]' value='$p5'></td>
                </tr>";
            }
            ?>
          </tbody>
        </table>
        <br>
        <input type="submit" name="submit_cuadro1" value="Enviar Cuadro 1" <?php if (isset($_SESSION['cuadro1_locked'])) echo 'disabled'; ?>>
        <?php if (isset($_GET['success_cuadro1']) && $_GET['success_cuadro1'] == '1') { echo '<p>Cuadro 1 enviado con éxito.</p>'; } ?>
        <?php if (isset($_GET['error_cuadro1']) && $_GET['error_cuadro1'] == '1') { echo '<p>Error al enviar Cuadro 1.</p>'; } ?>
      </div>
    </form>
  </div>

  <form method="post" action="proceso_capacitacion.php" id="form-cuadro2">
    <input type="hidden" name="cuadro" value="2">
    <input type="hidden" name="mes" value="<?php echo htmlspecialchars($selected_mes); ?>">
    <!-- Cuadro N°2: Metas de la acción formativa -->
    <div class="slide" style="margin-top:18px;">
      <div class="title">Cuadro N°2. Metas de la acción formativa</div>
      <div class="panel" role="region" aria-label="Cuadro N°2 Metas de la acción formativa">
        <table class="programs" aria-describedby="table-desc-2">
          <caption id="table-desc-2" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">
            Plantilla: listar actividades/metas y marcar las semanas en las que se realizarán.
          </caption>
          <thead>
            <tr>
              <th rowspan="2" class="col-name">Actividades (Metas)</th>
              <th colspan="5" class="group">
                <select onchange="changeMes(this.value)" style="width:100%; border:none; background:transparent; font-weight:600; color:var(--muted); text-align:center;">
                  <option value="ENERO" <?php if ($selected_mes == 'ENERO') echo 'selected'; ?>>ENERO</option>
                  <option value="FEBRERO" <?php if ($selected_mes == 'FEBRERO') echo 'selected'; ?>>FEBRERO</option>
                  <option value="MARZO" <?php if ($selected_mes == 'MARZO') echo 'selected'; ?>>MARZO</option>
                  <option value="ABRIL" <?php if ($selected_mes == 'ABRIL') echo 'selected'; ?>>ABRIL</option>
                  <option value="MAYO" <?php if ($selected_mes == 'MAYO') echo 'selected'; ?>>MAYO</option>
                  <option value="JUNIO" <?php if ($selected_mes == 'JUNIO') echo 'selected'; ?>>JUNIO</option>
                  <option value="JULIO" <?php if ($selected_mes == 'JULIO') echo 'selected'; ?>>JULIO</option>
                  <option value="AGOSTO" <?php if ($selected_mes == 'AGOSTO') echo 'selected'; ?>>AGOSTO</option>
                  <option value="SEPTIEMBRE" <?php if ($selected_mes == 'SEPTIEMBRE') echo 'selected'; ?>>SEPTIEMBRE</option>
                  <option value="OCTUBRE" <?php if ($selected_mes == 'OCTUBRE') echo 'selected'; ?>>OCTUBRE</option>
                  <option value="NOVIEMBRE" <?php if ($selected_mes == 'NOVIEMBRE') echo 'selected'; ?>>NOVIEMBRE</option>
                  <option value="DICIEMBRE" <?php if ($selected_mes == 'DICIEMBRE') echo 'selected'; ?>>DICIEMBRE</option>
                </select>
              </th>
            </tr>
            <tr>
              <th class="col-week">primera_semana</th>
              <th class="col-week">segunda_semana</th>
              <th class="col-week">tercera_semana</th>
              <th class="col-week">cuarta_semana</th>
              <th class="col-week">quinta_semana</th>
            </tr>
          </thead>
          <tbody>
            <?php
            $count2 = count($cuadro2_data);
            for ($i = 0; $i < 12; $i++) {
                $row2 = $i < $count2 ? $cuadro2_data[$i] : null;
                $actividad = $row2 ? htmlspecialchars($row2['actividades']) : '';
                $p1 = $row2 ? htmlspecialchars($row2['primera_semana']) : '';
                $p2 = $row2 ? htmlspecialchars($row2['segunda_semana']) : '';
                $p3 = $row2 ? htmlspecialchars($row2['tercera_semana']) : '';
                $p4 = $row2 ? htmlspecialchars($row2['cuarta_semana']) : '';
                $p5 = $row2 ? htmlspecialchars($row2['quinta_semana']) : '';
                echo "<tr>
                  <td class='col-name'><input type='text' name='actividad[]' value='$actividad'></td>
                  <td class='col-week'><input type='text' name='primera_semana[]' value='$p1'></td>
                  <td class='col-week'><input type='text' name='segunda_semana[]' value='$p2'></td>
                  <td class='col-week'><input type='text' name='tercera_semana[]' value='$p3'></td>
                  <td class='col-week'><input type='text' name='cuarta_semana[]' value='$p4'></td>
                  <td class='col-week'><input type='text' name='quinta_semana[]' value='$p5'></td>
                </tr>";
            }
            ?>
          </tbody>
        </table>
        <br>
        <input type="submit" name="submit_cuadro2" value="Enviar Cuadro 2" <?php if (isset($_SESSION['cuadro2_locked'])) echo 'disabled'; ?>>
        <?php if (isset($_GET['success_cuadro2']) && $_GET['success_cuadro2'] == '1') { echo '<p>Cuadro 2 enviado con éxito.</p>'; } ?>
        <?php if (isset($_GET['error_cuadro2']) && $_GET['error_cuadro2'] == '1') { echo '<p>Error al enviar Cuadro 2.</p>'; } ?>
      </div>
    </div>
  </form>

  <script>
    function changeMes(value) {
      document.getElementById('form-mes').mes.value = value;
      document.getElementById('form-mes').submit();
    }

    // Global Enter navigation: delegated handler so it works for all current and future tables
    document.addEventListener('keydown', function(e){
      if (e.key === 'Enter' && e.target && e.target.isContentEditable) {
        e.preventDefault();
        const all = Array.from(document.querySelectorAll('.programs [contenteditable]'));
        const idx = all.indexOf(e.target);
        const next = all[idx + 1] || all[0];
        if(next) next.focus();
      }
    });
  </script>
  
  <form method="post" action="proceso_capacitacion.php" id="form-cuadro3">
    <input type="hidden" name="cuadro" value="3">
    <!-- Cuadro N°3: Fecha / Descripción -->
    <div class="slide" style="margin-top:18px;">
     <div class="title">Cuadro N°3. Otras actividades / Descripción</div>
      <div class="panel" role="region" aria-label="Cuadro N°3 Fecha y descripcion">
        <table class="programs" aria-describedby="table-desc-3">
          <caption id="table-desc-3" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">
            Plantilla: anotar fecha y descripción de actividades adicionales.
          </caption>
          <thead>
            <tr>
              <th class="col-week">Fecha</th>
              <th class="col-name">Descripción</th>
            </tr>
          </thead>
          <tbody>
            <!-- 14 filas -->
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
            <tr>
              <td class="col-week"><input type="text" name="fecha[]"></td>
              <td class="col-name"><input type="text" name="descripcion[]"></td>
            </tr>
          </tbody>
        </table>
        <br>
        <input type="submit" name="submit_cuadro3" value="Enviar Cuadro 3" <?php if (isset($_SESSION['cuadro3_locked'])) echo 'disabled'; ?>>
      </div>
    </div>
  </form>
  
  <form method="post" action="proceso_capacitacion.php" id="form-cuadro4">
    <input type="hidden" name="cuadro" value="4">
    <!-- Cuadro N°4: Capacitaciones realizadas por la Oficina de Formación y Capacitación Técnica -->
    <div class="slide" style="margin-top:18px;">
      <div class="title">Cuadro N°4. Capacitaciones realizadas por la Oficina de Formación y Capacitación Técnica</div>
      <div class="panel" role="region" aria-label="Cuadro N°4 Capacitaciones realizadas">
        <table class="programs" aria-describedby="table-desc-4">
          <caption id="table-desc-4" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">
            Registre las capacitaciones realizadas con datos principales, duración y población alcanzada.
          </caption>
          <thead>
            <tr>
              <th rowspan="2">N°</th>
              <th rowspan="2">Fecha Inicio</th>
              <th rowspan="2">Nombre del Curso</th>
              <th rowspan="2">Nombre del Módulo</th>
              <th rowspan="2">Tipo Actividad / Metodología</th>
              <th rowspan="2">Lugar de la Actividad (Estado / Municipio / Parroquia)</th>
              <th rowspan="2">Duración (Horas)</th>
              <th colspan="3">Alcance / Población</th>
              <th rowspan="2">Fecha Culminación</th>
              <th colspan="3">Participantes Formados / Capacitados</th>
            </tr>
            <tr>
              <th>Masculino</th>
              <th>Femenino</th>
              <th>Total</th>
              <th>Masculino</th>
              <th>Femenino</th>
              <th>Total</th>
            </tr>
          </thead>
          <tbody>
            <!-- 10 filas -->
            <!-- Row template: N, FechaInicio, Curso, Modulo, Tipo, Lugar, Dur, AlcMas, AlcFem, AlcTot, FechaC, PartMas, PartFem, PartTot -->
            <tr>
              <td>1</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>2</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>3</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>4</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>5</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>6</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>7</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>8</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>9</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
            <tr>
              <td>10</td>
              <td><input type="text" name="fecha_inicio[]"></td>
              <td><input type="text" name="nombre_curso[]"></td>
              <td><input type="text" name="nombre_modulo[]"></td>
              <td><input type="text" name="tipo_metodologia[]"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="duracion[]"></td>
              <td><input type="text" name="alc_masculino[]"></td>
              <td><input type="text" name="alc_femenino[]"></td>
              <td><input type="text" name="alc_total[]"></td>
              <td><input type="text" name="fecha_culminacion[]"></td>
              <td><input type="text" name="part_masculino[]"></td>
              <td><input type="text" name="part_femenino[]"></td>
              <td><input type="text" name="part_total[]"></td>
            </tr>
          </tbody>
          <tfoot>
            <tr>
              <td colspan="6" style="text-align:right;font-weight:600;">Total</td>
              <td><input type="text" name="total_duracion"></td>
              <td><input type="text" name="total_alc_masculino" value="0"></td>
              <td><input type="text" name="total_alc_femenino" value="0"></td>
              <td><input type="text" name="total_alc_total" value="0"></td>
              <td></td>
              <td><input type="text" name="total_part_masculino" value="0"></td>
              <td><input type="text" name="total_part_femenino" value="0"></td>
              <td><input type="text" name="total_part_total" value="0"></td>
            </tr>
          </tfoot>
        </table>
        <br>
        <input type="submit" name="submit_cuadro4" value="Enviar Cuadro 4" <?php if (isset($_SESSION['cuadro4_locked'])) echo 'disabled'; ?>>
        <?php if (isset($_GET['success_cuadro4']) && $_GET['success_cuadro4'] == '1') { echo '<p>Cuadro 4 enviado con éxito.</p>'; } ?>
        <?php if (isset($_GET['error_cuadro4']) && $_GET['error_cuadro4'] == '1') { echo '<p>Error al enviar Cuadro 4.</p>'; } ?>
      </div>
    </div>
  </form>

  <form method="post" action="proceso_capacitacion.php" id="form-cuadro5">
    <input type="hidden" name="cuadro" value="5">
    <!-- Cuadro N°5: Logros o resultados alcanzados (convertido desde diapositiva5.png) -->
    <div class="slide" style="margin-top:18px;">
      <div class="title">Cuadro N°5. Logros o resultados alcanzados</div>
      <div class="panel" role="region" aria-label="Cuadro N°5 Logros o resultados alcanzados">
        <table class="programs" aria-describedby="table-desc-5">
          <caption id="table-desc-5" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">
            Describa los logros o resultados alcanzados durante la ejecución de las acciones formativas.
          </caption>
          <thead>
            <tr>
              <th style="text-align:center;">Logros o resultados alcanzados</th>
            </tr>
          </thead>
          <tbody>
            <!-- Crear 8 filas finas para anotaciones breves -->
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <tr><td><input type="text" name="logro[]"></td></tr>
            <!-- fila inferior con pequeñas celdas (por ejemplo, indicadores o notas cortas) -->
            <tr>
              <td>
                <table style="width:100%;border-collapse:collapse;">
                  <tr>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                    <td style="border:none;padding:6px;"><input type="text" name="indicador[]"></td>
                  </tr>
                </table>
              </td>
            </tr>
          </tbody>
        </table>
        <br>
        <input type="submit" name="submit_cuadro5" value="Enviar Cuadro 5" <?php if (isset($_SESSION['cuadro5_locked'])) echo 'disabled'; ?>>
        <?php if (isset($_GET['success_cuadro5']) && $_GET['success_cuadro5'] == '1') { echo '<p>Cuadro 5 enviado con éxito.</p>'; } ?>
        <?php if (isset($_GET['error_cuadro5']) && $_GET['error_cuadro5'] == '1') { echo '<p>Error al enviar Cuadro 5.</p>'; } ?>
      </div>
    </div>
  </form>


  <form method="post" action="proceso_capacitacion.php" id="form-cuadro6">
    <input type="hidden" name="cuadro" value="6">
    <!-- Cuadro N°6: Jornadas y/o talleres realizados por la Oficina de Atención al Ciudadano -->
    <div class="slide" style="margin-top:18px;">
      <div class="title">Cuadro N°6. Jornadas y/o talleres realizados por la Oficina de Atención al Ciudadano</div>
      <div class="panel" role="region" aria-label="Cuadro N°6 Jornadas y talleres">
        <table class="programs" aria-describedby="table-desc-6">
          <caption id="table-desc-6" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">Registre las jornadas y talleres: lugar, alcance y descripción breve.</caption>
          <thead>
              <tr>
                <th rowspan="2">Estado</th>
                <th rowspan="2">Mes</th>
                <th rowspan="2">Semana</th>
                <th rowspan="2">Día</th>
                <th rowspan="2">Nombre de la Jornada/Taller</th>
                <th colspan="3">Personas atendidas</th>
                <th rowspan="2">Lugar de la Actividad (Estado / Municipio / Parroquia)</th>
                <th rowspan="2">Población Objetivo</th>
                <th rowspan="2">Descripción de Actividades</th>
              </tr>
              <tr>
                <th>Total</th>
                <th>Femenino</th>
                <th>Masculino</th>
              </tr>
            </thead>
          <tbody>
            <!-- filas en blanco para completar (12 filas por defecto) -->
            <tr>
              <td><input type="text" name="estado[]"></td>
              <td><input type="text" name="mes[]"></td>
              <td><input type="text" name="semana[]"></td>
              <td><input type="text" name="dia[]"></td>
              <td><input type="text" name="nombre_jornada[]"></td>
              <td><input type="text" name="total_atendidos[]" value="0"></td>
              <td><input type="text" name="femenino[]" value="0"></td>
              <td><input type="text" name="masculino[]" value="0"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="poblacion_objetivo[]"></td>
              <td><input type="text" name="descripcion_actividades[]"></td>
            </tr>
            <tr>
              <td><input type="text" name="estado[]"></td>
              <td><input type="text" name="mes[]"></td>
              <td><input type="text" name="semana[]"></td>
              <td><input type="text" name="dia[]"></td>
              <td><input type="text" name="nombre_jornada[]"></td>
              <td><input type="text" name="total_atendidos[]" value="0"></td>
              <td><input type="text" name="femenino[]" value="0"></td>
              <td><input type="text" name="masculino[]" value="0"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="poblacion_objetivo[]"></td>
              <td><input type="text" name="descripcion_actividades[]"></td>
            </tr>
            <tr>
              <td><input type="text" name="estado[]"></td>
              <td><input type="text" name="mes[]"></td>
              <td><input type="text" name="semana[]"></td>
              <td><input type="text" name="dia[]"></td>
              <td><input type="text" name="nombre_jornada[]"></td>
              <td><input type="text" name="total_atendidos[]" value="0"></td>
              <td><input type="text" name="femenino[]" value="0"></td>
              <td><input type="text" name="masculino[]" value="0"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="poblacion_objetivo[]"></td>
              <td><input type="text" name="descripcion_actividades[]"></td>
            </tr>
            <!-- repeat as needed -->
          </tbody>
          <tfoot>
            <tr>
              <td colspan="5" style="text-align:right;font-weight:600">Total</td>
              <td><input type="text" name="total_total" value="0"></td>
              <td><input type="text" name="total_femenino" value="0"></td>
              <td><input type="text" name="total_masculino" value="0"></td>
              <td colspan="3"></td>
            </tr>
          </tfoot>
        </table>
        <br>
        <input type="submit" name="submit_cuadro6" value="Enviar Cuadro 6" <?php if (isset($_SESSION['cuadro6_locked'])) echo 'disabled'; ?>>
        <?php if (isset($_GET['success_cuadro6']) && $_GET['success_cuadro6'] == '1') { echo '<p>Cuadro 6 enviado con éxito.</p>'; } ?>
        <?php if (isset($_GET['error_cuadro6']) && $_GET['error_cuadro6'] == '1') { echo '<p>Error al enviar Cuadro 6.</p>'; } ?>
        <div style="font-size:11px;color:var(--muted);margin-top:6px">Fuente: Oficina Atención al Ciudadano. Nota (1): A quién va dirigida la actividad. (2): Organismos y/o instituciones participantes.</div>
      </div>
    </div>
  </form>

  <form method="post" action="proceso_capacitacion.php" id="form-cuadro7">
    <input type="hidden" name="cuadro" value="7">
    <!-- Cuadro N°7: Difusión sobre el Rol de la Inspectoría General de Tribunales en Jornadas de Tribunales Móviles -->
    <div class="slide" style="margin-top:18px;">
      <div class="title">Cuadro N°7. Difusión sobre el Rol de la Inspectoría General de Tribunales en Jornadas de Tribunales Móviles</div>
      <div class="panel" role="region" aria-label="Cuadro N°7 Difusión jornadas tribunales móviles">
        <table class="programs" aria-describedby="table-desc-7">
          <caption id="table-desc-7" style="caption-side:bottom;text-align:left;padding-top:8px;color:var(--muted);font-size:12px;">Registre las jornadas de difusión: lugar, alcance y descripción breve.</caption>
          <thead>
            <tr>
              <th rowspan="2">Estado</th>
              <th rowspan="2">Mes</th>
              <th rowspan="2">Semana</th>
              <th rowspan="2">Día</th>
              <th rowspan="2">Nombre de la Jornada/Taller</th>
              <th colspan="3">Personas atendidas</th>
              <th rowspan="2">Lugar de la Actividad (Estado / Municipio / Parroquia)</th>
              <th rowspan="2">Población Objetivo (1)</th>
              <th rowspan="2">Descripción de Actividades (2)</th>
            </tr>
            <tr>
              <th>Total</th>
              <th>Femenino</th>
              <th>Masculino</th>
            </tr>
          </thead>
          <tbody>
            <!-- filas en blanco para completar (14 filas por defecto) -->
            <tr>
              <td><input type="text" name="estado[]"></td>
              <td><input type="text" name="mes[]"></td>
              <td><input type="text" name="semana[]"></td>
              <td><input type="text" name="dia[]"></td>
              <td><input type="text" name="nombre_jornada[]"></td>
              <td><input type="text" name="total_atendidos[]" value="0"></td>
              <td><input type="text" name="femenino[]" value="0"></td>
              <td><input type="text" name="masculino[]" value="0"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="poblacion_objetivo[]"></td>
              <td><input type="text" name="descripcion_actividades[]"></td>
            </tr>
            <tr>
              <td><input type="text" name="estado[]"></td>
              <td><input type="text" name="mes[]"></td>
              <td><input type="text" name="semana[]"></td>
              <td><input type="text" name="dia[]"></td>
              <td><input type="text" name="nombre_jornada[]"></td>
              <td><input type="text" name="total_atendidos[]" value="0"></td>
              <td><input type="text" name="femenino[]" value="0"></td>
              <td><input type="text" name="masculino[]" value="0"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="poblacion_objetivo[]"></td>
              <td><input type="text" name="descripcion_actividades[]"></td>
            </tr>
            <tr>
              <td><input type="text" name="estado[]"></td>
              <td><input type="text" name="mes[]"></td>
              <td><input type="text" name="semana[]"></td>
              <td><input type="text" name="dia[]"></td>
              <td><input type="text" name="nombre_jornada[]"></td>
              <td><input type="text" name="total_atendidos[]" value="0"></td>
              <td><input type="text" name="femenino[]" value="0"></td>
              <td><input type="text" name="masculino[]" value="0"></td>
              <td><input type="text" name="lugar[]"></td>
              <td><input type="text" name="poblacion_objetivo[]"></td>
              <td><input type="text" name="descripcion_actividades[]"></td>
            </tr>
          </tbody>
          <tfoot>
            <tr>
              <td colspan="5" style="text-align:right;font-weight:600">Total</td>
              <td><input type="text" name="total_total" value="0"></td>
              <td><input type="text" name="total_femenino" value="0"></td>
              <td><input type="text" name="total_masculino" value="0"></td>
              <td colspan="3"></td>
            </tr>
          </tfoot>
        </table>
        <br>
        <input type="submit" name="submit_cuadro7" value="Enviar Cuadro 7" <?php if (isset($_SESSION['cuadro7_locked'])) echo 'disabled'; ?>>
        <?php if (isset($_GET['success_cuadro7']) && $_GET['success_cuadro7'] == '1') { echo '<p>Cuadro 7 enviado con éxito.</p>'; } ?>
        <?php if (isset($_GET['error_cuadro7']) && $_GET['error_cuadro7'] == '1') { echo '<p>Error al enviar Cuadro 7.</p>'; } ?>
        <div style="font-size:11px;color:var(--muted);margin-top:6px">Fuente: Oficina Atención al Ciudadano. Nota (1): A quién va dirigida la actividad. (2): Organismos y/o instituciones participantes.</div>
      </div>
    </div>
  </form>

    </body>
  </html>






