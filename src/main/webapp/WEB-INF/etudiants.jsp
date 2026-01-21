<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste des étudiants</title>
<style>
	body {
		font-family: Arial;
		max-width: 800px;
		margin: 50px auto;
	}
	
	.card {
		border: 2px solid #007bff;
		padding: 20px;
		border-radius: 10px;
		margin-bottom: 20px;
	}
	
	.info {
		margin: 10px 0;
	}
	
	.label {
		font-weight: bold;
		color: #555;
	}
	
	.mention {
		background: #28a745;
		color: white;
		padding: 5px 10px;
		border-radius: 5px;
	}
	
	h1 {
		text-align: center;
		color: #007bff;
	}
	
	.main-container {
		display: flex;
		gap: 30px; /* Espace entre les deux colonnes */
		align-items: flex-start;
	}
	
	.col-form {
		flex: 1; /* Le formulaire prend 1 part */
		position: sticky; /* Reste visible quand on scrolle la liste */
		top: 20px;
	}
	
	.col-list {
		flex: 2; /* La liste prend 2 parts (plus large) */
	}
	/* Style pour ton formulaire en colonne */
	form {
		display: flex;
		flex-direction: column;
		gap: 15px;
	}
	
	input, button {
		padding: 10px;
		border-radius: 5px;
		border: 1px solid #ddd;
	}
</style>
</head>
<body>

<h1>Dashboard Étudiants - M2I</h1>
<div class="main-container">
    <!-- COLONNE GAUCHE : FORMULAIRE -->
    <div class="col-form">
        <div class="card">
            <h2>Ajouter un étudiant</h2>
            <form method="post" action="etudiant">
                <input type="text" name="nom" placeholder="Nom" required>
                <input type="text" name="prenom" placeholder="Prénom" required>
                <input type="number" name="age" placeholder="Âge" required>
                <input type="number" step="0.01" name="moyenne" placeholder="Moyenne" required>
                <button type="submit" style="background: #007bff; color: white;">Ajouter</button>
            </form>
        </div>
        
        <c:if test="${not empty message}">
            <div class="card" style="background: #28a745; color: white; border: none;">
                ${message}
            </div>
        </c:if>
    </div>

    <!-- COLONNE DROITE : LISTE -->
    <div class="col-list">
<c:forEach items="${etudiants}" var="e" varStatus="status">
    <div class="card">
        <h2>Étudiant ${status.count}</h2> <!-- status.count donne 1, 2, 3... -->
        
        <div class="info">
            <span class="label">Nom :</span> ${e.nom}
        </div>
        <div class="info">
            <span class="label">Prénom :</span> ${e.prenom}
        </div>
        <div class="info">
            <span class="label">Âge :</span> ${e.age} ans
        </div>
        <div class="info">
            <span class="label">Moyenne :</span> ${e.moyenne}/20
        </div>
        
		<div class="info">
		    <span class="label">Mention :</span>
		    <c:choose>
		        <c:when test="${e.moyenne >= 16}">
		            <span class="mention" style="background: #28a745;">Très Bien</span>
		        </c:when>
		        <c:when test="${e.moyenne >= 14}">
		            <span class="mention" style="background: #17a2b8;">Bien</span>
		        </c:when>
		        <c:when test="${e.moyenne >= 12}">
		            <span class="mention" style="background: #ffc107; color: black;">Assez Bien</span>
		        </c:when>
		        <c:when test="${e.moyenne >= 10}">
		            <span class="mention" style="background: #6c757d;">Passable</span>
		        </c:when>
		        <c:otherwise>
		            <span class="mention" style="background: #dc3545;">Insuffisant</span>
		        </c:otherwise>
		    </c:choose>
		</div>
 </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
