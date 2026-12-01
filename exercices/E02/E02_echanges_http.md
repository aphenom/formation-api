# E02 : lire et qualifier 12 échanges HTTP

**Consigne** (binômes, 20 min) : pour chaque échange, dire si la méthode, le statut et les en-têtes sont adaptés. Si ce n'est pas le cas, proposer la correction.

| N° | Requête | Réponse |
|---|---|---|
| 1 | GET /v1/offres | 200, Content-Type: application/json, une page d'offres |
| 2 | POST /v1/abonnes avec un abonné valide | 200, corps vide |
| 3 | GET /v1/abonnes/42 sans en-tête Authorization | 403 |
| 4 | DELETE /v1/abonnes/42 | 204, corps vide |
| 5 | GET /v1/supprimerAbonne?id=42 | 200 |
| 6 | POST /v1/abonnes/1/souscriptions avec une offre inexistante | 500 |
| 7 | GET /v1/abonnes/999, abonné inexistant | 200, corps {"erreur": "introuvable"} |
| 8 | PUT /v1/abonnes/42 avec seulement le champ nom | 200, les autres champs conservés |
| 9 | POST /v1/abonnes avec un numéro déjà attribué | 409, Content-Type: application/problem+json |
| 10 | 25e appel en une minute sur /v1/offres | 429, en-tête Retry-After: 35 |
| 11 | PATCH /v1/abonnes/42 avec {"statut": "suspendu"} | 200, abonné complet retourné |
| 12 | GET /v1/offres?limit=500 alors que le maximum est 50 | 200, 500 offres |

## Corrigé

| N° | Verdict | Correction et raison |
|---|---|---|
| 1 | Correct | |
| 2 | Incorrect | 201 Created, en-tête Location et l'abonné créé dans le corps |
| 3 | Incorrect | 401 : le serveur ne sait pas qui appelle. 403 est réservé à un appelant identifié sans droit |
| 4 | Correct | 204 signifie succès sans contenu |
| 5 | Incorrect | Verbe dans l'URL et GET qui modifie. DELETE /v1/abonnes/42 |
| 6 | Incorrect | Erreur du client, pas du serveur : 422 (ou 404 selon la convention retenue) |
| 7 | Incorrect | 404. Un 200 qui contient une erreur est invisible pour les outils |
| 8 | Incorrect | PUT remplace la ressource entière : il doit exiger tous les champs (422 sinon). La modification partielle, c'est PATCH |
| 9 | Correct | Conflit d'état, format RFC 9457 |
| 10 | Correct | |
| 11 | Correct | |
| 12 | Incorrect | 422 avec un message sur la borne, ou application de la borne de 50 documentée dans le contrat. Jamais ignorer la limite |
