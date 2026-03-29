<?php
require 'auth_check.php';
require 'conexion.php';
?>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Cuadro N° 2. Usuarias y usuarios atendidos</title>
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
    text-align: center;
    vertical-align: middle;
  }
  th {
    background-color: #e1e4e8;
    font-weight: normal;
  }
  .title-row th {
    text-align: center;
    font-weight: bold;
    background-color: #d1d5db;
  }
  .footer-note {
    font-size: 10px;
    margin-top: 4px;
    color: #555;
    text-align: left;
  }
</style>
</head>
<body>
<table>
  <thead>
    <tr class="title-row">
      <th colspan="14">Cuadro N° 2. Usuarias y usuarios atendidos</th>
    </tr>
    <tr>
      <th colspan="2"></th>
      <th colspan="12"><input type="text" size="10" value="SEPTIEMBRE" /></th>
    </tr>
    <tr>
      <th colspan="1"></th>
      <th colspan="2"><input type="text" size="5" value="01 AL 05" /></th>
      <th colspan="2"><input type="text" size="5" value="08 AL 12" /></th>
      <th colspan="2"><input type="text" size="5" value="15 AL 19" /></th>
      <th colspan="2"><input type="text" size="5" value="22 AL 26" /></th>
      <th colspan="2"><input type="text" size="5" value="29 AL 30" /></th>
      <th colspan="2"><input type="text" size="5" value="TOTAL" /></th>
    </tr>
    <tr>
      <th> </th>
      <th>Femenino</th>
      <th>Masculino</th>
      <th>Femenino</th>
      <th>Masculino</th>
      <th>Femenino</th>
      <th>Masculino</th>
      <th>Femenino</th>
      <th>Masculino</th>
      <th>Femenino</th>
      <th>Masculino</th>
      <th>Femenino</th>
      <th>Masculino</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Usuarios atendidos</td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
      <td><input type="text" size="2" value="0" /></td>
    </tr>
    <tr>
      <td>Total</td>
      <td colspan="2"><input type="text" size="2" value="0" /></td>
      <td colspan="2"><input type="text" size="2" value="0" /></td>
      <td colspan="2"><input type="text" size="2" value="0" /></td>
      <td colspan="2"><input type="text" size="2" value="0" /></td>
      <td colspan="2"><input type="text" size="2" value="0" /></td>
      <td colspan="2"><input type="text" size="2" value="0" /></td>
    </tr>
  </tbody>
  <tr><td colspan="14"><button onclick="window.location.href='proceso_cgd2.php'">Enviar</button></td></tr>
