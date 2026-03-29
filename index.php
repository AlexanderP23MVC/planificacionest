<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login</title>
    <link rel="stylesheet" href="estilos.css" />
</head>
<body class="login-page">
    <div class="container">
        <img src="logoigt.png" alt="Logo" class="logo" />
        <h2>Login</h2>
        <form method="POST" action="procesologin.php">
            <label for="nombre">Nombre:</label>
            <input type="text" id="nombre" name="nombre" required />

            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required />

            <button type="submit">Ingresar</button>
        </form>
    </div>
</body>
</html>
