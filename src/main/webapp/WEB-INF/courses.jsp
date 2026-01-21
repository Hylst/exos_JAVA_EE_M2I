<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ma Liste de Courses - JSTL</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 40px;
        background-color: #f5f5f5;
    }
    .container {
        max-width: 800px;
        margin: 0 auto;
        background: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    h1 {
        color: #2c3e50;
        border-bottom: 2px solid #3498db;
        padding-bottom: 10px;
    }
    h2 {
        color: #34495e;
        margin-top: 30px;
    }
    .liste-courses {
        list-style-type: none;
        padding: 0;
    }
    .liste-courses li {
        padding: 10px 15px;
        margin: 5px 0;
        background: #ecf0f1;
        border-left: 4px solid #3498db;
        border-radius: 4px;
    }
    .liste-courses li:hover {
        background: #d6eaf8;
        transform: translateX(5px);
        transition: all 0.3s ease;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin: 20px 0;
    }
    th, td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #3498db;
        color: white;
    }
    tr:hover {
        background-color: #f5f5f5;
    }
    .index {
        font-weight: bold;
        color: #e74c3c;
    }
    .info-box {
        background: #d4edda;
        border: 1px solid #c3e6cb;
        color: #155724;
        padding: 15px;
        border-radius: 5px;
        margin: 20px 0;
    }
</style>
</head>
<body>
<div class="container">
    <h1>📝 Ma Liste de Courses</h1>
    
    <div class="info-box">
        <strong>Information :</strong> Cette page utilise JSTL (JSP Standard Tag Library) pour afficher la liste.
        URL de la servlet : <code>/courses</code>
    </div>
    
    <h2>🛒 Liste complète (avec c:forEach simple)</h2>
    <ul class="liste-courses">
        <c:forEach items="${coursesList}" var="article">
            <li>${article}</li>
        </c:forEach>
    </ul>
    
    <h2>📊 Tableau avec index (c:forEach varStatus)</h2>
    <table>
        <thead>
            <tr>
                <th>N°</th>
                <th>Article</th>
                <th>Premier ?</th>
                <th>Dernier ?</th>
                <th>Index</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${coursesArray}" var="article" varStatus="status">
                <tr>
                    <td class="index">${status.count}</td>
                    <td>${article}</td>
                    <td>${status.first ? "✅ Oui" : "Non"}</td>
                    <td>${status.last ? "✅ Oui" : "Non"}</td>
                    <td>${status.index}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    
    <h2>🧮 Statistiques (avec c:set et EL)</h2>
    <c:set var="nombreArticles" value="${coursesList.size()}" />
    <p>Nombre total d'articles : <strong>${nombreArticles}</strong></p>
    
    <h2>🏷️ Affichage conditionnel (c:if / c:choose)</h2>
    <p>Articles prioritaires :</p>
    <ul>
        <c:forEach items="${coursesList}" var="article">
            <c:choose>
                <c:when test="${article == 'Lait' or article == 'Pain'}">
                    <li><strong>🔥 ${article} (URGENT)</strong></li>
                </c:when>
                <c:when test="${article == 'Œufs' or article == 'Beurre'}">
                    <li><em>⚠️ ${article} (Important)</em></li>
                </c:when>
                <c:otherwise>
                    <li>${article} (Normal)</li>
                </c:otherwise>
            </c:choose>
        </c:forEach>
    </ul>
    
    <h2>🔢 Démonstration supplémentaire : c:forTokens</h2>
    <c:set var="coursesString" value="Lait,Œufs,Pain,Beurre,Fromage" />
    <p>Chaîne originale : <code>${coursesString}</code></p>
    <p>Découpage avec c:forTokens :</p>
    <ul>
        <c:forTokens items="${coursesString}" delims="," var="token">
            <li>${token}</li>
        </c:forTokens>
    </ul>
    
    <div style="margin-top: 30px; padding-top: 20px; border-top: 1px solid #ddd;">
        <p><strong>Exercice complémentaire :</strong></p>
        <ol>
            <li>Modifiez la servlet pour ajouter un prix à chaque article</li>
            <li>Affichez le total des courses dans la JSP</li>
            <li>Ajoutez un filtre pour n'afficher que les articles de moins de 5€</li>
            <li>Créez un formulaire pour ajouter dynamiquement des articles</li>
        </ol>
    </div>
</div>
</body>
</html>