</table>
<div class="footer-note">Fuente: Coordinación General del Despacho</div>
  <script>
  function updateTotalColumn() {
    const tbody = document.querySelector('table tbody');
    if (!tbody) return;

    // Indices of Femenino and Masculino columns for date ranges (excluding TOTAL)
    const femIndices = [1, 3, 5, 7, 9];
    const mascIndices = [2, 4, 6, 8, 10];

    // Total row is the last row in tbody
    const totalRow = tbody.rows[1];

    // Sum all Femenino inputs in date ranges
    let sumF = 0;
    femIndices.forEach(i => {
      const input = tbody.rows[0].cells[i].querySelector('input');
      if (input) {
        const val = parseFloat(input.value);
        if (!isNaN(val)) sumF += val;
      }
    });

    // Sum all Masculino inputs in date ranges
    let sumM = 0;
    mascIndices.forEach(i => {
      const input = tbody.rows[0].cells[i].querySelector('input');
      if (input) {
        const val = parseFloat(input.value);
        if (!isNaN(val)) sumM += val;
      }
    });

    // Update TOTAL Femenino and Masculino inputs in total row (last two cells)
    const totalFemInput = totalRow.cells[totalRow.cells.length - 2].querySelector('input');
    const totalMascInput = totalRow.cells[totalRow.cells.length - 1].querySelector('input');

    if (totalFemInput) totalFemInput.value = sumF;
    if (totalMascInput) totalMascInput.value = sumM;

    // Update each date range in Total row to sum Femenino and Masculino for that range
    // Date ranges: 01 AL 05 (index 1-2), 08 AL 12 (3-4), 15 AL 19 (5-6), 22 AL 26 (7-8), 29 AL 30 (9-10)
    const dateRanges = [
      { fem: 1, masc: 2, totalIndex: 1 }, // 01 AL 05
      { fem: 3, masc: 4, totalIndex: 2 }, // 08 AL 12
      { fem: 5, masc: 6, totalIndex: 3 }, // 15 AL 19
      { fem: 7, masc: 8, totalIndex: 4 }, // 22 AL 26
      { fem: 9, masc: 10, totalIndex: 5 }, // 29 AL 30
    
    ];

    dateRanges.forEach(range => {
      const femInput = tbody.rows[0].cells[range.fem].querySelector('input');
      const mascInput = tbody.rows[0].cells[range.masc].querySelector('input');
      const totalInput = totalRow.cells[range.totalIndex].querySelector('input');

      let sum = 0;
      if (femInput) {
        const val = parseFloat(femInput.value);
        if (!isNaN(val)) sum += val;
      }
      if (mascInput) {
        const val = parseFloat(mascInput.value);
        if (!isNaN(val)) sum += val;
      }
      if (totalInput) totalInput.value = sum;
    });

    // Additionally, sum "01 AL 05" and "08 AL 12" columns Femenino and Masculino in Usuarios atendidos row
    const usuariosRow = tbody.rows[0];
    const totalUsuariosFemInput = usuariosRow.cells[11].querySelector('input'); // TOTAL Femenino cell index
    const totalUsuariosMascInput = usuariosRow.cells[12].querySelector('input'); // TOTAL Masculino cell index

    const fem01Input = usuariosRow.cells[1].querySelector('input'); // 01 AL 05 Femenino
    const masc01Input = usuariosRow.cells[2].querySelector('input'); // 01 AL 05 Masculino
    const fem08Input = usuariosRow.cells[3].querySelector('input'); // 08 AL 12 Femenino
    const masc08Input = usuariosRow.cells[4].querySelector('input'); // 08 AL 12 Masculino
    const fem15Input = usuariosRow.cells[5].querySelector('input'); // 15 AL 19 Femenino
    const masc15Input = usuariosRow.cells[6].querySelector('input'); // 15 AL 19 Masculino
    const fem22Input = usuariosRow.cells[7].querySelector('input'); // 22 AL 26 Femenino
    const masc22Input = usuariosRow.cells[8].querySelector('input'); // 22 AL 26 Masculino
    const fem29Input = usuariosRow.cells[9].querySelector('input'); // 29 AL 30 Femenino
    const masc29Input = usuariosRow.cells[10].querySelector('input'); // 29 AL 30 Masculino

    let sumUsuariosFem = 0;
    let sumUsuariosMasc = 0;

    if (fem01Input) {
      const val = parseFloat(fem01Input.value);
      if (!isNaN(val)) sumUsuariosFem += val;
    }
    if (masc01Input) {
      const val = parseFloat(masc01Input.value);
      if (!isNaN(val)) sumUsuariosMasc += val;
    }
    if (fem08Input) {
      const val = parseFloat(fem08Input.value);
      if (!isNaN(val)) sumUsuariosFem += val;
    }
    if (masc08Input) {
      const val = parseFloat(masc08Input.value);
      if (!isNaN(val)) sumUsuariosMasc += val;
    }
    if (fem15Input) {
      const val = parseFloat(fem15Input.value);
      if (!isNaN(val)) sumUsuariosFem += val;
    }
    if (masc15Input) {
      const val = parseFloat(masc15Input.value);
      if (!isNaN(val)) sumUsuariosMasc += val;
    }
    if (fem22Input) {
      const val = parseFloat(fem22Input.value);
      if (!isNaN(val)) sumUsuariosFem += val;
    }
    if (masc22Input) {
      const val = parseFloat(masc22Input.value);
      if (!isNaN(val)) sumUsuariosMasc += val;
    }
    if (fem29Input) {
      const val = parseFloat(fem29Input.value);
      if (!isNaN(val)) sumUsuariosFem += val;
    }
    if (masc29Input) {
      const val = parseFloat(masc29Input.value);
      if (!isNaN(val)) sumUsuariosMasc += val;
    }

    if (totalUsuariosFemInput) totalUsuariosFemInput.value = sumUsuariosFem;
    if (totalUsuariosMascInput) totalUsuariosMascInput.value = sumUsuariosMasc;

    // Sum all inputs in Total row except the TOTAL column
    let totalRowSum = 0;
    for (let i = 1; i <= 5; i++) {
      const input = totalRow.cells[i].querySelector('input');
      if (input) {
        const val = parseFloat(input.value);
        if (!isNaN(val)) totalRowSum += val;
      }
    }
    const totalRowTotalInput = totalRow.cells[6].querySelector('input');
    if (totalRowTotalInput) totalRowTotalInput.value = totalRowSum;
  }

  // Add event listeners to all inputs in Usuarios atendidos row to update totals on input
  document.querySelectorAll('table tbody tr:first-child input').forEach(input => {
    input.addEventListener('input', updateTotalColumn);
  });

  // Initial call to update totals on page load
  updateTotalColumn();
</script>
</body>
</html>