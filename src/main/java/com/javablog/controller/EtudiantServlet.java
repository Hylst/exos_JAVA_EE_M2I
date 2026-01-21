package com.javablog.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.hello.dao.EtudiantDAO;
//On importe notre Bean
import com.javablog.model.Etudiant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class EtudiantServlet
 */
@WebServlet("/etudiant")
public class EtudiantServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public EtudiantServlet() {
		super();
	}

	// La méthode doGet s'occupe d'afficher la page
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// 1. On demande au DAO de nous sortir la liste des étudiants de la BDD MySQL
		EtudiantDAO monAccesAuxDonnees = new EtudiantDAO();
		List<Etudiant> maListe = monAccesAuxDonnees.lister();

		// 2. On "bagage" cette liste dans la requête pour qu'elle arrive jusqu'à la JSP
		request.setAttribute("etudiants", maListe);

		// 3. On envoie la balle à la vue (la page JSP) pour l'affichage
		request.getRequestDispatcher("/WEB-INF/etudiants.jsp").forward(request, response);
	}

	// La méthode doPost s'occupe de recevoir les données du formulaire d'ajout
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// 1. On récupère ce que l'utilisateur a tapé dans les champs du formulaire
		String nomSaisi = request.getParameter("nom");
		String prenomSaisi = request.getParameter("prenom");
		int ageSaisi = Integer.parseInt(request.getParameter("age"));
		double moyenneSaisie = Double.parseDouble(request.getParameter("moyenne"));

		// 2. On fabrique un objet Etudiant avec ces infos
		Etudiant nouvelEtudiant = new Etudiant(nomSaisi, prenomSaisi, ageSaisi, moyenneSaisie);

		// 3. On demande au DAO de l'enregistrer direct en base de données
		EtudiantDAO monAccesAuxDonnees = new EtudiantDAO();
		monAccesAuxDonnees.ajouter(nouvelEtudiant);

		// 4. On ajoute un petit message sympa et on recharge la liste (doGet)
		request.setAttribute("message", "Super, l'étudiant est bien enregistré !");
		doGet(request, response);
	}

}
