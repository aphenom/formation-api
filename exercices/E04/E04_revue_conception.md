# E04 : revue de conception, 10 endpoints défectueux

**Consigne** (binômes, 25 min) : pour chaque endpoint, nommer le défaut et proposer la version corrigée.

| N° | Endpoint proposé |
|---|---|
| 1 | POST /v1/creerAbonne |
| 2 | GET /v1/abonne/42 |
| 3 | GET /v1/abonnes/42/souscriptions/7/offre/3/details |
| 4 | POST /v1/abonnes/42/supprimer |
| 5 | GET /v1/abonnes?page=all |
| 6 | GET /v1/Abonnes/42/Souscriptions |
| 7 | GET /v1/abonnes/42 répond `{"code": 1, "data": null, "msg": "KO"}` quand l'abonné n'existe pas |
| 8 | GET /v1/offres/getByType/data |
| 9 | Passage en v2 : le champ msisdn devient numero dans /v1/abonnes |
| 10 | GET /v1/abonnes/42?cle=cle-demo-001 |

## Corrigé

| N° | Défaut | Correction |
|---|---|---|
| 1 | Verbe dans l'URL | POST /v1/abonnes |
| 2 | Collection au singulier | GET /v1/abonnes/42 |
| 3 | Hiérarchie trop profonde | GET /v1/offres/3 |
| 4 | Action dans l'URL, mauvaise méthode | DELETE /v1/abonnes/42 |
| 5 | Pas de pagination, risque de réponse énorme | GET /v1/abonnes?offset=0&limit=20, limite maximale documentée |
| 6 | Casse incohérente | Tout en minuscules : /v1/abonnes/42/souscriptions |
| 7 | Statut 200 sur une erreur, format maison | 404 au format Problem Details (RFC 9457) |
| 8 | Verbe et filtre dans le chemin | GET /v1/offres?type=data |
| 9 | Changement incompatible dans la même version | Ajouter numero à côté de msisdn, déprécier msisdn, annoncer la fin de vie (en-tête Sunset, RFC 8594), retirer en v2 |
| 10 | Secret dans l'URL, donc dans les journaux | En-tête X-API-Key |
