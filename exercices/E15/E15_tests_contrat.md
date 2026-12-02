# E15 : tests de contrat et tag smoke

**Jour 4, séquence 4.6. Binômes, 20 minutes.**

**Consigne**
1. Ajouter des tests qui vérifient que les réponses de l'API respectent son contrat OpenAPI, avec la librairie fournie `robot/libraries/ContractLibrary.py`.
2. Marquer d'un tag `smoke` les 4 ou 5 tests les plus critiques de vos suites.
3. Exécuter le smoke, puis la suite complète, puis fusionner les deux résultats :

```powershell
python -m robot -d run_smoke -i smoke --variablefile robot\env\local.py robot\tests
python -m robot -d run_complet --variablefile robot\env\local.py robot\tests
python -m robot.rebot -d fusion run_smoke\output.xml run_complet\output.xml
```

## Corrigé

**Fichier** : `robot/tests/e15_contrat.robot`, 6 tests qui passent.

| Test | Tag | Vérifie |
|---|---|---|
| Contrat Du Catalogue | contrat, smoke | `GET /v1/offres` respecte son schéma |
| Contrat D'Un Abonne | contrat, smoke | `GET /v1/abonnes/{abonne_id}` |
| Contrat De La Liste Des Abonnes | contrat | La page d'abonnés |
| Contrat D'Une Souscription Creee | contrat | La réponse 201 d'une souscription |
| Contrat D'Une Erreur 404 | contrat | Les erreurs respectent aussi le contrat |
| Temps De Reponse Du Catalogue | performance | Indicateur sous 500 ms, pas une exigence du contrat |

**Usage du keyword** : le chemin s'écrit comme dans le contrat, avec `{abonne_id}`, pas avec la valeur :
```
La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes/{abonne_id}    get
```

**Le lien avec la démonstration D06** : si l'API renomme le champ `msisdn`, ces tests échouent alors que tous les tests fonctionnels passent. C'est la raison d'être du test de contrat.

**À préciser** : il s'agit d'une validation des réponses contre le schéma du producteur, pas du contract testing piloté par les consommateurs comme Pact.
