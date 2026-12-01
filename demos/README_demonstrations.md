# Démonstrations D01 à D07

Toutes les commandes sont pour Windows PowerShell, depuis la racine du dépôt, API lancée par outils\lancer_api.bat sauf mention contraire.

## D01, jour 1 : anatomie d'un échange HTTP
```powershell
curl.exe -v -H "X-API-Key: cle-demo-001" "http://localhost:8000/v1/offres?limit=2"
```
Lire dans l'ordre : lignes `>` (requête : méthode, chemin, en-têtes), lignes `<` (statut, en-têtes de réponse), puis le corps JSON.
Puis la même chose sans clé, pour montrer une erreur au format Problem Details.

## D02, jour 2 : Swagger UI
Ouvrir http://localhost:8000/docs. Parcourir les tags, déplier GET /v1/offres, Try it out (bouton Authorize, clé `cle-demo-001`).
Montrer le contrat brut : http://localhost:8000/openapi.json.

## D03, jour 2 : lire un jeton
```powershell
$jeton = (curl.exe -s -d grant_type=client_credentials -d client_id=appli-partenaire -d client_secret=secret-partenaire http://localhost:8000/v1/token | ConvertFrom-Json).access_token
python demos\D03_decoder_jeton.py $jeton
```
À souligner : les portées (scope), la date d'expiration, et le fait que tout est lisible.

## D04, jour 3 : exécuter et lire les rapports
```powershell
python -m robot -d resultats robot\j3\e11_forfaits_corrige.robot
start resultats\report.html
```
Puis ouvrir log.html, déplier un test, montrer les arguments et les messages.

## D05, jour 4 : CRUD en direct
Écrire en direct le test de robot\tests\d05_crud_abonnes.robot, en commençant par Create Session. Le fichier final reste ouvert dans un onglet.
```powershell
python -m robot -d resultats robot\tests\d05_crud_abonnes.robot
```

## D06, jour 4 : contrat cassé
1. Arrêter l'API (Ctrl+C), relancer avec `outils\lancer_api_contrat_casse.bat`.
2. `python -m robot -d resultats robot\tests`
3. Résultat attendu : les tests fonctionnels passent, Contrat D'Un Abonne et Contrat De La Liste Des Abonnes échouent avec « 'msisdn' is a required property ».
4. Relancer l'API normalement avant la suite.

## D07, jour 5 : pipeline Jenkins
Voir le guide de reproduction. Le Jenkinsfile est dans ci\Jenkinsfile et appelle ci\executer_tests.ps1.
