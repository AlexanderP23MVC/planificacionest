<?php
require '../auth_check.php';
require '../conexion.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $mes = 'SEPTIEMBRE';
    $codigo_operacion = uniqid('archivo_', true);

    // Procesar datos de préstamo
    if (isset($_POST['prestamo_actuaciones'])) {
        $prestamo_actuaciones = $_POST['prestamo_actuaciones'];
        $prestamo_expedientes = 'Préstamo';
        $prestamo_semana1 = $_POST['prestamo_semana1'];
        $prestamo_semana2 = $_POST['prestamo_semana2'];
        $prestamo_semana3 = $_POST['prestamo_semana3'];
        $prestamo_semana4 = $_POST['prestamo_semana4'];
        $prestamo_semana5 = $_POST['prestamo_semana5'];

        for ($i = 0; $i < count($prestamo_actuaciones); $i++) {
            $stmt = $conn->prepare("INSERT INTO archivo (actuaciones, expedientes, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("sssssssss", $prestamo_actuaciones[$i], $prestamo_expedientes, $prestamo_semana1[$i], $prestamo_semana2[$i], $prestamo_semana3[$i], $prestamo_semana4[$i], $prestamo_semana5[$i], $mes, $codigo_operacion);
            $stmt->execute();
            $stmt->close();
        }
    }

    // Procesar datos de devolución
    if (isset($_POST['devolucion_actuaciones'])) {
        $devolucion_actuaciones = $_POST['devolucion_actuaciones'];
        $devolucion_semana1 = $_POST['devolucion_semana1'];
        $devolucion_semana2 = $_POST['devolucion_semana2'];
        $devolucion_semana3 = $_POST['devolucion_semana3'];
        $devolucion_semana4 = $_POST['devolucion_semana4'];
        $devolucion_semana5 = $_POST['devolucion_semana5'];

        for ($i = 0; $i < count($devolucion_actuaciones); $i++) {
            $stmt = $conn->prepare("INSERT INTO archivo2 (actuaciones, expedientes, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, 'Devolución', ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssssssss", $devolucion_actuaciones[$i], $devolucion_semana1[$i], $devolucion_semana2[$i], $devolucion_semana3[$i], $devolucion_semana4[$i], $devolucion_semana5[$i], $mes, $codigo_operacion);
            $stmt->execute();
            $stmt->close();
        }
    }

    // Procesar datos de expedientes
    if (isset($_POST['expedientes_actuaciones'])) {
        $expedientes_actuaciones = $_POST['expedientes_actuaciones'];
        $expedientes_semana1 = $_POST['expedientes_semana1'];
        $expedientes_semana2 = $_POST['expedientes_semana2'];
        $expedientes_semana3 = $_POST['expedientes_semana3'];
        $expedientes_semana4 = $_POST['expedientes_semana4'];
        $expedientes_semana5 = $_POST['expedientes_semana5'];

        for ($i = 0; $i < count($expedientes_actuaciones); $i++) {
            $stmt = $conn->prepare("INSERT INTO archivo3 (actuaciones, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssssssss", $expedientes_actuaciones[$i], $expedientes_semana1[$i], $expedientes_semana2[$i], $expedientes_semana3[$i], $expedientes_semana4[$i], $expedientes_semana5[$i], $mes, $codigo_operacion);
            $stmt->execute();
            $stmt->close();
        }
    }

    // Procesar datos de externos
    if (isset($_POST['externos_actuaciones'])) {
        $externos_actuaciones = $_POST['externos_actuaciones'];
        $externos_semana1 = $_POST['externos_semana1'];
        $externos_semana2 = $_POST['externos_semana2'];
        $externos_semana3 = $_POST['externos_semana3'];
        $externos_semana4 = $_POST['externos_semana4'];
        $externos_semana5 = $_POST['externos_semana5'];
        $externos_semana6 = $_POST['externos_semana6'];
        $externos_semana7 = $_POST['externos_semana7'];
        $externos_total = $_POST['externos_total'];

        for ($i = 0; $i < count($externos_actuaciones); $i++) {
            $stmt = $conn->prepare("INSERT INTO archivo4 (actuaciones, expedientes, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, 'Externos', ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssssssss", $externos_actuaciones[$i], $externos_semana1[$i], $externos_semana2[$i], $externos_semana3[$i], $externos_semana4[$i], $externos_semana5[$i], $mes, $codigo_operacion);
            $stmt->execute();
            $stmt->close();
        }
    }

    // Procesar datos de género
    if (isset($_POST['genero_actuaciones'])) {
        $genero_actuaciones = $_POST['genero_actuaciones'];
        $genero_semana1 = $_POST['genero_semana1'];
        $genero_semana2 = $_POST['genero_semana2'];
        $genero_semana3 = $_POST['genero_semana3'];
        $genero_semana4 = $_POST['genero_semana4'];
        $genero_semana5 = $_POST['genero_semana5'];
        $genero_total = $_POST['genero_total'];

        for ($i = 0; $i < count($genero_actuaciones); $i++) {
            $stmt = $conn->prepare("INSERT INTO archivo5 (actuaciones, expedientes, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, 'Genero', ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssssssss", $genero_actuaciones[$i], $genero_semana1[$i], $genero_semana2[$i], $genero_semana3[$i], $genero_semana4[$i], $genero_semana5[$i], $mes, $codigo_operacion);
            $stmt->execute();
            $stmt->close();
        }
    }

    // Procesar datos de internos
    if (isset($_POST['internos_actuaciones'])) {
        $internos_actuaciones = $_POST['internos_actuaciones'];
        $internos_expedientes = 'Internos';
        $internos_semana1 = $_POST['internos_semana1'];
        $internos_semana2 = $_POST['internos_semana2'];
        $internos_semana3 = $_POST['internos_semana3'];
        $internos_semana4 = $_POST['internos_semana4'];
        $internos_semana5 = $_POST['internos_semana5'];

        $stmt = $conn->prepare("INSERT INTO archivo6 (actuaciones, expedientes, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("sssssssss", $internos_actuaciones, $internos_expedientes, $internos_semana1, $internos_semana2, $internos_semana3, $internos_semana4, $internos_semana5, $mes, $codigo_operacion);
        $stmt->execute();
        $stmt->close();
    }

    // Procesar datos de otras actuaciones
    if (isset($_POST['otras_actuaciones'])) {
        $otras_actuaciones = $_POST['otras_actuaciones'];
        $otras_semana1 = $_POST['otras_semana1'];
        $otras_semana2 = $_POST['otras_semana2'];
        $otras_semana3 = $_POST['otras_semana3'];
        $otras_semana4 = $_POST['otras_semana4'];
        $otras_semana5 = $_POST['otras_semana5'];

        for ($i = 0; $i < count($otras_actuaciones); $i++) {
            $stmt = $conn->prepare("INSERT INTO archivo7 (actuaciones, primera_semana, segunda_semana, tercera_semana, cuarta_semana, quinta_semana, mes, codigo_operacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssssssss", $otras_actuaciones[$i], $otras_semana1[$i], $otras_semana2[$i], $otras_semana3[$i], $otras_semana4[$i], $otras_semana5[$i], $mes, $codigo_operacion);
            $stmt->execute();
            $stmt->close();
        }
    }

    $_SESSION['archivo_locked'] = true;
    header("Location: archivo.php?message=Datos insertados correctamente. Código de operación: " . $codigo_operacion);
    exit();
} else {
    header("Location: archivo.php?message=Método no permitido.");
    exit();
}
?>
