<?php
//session_start(); 
require '../auth_check.php';
require '../conexion.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $mes = $_POST['mes'] ?? 'SEPTIEMBRE';
    $codigo_operacion = uniqid('informatica_', true);

    // Cuadro N°1: Actividades de Procesos de Sistemas
    // Process only when the specific submit button for cuadro1 was pressed
    if (isset($_POST['submit_cuadro1']) && isset($_POST['cuadro1_gestion'])) {
        $gestion = $_POST['cuadro1_gestion'];
        $primera_semana = $_POST['cuadro1_primera_semana'];
        $segunda_semana = $_POST['cuadro1_segunda_semana'];
        $tercera_semana = $_POST['cuadro1_tercera_semana'];
        $cuarta_semana = $_POST['cuadro1_cuarta_semana'];
        $quinta_semana = $_POST['cuadro1_quinta_semana'];

        $stmt = $conn->prepare("INSERT INTO informatica (gestion, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes) VALUES (?, ?, ?, ?, ?, ?, ?)");
        if (!$stmt) {
            die("Error preparing statement: " . $conn->error);
        }

        $success = true;
        $count = count($gestion);
        for ($i = 0; $i < $count; $i++) {
            $ges = $gestion[$i] ?? '';
            $p1 = $primera_semana[$i] ?? '';
            $p2 = $segunda_semana[$i] ?? '';
            $p3 = $tercera_semana[$i] ?? '';
            $p4 = $cuarta_semana[$i] ?? '';
            $p5 = $quinta_semana[$i] ?? '';

            $stmt->bind_param("sssssss", $ges, $p1, $p2, $p3, $p4, $p5, $mes);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();

        if (!$success) {
            header('Location: informatica.php?error_cuadro1=1');
            exit;
        }
    }

    // Cuadro N°2: Medios de recepción de las solicitudes por usuarias y usuarios
    if (isset($_POST['cuadro2_gestion'])) {
        $gestion = $_POST['cuadro2_gestion'];
        $primera_semana = $_POST['cuadro2_primera_semana'];
        $segunda_semana = $_POST['cuadro2_segunda_semana'];
        $tercera_semana = $_POST['cuadro2_tercera_semana'];
        $cuarta_semana = $_POST['cuadro2_cuarta_semana'];
        $quinta_semana = $_POST['cuadro2_quinta_semana'];

        $stmt = $conn->prepare("INSERT INTO informatica2 (gestion, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes) VALUES (?, ?, ?, ?, ?, ?, ?)");
        if (!$stmt) {
            die("Error preparing statement: " . $conn->error);
        }

        $success = true;
        $count = count($gestion);
        for ($i = 0; $i < $count; $i++) {
            $ges = $gestion[$i] ?? '';
            $p1 = $primera_semana[$i] ?? '';
            $p2 = $segunda_semana[$i] ?? '';
            $p3 = $tercera_semana[$i] ?? '';
            $p4 = $cuarta_semana[$i] ?? '';
            $p5 = $quinta_semana[$i] ?? '';

            $stmt->bind_param("sssssss", $ges, $p1, $p2, $p3, $p4, $p5, $mes);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();

        if (!$success) {
            header('Location: informatica.php?error_cuadro2=1');
            exit;
        }
    }

    // Cuadro N°3: Otras actividades
    if (isset($_POST['cuadro3_actividad'])) {
        $actividad = $_POST['cuadro3_actividad'];
        $fecha = $_POST['cuadro3_fecha'];

        $stmt = $conn->prepare("INSERT INTO informatica3 (actividad, fecha) VALUES (?, ?)");
        if (!$stmt) {
            die("Error preparing statement: " . $conn->error);
        }

        $success = true;
        $count = count($actividad);
        for ($i = 0; $i < $count; $i++) {
            $act = $actividad[$i] ?? '';
            $fec = $fecha[$i] ?? '';

            $stmt->bind_param("ss", $act, $fec);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();

        if (!$success) {
            header('Location: informatica.php?error_cuadro3=1');
            exit;
        }
    }

    // Cuadro N°4: Elaboración de sistemas
    if (isset($_POST['cuadro4_nombre'])) {
        $nombre = $_POST['cuadro4_nombre'];
        $descripcion = $_POST['cuadro4_descripcion'];
        $fecha = $_POST['cuadro4_fecha'];

        $stmt = $conn->prepare("INSERT INTO informatica4 (nombre, descripcion, fecha) VALUES (?, ?, ?)");
        if (!$stmt) {
            die("Error preparing statement: " . $conn->error);
        }

        $success = true;
        $count = count($nombre);
        for ($i = 0; $i < $count; $i++) {
            $nom = $nombre[$i] ?? '';
            $desc = $descripcion[$i] ?? '';
            $fec = $fecha[$i] ?? '';

            $stmt->bind_param("sss", $nom, $desc, $fec);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();

        if (!$success) {
            header('Location: informatica.php?error_cuadro4=1');
            exit;
        }
    }

    // Cuadro N°5: Actualización de sistemas
    if (isset($_POST['cuadro5_nombre_sistema'])) {
        $nombre_sistema = $_POST['cuadro5_nombre_sistema'];
        $nombre_modulo = $_POST['cuadro5_nombre_modulo'];
        $tipo_gestion = $_POST['cuadro5_tipo_gestion'];
        $fecha = $_POST['cuadro5_fecha'];

        $stmt = $conn->prepare("INSERT INTO informatica5 (nombre_sistema, nombre_modulo, tipo_gestion, fecha) VALUES (?, ?, ?, ?)");
        if (!$stmt) {
            die("Error preparing statement: " . $conn->error);
        }

        $success = true;
        $count = count($nombre_sistema);
        for ($i = 0; $i < $count; $i++) {
            $nom_sys = $nombre_sistema[$i] ?? '';
            $nom_mod = $nombre_modulo[$i] ?? '';
            $tipo = $tipo_gestion[$i] ?? '';
            $fec = $fecha[$i] ?? '';

            $stmt->bind_param("ssss", $nom_sys, $nom_mod, $tipo, $fec);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();

        if (!$success) {
            header('Location: informatica.php?error_cuadro5=1');
            exit;
        }
    }

    // Cuadro N°6: Descripción del Soporte Técnico
    if (isset($_POST['cuadro6_tipo_gestion'])) {
        $tipo_gestion = $_POST['cuadro6_tipo_gestion'];
        $departamento = $_POST['cuadro6_nombre_departamento'];
        $usuario = $_POST['cuadro6_nombre_usuario'];
        $observacion = $_POST['cuadro6_observacion'];
        $fecha = $_POST['cuadro6_fecha'];

        $stmt = $conn->prepare("INSERT INTO informatica6 (tipo_gestion, nombre_departamento, nombre_usuario, observacion, fecha) VALUES (?, ?, ?, ?, ?)");
        if (!$stmt) {
            die("Error preparing statement: " . $conn->error);
        }

        $success = true;
        $count = count($tipo_gestion);
        for ($i = 0; $i < $count; $i++) {
            $tipo = $tipo_gestion[$i] ?? '';
            $dep = $departamento[$i] ?? '';
            $usu = $usuario[$i] ?? '';
            $obs = $observacion[$i] ?? '';
            $fec = $fecha[$i] ?? '';

            $stmt->bind_param("sssss", $tipo, $dep, $usu, $obs, $fec);
            if (!$stmt->execute()) {
                $success = false;
                break;
            }
        }
        $stmt->close();

        if (!$success) {
            header('Location: informatica.php?error_cuadro6=1');
            exit;
        }
    }

    // Set locks and messages independently for each cuadro processed
    if (isset($_POST['submit_cuadro1']) && isset($_POST['cuadro1_gestion'])) {
        $_SESSION['informatica_cuadro1_locked'] = true;
        $_SESSION['cuadro1_message'] = "Información enviada correctamente a la tabla informatica";
    }
    if (isset($_POST['cuadro2_gestion'])) {
        $_SESSION['informatica_cuadro2_locked'] = true;
        $_SESSION['cuadro2_message'] = "Información enviada correctamente a la tabla informatica2";
    }
    if (isset($_POST['cuadro3_actividad'])) {
        $_SESSION['informatica_cuadro3_locked'] = true;
        $_SESSION['cuadro3_message'] = "Información enviada correctamente a la tabla informatica3";
    }
    if (isset($_POST['cuadro4_nombre'])) {
        $_SESSION['informatica_cuadro4_locked'] = true;
        $_SESSION['cuadro4_message'] = "Información enviada correctamente a la tabla informatica4";
    }
    if (isset($_POST['cuadro5_nombre_sistema'])) {
        $_SESSION['informatica_cuadro5_locked'] = true;
        $_SESSION['cuadro5_message'] = "Información enviada correctamente a la tabla informatica5";
    }
    if (isset($_POST['cuadro6_tipo_gestion'])) {
        $_SESSION['informatica_cuadro6_locked'] = true;
        $_SESSION['cuadro6_message'] = "Información enviada correctamente a la tabla informatica6";
    }

    header("Location: informatica.php?codigo_operacion=" . $codigo_operacion);
    exit();
} else {
    header("Location: informatica.php?message=Método no permitido.");
    exit();
}
?>
