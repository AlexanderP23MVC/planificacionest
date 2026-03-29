<?php
require '../auth_check.php';
require '../conexion.php';

$message = isset($_GET['message']) ? $_GET['message'] : '';
$submitted = !empty($message) || isset($_SESSION['archivo_locked']);
?>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Cuadro N° 1. Actuaciones de la Oficina de Archivo</title>
  <link rel="stylesheet" href="../estilos.css">
  <style>
    body { font-family: Arial, sans-serif; }
    table { border-collapse: collapse; width: 100%; }
    th, td { border: 1px solid #888; padding: 4px 8px; text-align: center; }
    th { background-color: #cfe2f3; }
    .section { background-color: #d9d9d9; font-weight: bold; text-align: left; }
    .subsection { background-color: #f2f2f2; font-weight: bold; text-align: left; }
    .total { background-color: #b4c6e7; font-weight: bold; }
    .group { background-color: #e2efda; font-weight: bold; text-align: left; }
    .left { text-align: left; }
    .notification { margin-top: 20px; padding: 10px; background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; border-radius: 5px; text-align: center; }
    .header { display: flex; justify-content: space-between; align-items: center; padding: 10px; background-color: #f8f9fa; border-bottom: 1px solid #dee2e6; }
    .user-info { font-weight: bold; }
  </style>
</head>
<body>
  
<!-- Header -->
    <header class="dashboard-header2">
            <div class="header-content2">
               
                
                <div class="logo-container2">
                    <img src="../logoigt.png" alt="Logo IGT" class="header-logo">
                    <h1>Sistema de Planificación</h1>
                </div>

  <div >
    <h3 style="text-align: center; position:absolute; top: 0 ; center: 0;">Cuadro N° 1. Actuaciones de la Oficina de Archivo</h3>
    <div style="position: absolute; top: 0; right: 0;">Usuario: <?php echo $_SESSION['nombre']; ?> | <a href="../logout.php">Cerrar Sesión</a><?php if ($_SESSION['rol'] == 'administrador'): ?> | <a href="../dashboard.php">Dashboard</a><?php endif; ?></div> 
   </div>



  <form action="proceso_archivo.php" method="post">
    <br>
    <br>
    <br>
  <table>
    <tr>
      <td colspan="9" class="section left">Expedientes en resguardo a inicio de mes</td>
    </tr>
  <tr>
  <th rowspan="2"><input type="text" value="Actuaciones" style="width:100%;border:none;background:transparent;text-align:center;font-weight:bold;"></th>
  <th colspan="7"><select name="meses" style="width:100%;border:none;background:transparent;text-align:center;font-weight:bold;">
      <option value="ENERO">ENERO</option>
      <option value="FEBRERO">FEBRERO</option>
      <option value="MARZO">MARZO</option>
      <option value="ABRIL">ABRIL</option>
      <option value="MAYO">MAYO</option>
      <option value="JUNIO">JUNIO</option>
      <option value="JULIO">JULIO</option>
      <option value="AGOSTO">AGOSTO</option>
      <option value="SEPTIEMBRE" selected>SEPTIEMBRE</option>
      <option value="OCTUBRE">OCTUBRE</option>
      <option value="NOVIEMBRE">NOVIEMBRE</option>
      <option value="DICIEMBRE">DICIEMBRE</option>
    </select></th>
  <th rowspan="2"><input type="text" value="Total" style="width:100%;border:none;background:transparent;text-align:center;font-weight:bold;"></th>
    </tr>
    <tr>
<th style="text-align:center;font-weight:bold;">Primera semana</th>
<th style="text-align:center;font-weight:bold;">Segunda semana</th>
<th style="text-align:center;font-weight:bold;">Tercera semana</th>
<th style="text-align:center;font-weight:bold;">Cuarta semana</th>
<th style="text-align:center;font-weight:bold;">Quinta semana</th>
  <th><input type="text" value="" style="width:100%;border:none;background:transparent;text-align:center;font-weight:bold;"></th>
  <th><input type="text" value="" style="width:100%;border:none;background:transparent;text-align:center;font-weight:bold;"></th>

    </tr>
  <!-- Préstamo de expedientes -->
  <tr><td class="group left" colspan="9" style="font-weight:bold;">Préstamo de expedientes</td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital" selected>Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central" selected>Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental" selected>Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental" selected>Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur" selected>Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes" selected>Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos" selected>Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios" selected>Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia" selected>Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia" selected>Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho" selected>Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="prestamo_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General" selected>Coordinación General</option></select></td><td><input name="prestamo_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="prestamo_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  

  <tr class="total">
      <td class="left">Total préstamo</td>
      <td><input type="text" id="totalPrestamo1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalPrestamo2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalPrestamo3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalPrestamo4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalPrestamo5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalPrestamoTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <!-- Devolución de expedientes -->
   <tr><td class="group left" colspan="9">Devolución de expedientes</td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital" selected>Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central" selected>Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental" selected>Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental" selected>Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur" selected>Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes" selected>Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos" selected>Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios" selected>Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia" selected>Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia" selected>Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho" selected>Jefatura del Despacho</option><option value="Coordinación General">Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="devolucion_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Capital">Capital</option><option value="Central">Central</option><option value="Occidental">Occidental</option><option value="Oriental">Oriental</option><option value="Sur">Sur</option><option value="Los Andes">Los Andes</option><option value="Los Llanos">Los Llanos</option><option value="Asuntos Disciplinarios">Asuntos Disciplinarios</option><option value="Inspección y Vigilancia">Inspección y Vigilancia</option><option value="Denuncia">Denuncia</option><option value="Jefatura del Despacho">Jefatura del Despacho</option><option value="Coordinación General" selected>Coordinación General</option></select></td><td><input name="devolucion_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="devolucion_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  
    <tr class="total">
      <td class="left">Total devolución</td>
      <td><input type="text" id="totalDevolucion1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalDevolucion2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalDevolucion3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalDevolucion4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalDevolucion5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalDevolucionTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <!-- Usuarias y usuarios externos atendidos -->
    <tr><td class="group left" colspan="9">Usuarias y usuarios externos atendidos</td></tr>
  <tr><td class="left"><select name="externos_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Jueces" selected>Jueces</option><option value="Denunciantes">Denunciantes</option></select></td><td><input name="externos_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana6[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana7[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_total[]" type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="externos_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Jueces">Jueces</option><option value="Denunciantes" selected>Denunciantes</option></select></td><td><input name="externos_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana6[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_semana7[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="externos_total[]" type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr class="total">
      <td class="left">Total usuarias y usuarios externos atendidos</td>
      <td><input type="text" id="totalExternos1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExternos2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExternos3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExternos4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExternos5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalExternosTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <!-- Usuarias y usuarios externos atendidos por género -->
    <tr><td class="group left" colspan="9">Usuarias y usuarios externos atendidos por género</td></tr>
  <tr><td class="left"><select name="genero_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Masculino" selected>Masculino</option><option value="Femenino">Femenino</option></select></td><td><input name="genero_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_total[]" type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="genero_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Masculino">Masculino</option><option value="Femenino" selected>Femenino</option></select></td><td><input name="genero_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="genero_total[]" type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr class="total">
      <td class="left">Total usuarias y usuarios externos atendidos por género</td>
      <td><input type="text" id="totalGenero1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalGenero2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalGenero3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalGenero4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalGenero5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalGeneroTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <!-- Usuarias y usuarios internos -->
    <tr><td class="group left" colspan="9">Usuarias y usuarios internos</td></tr>
  <tr><td class="left"><select name="internos_actuaciones" style="width:100%;border:none;background:transparent;"><option value="Usuarios internos atendidos" selected>Usuarios internos atendidos</option></select></td><td><input name="internos_semana1" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="internos_semana2" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="internos_semana3" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="internos_semana4" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="internos_semana5" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="internos_total" type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr class="total">
      <td class="left">Total usuarias y usuarios internos atendidos</td>
      <td><input type="text" id="totalInternos1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalInternos2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalInternos3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalInternos4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalInternos5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalInternosTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <!-- Otras actuaciones -->
    <tr><td class="group left" colspan="9">Otras Actuaciones</td></tr>
  <tr><td class="left"><select name="otras_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Solicitud de copias simples" selected>Solicitud de copias simples</option><option value="Solicitud de copias certificadas">Solicitud de copias certificadas</option><option value="Escritos de descargos">Escritos de descargos</option><option value="Diligencias consignadas">Diligencias consignadas</option><option value="Desincorporación de documentación administrativa (legajos)">Desincorporación de documentación administrativa (legajos)</option><option value="Desincorporación de expedientes">Desincorporación de expedientes</option></select></td><td><input name="otras_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="otras_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Solicitud de copias simples">Solicitud de copias simples</option><option value="Solicitud de copias certificadas" selected>Solicitud de copias certificadas</option><option value="Escritos de descargos">Escritos de descargos</option><option value="Diligencias consignadas">Diligencias consignadas</option><option value="Desincorporación de documentación administrativa (legajos)">Desincorporación de documentación administrativa (legajos)</option><option value="Desincorporación de expedientes">Desincorporación de expedientes</option></select></td><td><input name="otras_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="otras_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Solicitud de copias simples">Solicitud de copias simples</option><option value="Solicitud de copias certificadas">Solicitud de copias certificadas</option><option value="Escritos de descargos" selected>Escritos de descargos</option><option value="Diligencias consignadas">Diligencias consignadas</option><option value="Desincorporación de documentación administrativa (legajos)">Desincorporación de documentación administrativa (legajos)</option><option value="Desincorporación de expedientes">Desincorporación de expedientes</option></select></td><td><input name="otras_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="otras_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Solicitud de copias simples">Solicitud de copias simples</option><option value="Solicitud de copias certificadas">Solicitud de copias certificadas</option><option value="Escritos de descargos">Escritos de descargos</option><option value="Diligencias consignadas" selected>Diligencias consignadas</option><option value="Desincorporación de documentación administrativa (legajos)">Desincorporación de documentación administrativa (legajos)</option><option value="Desincorporación de expedientes">Desincorporación de expedientes</option></select></td><td><input name="otras_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="otras_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Solicitud de copias simples">Solicitud de copias simples</option><option value="Solicitud de copias certificadas">Solicitud de copias certificadas</option><option value="Escritos de descargos">Escritos de descargos</option><option value="Diligencias consignadas">Diligencias consignadas</option><option value="Desincorporación de documentación administrativa (legajos)" selected>Desincorporación de documentación administrativa (legajos)</option><option value="Desincorporación de expedientes">Desincorporación de expedientes</option></select></td><td><input name="otras_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
  <tr><td class="left"><select name="otras_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Solicitud de copias simples">Solicitud de copias simples</option><option value="Solicitud de copias certificadas">Solicitud de copias certificadas</option><option value="Escritos de descargos">Escritos de descargos</option><option value="Diligencias consignadas">Diligencias consignadas</option><option value="Desincorporación de documentación administrativa (legajos)">Desincorporación de documentación administrativa (legajos)</option><option value="Desincorporación de expedientes" selected>Desincorporación de expedientes</option></select></td><td><input name="otras_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="otras_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr class="total">
      <td class="left">Total otras actuaciones</td>
      <td><input type="text" id="totalOtras1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalOtras2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalOtras3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalOtras4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalOtras5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalOtrasTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <!-- Expedientes -->
    <tr><td class="group left" colspan="9">Expedientes</td></tr>
    <tr><td class="left"><select name="expedientes_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Nuevos" selected>Nuevos</option><option value="Con informe final">Con informe final</option><option value="Digitalizados">Digitalizados</option><option value="En resguardo">En resguardo</option></select></td><td><input name="expedientes_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr><td class="left"><select name="expedientes_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Nuevos">Nuevos</option><option value="Con informe final" selected>Con informe final</option><option value="Digitalizados">Digitalizados</option><option value="En resguardo">En resguardo</option></select></td><td><input name="expedientes_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr><td class="left"><select name="expedientes_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Nuevos">Nuevos</option><option value="Con informe final">Con informe final</option><option value="Digitalizados" selected>Digitalizados</option><option value="En resguardo">En resguardo</option></select></td><td><input name="expedientes_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr><td class="left"><select name="expedientes_actuaciones[]" style="width:100%;border:none;background:transparent;"><option value="Nuevos">Nuevos</option><option value="Con informe final">Con informe final</option><option value="Digitalizados">Digitalizados</option><option value="En resguardo" selected>En resguardo</option></select></td><td><input name="expedientes_semana1[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana2[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana3[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana4[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input name="expedientes_semana5[]" type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="" style="width:100%;border:none;background:transparent;"></td><td><input type="text" value="0" style="width:100%;border:none;background:transparent;"></td></tr>
    <tr class="total">
      <td class="left">Total expedientes</td>
      <td><input type="text" id="totalExpedientes1" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExpedientes2" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExpedientes3" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExpedientes4" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td><input type="text" id="totalExpedientes5" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
      <td></td>
      <td></td>
      <td><input type="text" id="totalExpedientesTotal" readonly style="width:100%;border:none;background:transparent;font-weight:bold;"></td>
    </tr>
    <tr><td colspan="9"><input type="submit" value="Enviar"></td></tr>
  </table>
  <?php if (!empty($message)): ?>
    <div class="notification"><?php echo $message; ?></div>
  <?php endif; ?>
    <script>
    function sumExternosInputs() {
      // Find the 'Usuarias y usuarios externos atendidos' group header
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Usuarias y usuarios externos atendidos')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      let sums = [0,0,0,0,0];
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          let val = inputs[k]?.value || "";
          let num = parseFloat(val.replace(/,/g, '.'));
          if (!isNaN(num)) sums[k] += num;
        }
      }
      for (let i = 0; i < 5; i++) {
        document.getElementById('totalExternos'+(i+1)).value = sums[i] || "";
      }
      document.getElementById('totalExternosTotal').value = sums.reduce((a,b)=>a+b,0) || "";
    }
        window.addEventListener('DOMContentLoaded', () => {
          // Attach listeners only to inputs in the 'Usuarias y usuarios externos atendidos' section
          const groupRows = Array.from(document.querySelectorAll('tr'));
          let startIdx = -1, endIdx = -1;
          for (let i = 0; i < groupRows.length; i++) {
            if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Usuarias y usuarios externos atendidos')) {
              startIdx = i + 1;
              for (let j = startIdx; j < groupRows.length; j++) {
                const nextGroup = groupRows[j].querySelector('td.group.left');
                const isTotal = groupRows[j].classList.contains('total');
                if (nextGroup || isTotal) {
                  endIdx = j;
                  break;
                }
              }
              break;
            }
          }
          if (startIdx === -1 || endIdx === -1) return;
          for (let i = startIdx; i < endIdx; i++) {
            const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
            for (let k = 0; k < 5; k++) {
              if (inputs[k]) {
                inputs[k].addEventListener('input', sumExternosInputs);
              }
            }
          }
          sumExternosInputs();
        });
      function sumDevolucionInputs() {
        // Find the 'Devolución de expedientes' group header
        const groupRows = Array.from(document.querySelectorAll('tr'));
        let startIdx = -1, endIdx = -1;
        for (let i = 0; i < groupRows.length; i++) {
          const groupInput = groupRows[i].querySelector('td.group.left input');
          if (groupInput && groupInput.value === 'Devolución de expedientes') {
            startIdx = i + 1;
            // Find end of section (next group header or total row)
            for (let j = startIdx; j < groupRows.length; j++) {
              const nextGroup = groupRows[j].querySelector('td.group.left input');
              const isTotal = groupRows[j].classList.contains('total');
              if (nextGroup || isTotal) {
                endIdx = j;
                break;
              }
            }
            break;
          }
        }
        if (startIdx === -1 || endIdx === -1) return;
        let sums = [0,0,0,0,0,0,0,0];
        for (let i = startIdx; i < endIdx; i++) {
          const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
          for (let k = 1; k <= 8; k++) {
            let val = inputs[k]?.value || "";
            let num = parseFloat(val.replace(/,/g, '.'));
            if (!isNaN(num)) sums[k-1] += num;
          }
        }
        for (let i = 0; i < 5; i++) {
          document.getElementById('totalDevolucion'+(i+1)).value = sums[i] || "";
        }
        document.getElementById('totalDevolucionTotal').value = sums.reduce((a,b)=>a+b,0) || "";
      }
      window.addEventListener('DOMContentLoaded', () => {
        // Attach listeners only to inputs in the 'Devolución de expedientes' section
        const groupRows = Array.from(document.querySelectorAll('tr'));
        let startIdx = -1, endIdx = -1;
        for (let i = 0; i < groupRows.length; i++) {
          const groupInput = groupRows[i].querySelector('td.group.left input');
          if (groupInput && groupInput.value === 'Devolución de expedientes') {
            startIdx = i + 1;
            for (let j = startIdx; j < groupRows.length; j++) {
              const nextGroup = groupRows[j].querySelector('td.group.left input');
              const isTotal = groupRows[j].classList.contains('total');
              if (nextGroup || isTotal) {
                endIdx = j;
                break;
              }
            }
            break;
          }
        }
        if (startIdx === -1 || endIdx === -1) return;
        for (let i = startIdx; i < endIdx; i++) {
          const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
          for (let k = 1; k <= 8; k++) {
            if (inputs[k]) {
              inputs[k].addEventListener('input', sumDevolucionInputs);
            }
          }
        }
        sumDevolucionInputs();
      });
      function sumPrestamoInputs() {
        // Find the 'Préstamo de expedientes' group header
        const groupRows = Array.from(document.querySelectorAll('tr'));
        let startIdx = -1, endIdx = -1;
        for (let i = 0; i < groupRows.length; i++) {
          const groupInput = groupRows[i].querySelector('td.group.left input');
          if (groupInput && groupInput.value === 'Préstamo de expedientes') {
            startIdx = i + 1;
            // Find end of section (next group header or total row)
            for (let j = startIdx; j < groupRows.length; j++) {
              const nextGroup = groupRows[j].querySelector('td.group.left input');
              const isTotal = groupRows[j].classList.contains('total');
              if (nextGroup || isTotal) {
                endIdx = j;
                break;
              }
            }
            break;
          }
        }
        if (startIdx === -1 || endIdx === -1) return;
        let sums = [0,0,0,0,0,0,0,0];
        for (let i = startIdx; i < endIdx; i++) {
          const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
          for (let k = 1; k <= 8; k++) {
            let val = inputs[k]?.value || "";
            let num = parseFloat(val.replace(/,/g, '.'));
            if (!isNaN(num)) sums[k-1] += num;
          }
        }
        for (let i = 0; i < 5; i++) {
          document.getElementById('totalPrestamo'+(i+1)).value = sums[i] || "";
        }
        document.getElementById('totalPrestamoTotal').value = sums.reduce((a,b)=>a+b,0) || "";
      }
      window.addEventListener('DOMContentLoaded', () => {
        // Attach listeners only to inputs in the 'Préstamo de expedientes' section
        const groupRows = Array.from(document.querySelectorAll('tr'));
        let startIdx = -1, endIdx = -1;
        for (let i = 0; i < groupRows.length; i++) {
          const groupInput = groupRows[i].querySelector('td.group.left input');
          if (groupInput && groupInput.value === 'Préstamo de expedientes') {
            startIdx = i + 1;
            for (let j = startIdx; j < groupRows.length; j++) {
              const nextGroup = groupRows[j].querySelector('td.group.left input');
              const isTotal = groupRows[j].classList.contains('total');
              if (nextGroup || isTotal) {
                endIdx = j;
                break;
              }
            }
            break;
          }
        }
        if (startIdx === -1 || endIdx === -1) return;
        for (let i = startIdx; i < endIdx; i++) {
          const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
          for (let k = 1; k <= 8; k++) {
            if (inputs[k]) {
              inputs[k].addEventListener('input', sumPrestamoInputs);
            }
          }
        }
        sumPrestamoInputs();
      });
    function sumGeneroInputs() {
      // Find the 'Usuarias y usuarios externos atendidos por género' group header
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Usuarias y usuarios externos atendidos por género')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      let sums = [0,0,0,0,0];
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          let val = inputs[k]?.value || "";
          let num = parseFloat(val.replace(/,/g, '.'));
          if (!isNaN(num)) sums[k] += num;
        }
      }
      for (let i = 0; i < 5; i++) {
        document.getElementById('totalGenero'+(i+1)).value = sums[i] || "";
      }
      document.getElementById('totalGeneroTotal').value = sums.reduce((a,b)=>a+b,0) || "";
    }
    window.addEventListener('DOMContentLoaded', () => {
      // Attach listeners only to inputs in the 'Usuarias y usuarios externos atendidos por género' section
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Usuarias y usuarios externos atendidos por género')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 8; k++) {
          if (inputs[k]) {
            inputs[k].addEventListener('input', sumGeneroInputs);
          }
        }
      }
      sumGeneroInputs();
    });
    function sumInternosInputs() {
      // Find the 'Usuarias y usuarios internos' group header
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Usuarias y usuarios internos')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      let sums = [0,0,0,0,0];
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          let val = inputs[k]?.value || "";
          let num = parseFloat(val.replace(/,/g, '.'));
          if (!isNaN(num)) sums[k] += num;
        }
      }
      for (let i = 0; i < 5; i++) {
        document.getElementById('totalInternos'+(i+1)).value = sums[i] || "";
      }
      document.getElementById('totalInternosTotal').value = sums.reduce((a,b)=>a+b,0) || "";
    }
    window.addEventListener('DOMContentLoaded', () => {
      // Attach listeners only to inputs in the 'Usuarias y usuarios internos' section
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Usuarias y usuarios internos')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          if (inputs[k]) {
            inputs[k].addEventListener('input', sumInternosInputs);
          }
        }
      }
      sumInternosInputs();
    });
    function sumOtrasInputs() {
      // Find the 'Otras Actuaciones' group header
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Otras Actuaciones')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      let sums = [0,0,0,0,0];
      for (let i = startIdx; i < endIdx; i++) {
        const elements = groupRows[i].querySelectorAll('td input[type="text"], td select');
        for (let k = 1; k <= 5; k++) {
          let val = elements[k]?.value || "";
          let num = parseFloat(val.replace(/,/g, '.'));
          if (!isNaN(num)) sums[k-1] += num;
        }
      }
      for (let i = 0; i < 5; i++) {
        document.getElementById('totalOtras'+(i+1)).value = sums[i] || "";
      }
      document.getElementById('totalOtrasTotal').value = sums.reduce((a,b)=>a+b,0) || "";
    }
    window.addEventListener('DOMContentLoaded', () => {
      // Attach listeners only to inputs in the 'Otras Actuaciones' section
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Otras Actuaciones')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          if (inputs[k]) {
            inputs[k].addEventListener('input', sumOtrasInputs);
          }
        }
      }
      sumOtrasInputs();
    });
    function sumExpedientesInputs() {
      // Find the 'Expedientes' group header
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Expedientes')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      let sums = [0,0,0,0,0];
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          let val = inputs[k]?.value || "";
          let num = parseFloat(val.replace(/,/g, '.'));
          if (!isNaN(num)) sums[k] += num;
        }
      }
      for (let i = 0; i < 5; i++) {
        document.getElementById('totalExpedientes'+(i+1)).value = sums[i] || "";
      }
      document.getElementById('totalExpedientesTotal').value = sums.reduce((a,b)=>a+b,0) || "";
    }
    window.addEventListener('DOMContentLoaded', () => {
      // Attach listeners only to inputs in the 'Expedientes' section
      const groupRows = Array.from(document.querySelectorAll('tr'));
      let startIdx = -1, endIdx = -1;
      for (let i = 0; i < groupRows.length; i++) {
        if (groupRows[i].querySelector('td.group.left') && groupRows[i].textContent.includes('Expedientes')) {
          startIdx = i + 1;
          for (let j = startIdx; j < groupRows.length; j++) {
            const nextGroup = groupRows[j].querySelector('td.group.left');
            const isTotal = groupRows[j].classList.contains('total');
            if (nextGroup || isTotal) {
              endIdx = j;
              break;
            }
          }
          break;
        }
      }
      if (startIdx === -1 || endIdx === -1) return;
      for (let i = startIdx; i < endIdx; i++) {
        const inputs = groupRows[i].querySelectorAll('td input[type="text"]');
        for (let k = 0; k < 5; k++) {
          if (inputs[k]) {
            inputs[k].addEventListener('input', sumExpedientesInputs);
          }
        }
      }
      sumExpedientesInputs();
    });
    </script>
    <script>
        function disableForm() {
            const inputs = document.querySelectorAll('input, select');
            inputs.forEach(element => {
                element.disabled = true;
            });
        }

        document.addEventListener('DOMContentLoaded', function() {
            const table = document.querySelector('table');
            const inputs = table.querySelectorAll('input[type="text"]');

    inputs.forEach(input => {
        input.addEventListener('input', function() {
            const row = this.closest('tr');
            const rowInputs = row.querySelectorAll('td:not(:first-child):not(:last-child) input[type="text"], td:not(:first-child):not(:last-child) select'); // Exclude first (Actuaciones) and last (Total) columns
            let sum = 0;
            rowInputs.forEach(inp => {
                const val = parseFloat(inp.value.replace(/,/g, '.')) || 0;
                sum += val;
            });
            const totalInput = row.querySelector('td:last-child input[type="text"]');
            if (totalInput) {
                totalInput.value = sum;
            }
        });
    });

    // Disable form if already submitted
    if (<?php echo $submitted ? 'true' : 'false'; ?>) {
        disableForm();
    }
        });
    </script>
  <p style="font-size:small;">Fuente: Oficina de Archivo</p>
  <p style="font-size:small;">Formato elaborado por la Coordinación de planificación Institucional</p>
</body>
</html>
