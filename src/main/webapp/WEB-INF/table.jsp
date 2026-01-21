<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Table de Multiplication</title>
            <style>
                body {
                    font-family: Arial;
                    max-width: 600px;
                    margin: 50px auto;
                    text-align: center;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    margin: 20px 0;
                }

                th,
                td {
                    border: 1px solid #ddd;
                    padding: 12px;
                }

                th {
                    background: #007bff;
                    color: white;
                }

                tr:nth-child(even) {
                    background: #f2f2f2;
                }
            </style>
        </head>

        <body>
            <h1>Table de Multiplication de ${nombre}</h1>

            <c:if test="${not empty error}">
                <p style="color: red;">${error}</p>
            </c:if>

            <c:if test="${not empty table}">
                <table>
                    <thead>
                        <tr>
                            <th>Opération</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${table}" var="ligne">
                            <tr>
                                <td>${ligne}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>

            <form method="get" action="table">
                <label>Choisir un nombre :</label>
                <input type="number" name="nombre" value="${nombre}" min="1" max="100">
                <button type="submit">Afficher</button>
            </form>
        </body>

        </html>