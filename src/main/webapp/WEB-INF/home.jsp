<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Bienvenue sur mon application Java EE</h1>
<p>Message venant de la servlet : ${message}</p>
<p><c:out value="JSTL fonctionne ✅" /></p>
</body>
</html>