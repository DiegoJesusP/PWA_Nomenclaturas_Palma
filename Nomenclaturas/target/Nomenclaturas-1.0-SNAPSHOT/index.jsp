<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login Nomenclaturas</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <style>
        body {
            background: #f5f6fa;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            font-family: Arial, sans-serif;
        }

        .login-card {
            background: #fff;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            padding: 2rem;
            width: 100%;
            max-width: 360px;
        }

        .login-card h2 {
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
            font-weight: 600;
            color: #333;
        }

        .form-label {
            font-size: 0.9rem;
            color: #555;
        }

        .form-control {
            border-radius: 6px;
            box-shadow: none !important;
        }

        .btn-primary {
            background: #333;
            border: none;
            border-radius: 6px;
            padding: 0.6rem;
        }

        .btn-primary:hover {
            background: #555;
        }
    </style>
</head>
<body>

<div class="login-card">
    <h2 class="text-center">Iniciar Sesión</h2>

    <form action="${pageContext.request.contextPath}/UsuarioServlet" method="post">
        <div class="mb-3">
            <label class="form-label">Usuario</label>
            <input type="text" name="usuario" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Contraseña</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">Ingresar</button>
    </form>
</div>

<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
