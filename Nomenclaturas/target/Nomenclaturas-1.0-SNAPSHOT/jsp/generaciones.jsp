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
    <title>Generaciones</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.4.1/css/buttons.dataTables.min.css">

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

        .btn-danger {
            background: #333;
            border: none;
            border-radius: 6px;
            padding: 0.5rem 1rem;
        }

        .btn-danger:hover {
            background: #555;
        }

        .btn-primary {
            background: #333;
            border: none;
            border-radius: 6px;
            padding: 0.4rem 0.8rem;
        }

        .btn-primary:hover {
            background: #555;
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
    <div class="card">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h1>Generaciones</h1>
            <a class="btn btn-danger" href="${pageContext.request.contextPath}/LogoutServlet">Cerrar Sesión</a>
        </div>

        <table id="tablaGeneraciones" class="table table-striped table-bordered">
            <thead>
            <tr>
                <th>#</th>
                <th>Generación</th>
                <th>Periodo Mes</th>
                <th>Periodo Año</th>
                <th>Nomenclaturas</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="g" items="${listaGeneraciones}">
                <tr>
                    <td>${g.idGeneracion}</td>
                    <td>${g.nombre}</td>
                    <td>${g.periodoMes}</td>
                    <td>${g.periodoAnio}</td>
                    <td>
                        <a class="btn btn-primary btn-sm"
                           href="${pageContext.request.contextPath}/NomenclaturaServlet?idGeneracion=${g.idGeneracion}">
                            Ver Nomenclaturas
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<script>
    $(document).ready(function() {
        var table = $('#tablaGeneraciones').DataTable({
            "order": [[0, "asc"]],
            "language": {
                "url": "//cdn.datatables.net/plug-ins/1.13.6/i18n/es-ES.json"
            }
        });
    });
</script>

<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
