<?php
require 'conexion.php';

$result = $conn->query("DESCRIBE archivo6");

if ($result) {
    echo "Table archivo6 structure:\n";
    while ($row = $result->fetch_assoc()) {
        echo $row['Field'] . " - " . $row['Type'] . "\n";
    }
} else {
    echo "Error: " . $conn->error;
}

$conn->close();
?>
