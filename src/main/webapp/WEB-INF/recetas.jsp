<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Recetas</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Jost:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="/css/styles.css">
</head>
<body>
    <div class="contenedor">
        <h1>Nuestras Recetas</h1>
        <ul>
            <c:forEach var="receta" items="${listaRecetas}">
                <li>
                    <a href="/recetas/${receta}">Ver receta de ${receta}</a>
                </li>
            </c:forEach>
        </ul>
    </div>
</body>
</html>