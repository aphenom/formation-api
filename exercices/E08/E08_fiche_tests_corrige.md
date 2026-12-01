# E08 : fiche de 12 cas de test manuels sur /souscriptions, corrigé

Données de départ : abonné 1 actif (12 000 FCFA), abonné 3 résilié, abonné 4 actif avec 150 FCFA, offre 2 à 1000 FCFA. Réinitialiser les données avant la campagne.

| Id | Préconditions | Requête | Résultat attendu |
|---|---|---|---|
| CT01 | Jeton partenaire | GET /v1/abonnes/1/souscriptions | 200, liste non vide |
| CT02 | Jeton partenaire, abonné 1 à 12 000 FCFA | POST /v1/abonnes/1/souscriptions {"offre_id": 2} | 201, Location renseigné, prix_paye 1000, crédit de l'abonné diminué de 1000 |
| CT03 | Jeton partenaire | POST .../1/souscriptions {"offre_id": 999} | 422, type offre-inconnue |
| CT04 | Jeton partenaire | POST /v1/abonnes/999/souscriptions {"offre_id": 2} | 404, type abonne-introuvable |
| CT05 | Jeton partenaire, abonné 3 résilié | POST .../3/souscriptions {"offre_id": 2} | 409, type abonne-inactif |
| CT06 | Jeton partenaire, abonné 4 à 150 FCFA | POST .../4/souscriptions {"offre_id": 2} | 409, type credit-insuffisant |
| CT07 | Jeton partenaire | POST .../1/souscriptions {} | 422, type donnees-invalides |
| CT08 | Jeton partenaire | POST .../1/souscriptions {"offre_id": "abc"} | 422, type donnees-invalides |
| CT09 | Aucun jeton | GET /v1/abonnes/1/souscriptions | 401, WWW-Authenticate: Bearer |
| CT10 | Jeton appli-lecture | POST .../1/souscriptions {"offre_id": 2} | 403, type portee-insuffisante |
| CT11 | Jeton appli-abonne-1 | GET /v1/abonnes/2/souscriptions | 404, type abonne-introuvable |
| CT12 | Jeton partenaire | GET /v1/abonnes/999/souscriptions | 404, type abonne-introuvable |

Ces 12 cas sont automatisés le jour 4 dans robot/tests/e13_souscriptions.robot, avec les mêmes identifiants.
