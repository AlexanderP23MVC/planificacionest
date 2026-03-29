<?php
require 'auth_check.php';
require 'conexion.php';
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Sistema de Planificación</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body class="login-page">
    <div class="dashboard-container">
        <!-- Header -->
        <header class="dashboard-header">
            <div class="header-content">
                <button class="menu-toggle" onclick="toggleSidebar()">
                    <span></span>
                    <span></span>
                    <span></span>
                </button>
             
                <div class="logo-container" style="display:flex; flex-direction:column; align-items:center; justify-content:center; width: 100%;">
                    <img src="logoigt.png" alt="Logo IGT" class="header-logo" style="display:block; margin-bottom:4px;">
                    <h1 style="margin:0; text-align:center;">Sistema de Planificación</h1>
                </div>
            
                <div class="user-info">
                    <span>Bienvenido, <?php echo $_SESSION['nombre']; ?></span>
                </div>
            </div>
        </header>

        <div class="dashboard-body">
            <!-- Sidebar -->
            <nav class="sidebar" id="sidebar">
                <div class="sidebar-content">
                    <div class="sidebar-header">
                        <h3>Navegación</h3>
                    </div>
                    <ul class="nav-menu">
                        <li class="nav-item">
                            <a href="dashboard.php" class="nav-link active">
                                <span class="nav-icon">🏠</span>
                                <span class="nav-text">Dashboard</span>
                            </a>
                        </li>
                        
                         <li class="nav-item">
                            <a href="asesoria/asesoria.php" class="nav-link">
                                
                                <span class="nav-icon">👤</span>
                                <span class="nav-text">Asesoria</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="archivo/archivo.php" class="nav-link">
                                
                                <span class="nav-icon">👤</span>
                                <span class="nav-text">Archivo</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="informatica/informatica.php" class="nav-link">
                                
                                <span class="nav-icon">👤</span>
                                <span class="nav-text">Informática</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="capacitacion/capacitacion.php" class="nav-link">
                                
                                <span class="nav-icon">👤</span>
                                <span class="nav-text">Capacitación</span>
                            </a>
                        </li>

                        
                        <li class="nav-item">
                            <a href="control.php" class="nav-link">
                                <span class="nav-icon">➕</span>
                                <span class="nav-text">Control</span>
                            </a>
                        </li>
                    
                        <li class="nav-item">
                            <a href="logout.php" class="nav-link">
                                <span class="nav-icon">🚪</span>
                                <span class="nav-text">Cerrar Sesión</span>
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main Content -->
            <main class="main-content">
                <div class="content-wrapper">
                    <div class="welcome-section">
                        <h2>¡Bienvenido al Dashboard!</h2>
                        <p>Selecciona una opción del menú lateral para comenzar.</p>
                        <button class="start-session-btn" onclick="startSession()">
                            <span class="btn-icon">🚀</span>
                            <span>Iniciar Sesión de Trabajo</span>
                        </button>
                    </div>

                    <div class="stat-card">
                         <div><a href="dashboard_estadistica.php" class="nav-link"> </div>
                            <div class="stat-icon">📊</div>
                            <div class="stat-info">
                                <h3>Estadística</h3>
                                <p>Información general del sistema</p>
                            </div>
                        </div>
                        <div class="stat-card">
                            <div><a href="registro.php" class="nav-link"> </div>
                            <div class="stat-icon">👥</div>
                            <div class="stat-info">
                                <h3> Gestión de Usuarios</h3>
                                <p>Gestión de usuarios</p>
                            </div>
                        </div>
                       
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script>
        function toggleSidebar() {
            const sidebar = document.getElementById('sidebar');
            sidebar.classList.toggle('collapsed');
        }

        function startSession() {
            // Crear efecto de inicio de sesión
            const btn = document.querySelector('.start-session-btn');
            const welcomeSection = document.querySelector('.welcome-section');

            btn.style.transform = 'scale(0.95)';
            btn.innerHTML = '<span class="btn-icon">⏳</span><span>Iniciando...</span>';

            setTimeout(() => {
                btn.innerHTML = '<span class="btn-icon">✅</span><span>Sesión Iniciada</span>';
                btn.style.background = 'linear-gradient(135deg, #27ae60 0%, #2ecc71 100%)';

                // Agregar clase para animación de éxito
                welcomeSection.style.animation = 'sessionStarted 0.5s ease-in-out';

                setTimeout(() => {
                    btn.innerHTML = '<span class="btn-icon">🚀</span><span>Iniciar Sesión de Trabajo</span>';
                    btn.style.transform = 'scale(1)';
                    btn.style.background = '';
                    welcomeSection.style.animation = '';
                }, 2000);
            }, 1000);
        }

        // Cerrar sidebar al hacer clic fuera de él
        document.addEventListener('click', function(event) {
            const sidebar = document.getElementById('sidebar');
            const menuToggle = document.querySelector('.menu-toggle');

            if (!sidebar.contains(event.target) && !menuToggle.contains(event.target)) {
                sidebar.classList.add('collapsed');
            }
        });
    </script>
</body>
</html>
