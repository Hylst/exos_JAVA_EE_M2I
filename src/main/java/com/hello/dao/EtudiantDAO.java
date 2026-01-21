package com.hello.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.javablog.model.Etudiant;

/**
 * Cette classe c'est le "DAO" : c'est elle qui fait tout le boulot
 * pour discuter avec la base de données MySQL (WAMP).
 */
public class EtudiantDAO {

	// Méthode pour enregistrer un nouvel étudiant dans la table
	public void ajouter(Etudiant nouvelEtudiant) {
		// La requête SQL avec des "?" pour éviter les injections SQL (la sécurité !)
		String maRequeteSQL = "INSERT INTO etudiants (nom, prenom, age, moyenne) VALUES (?, ?, ?, ?)";

		// On ouvre la connexion et on prépare la requête dans un try() pour que ça se
		// ferme tout seul à la fin
		try (Connection connexion = DatabaseConnection.getConnection();
				PreparedStatement maCommande = connexion.prepareStatement(maRequeteSQL)) {

			// On remplace les "?" par les vraies infos de l'étudiant
			maCommande.setString(1, nouvelEtudiant.getNom());
			maCommande.setString(2, nouvelEtudiant.getPrenom());
			maCommande.setInt(3, nouvelEtudiant.getAge());
			maCommande.setDouble(4, nouvelEtudiant.getMoyenne());

			// On balance la commande à MySQL
			maCommande.executeUpdate();
			System.out.println("Hop ! Étudiant ajouté en base !");

		} catch (SQLException erreur) {
			// Si ça plante (ex: base pas lancée), on affiche l'erreur dans la console
			erreur.printStackTrace();
		}
	}

	// Méthode pour récupérer TOUTE la liste des étudiants de la base
	public List<Etudiant> lister() {
		// On prépare une liste vide pour ranger les étudiants qu'on va trouver
		List<Etudiant> maListeEtudiants = new ArrayList<>();
		String maRequeteSQL = "SELECT * FROM etudiants";

		try (Connection connexion = DatabaseConnection.getConnection();
				PreparedStatement maCommande = connexion.prepareStatement(maRequeteSQL);
				ResultSet mesResultats = maCommande.executeQuery()) {

			// Tant qu'il y a une ligne dans les résultats de la base...
			while (mesResultats.next()) {
				// 1. On crée un objet Etudiant vide
				Etudiant unEtudiant = new Etudiant();

				// 2. On le remplit avec les colonnes de la ligne actuelle
				unEtudiant.setNom(mesResultats.getString("nom"));
				unEtudiant.setPrenom(mesResultats.getString("prenom"));
				unEtudiant.setAge(mesResultats.getInt("age"));
				unEtudiant.setMoyenne(mesResultats.getDouble("moyenne"));

				// 3. On l'ajoute à notre super liste
				maListeEtudiants.add(unEtudiant);
			}

		} catch (SQLException erreur) {
			erreur.printStackTrace();
		}

		// On renvoie la liste complète au Servlet
		return maListeEtudiants;
	}
}
