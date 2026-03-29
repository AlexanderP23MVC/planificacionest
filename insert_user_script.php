<?php
require 'conexion.php';
require 'auth_check.php';

$nombre = 'alejandra';
$password = '12345678';
$rol = 'administrador';
$unidad = 'informatica';

// Hashear la contraseña
$password_hashed = password_hash($password, PASSWORD_DEFAULT);

// Preparar la consulta para insertar datos
$stmt = $conn->prepare("INSERT INTO usuario (nombre, password, rol, unidad) VALUES (?, ?, ?, ?)");
if ($stmt === false) {
    die("Error en la preparación de la consulta: " . htmlspecialchars($conn->error));
}
$stmt->bind_param("ssss", $nombre, $password_hashed, $rol, $unidad);

if ($stmt->execute()) {
    echo "Usuario '$nombre' insertado correctamente.";
} else {
    echo "Error al insertar usuario: " . htmlspecialchars($stmt->error);
}

$stmt->close();
$conn->close();
?>
