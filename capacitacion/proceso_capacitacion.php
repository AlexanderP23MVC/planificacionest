<?php
session_start();
require '../auth_check.php';
require '../conexion.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $cuadro = $_POST['cuadro'] ?? '';

    if ($cuadro === '1') {
        // Cuadro 1: capacitacion - Overwrite existing records for the month
        $mes = $_POST['mes'] ?? '';
        $programa = $_POST['nombre_programa'] ?? [];
        $tipo_formacion = $_POST['tipo_formacion'] ?? [];
        $primera_semana = $_POST['primera_semana'] ?? [];
        $segunda_semana = $_POST['segunda_semana'] ?? [];
        $tercera_semana = $_POST['tercera_semana'] ?? [];
        $cuarta_semana = $_POST['cuarta_semana'] ?? [];
        $quinta_semana = $_POST['quinta_semana'] ?? [];

        // Delete existing records for the month
        $delete_stmt = $conn->prepare("DELETE FROM capacitacion WHERE mes = ?");
        $delete_stmt->bind_param("s", $mes);
        $delete_stmt->execute();
        $delete_stmt->close();

        // Insert new records
        $stmt = $conn->prepare("INSERT INTO capacitacion (mes, nombre_programa, tipo_formacion, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
        $success = true;
        $count = count($programa);
        for ($i = 0; $i < $count; $i++) {
            $prog = $programa[$i] ?? '';
            $tipo = $tipo_formacion[$i] ?? '';
            $p1 = $primera_semana[$i] ?? '';
            $p2 = $segunda_semana[$i] ?? '';
            $p3 = $tercera_semana[$i] ?? '';
            $p4 = $cuarta_semana[$i] ?? '';
            $p5 = $quinta_semana[$i] ?? '';
            $stmt->bind_param("ssssssss", $mes, $prog, $tipo, $p1, $p2, $p3, $p4, $p5);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();
        if ($success) {
            $_SESSION['cuadro1_locked'] = true;
            header('Location: capacitacion.php?success_cuadro1=1');
        } else {
            header('Location: capacitacion.php?error_cuadro1=1');
        }
        exit;
    } elseif ($cuadro === '2') {
        // Cuadro 2: capacitacion2 - Overwrite existing records for the month
        $mes = $_POST['mes'] ?? '';
        $actividades = $_POST['actividad'] ?? [];
        $primera_semana = $_POST['primera_semana'] ?? [];
        $segunda_semana = $_POST['segunda_semana'] ?? [];
        $tercera_semana = $_POST['tercera_semana'] ?? [];
        $cuarta_semana = $_POST['cuarta_semana'] ?? [];
        $quinta_semana = $_POST['quinta_semana'] ?? [];

        // Delete existing records for the month
        $delete_stmt = $conn->prepare("DELETE FROM capacitacion2 WHERE mes = ?");
        $delete_stmt->bind_param("s", $mes);
        $delete_stmt->execute();
        $delete_stmt->close();

        // Insert new records
        $stmt = $conn->prepare("INSERT INTO capacitacion2 (mes, actividades, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana) VALUES (?, ?, ?, ?, ?, ?, ?)");
        $success = true;
        $count = count($actividades);
        for ($i = 0; $i < $count; $i++) {
            $act = $actividades[$i] ?? '';
            $p1 = $primera_semana[$i] ?? '';
            $p2 = $segunda_semana[$i] ?? '';
            $p3 = $tercera_semana[$i] ?? '';
            $p4 = $cuarta_semana[$i] ?? '';
            $p5 = $quinta_semana[$i] ?? '';
            $stmt->bind_param("sssssss", $mes, $act, $p1, $p2, $p3, $p4, $p5);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();
        if ($success) {
            $_SESSION['cuadro2_locked'] = true;
            header('Location: capacitacion.php?success_cuadro2=1');
        } else {
            header('Location: capacitacion.php?error_cuadro2=1');
        }
        exit;
    } elseif ($cuadro === '3') {
        // Cuadro 3: capacitacion3
        $fecha = $_POST['fecha'] ?? [];
        $descripcion = $_POST['descripcion'] ?? [];

        $stmt = $conn->prepare("INSERT INTO capacitacion3 (fecha, descripcion) VALUES (?, ?)");
        $success = true;
        $count = count($fecha);
        for ($i = 0; $i < $count; $i++) {
            $fec = $fecha[$i] ?? '';
            $desc = $descripcion[$i] ?? '';
            $stmt->bind_param("ss", $fec, $desc);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();
        if ($success) {
            $_SESSION['cuadro3_locked'] = true;
            header('Location: capacitacion.php?success_cuadro3=1');
        } else {
            header('Location: capacitacion.php?error_cuadro3=1');
        }
        exit;
    } elseif ($cuadro === '4') {
        // Cuadro 4: capacitacion4, capacitacion4_1, capacitacion4_2
        $fecha_inicio = $_POST['fecha_inicio'] ?? [];
        $nombre_curso = $_POST['nombre_curso'] ?? [];
        $nombre_modulo = $_POST['nombre_modulo'] ?? [];
        $tipo_metodologia = $_POST['tipo_metodologia'] ?? [];
        $lugar = $_POST['lugar'] ?? [];
        $duracion = $_POST['duracion'] ?? [];
        $alc_masculino = $_POST['alc_masculino'] ?? [];
        $alc_femenino = $_POST['alc_femenino'] ?? [];
        $alc_total = $_POST['alc_total'] ?? [];
        $fecha_culminacion = $_POST['fecha_culminacion'] ?? [];
        $part_masculino = $_POST['part_masculino'] ?? [];
        $part_femenino = $_POST['part_femenino'] ?? [];
        $part_total = $_POST['part_total'] ?? [];

        $stmt4 = $conn->prepare("INSERT INTO capacitacion4 (fecha_inicio, nombre_curso, nombre_modulo, tipo_metodologia, lugar, duracion, fecha_culminacion) VALUES (?, ?, ?, ?, ?, ?, ?)");
        $success = true;
        $count = count($fecha_inicio);
        for ($i = 0; $i < $count; $i++) {
            $fi = $fecha_inicio[$i] ?? '';
            $nc = $nombre_curso[$i] ?? '';
            $nm = $nombre_modulo[$i] ?? '';
            $tm = $tipo_metodologia[$i] ?? '';
            $lug = $lugar[$i] ?? '';
            $dur = $duracion[$i] ?? '';
            $fc = $fecha_culminacion[$i] ?? '';
            $stmt4->bind_param("sssssss", $fi, $nc, $nm, $tm, $lug, $dur, $fc);
            if (!$stmt4->execute()) {
                $success = false;
                break;
            }
        }
        $stmt4->close();
        if ($success) {
            // Insert Alcance / Población into capacitacion4_1
            $stmt41 = $conn->prepare("INSERT INTO capacitacion4_1 (masculino, femenino, total) VALUES (?, ?, ?)");
            for ($i = 0; $i < $count; $i++) {
                $am = $alc_masculino[$i] ?? '';
                $af = $alc_femenino[$i] ?? '';
                $at = $alc_total[$i] ?? '';
                $stmt41->bind_param("sss", $am, $af, $at);
                if (!$stmt41->execute()) {
                    $success = false;
                    break;
                }
            }
            $stmt41->close();

            // Insert Participantes Formados / Capacitados into capacitacion4_2
            $stmt42 = $conn->prepare("INSERT INTO capacitacion4_2 (masculino, femenino, total) VALUES (?, ?, ?)");
            for ($i = 0; $i < $count; $i++) {
                $pm = $part_masculino[$i] ?? '';
                $pf = $part_femenino[$i] ?? '';
                $pt = $part_total[$i] ?? '';
                $stmt42->bind_param("sss", $pm, $pf, $pt);
                if (!$stmt42->execute()) {
                    $success = false;
                    break;
                }
            }
            $stmt42->close();
        }
        if ($success) {
            $_SESSION['cuadro4_locked'] = true;
            header('Location: capacitacion.php?success_cuadro4=1');
        } else {
            header('Location: capacitacion.php?error_cuadro4=1');
        }
        exit;
    } elseif ($cuadro === '5') {
        // Cuadro 5: capacitacion5
        $logros = $_POST['logro'] ?? [];

        $stmt = $conn->prepare("INSERT INTO capacitacion5 (logros) VALUES (?)");
        $success = true;
        $count = count($logros);
        for ($i = 0; $i < $count; $i++) {
            $log = $logros[$i] ?? '';
            $stmt->bind_param("s", $log);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();
        if ($success) {
            $_SESSION['cuadro5_locked'] = true;
            header('Location: capacitacion.php?success_cuadro5=1');
        } else {
            header('Location: capacitacion.php?error_cuadro5=1');
        }
        exit;
    } elseif ($cuadro === '6') {
        // Cuadro 6: capacitacion6, capacitacion6.1
        $estado = $_POST['estado'] ?? [];
        $mes = $_POST['mes'] ?? [];
        $semana = $_POST['semana'] ?? [];
        $dia = $_POST['dia'] ?? [];
        $nombre_jornada = $_POST['nombre_jornada'] ?? [];
        $lugar = $_POST['lugar'] ?? [];
        $poblacion_objetivo = $_POST['poblacion_objetivo'] ?? [];
        $descripcion_actividades = $_POST['descripcion_actividades'] ?? [];
        $total_atendidos = $_POST['total_atendidos'] ?? [];
        $femenino = $_POST['femenino'] ?? [];
        $masculino = $_POST['masculino'] ?? [];

        $stmt6 = $conn->prepare("INSERT INTO capacitacion6 (estado, mes, semana, dia, nombre_jornada, lugar, poblacion_objetivo, descripcion_actividades) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
        $success = true;
        $count = count($estado);
        for ($i = 0; $i < $count; $i++) {
            $est = $estado[$i] ?? '';
            $m = $mes[$i] ?? '';
            $sem = $semana[$i] ?? '';
            $d = $dia[$i] ?? '';
            $nj = $nombre_jornada[$i] ?? '';
            $lug = $lugar[$i] ?? '';
            $po = $poblacion_objetivo[$i] ?? '';
            $da = $descripcion_actividades[$i] ?? '';
            $stmt6->bind_param("ssssssss", $est, $m, $sem, $d, $nj, $lug, $po, $da);
            if (!$stmt6->execute()) {
                $success = false;
                break;
            }
        }
        $stmt6->close();
        if ($success) {
            // Insert Personas Atendidas into capacitacion6.1
            $stmt61 = $conn->prepare("INSERT INTO capacitacion6_1 (total, femenino, masculino) VALUES (?, ?, ?)");
            for ($i = 0; $i < $count; $i++) {
                $t = $total_atendidos[$i] ?? '';
                $f = $femenino[$i] ?? '';
                $m = $masculino[$i] ?? '';
                $stmt61->bind_param("sss", $t, $f, $m);
                if (!$stmt61->execute()) {
                    $success = false;
                    break;
                }
            }
            $stmt61->close();
        }
        if ($success) {
            $_SESSION['cuadro6_locked'] = true;
            header('Location: capacitacion.php?success_cuadro6=1');
        } else {
            header('Location: capacitacion.php?error_cuadro6=1');
        }
        exit;
    } elseif ($cuadro === '6_1') {
        // Cuadro 6 personas atendidas: capacitacion6.1
        $total = $_POST['total'] ?? [];
        $femenino = $_POST['femenino'] ?? [];
        $masculino = $_POST['masculino'] ?? [];

        $stmt = $conn->prepare("INSERT INTO capacitacion6_1 (total, femenino, masculino) VALUES (?, ?, ?)");
        $success = true;
        $count = count($total);
        for ($i = 0; $i < $count; $i++) {
            $t = $total[$i] ?? '';
            $f = $femenino[$i] ?? '';
            $m = $masculino[$i] ?? '';
            $stmt->bind_param("sss", $t, $f, $m);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();
        if ($success) {
            $_SESSION['cuadro6_1_locked'] = true;
            header('Location: capacitacion.php?success_cuadro6_1=1');
        } else {
            header('Location: capacitacion.php?error_cuadro6_1=1');
        }
        exit;
    } elseif ($cuadro === '7') {
        // Cuadro 7: capacitacion7, capacitacion7.1
        $estado = $_POST['estado'] ?? [];
        $mes = $_POST['mes'] ?? [];
        $semana = $_POST['semana'] ?? [];
        $dia = $_POST['dia'] ?? [];
        $nombre_jornada = $_POST['nombre_jornada'] ?? [];
        $lugar = $_POST['lugar'] ?? [];
        $poblacion_objetivo = $_POST['poblacion_objetivo'] ?? [];
        $descripcion_actividades = $_POST['descripcion_actividades'] ?? [];
        $total_atendidos = $_POST['total_atendidos'] ?? [];
        $femenino = $_POST['femenino'] ?? [];
        $masculino = $_POST['masculino'] ?? [];

        $stmt7 = $conn->prepare("INSERT INTO capacitacion7 (estado, mes, semana, dia, nombre_jornada, lugar, poblacion_objetivo, descripcion_actividades) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
        $success = true;
        $count = count($estado);
        for ($i = 0; $i < $count; $i++) {
            $est = $estado[$i] ?? '';
            $m = $mes[$i] ?? '';
            $sem = $semana[$i] ?? '';
            $d = $dia[$i] ?? '';
            $nj = $nombre_jornada[$i] ?? '';
            $lug = $lugar[$i] ?? '';
            $po = $poblacion_objetivo[$i] ?? '';
            $da = $descripcion_actividades[$i] ?? '';
            $stmt7->bind_param("ssssssss", $est, $m, $sem, $d, $nj, $lug, $po, $da);
            if (!$stmt7->execute()) {
                $success = false;
                break;
            }
        }
        $stmt7->close();
        if ($success) {
            // Insert Personas Atendidas into capacitacion7_1
            $stmt71 = $conn->prepare("INSERT INTO capacitacion7_1 (total, femenino, masculino) VALUES (?, ?, ?)");
            for ($i = 0; $i < $count; $i++) {
                $t = $total_atendidos[$i] ?? '';
                $f = $femenino[$i] ?? '';
                $m = $masculino[$i] ?? '';
                $stmt71->bind_param("sss", $t, $f, $m);
                if (!$stmt71->execute()) {
                    $success = false;
                    break;
                }
            }
            $stmt71->close();
        }
        if ($success) {
            $_SESSION['cuadro7_locked'] = true;
            header('Location: capacitacion.php?success_cuadro7=1');
        } else {
            header('Location: capacitacion.php?error_cuadro7=1');
        }
        exit;
    } elseif ($cuadro === '7_1') {
        // Cuadro 7 personas atendidas: capacitacion7.1
        $total = $_POST['total'] ?? [];
        $femenino = $_POST['femenino'] ?? [];
        $masculino = $_POST['masculino'] ?? [];

        $stmt = $conn->prepare("INSERT INTO capacitacion7_1 (total, femenino, masculino) VALUES (?, ?, ?)");
        $success = true;
        $count = count($total);
        for ($i = 0; $i < $count; $i++) {
            $t = $total[$i] ?? '';
            $f = $femenino[$i] ?? '';
            $m = $masculino[$i] ?? '';
            $stmt->bind_param("sss", $t, $f, $m);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();
        if ($success) {
            $_SESSION['cuadro7_1_locked'] = true;
            header('Location: capacitacion.php?success_cuadro7_1=1');
        } else {
            header('Location: capacitacion.php?error_cuadro7_1=1');
        }
        exit;
    }  
    } else {
    header('Location: capacitacion.php');
    exit;
}
?>
