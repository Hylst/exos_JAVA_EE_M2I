<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%-- Tag de DECLARATION --%>
<% String test = "Test de tag de déclaration"; %>
<% int chiffre =15; %>
<% int [] tab = {1,2,3}; %>
<p><%=test %></p>
<p>Je me nomme ${ nom } </p>
<p>Il se nomme ${ user } </p>
<c:out value="Ravi de te rencontrer !"/>
</body>
</html>