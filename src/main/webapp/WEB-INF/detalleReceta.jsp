<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle de Receta</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Jost:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="/css/styles.css">
</head>
<body>
    <div class="contenedor">
        
        <c:choose>
            
            <%-- La receta NO existe --%>
            <c:when test="${not empty mensajeError}">
                <h1 class="error">${mensajeError}</h1>
                <a href="/recetas">Volver</a>
            </c:when>

            <%-- La receta SÍ existe --%>
            <c:otherwise>
                <h1>Ingredientes para: ${nombreReceta}</h1>
                <ul>
                    <c:forEach var="ingrediente" items="${ingredientes}">
                        <li>${ingrediente}</li>
                    </c:forEach>
                </ul>
                <a href="/recetas">Volver</a>
            </c:otherwise>
            
        </c:choose>
        
    </div>
</body>
</html>