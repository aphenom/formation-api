# Quiz E00 (jour 1) et quiz final (jour 5) : mêmes 15 questions

Au jour 5, présenter les questions dans un autre ordre. Une réponse par question. La comparaison individuelle mesure le gain, elle n'est pas éliminatoire.

1. Un client appelle GET /v1/abonnes/42 sans en-tête Authorization. Quel statut l'API doit-elle renvoyer ?
   a) 400  b) 401  c) 403  d) 404
2. Quelle méthode est idempotente ?
   a) POST  b) PUT  c) aucune  d) toutes
3. Quelle URL respecte les conventions REST pour créer un abonné ?
   a) POST /v1/creerAbonne  b) GET /v1/abonnes/creer  c) POST /v1/abonnes  d) PUT /v1/abonne
4. Dans un fichier OpenAPI, où décrit-on les schémas réutilisables ?
   a) info  b) paths  c) servers  d) components
5. Un JWT est :
   a) chiffré, son contenu est illisible sans clé  b) signé, son contenu est lisible par tous  c) un identifiant de session côté serveur  d) une clé d'API
6. Quel flux OAuth2 convient à un échange de machine à machine sans utilisateur ?
   a) authorization code  b) implicit  c) client_credentials  d) password
7. Quel statut signale qu'un client a dépassé sa limite de débit ?
   a) 403  b) 409  c) 429  d) 503
8. Dans Robot Framework, quel est le séparateur minimal entre un keyword et son argument ?
   a) une tabulation obligatoire  b) deux espaces  c) un point-virgule  d) une virgule
9. Quel fichier dit pourquoi un test a échoué ?
   a) report.html  b) log.html  c) requirements.txt  d) robocop.toml
10. Avec RequestsLibrary, comment tester qu'un appel renvoie 404 sans que le keyword échoue ?
   a) ajouter expected_status=404  b) entourer de TRY  c) c'est impossible  d) utiliser Get Request
11. Quel est le rôle d'un fichier .resource ?
   a) stocker les rapports  b) partager keywords et variables entre suites  c) déclarer les dépendances Python  d) configurer le pipeline
12. Un test de contrat vérifie :
   a) que l'API répond vite  b) que la réponse respecte le schéma déclaré  c) que le client a signé un contrat  d) que le code est formaté
13. Que vaut le code retour de la commande robot quand 3 tests échouent ?
   a) 0  b) 1  c) 3  d) 255
14. Où doit-on placer le secret client utilisé par les tests dans un pipeline ?
   a) dans le fichier .robot  b) dans le dépôt Git, chiffré à la main  c) dans une variable protégée de l'outil de CI  d) dans le nom du test
15. Une campagne affiche 100 % de réussite. Quelle information manque pour conclure ?
   a) la couleur du rapport  b) le nombre et le périmètre des tests exécutés  c) le nom du testeur  d) aucune

## Réponses
1 b · 2 b · 3 c · 4 d · 5 b · 6 c · 7 c · 8 b · 9 b · 10 a · 11 b · 12 b · 13 c · 14 c · 15 b

Correspondance avec les objectifs de la fiche : objectif 1 (Q1 à Q3), 3 (Q4), 4 (Q5 à Q7), 5 (Q8, Q11), 6 (Q10), 7 (Q11), 8 (Q13, Q14), 9 (Q9, Q15), 10 (Q12, Q15).
