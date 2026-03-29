<?php
// Configuración de la conexión a la base de datos
$servername = "ftpupload.net";
$username = "if0_40459229";
$password = "infoigt2025";
$dbname = "if0_40459229_planificacion";

// Crear conexión
$conn = new mysqli($servername, $username, $password, $dbname);

// Verificar conexión
if ($conn->connect_error) {
    die("Conexión fallida: " . $conn->connect_error);
}


?>
