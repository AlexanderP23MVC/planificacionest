<?php
session_start();
require '../auth_check.php';
require '../conexion.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit'])) {
    // Arrays from form: actuaciones[], primera_semana[], etc.
    $mes = $_POST['mes'] ?? '';
    $actuaciones = $_POST['actuaciones'] ?? [];
    $primera_semana = $_POST['primera_semana'] ?? [];
    $segunda_semana = $_POST['segunda_semana'] ?? [];
    $tercera_semana = $_POST['tercera_semana'] ?? [];
    $cuarta_semana = $_POST['cuarta_semana'] ?? [];
    $quinta_semana = $_POST['quinta_semana'] ?? [];
    $total = $_POST['total'] ?? [];

    // Prepare insert statement
    $stmt = $conn->prepare("INSERT INTO asesoria (mes, actuaciones, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, total) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
    if (!$stmt) {
        die("Error preparing statement: " . $conn->error);
    }

    $success = true;
    $count = count($actuaciones);
    for ($i = 0; $i < $count; $i++) {
        $act = $actuaciones[$i] ?? '';
        $p1 = (int)($primera_semana[$i] ?? 0);
        $p2 = (int)($segunda_semana[$i] ?? 0);
        $p3 = (int)($tercera_semana[$i] ?? 0);
        $p4 = (int)($cuarta_semana[$i] ?? 0);
        $p5 = (int)($quinta_semana[$i] ?? 0);
        $tot = (int)($total[$i] ?? 0);

        $stmt->bind_param("ssiiiiii", $mes, $act, $p1, $p2, $p3, $p4, $p5, $tot);
        if (!$stmt->execute()) {
            $success = false;
            break;
        }
    }
    $stmt->close();

    if ($success) {
        $_SESSION['cuadro1_locked'] = true;
        header('Location: asesoria.php?success=1');
        exit;
    } else {
        // Optional: handle error, for now redirect with error
        header('Location: asesoria.php?error=1');
        exit;
    }
} else if (isset($_POST['submit_cuadro2'])) {
    // Handle cuadro2
    $items = $_POST['items'] ?? [];
    $descripcion = $_POST['descripcion'] ?? [];
    $contenido = $_POST['contenido'] ?? [];
    $observacion = $_POST['observacion'] ?? [];
    $fecha_emision = $_POST['fecha_emision'] ?? [];

    $stmt = $conn->prepare("INSERT INTO asesoria2 (items, descripcion, contenido, observacion, fecha_emision) VALUES (?, ?, ?, ?, ?)");
    if (!$stmt) {
        die("Error preparing statement: " . $conn->error);
    }

    $success = true;
    $count = count($items);
    for ($i = 0; $i < $count; $i++) {
        $it = $items[$i] ?? '';
        $desc = $descripcion[$i] ?? '';
        $cont = $contenido[$i] ?? '';
        $obs = $observacion[$i] ?? '';
        $fecha = $fecha_emision[$i] ?? '';

        $stmt->bind_param("sssss", $it, $desc, $cont, $obs, $fecha);
        if (!$stmt->execute()) {
            $success = false;
            break;
        }
    }
    $stmt->close();

    if ($success) {
        $_SESSION['cuadro2_locked'] = true;
        header('Location: asesoria.php?success_cuadro2=1');
        exit;
    } else {
        header('Location: asesoria.php?error_cuadro2=1');
        exit;
    }
} else if (isset($_POST['submit_cuadro3'])) {
    // Handle cuadro3
    $fecha = $_POST['fecha'] ?? [];
    $descripcion = $_POST['descripcion'] ?? [];
    $asunto = $_POST['asunto'] ?? [];

    $stmt = $conn->prepare("INSERT INTO asesoria3 (fecha, descripcion, asunto) VALUES (?, ?, ?)");
    if (!$stmt) {
        die("Error preparing statement: " . $conn->error);
    }

    $success = true;
    $count = count($fecha);
    for ($i = 0; $i < $count; $i++) {
        $fec = $fecha[$i] ?? '';
        $desc = $descripcion[$i] ?? '';
        $asu = $asunto[$i] ?? '';

        $stmt->bind_param("sss", $fec, $desc, $asu);
        if (!$stmt->execute()) {
            $success = false;
            break;
        }
    }
    $stmt->close();

    if ($success) {
        $_SESSION['cuadro3_locked'] = true;
        header('Location: asesoria.php?success_cuadro3=1');
        exit;
    } else {
        header('Location: asesoria.php?error_cuadro3=1');
        exit;
    }
} else {
    // Not a POST or no submit, redirect back
    header('Location: asesoria.php');
    exit;
}
?>
