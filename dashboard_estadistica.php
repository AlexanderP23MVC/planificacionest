<?php
require 'auth_check.php';
require 'conexion.php';

// Aquí puedes agregar consultas para obtener estadísticas del sistema
// Por ejemplo, contar usuarios, registros en tablas, etc.

// Ejemplo de estadísticas simples
$query_usuarios = "SELECT COUNT(*) as total_usuarios FROM usuario";
$result_usuarios = $conn->query($query_usuarios);
$total_usuarios = $result_usuarios->fetch_assoc()['total_usuarios'];

// Puedes agregar más consultas según las tablas del sistema
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Estadísticas del Sistema</title>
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

    <div class="container" style="margin-top: 100px;">
        <h2>Estadísticas del Sistema</h2>
        
        <div class="stats-grid">
            <div class="stat-card">
              
                <div class="stat-icon">👥</div>
                <div class="stat-info">
                    <h3>Total de Usuarios</h3>
                    <p><?php echo $total_usuarios; ?> usuarios registrados</p>
                </div>
            </div>

            <div class="stats-grid">
            <div class="stat-card">
            
                <div class="stat-icon">👥</div>
                <div class="stat-info">
                    <h3>Total de Usuarios</h3>
                    <p><?php echo $total_usuarios; ?> usuarios registrados</p>
                </div>
            </div>
            
            <!-- Agrega más tarjetas de estadísticas aquí según necesites -->
            <div class="stat-card">
                
                <div class="stat-icon">📊</div>
                <div class="stat-info">
                    <h3>Otras Estadísticas</h3>
                    <p>Información adicional del sistema</p>
                </div>
            </div>
        </div>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="dashboard.php" class="navbar-link" style="display: inline-block; padding: 10px 20px; background-color: #337AB7; color: white; text-decoration: none; border-radius: 4px;">Volver al Dashboard</a>
        </div>
    </div>
</body>
</html>
