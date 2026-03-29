<?php
require 'auth_check.php';
// Incluir el archivo de conexión
require 'conexion.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nombre = $_POST['nombre'];
    $password = $_POST['password'];
    $rol = $_POST['rol'];
    $unidad = $_POST['unidad'];

    // Validar que los campos no estén vacíos
    if (empty($nombre) || empty($password) || empty($rol) || empty($unidad)) {
        echo "<p style='color: red;'>Por favor, complete todos los campos.</p>";
    } else {
        // Hashear la contraseña antes de insertar
        $password_hashed = password_hash($password, PASSWORD_DEFAULT);

        // Preparar la consulta para insertar datos
        $stmt = $conn->prepare("INSERT INTO usuario (nombre, password, rol, unidad) VALUES (?, ?, ?, ?)");
        if ($stmt === false) {
            die("<p style='color: red;'>Error en la preparación de la consulta: " . htmlspecialchars($conn->error) . "</p>");
        }
        $stmt->bind_param("ssss", $nombre, $password_hashed, $rol, $unidad);

        if ($stmt->execute()) {
            echo "<p style='color: #1F5A91;'>Datos insertados correctamente.</p>";
        } else {
            echo "<p style='color: red;'>Error al insertar datos: " . htmlspecialchars($stmt->error) . "</p>";
        }

        $stmt->close();
    }
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario de Registro</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="navbar-content">
            <div class="navbar-left">
                <span class="user-name">Usuario: <?php echo $_SESSION['nombre']; ?></span>
            </div>
            <div class="navbar-center">
                <div class="navbar-logo">
                    <img src="logoigt.png" alt="Logo IGT" class="navbar-logo-img">
                    <span class="navbar-title">Sistema de Planificación</span>
                </div>
            </div>
            <div class="navbar-right">
                <a href="dashboard.php" class="navbar-link">Dashboard</a>
                <a href="logout.php" class="navbar-link">Cerrar Sesión</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <img src="logoigt.png" alt="Logo" class="logo" />
        <h2>Formulario de Registro</h2>
        <form method="POST" action="">
            <label for="nombre">Nombre:</label>
            <input type="text" id="nombre" name="nombre" required>

            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>

            <label for="rol">Rol:</label>
            <input type="text" id="rol" name="rol" required>

            <label for="unidad">Unidad:</label>
            <input type="text" id="unidad" name="unidad" required>

            <button type="submit">Enviar</button>
        </form>
    </div>
</body>
</html>
