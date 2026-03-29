<?php
session_start();

if (!isset($_SESSION['nombre'])) {
    // Redirigir al login si no está autenticado
    header("Location: index.php");
    exit();
}

// Si el usuario pertenece a la unidad 'informatica', restringir su acceso
// para que sólo pueda acceder a recursos relacionados con informática.
// Aplicar restricción SOLO para el perfil 'usuario'. Los administradores u otros roles
// no serán restringidos y podrán acceder a todas las páginas.
if (isset($_SESSION['rol']) && strtolower(trim($_SESSION['rol'])) === 'usuario' && isset($_SESSION['unidad'])) {
    // Normalizar la unidad: pasar a minúsculas y eliminar tildes
    $unidad_raw = trim($_SESSION['unidad']);
    $unidad_lower = strtolower($unidad_raw);
    $unidad_norm = strtr($unidad_lower, array(
        'á' => 'a', 'é' => 'e', 'í' => 'i', 'ó' => 'o', 'ú' => 'u',
        'à' => 'a', 'è' => 'e', 'ì' => 'i', 'ò' => 'o', 'ù' => 'u',
        'ñ' => 'n'
    ));

    // Obtener la ruta solicitada
    $script_path = '';
    if (!empty($_SERVER['SCRIPT_NAME'])) {
        $script_path = $_SERVER['SCRIPT_NAME'];
    } elseif (!empty($_SERVER['PHP_SELF'])) {
        $script_path = $_SERVER['PHP_SELF'];
    } else {
        $script_path = $_SERVER['REQUEST_URI'] ?? '';
    }
    $path_lower = strtolower($script_path);

    $allowed = false;

    // Permitir cualquier ruta que contenga la unidad del usuario (ej: '/informatica')
    if (strpos($path_lower, '/' . $unidad_norm) !== false || strpos($path_lower, $unidad_norm . '.php') !== false) {
        $allowed = true;
    }

    // Permitir también acciones esenciales fuera de la carpeta (logout, login procesador, index)
    $always_allowed = ['logout.php', 'index.php', 'procesologin.php'];
    foreach ($always_allowed as $file) {
        if (substr($path_lower, -strlen($file)) === $file) {
            $allowed = true;
            break;
        }
    }

    // Permitir el acceso al dashboard para que tanto el panel como el parámetro
    // access_denied funcionen correctamente.
    if (substr($path_lower, -strlen('dashboard.php')) === 'dashboard.php') {
        $allowed = true;
    }

    if (!$allowed) {
        // Redirigir al formulario principal de la unidad del usuario
        $target = '/planificacion/' . $unidad_norm . '/' . $unidad_norm . '.php';
        header('Location: ' . $target);
        exit();
    }
}
?>
