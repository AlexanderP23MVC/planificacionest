<?php
require 'conexion.php';

$sql = "ALTER TABLE asesoria CHANGE `primera _semana` primera_semana INT DEFAULT 0";
if ($conn->query($sql) === TRUE) {
    echo "Column renamed successfully";
} else {
    echo "Error: " . $conn->error;
}

$conn->close();
?>
