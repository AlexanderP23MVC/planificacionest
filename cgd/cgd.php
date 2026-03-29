<?php
require 'auth_check.php';
require 'conexion.php';
?>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Cuadro CGD</title>
<style>
  body {
    font-family: Arial, sans-serif;
    font-size: 12px;
    margin: 20px;
  }
  table {
    border-collapse: collapse;
    width: 100%;
    background-color: #f5f7fa;
  }
  th, td {
    border: 1px solid #d1d5db;
    padding: 4px 6px;
    text-align: left;
    vertical-align: top;
  }
  th {
    background-color: #e1e4e8;
    font-weight: normal;
  }
  .title-row th {
    text-align: left;
    font-weight: bold;
    background-color: #d1d5db;
  }
  .center {
    text-align: center;
  }
  .footer-note {
    font-size: 10px;
    margin-top: 4px;
    color: #555;
  }
</style>
</head>
<body>


<table>
  <thead>
    <tr class="title-row">
      <th colspan="22">Cuadro N° 1. Actos procesales firmados por la Coordinador General del Despacho</th>
    </tr>
    <tr>
      <th rowspan="3">Dependencia</th>
      <th rowspan="3">Actuaciones</th>
      <th colspan="20" class="center">SEPTIEMBRE</th>
    </tr>
    <tr>
      <th colspan="2" class="center">01 AL 05</th>
      <th colspan="2" class="center">08 AL 12</th>
      <th colspan="2" class="center">15 AL 19</th>
      <th colspan="2" class="center">22 AL 26</th>
      <th colspan="2" class="center">29 AL 30</th>
      <th rowspan="2" class="center">Total</th>
    </tr>
   
    <tr>
      <th class="center">N° de Expedientes</th>
      <th class="center">Cantidad</th>
      <th class="center">N° de Expedientes</th>
      <th class="center">Cantidad</th>
      <th class="center">N° de Expedientes</th>
      <th class="center">Cantidad</th>
      <th class="center">N° de Expedientes</th>
      <th class="center">Cantidad</th>
      <th class="center">N° de Expedientes</th>
      <th class="center">Cantidad</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td rowspan="12">CNAD</td>
      <td>Escritos de Acusación</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Escritos de Sobresimiento</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Escritos de Desestimación</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Archivo de Actuaciones</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Informes a la Comisión Judicial</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Compulsa y Desglose</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Expedientes asociados a la Medida Cautelar Nominada</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Expedientes asociados a la Medida Cautelar Innominada</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Proyectos de Actos de Averiguación Terminada</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Archivo Definitivo</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Escritos que van al TD (Escrito para subsanar el escrito acusatorio, Solicitud de Acumulación)</td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
      <td class="center"><input type="text" size="2" value="0" /></td>
    </tr>

  </tbody>
  <tr><td colspan="22"><button onclick="window.location.href='proceso_cgd.php'">Enviar</button></td></tr>
</table>
<div class="footer-note">Fuente: Coordinación General del Despacho</div>
<script>
  // Function to update total for each row summing only "Cantidad" columns
  function updateTotals() {
    const table = document.querySelector('table tbody');
    if (!table) return;
    for (const row of table.rows) {
      let sum = 0;
      // "Cantidad" columns are at indices 3,5,7,9,11 (0-based)
      const cantidadIndices = [3,5,7,9,11];
      for (const i of cantidadIndices) {
        if (i < row.cells.length - 1) { // exclude last total cell
          const cell = row.cells[i];
          const input = cell.querySelector('input');
          if (input) {
            const val = parseFloat(input.value);
            if (!isNaN(val)) {
              sum += val;
            }
          }
        }
      }
      // Update the last cell (Total)
      const totalCell = row.cells[row.cells.length - 1];
      const totalInput = totalCell.querySelector('input');
      if (totalInput) {
        totalInput.value = sum;
      } else {
        totalCell.textContent = sum;
      }
    }
  }

  // Attach event listeners to all inputs to update totals on input
  document.querySelectorAll('table tbody input').forEach(input => {
    input.addEventListener('input', updateTotals);
  });

  // Initial calculation on page load
  updateTotals();
</script>
</body>
</html>
