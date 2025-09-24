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
    <title>Nomenclaturas</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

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
        }

        h1 {
            font-size: 1.6rem;
            font-weight: 600;
            color: #333;
            margin: 0;
        }

        h3 {
            font-size: 1.2rem;
            font-weight: 500;
            color: #333;
            margin-bottom: 0.5rem;
        }

        p {
            margin: 0;
            color: #666;
        }

        .btn-danger, .btn-primary, .btn-success, .btn-warning, .btn-secondary {
            border: none;
            border-radius: 6px;
        }

        .btn-danger {
            background: #333;
        }
        .btn-danger:hover {
            background: #555;
        }

        .btn-success {
            background: #333;
        }
        .btn-success:hover {
            background: #555;
        }

        .btn-warning {
            background: #888;
            color: #fff;
        }
        .btn-warning:hover {
            background: #666;
            color: #fff;
        }

        .btn-secondary {
            background: #aaa;
            color: #fff;
        }
        .btn-secondary:hover {
            background: #888;
            color: #fff;
        }

        table.dataTable thead th {
            background: #f0f0f0;
            color: #333;
            font-weight: 600;
        }

        table.dataTable tbody td {
            color: #555;
        }
    </style>
</head>
<body class="p-4">

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1>Nomenclaturas</h1>
        <a class="btn btn-danger" href="${pageContext.request.contextPath}/LogoutServlet">Cerrar Sesión</a>
    </div>

    <div class="card">
        <!-- Info completa de la generación -->
        <div class="mb-3">
            <h3>Generación: ${generacion.nombre}</h3>
            <p>Periodo Mes: ${generacion.periodoMes} | Periodo Año: ${generacion.periodoAnio}</p>
        </div>

        <div class="d-flex justify-content-between mb-3">
            <a class="btn btn-success"
               href="${pageContext.request.contextPath}/NomenclaturaServlet?idGeneracion=${idGeneracion}&nuevo=true">
                + Agregar Nomenclatura
            </a>
        </div>

        <table id="tablaNomenclaturas" class="table table-striped table-bordered">
            <thead>
            <tr>
                <th>Valor Numérico</th>
                <th>Nomenclatura</th>
                <th>Acciones</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="n" items="${listaNomenclaturas}">
                <tr>
                    <td>${n.valorNumerico}</td>
                    <td>${n.descripcion}</td>
                    <td>
                        <a class="btn btn-warning btn-sm"
                           href="${pageContext.request.contextPath}/NomenclaturaServlet?idNomenclatura=${n.idNomenclatura}">
                            Modificar
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="mt-3">
            <a class="btn btn-secondary"
               href="${pageContext.request.contextPath}/GeneracionServlet">
                Volver a Generaciones
            </a>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<script>
    $(document).ready(function() {
        $('#tablaNomenclaturas').DataTable({
            "order": [[0, "asc"]],
            "language": {
                "url": "//cdn.datatables.net/plug-ins/1.13.6/i18n/es-ES.json"
            }
        });
    });
</script>

</body>
</html>
