<?php
require '../auth_check.php';
require '../conexion.php';
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Asesoría - Tablas</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            font-size: 12px;
            margin: 20px;
        }
        h3 {
            font-weight: normal;
            margin-bottom: 5px;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            margin-bottom: 15px;
        }
        th, td {
            border: 1px solid #999;
            padding: 4px 6px;
            text-align: center;
            vertical-align: middle;
        }
        th {
            background-color: #a9c0de;
            font-weight: bold;
        }
        td.left-align {
            text-align: left;
        }
        td.bold {
            font-weight: bold;
        }
        .footer-text {
            font-size: 10px;
            font-style: italic;
            margin-top: -10px;
            margin-bottom: 20px;
        }
        .table-title {
            font-weight: bold;
            margin-bottom: 5px;
        }
        /* For multi-line header cells */
        th.multiline {
            white-space: normal;
            line-height: 1.2;
        }
    </style>
</head>
<body>
    <!-- Header -->
        <header class="dashboard-header">
            <div class="header-content">
               
                
                <div class="logo-container">
                    <img src="../logoigt.png" alt="Logo IGT" class="header-logo">
                    <h1>Sistema de Planificación</h1>
                </div>
                <div class="user-info">
                    <span>Bienvenido, <?php echo $_SESSION['nombre']; ?></span>
                    <a href="../logout.php" class="logout-btn">Cerrar Sesión</a>
                    <?php if ($_SESSION['rol'] == 'administrador'): ?>
                        | <a href="../dashboard.php" class="dashboard-link">Dashboard</a>
                    <?php endif; ?>
                </div>
            </div>
        </header>
        <br>
        <br>
        <hr>
    <h3>INSPECTORÍA GENERAL DE TRIBUNALES COORDINACIÓN DE PLANIFICACIÓN INSTITUCIONAL</h3>
   

    <form method="post" action="proceso_asesoria.php">
    <div class="table-title">Cuadro N° 1. Revisión y validación de proyectos por la Oficina de Asesoría Legal</div>
    <table>
        <thead>
            <tr>
                <th rowspan="2">ítems</th>
                <th rowspan="2">Actuaciones</th>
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
                <th rowspan="2">Total</th>
            </tr>
            <tr>
                <th>primera_semana</th>
                <th>segunda semana</th>
                <th>tercera semana</th>
                <th>cuarta semana</th>
                <th>quinta semana</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td class="bold">1</td>
                <td><select name="actuaciones[]">
<option selected>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">2</td>
                <td><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option selected>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">3</td>
                <td><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option selected>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">4</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option selected>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">5</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option selected>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
             <tr>
                <td class="bold">6</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option selected>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">7</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option selected>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">8</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option selected>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">9</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option selected>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">10</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option selected>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">11</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option selected>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">12</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option selected>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">13</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option selected>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">14</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option selected>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
            <tr>
                <td class="bold">15</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option selected>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
             <tr>
                <td class="bold">16</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option selected>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
              <tr>
                <td class="bold">17</td>
                <td class="bold left-align"><select name="actuaciones[]">
