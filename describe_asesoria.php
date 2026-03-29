<?php
require 'conexion.php';

$result = $conn->query("DESCRIBE asesoria");
if ($result) {
    while ($row = $result->fetch_assoc()) {
        echo $row['Field'] . "\n";
    }
} else {
    echo "Error: " . $conn->error;
}

$conn->close();
?>
