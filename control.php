<?php

require 'auth_check.php';

if (isset($_POST['unlock'])) {
    unset($_SESSION['cuadro1_locked']);
    unset($_SESSION['cuadro2_locked']);
    unset($_SESSION['cuadro3_locked']);
    unset($_SESSION['archivo_locked']);
    header('Location: control.php?unlocked=1');
    exit;
}

if (isset($_POST['unlock_archivo'])) {
    unset($_SESSION['archivo_locked']);
    header('Location: archivo/archivo.php');
    exit;
}

if (isset($_POST['unlock_informatica'])) {
    unset($_SESSION['informatica_cuadro1_locked']);
    unset($_SESSION['informatica_cuadro2_locked']);
    unset($_SESSION['informatica_cuadro3_locked']);
    unset($_SESSION['informatica_cuadro4_locked']);
    unset($_SESSION['informatica_cuadro5_locked']);
    unset($_SESSION['informatica_cuadro6_locked']);
    header('Location: informatica/informatica.php');
    exit;
}

if (isset($_POST['unlock_capacitacion'])) {
    unset($_SESSION['cuadro1_locked']);
    unset($_SESSION['cuadro2_locked']);
    unset($_SESSION['cuadro3_locked']);
    unset($_SESSION['cuadro4_locked']);
    unset($_SESSION['cuadro5_locked']);
    unset($_SESSION['cuadro6_locked']);
    unset($_SESSION['cuadro6_1_locked']);
    unset($_SESSION['cuadro7_locked']);
    unset($_SESSION['cuadro7_1_locked']);
    header('Location: capacitacion/capacitacion.php');
    exit;
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Control - Desbloquear Cuadros </title>
    <link rel="stylesheet" href="../estilos.css">
    <style>
        h1 {
            color: #1F5A91;
            text-align: center;
            margin: 0 0 1rem 0;
            font-size: 2.5rem;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        form {
            width: 1400px;
            max-width: 1400px;
            margin: 2rem auto;
            background: linear-gradient(135deg, #E1E1E1 0%, #F3F3F3 100%);
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            text-align: center;
            border: 1px solid rgba(225, 225, 225, 0.2);
            transition: all 0.3s ease;
        }
        form:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        }
        button {
            width: 100%;
            padding: 1rem 2rem;
            background: linear-gradient(135deg, #337AB7 0%, #1F5A91 100%);
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 1.1rem;
            font-weight: 600;
            box-shadow: 0 8px 25px rgba(51, 122, 183, 0.3);
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
        }
        button:hover {
            background: linear-gradient(135deg, #1F5A91 0%, #337AB7 100%);
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 12px 35px rgba(51, 122, 183, 0.4);
        }
        button:active {
            transform: translateY(-1px) scale(1.02);
        }
        p {
            color: #27ae60;
            text-align: center;
            font-weight: bold;
            margin-top: 1rem;
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <!-- Header -->
        <header class="dashboard-header">
            <div class="header-content">
                <button class="menu-toggle" onclick="toggleSidebar()">
                    <span></span>
                    <span></span>
                    <span></span>
                </button>
                <div class="logo-container">
                    <img src="logoigt.png" alt="Logo IGT" class="header-logo">
                    <h1>Sistema de Planificación</h1>
                </div>
                <div class="user-info">
                    <span>Bienvenido, <?php echo $_SESSION['nombre']; ?></span>
                    <a href="logout.php" class="logout-btn">Cerrar Sesión</a>
                    <?php if ($_SESSION['rol'] == 'administrador'): ?>
                        <a href="dashboard.php" class="logout-btn">Dashboard</a>
                    <?php endif; ?>
             </div>
            </div>
        </header>
    <h1>Panel de Control</h1>
    <form method="post">
        <button type="submit" name="unlock">Desbloquear Cuadros Asesoria</button>
    </form>
    <form method="post">
        <button type="submit" name="unlock_archivo">Desbloquear Cuadro Archivo</button>
    </form>
    <form method="post">
        <button type="submit" name="unlock_informatica">Desbloquear Cuadros Informatica</button>
    </form>
    <form method="post">
        <button type="submit" name="unlock_capacitacion">Desbloquear Cuadros Capacitacion</button>
    </form>
    <?php if (isset($_GET['unlocked'])) { echo '<p>Los cuadros han sido desbloqueados.</p>'; } ?>
</body>
</html>
