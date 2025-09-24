<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    if(session.getAttribute("usuarioLogueado") == null){
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Formulario Nomenclatura</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">

    <style>
        body {
            background: #f5f6fa;
            font-family: Arial, sans-serif;
        }

        .card {
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            background: #fff;
            padding: 1.5rem;
            max-width: 600px;
            margin: auto;
        }

        h1 {
            font-size: 1.6rem;
            font-weight: 600;
            color: #333;
            margin: 0;
        }

        .form-label {
            font-size: 0.9rem;
            color: #555;
        }

        .form-control {
            border-radius: 6px;
            box-shadow: none !important;
        }

        .btn-primary, .btn-secondary, .btn-danger {
            border: none;
            border-radius: 6px;
            padding: 0.5rem 1rem;
        }

        .btn-primary {
            background: #333;
        }
        .btn-primary:hover {
            background: #555;
        }

        .btn-secondary {
            background: #aaa;
            color: #fff;
        }
        .btn-secondary:hover {
            background: #888;
            color: #fff;
        }

        .btn-danger {
            background: #333;
        }
        .btn-danger:hover {
            background: #555;
        }
    </style>
</head>
<body class="p-4">

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1>
            <c:choose>
                <c:when test="${not empty nomenclatura}">Modificar Nomenclatura</c:when>
                <c:otherwise>Agregar Nomenclatura</c:otherwise>
            </c:choose>
        </h1>
        <a class="btn btn-danger" href="${pageContext.request.contextPath}/LogoutServlet">Cerrar Sesión</a>
    </div>

    <div class="card">
        <form action="${pageContext.request.contextPath}/NomenclaturaServlet" method="post">
            <input type="hidden" name="idNomenclatura" value="${nomenclatura.idNomenclatura}">
            <input type="hidden" name="idGeneracion"
                   value="${nomenclatura.idGeneracion != null ? nomenclatura.idGeneracion : param.idGeneracion}">

            <div class="mb-3">
                <label class="form-label">Valor Numérico</label>
                <input type="number" class="form-control" name="valorNumerico"
                       value="${nomenclatura.valorNumerico}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Nomenclatura</label>
                <input type="text" class="form-control" name="descripcion"
                       value="${nomenclatura.descripcion}" required>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary">Guardar</button>
                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/NomenclaturaServlet?idGeneracion=${nomenclatura.idGeneracion != null ? nomenclatura.idGeneracion : param.idGeneracion}">
                    Cancelar
                </a>
            </div>
        </form>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
