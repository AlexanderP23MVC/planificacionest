<?php

require '../auth_check.php';
require '../conexion.php';

// Permitir acceso: solo restringir si el rol es 'usuario' y la unidad no es 'informatica'
$user_rol = isset($_SESSION['rol']) ? strtolower(trim($_SESSION['rol'])) : '';
$user_unidad = isset($_SESSION['unidad']) ? strtolower(trim($_SESSION['unidad'])) : '';
if ($user_rol === 'usuario' && $user_unidad !== 'informatica') {
  // Redirigir al panel principal si un usuario normal intenta acceder sin pertenecer a informatica
  header('Location: ../dashboard.php?access_denied=1');
  exit();
}

$cuadro1_locked = isset($_SESSION['informatica_cuadro1_locked']) && $_SESSION['informatica_cuadro1_locked'];
$cuadro2_locked = isset($_SESSION['informatica_cuadro2_locked']) && $_SESSION['informatica_cuadro2_locked'];
?>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Cuadro N°1. Actividades de Procesos de Sistemas</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    table { border-collapse: collapse; width: 100%; }
    th, td { border: 1px solid #000; padding: 8px; text-align: center; font-size: 12px; }
    th { background-color: #f0f0f0; font-weight: bold; }
    .section { background-color: #e0e0e0; font-weight: bold; text-align: left; }
    .total { background-color: #d0d0d0; font-weight: bold; }
    .left { text-align: left; }
    input { width: 100%; border: none; background: transparent; text-align: center; font-size: 12px; }
    input[readonly] { background: #f9f9f9; }
    h3 { text-align: center; }
  </style>
</head>
<body>
 <!-- Header -->
        <header class="dashboard-header">
            <div class="header-content">
               
                
                <div class="logo-container">
                    <img src="../logoigt.png" alt="Logo IGT" class="header-logo">
                    <h1>Sistema de Planificacion</h1>
                </div>
                <div class="user-info">
                    <span>Bienvenido, <?php echo $_SESSION['nombre']; ?></span>
                    <a href="../logout.php" class="logout-btn">Cerrar Sesión</a>
                    <?php if (isset($_SESSION['rol']) && $_SESSION['rol'] === 'administrador'): ?>
                        | <a href="../dashboard.php" class="logout-btn">Dashboard</a>
                    <?php endif; ?>
                </div>
            </div>
        </header>
        <br>
        <br>
        <hr>

  <h3>Cuadro N°1. Actividades de Procesos de Sistemas</h3>
  <?php if (isset($_SESSION['cuadro1_message'])): ?>
    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border: 1px solid #c3e6cb; border-radius: 5px;">
      <?php echo $_SESSION['cuadro1_message']; unset($_SESSION['cuadro1_message']); ?>
    </div>
  <?php endif; ?>
  <form method="post" action="proceso_informatica.php" id="form_cuadro1">
  <input type="hidden" name="mes" value="SEPTIEMBRE">
  <input type="hidden" name="submit_cuadro1" value="1">
  <div id="cuadro1">
  <table>
    <tr>
      <th rowspan="3">Gestión</th>
      <th colspan="6">
        <select name="mes" id="mes-select">
          <option value="ENERO">Enero</option>
          <option value="FEBRERO">Febrero</option>
          <option value="MARZO">Marzo</option>
          <option value="ABRIL">Abril</option>
          <option value="MAYO">Mayo</option>
          <option value="JUNIO">Junio</option>
          <option value="JULIO">Julio</option>
          <option value="AGOSTO">Agosto</option>
          <option value="SEPTIEMBRE" selected>Septiembre</option>
          <option value="OCTUBRE">Octubre</option>
          <option value="NOVIEMBRE">Noviembre</option>
          <option value="DICIEMBRE">Diciembre</option>
        </select>
      </th>
    
    </tr>
    <tr>
      <th>primera_semana</th>
      <th>segunda_semana</th>
      <th>tercera_semana</th>
      <th>cuarta_semana</th>
      <th>quinta_semana</th>
      <th><input type="text" value="Total"></th>
    </tr>
    <tr>
      <th colspan="6"></th>
    </tr>
    <!-- Actualización de sistemas -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro1_gestion[]">
          <option value="Actualización de sistemas" selected>Actualización de sistemas</option>
          <option value="Inducción">Inducción</option>
          <option value="Emisión de certificados electrónicos">Emisión de certificados electrónicos</option>
          <option value="Soporte técnico de sistemas">Soporte técnico de sistemas</option>
        </select>
      </td>
      <td><input type="text" name="cuadro1_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Inducción -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro1_gestion[]">
          <option value="Actualización de sistemas">Actualización de sistemas</option>
          <option value="Inducción" selected>Inducción</option>
          <option value="Emisión de certificados electrónicos">Emisión de certificados electrónicos</option>
          <option value="Soporte técnico de sistemas">Soporte técnico de sistemas</option>
        </select>
      </td>
      <td><input type="text" name="cuadro1_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Emisión de certificados electrónicos -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro1_gestion[]">
          <option value="Actualización de sistemas">Actualización de sistemas</option>
          <option value="Inducción">Inducción</option>
          <option value="Emisión de certificados electrónicos" selected>Emisión de certificados electrónicos</option>
          <option value="Soporte técnico de sistemas">Soporte técnico de sistemas</option>
        </select>
      </td>
      <td><input type="text" name="cuadro1_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Soporte técnico de sistemas -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro1_gestion[]">
          <option value="Actualización de sistemas">Actualización de sistemas</option>
          <option value="Inducción">Inducción</option>
          <option value="Emisión de certificados electrónicos">Emisión de certificados electrónicos</option>
          <option value="Soporte técnico de sistemas" selected>Soporte técnico de sistemas</option>
        </select>
      </td>
      <td><input type="text" name="cuadro1_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro1_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Total general -->
    <tr class="total">
      <td class="left">Total</td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    <tr><td colspan="8"><button id="submit_cuadro1" name="submit_cuadro1" type="submit" onclick="this.disabled=true; this.form.submit();" <?php if ($cuadro1_locked) echo 'disabled'; ?>>Enviar</button></td></tr>
  </table>
  </div>
  </form>

  <script>
    document.addEventListener('DOMContentLoaded', function() {
      const cuadro1 = document.getElementById('cuadro1');

      // Update row totals for cuadro1
      function updateRowTotals() {
        const dataRows = cuadro1.querySelectorAll('tr:has(.section)');
        dataRows.forEach(row => {
          const periodInputs = row.querySelectorAll('input[type="text"]:not([readonly])');
          let sum = 0;
          periodInputs.forEach(input => {
            sum += parseFloat(input.value) || 0;
          });
          const totalInput = row.querySelector('input[readonly]');
          totalInput.value = sum;
        });
      }

      // Update general total for cuadro1
      function updateGeneralTotal() {
        const generalRow = cuadro1.querySelector('tr.total');
        let periodSums = [0, 0, 0, 0, 0];
        const allDataRows = cuadro1.querySelectorAll('tr:has(.section)');
        allDataRows.forEach(row => {
          const periodInputs = row.querySelectorAll('input[type="text"]:not([readonly])');
          periodInputs.forEach((input, index) => {
            periodSums[index] += parseFloat(input.value) || 0;
          });
        });
        const generalInputs = generalRow.querySelectorAll('input[readonly]');
        generalInputs.forEach((input, index) => {
          if (index < 5) {
            input.value = periodSums[index];
          } else {
            // Sum of all row totals (last column of each row)
            let totalSum = 0;
            const rowTotals = cuadro1.querySelectorAll('tr:has(.section) input[readonly]');
            rowTotals.forEach((input) => {
              totalSum += parseFloat(input.value) || 0;
            });
            input.value = totalSum;
          }
        });
      }

      // Event listeners for all editable inputs in cuadro1
      const editableInputs = cuadro1.querySelectorAll('input[type="text"]:not([readonly])');
      editableInputs.forEach(input => {
        input.addEventListener('input', function() {
          updateRowTotals();
          updateGeneralTotal();
        });
      });

      // Initial calculation for cuadro1
      updateRowTotals();
      updateGeneralTotal();
    });
  </script>

  <br><br>
  <h3>Cuadro N°2. Medios de recepción de las solicitudes por usuarias y usuarios </h3>
  <?php if (isset($_SESSION['cuadro2_message'])): ?>
    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border: 1px solid #c3e6cb; border-radius: 5px;">
      <?php echo $_SESSION['cuadro2_message']; unset($_SESSION['cuadro2_message']); ?>
    </div>
  <?php endif; ?>
  <form method="post" action="proceso_informatica.php" id="form_cuadro2">
  <input type="hidden" name="mes" value="SEPTIEMBRE">
  <div id="cuadro2">
  <table>
    <tr>
      <th rowspan="3">Gestión</th>
      <th colspan="6">
        <select name="mes" id="mes-select">
          <option value="ENERO">Enero</option>
          <option value="FEBRERO">Febrero</option>
          <option value="MARZO">Marzo</option>
          <option value="ABRIL">Abril</option>
          <option value="MAYO">Mayo</option>
          <option value="JUNIO">Junio</option>
          <option value="JULIO">Julio</option>
          <option value="AGOSTO">Agosto</option>
          <option value="SEPTIEMBRE" selected>Septiembre</option>
          <option value="OCTUBRE">Octubre</option>
          <option value="NOVIEMBRE">Noviembre</option>
          <option value="DICIEMBRE">Diciembre</option>
        </select>
      </th>
      
    </tr>
    <tr>
      <th>primera_semana</th>
      <th>segunda_semana</th>
      <th>tercera_semana</th>
      <th>cuarta_semana</th>
      <th>quinta_semana</th>
      <th><input type="text" value="Total"></th>
    </tr>
    <tr>
      <th colspan="6"></th>
    </tr>
    <!-- Memorandum -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro2_gestion[]">
          <option value="Memorandum" selected>Memorandum</option>
          <option value="Correo Electronico">Correo Electronico</option>
          <option value="Whatsap/Llamadas Telefonicas">Whatsap/Llamadas Telefonicas</option>
          <option value="Presencial">Presencial</option>
        </select>
      </td>
      <td><input type="text" name="cuadro2_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Correo Electronico -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro2_gestion[]">
          <option value="Memorandum">Memorandum</option>
          <option value="Correo Electronico" selected>Correo Electronico</option>
          <option value="Whatsap/Llamadas Telefonicas">Whatsap/Llamadas Telefonicas</option>
          <option value="Presencial">Presencial</option>
        </select>
      </td>
      <td><input type="text" name="cuadro2_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Whatsap/Llamadas Telefonicas -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro2_gestion[]">
          <option value="Memorandum">Memorandum</option>
          <option value="Correo Electronico">Correo Electronico</option>
          <option value="Whatsap/Llamadas Telefonicas" selected>Whatsap/Llamadas Telefonicas</option>
          <option value="Presencial">Presencial</option>
        </select>
      </td>
      <td><input type="text" name="cuadro2_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Presencial -->
    <tr>
      <td class="section left" rowspan="1">
        <select name="cuadro2_gestion[]">
          <option value="Memorandum">Memorandum</option>
          <option value="Correo Electronico">Correo Electronico</option>
          <option value="Whatsap/Llamadas Telefonicas">Whatsap/Llamadas Telefonicas</option>
          <option value="Presencial" selected>Presencial</option>
        </select>
      </td>
      <td><input type="text" name="cuadro2_primera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_segunda_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_tercera_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_cuarta_semana[]" value=""></td>
      <td><input type="text" name="cuadro2_quinta_semana[]" value=""></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    
    <!-- Total general -->
    <tr class="total">
      <td class="left">Total</td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
      <td><input type="text" value="0" readonly></td>
    </tr>
    <tr><td colspan="8"><button id="submit_cuadro2" onclick="this.disabled=true; this.form.submit();" <?php if ($cuadro2_locked) echo 'disabled'; ?>>Enviar</button></td></tr>
  </table>
  </div>
  </form>

  <script>
    document.addEventListener('DOMContentLoaded', function() {
      const cuadro2 = document.getElementById('cuadro2');

      // Update row totals for cuadro2
      function updateRowTotals() {
        const dataRows = cuadro2.querySelectorAll('tr:has(.section)');
        dataRows.forEach(row => {
          const periodInputs = row.querySelectorAll('input[type="text"]:not([readonly])');
          let sum = 0;
          periodInputs.forEach(input => {
            sum += parseFloat(input.value) || 0;
          });
          const totalInput = row.querySelector('input[readonly]');
          totalInput.value = sum;
        });
      }

      // Update general total for cuadro2
      function updateGeneralTotal() {
        const generalRow = cuadro2.querySelector('tr.total');
        let periodSums = [0, 0, 0, 0, 0];
        const allDataRows = cuadro2.querySelectorAll('tr:has(.section)');
        allDataRows.forEach(row => {
          const periodInputs = row.querySelectorAll('input[type="text"]:not([readonly])');
          periodInputs.forEach((input, index) => {
            periodSums[index] += parseFloat(input.value) || 0;
          });
        });
        const generalInputs = generalRow.querySelectorAll('input[readonly]');
        generalInputs.forEach((input, index) => {
          if (index < 5) {
            input.value = periodSums[index];
          } else {
            // Sum of all row totals (last column of each row)
            let totalSum = 0;
            const rowTotals = cuadro2.querySelectorAll('tr:has(.section) input[readonly]');
            rowTotals.forEach((input) => {
              totalSum += parseFloat(input.value) || 0;
            });
            input.value = totalSum;
          }
        });
      }

      // Event listeners for all editable inputs in cuadro2
      const editableInputs = cuadro2.querySelectorAll('input[type="text"]:not([readonly])');
      editableInputs.forEach(input => {
        input.addEventListener('input', function() {
          updateRowTotals();
          updateGeneralTotal();
        });
      });

      // Initial calculation for cuadro2
      updateRowTotals();
      updateGeneralTotal();
    });
  </script>

  <br><br><br>

  <h3>Cuadro N°3. Otras actividades</h3>
  <?php if (isset($_SESSION['cuadro3_message'])): ?>
    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border: 1px solid #c3e6cb; border-radius: 5px;">
      <?php echo $_SESSION['cuadro3_message']; unset($_SESSION['cuadro3_message']); ?>
    </div>
  <?php endif; ?>
  <form method="post" action="proceso_informatica.php" id="form_cuadro3">
  <input type="hidden" name="mes" value="SEPTIEMBRE">
  <table>
        <thead>
            <tr>
                <th colspan="2">Cuadro N° 3. Otras actividades</th>
            </tr>
            <tr>
                <th>Actividad</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            <tr><td><input type="text" name="cuadro3_actividad[]" /></td><td><input type="text" name="cuadro3_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro3_actividad[]" /></td><td><input type="text" name="cuadro3_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro3_actividad[]" /></td><td><input type="text" name="cuadro3_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro3_actividad[]" /></td><td><input type="text" name="cuadro3_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro3_actividad[]" /></td><td><input type="text" name="cuadro3_fecha[]" /></td></tr>
            <tr><td colspan="2"><button id="submit_cuadro3" onclick="this.disabled=true; this.form.submit();" <?php if (isset($_SESSION['informatica_cuadro3_locked']) && $_SESSION['informatica_cuadro3_locked']) echo 'disabled'; ?>>Enviar</button></td></tr>
        </tbody>
    </table>
  </form>

    <br><br><br>

  <h3>Cuadro N°4. Elaboración de sistemas</h3>
  <?php if (isset($_SESSION['cuadro4_message'])): ?>
    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border: 1px solid #c3e6cb; border-radius: 5px;">
      <?php echo $_SESSION['cuadro4_message']; unset($_SESSION['cuadro4_message']); ?>
    </div>
  <?php endif; ?>
  <form method="post" action="proceso_informatica.php" id="form_cuadro4">
  <input type="hidden" name="mes" value="SEPTIEMBRE">
    <table>
        <thead>
            <tr>
                <th colspan="3">Cuadro N° 4. Elaboración de sistemas</th>
            </tr>
            <tr>
                <th>Nombre</th>
                <th>Descripción</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            <tr><td><input type="text" name="cuadro4_nombre[]" /></td><td><input type="text" name="cuadro4_descripcion[]" /></td><td><input type="text" name="cuadro4_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro4_nombre[]" /></td><td><input type="text" name="cuadro4_descripcion[]" /></td><td><input type="text" name="cuadro4_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro4_nombre[]" /></td><td><input type="text" name="cuadro4_descripcion[]" /></td><td><input type="text" name="cuadro4_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro4_nombre[]" /></td><td><input type="text" name="cuadro4_descripcion[]" /></td><td><input type="text" name="cuadro4_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro4_nombre[]" /></td><td><input type="text" name="cuadro4_descripcion[]" /></td><td><input type="text" name="cuadro4_fecha[]" /></td></tr>
            <tr><td colspan="3"><button id="submit_cuadro4" onclick="this.disabled=true; this.form.submit();" <?php if (isset($_SESSION['informatica_cuadro4_locked']) && $_SESSION['informatica_cuadro4_locked']) echo 'disabled'; ?>>Enviar</button></td></tr>
        </tbody>
    </table>
  </form>

    <br><br><br>

  <h3>Cuadro N°5. Actualización de sistemas</h3>
  <?php if (isset($_SESSION['cuadro5_message'])): ?>
    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border: 1px solid #c3e6cb; border-radius: 5px;">
      <?php echo $_SESSION['cuadro5_message']; unset($_SESSION['cuadro5_message']); ?>
    </div>
  <?php endif; ?>
  <form method="post" action="proceso_informatica.php" id="form_cuadro5">
  <input type="hidden" name="mes" value="SEPTIEMBRE">
    <table>
        <thead>
            <tr>
                <th colspan="4">Cuadro N° 5. Actualización de sistemas</th>
            </tr>
            <tr>
                <th>Nombre del sistema</th>
                <th>Nombre del módulo</th>
                <th>Tipo de gestión</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            <tr><td><input type="text" name="cuadro5_nombre_sistema[]" /></td><td><input type="text" name="cuadro5_nombre_modulo[]" /></td><td><input type="text" name="cuadro5_tipo_gestion[]" /></td><td><input type="text" name="cuadro5_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro5_nombre_sistema[]" /></td><td><input type="text" name="cuadro5_nombre_modulo[]" /></td><td><input type="text" name="cuadro5_tipo_gestion[]" /></td><td><input type="text" name="cuadro5_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro5_nombre_sistema[]" /></td><td><input type="text" name="cuadro5_nombre_modulo[]" /></td><td><input type="text" name="cuadro5_tipo_gestion[]" /></td><td><input type="text" name="cuadro5_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro5_nombre_sistema[]" /></td><td><input type="text" name="cuadro5_nombre_modulo[]" /></td><td><input type="text" name="cuadro5_tipo_gestion[]" /></td><td><input type="text" name="cuadro5_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro5_nombre_sistema[]" /></td><td><input type="text" name="cuadro5_nombre_modulo[]" /></td><td><input type="text" name="cuadro5_tipo_gestion[]" /></td><td><input type="text" name="cuadro5_fecha[]" /></td></tr>
            <tr><td colspan="4"><button id="submit_cuadro5" onclick="this.disabled=true; this.form.submit();" <?php if (isset($_SESSION['informatica_cuadro5_locked']) && $_SESSION['informatica_cuadro5_locked']) echo 'disabled'; ?>>Enviar</button></td></tr>
        </tbody>
    </table>
  </form>

    <br><br><br>

  <h3>Cuadro N°6. Descripción del Soporte Técnico</h3>
  <?php if (isset($_SESSION['cuadro6_message'])): ?>
    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border: 1px solid #c3e6cb; border-radius: 5px;">
      <?php echo $_SESSION['cuadro6_message']; unset($_SESSION['cuadro6_message']); ?>
    </div>
  <?php endif; ?>
  <form method="post" action="proceso_informatica.php" id="form_cuadro6">
  <input type="hidden" name="mes" value="SEPTIEMBRE">
     <table>
        <thead>
            <tr>
                <th colspan="5">Cuadro N° 6. Descripción del Soporte Técnico</th>
            </tr>
            <tr>
                <th>Tipo de gestión</th>
                <th>Nombre del departamento</th>
                <th>Nombre de la usuaria y usuario</th>
                <th>Observación</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td><input type="text" name="cuadro6_tipo_gestion[]" /></td><td><input type="text" name="cuadro6_nombre_departamento[]" /></td><td><input type="text" name="cuadro6_nombre_usuario[]" /></td><td><input type="text" name="cuadro6_observacion[]" /></td><td><input type="text" name="cuadro6_fecha[]" /></td></tr>
            <tr><td colspan="5"><button id="submit_cuadro6" onclick="this.disabled=true; this.form.submit();" <?php if (isset($_SESSION['informatica_cuadro6_locked']) && $_SESSION['informatica_cuadro6_locked']) echo 'disabled'; ?>>Enviar</button></td></tr>
        </tbody>
    </table>
  </form>
</body>
</html>
