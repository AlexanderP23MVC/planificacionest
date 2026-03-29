<?php
session_start();
require 'conexion.php';
// No incluir auth_check.php aquí para evitar redirección infinita en login

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nombre = $_POST['nombre'];
    $password = $_POST['password'];

    if (empty($nombre) || empty($password)) {
        echo "<p style='color: red;'>Por favor, complete todos los campos.</p>";
        exit;
    }

    // Preparar la consulta para obtener el usuario, rol y unidad
    $stmt = $conn->prepare("SELECT password, rol, unidad FROM usuario WHERE nombre = ?");
    if ($stmt === false) {
        die("<p style='color: red;'>Error en la preparación de la consulta: " . htmlspecialchars($conn->error) . "</p>");
    }
    $stmt->bind_param("s", $nombre);
    $stmt->execute();
    $stmt->store_result();

    if ($stmt->num_rows == 1) {
        $stmt->bind_result($hashed_password, $rol, $unidad);
        $stmt->fetch();

        if (password_verify($password, $hashed_password)) {
            $_SESSION['nombre'] = $nombre;
            $_SESSION['rol'] = $rol;
            $_SESSION['unidad'] = $unidad;
            echo "<p style='color: #1F5A91;'>Login exitoso.</p>";
            // Redirigir basado en rol y unidad
            if ($unidad == "archivo") {
                header("Location: archivo/archivo.php");
            } elseif ($unidad == "informatica") {
                header("Location: informatica/informatica.php");
            } elseif ($rol == "usuario" && $unidad == "asesoria") {
                header("Location: asesoria/asesoria.php");
            } elseif ($unidad == "capacitacion") {
                header("Location: capacitacion/capacitacion.php");
            } else {
                header("Location: dashboard.php");
            }
            exit();
        } else {
            echo "<p style='color: red;'>Contraseña incorrecta.</p>";
        }
    } else {
        echo "<p style='color: red;'>Usuario no encontrado.</p>";
    }

    $stmt->close();
}

$conn->close();
?>