<option>Opinión Jurídica / Dictamen</option>
<option>Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)</option>
<option>Otras Opiniones de carácter Jurídico</option>
<option>Representación a la IGT</option>
<option>Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)</option>
<option>Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)</option>
<option>Revisión de proyectos</option>
<option>Leyes</option>
<option>Reglamentos</option>
<option>Convenios o Contratos</option>
<option>Otros</option>
<option>Recopilación y sistematización</option>
<option>Legislación</option>
<option>Jurisprudencia</option>
<option>Asesorías Jurídicas y Consultas (Informes al Despacho)</option>
<option>Revisión de la fundamentación de actos conclusivos (Excepcional)</option>
<option selected>Otras actividades excepcionales (asignadas por el Despacho)</option>
</select></td>
                <td><input type="text" value="0" name="primera_semana[]" /></td><td><input type="text" value="0" name="segunda_semana[]" /></td><td><input type="text" value="0" name="tercera_semana[]" /></td><td><input type="text" value="0" name="cuarta_semana[]" /></td><td><input type="text" value="0" name="quinta_semana[]" /></td><td><input type="text" value="0" /></td>
                <td><input type="text" value="0" name="total[]" /></td>
            </tr>
        </tbody>
        <tr><td colspan="9"><input type="submit" name="submit" value="Enviar" <?php if (isset($_SESSION['cuadro1_locked'])) echo 'disabled'; ?>></td></tr>
    </table>
    </form>
    <?php if (isset($_GET['success']) && $_GET['success'] == '1') { echo '<p>La información fue enviada con éxito.</p>'; } ?>
    <div class="footer-text">Fuente: Oficina de Asesoría Legal</div>

    <div class="table-title">Cuadro N° 2. Resumen de las Actividades Ejecutadas</div>
    <form method="post" action="proceso_asesoria.php">
    <table>
        <thead>
            <tr>
                <th>ítems</th>
                <th>Descripción</th>
                <th>Contenido/Asunto</th>
                <th>Observación</th>
                <th>Fecha de emisión</th>
            </tr>
        </thead>
        <tbody>
            <!-- Empty rows as in image -->
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
            <tr><td><input type="text" name="items[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="contenido[]" /></td><td><input type="text" name="observacion[]" /></td><td><input type="text" name="fecha_emision[]" /></td></tr>
        </tbody>
         <tr><td colspan="5"><input type="submit" name="submit_cuadro2" value="Enviar" <?php if (isset($_SESSION['cuadro2_locked'])) echo 'disabled'; ?>></td></tr>
    </table>
    </form>
    <?php  if (isset($_GET['success_cuadro2']) && $_GET['success_cuadro2'] == '1') { echo '<p>La información del Cuadro 2 fue enviada con éxito.</p>'; } ?>
    <div class="footer-text">Fuente: Oficina de Asesoría Legal</div>

    <div class="table-title">Cuadro N° 3. Resumen de las Actividades Extraordinarias</div>
    <form method="post" action="proceso_asesoria.php">
    <table>
        <thead>
            <tr>
                <th>Fecha</th>
                <th>Descripción</th>
                <th>Asunto</th>
            </tr>
        </thead>
        <tbody>
            <!-- Empty rows as in image -->
            <tr><td><input type="text" name="fecha[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="asunto[]" /></td></tr>
            <tr><td><input type="text" name="fecha[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="asunto[]" /></td></tr>
            <tr><td><input type="text" name="fecha[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="asunto[]" /></td></tr>
            <tr><td><input type="text" name="fecha[]" /></td><td><input type="text" name="descripcion[]" /></td><td><input type="text" name="asunto[]" /></td></tr>


        </tbody>
        <tr><td colspan="3"><input type="submit" name="submit_cuadro3" value="Enviar" <?php if (isset($_SESSION['cuadro3_locked'])) echo 'disabled'; ?>></td></tr>
    </table>
    </form>
    <?php if (isset($_GET['success_cuadro3']) && $_GET['success_cuadro3'] == '1') { echo '<p>La información fue enviada con éxito.</p>'; } ?>
    <div class="footer-text">Formato elaborado por la Coordinación de planificación Institucional</div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const table = document.querySelector('table'); // First table
            const inputs = table.querySelectorAll('input[type="text"]');

            inputs.forEach(input => {
                input.addEventListener('input', function() {
                    const row = this.closest('tr');
                    const rowInputs = row.querySelectorAll('td:not(:first-child):not(:nth-child(2)):not(:last-child) input[type="text"]'); // Exclude items, Actuaciones, and Total columns
                    let sum = 0;
                    rowInputs.forEach(inp => {
                        const val = parseFloat(inp.value) || 0;
                        sum += val;
                    });
                    const totalInput = row.querySelector('td:last-child input[type="text"]');
                    if (totalInput) {
                        totalInput.value = sum;
                    }
                });
            });
        });
    </script>
</body>
</html>
