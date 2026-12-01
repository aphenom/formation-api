# Dépôt de formation : Développement API et Robot Framework

Formation TestPro, fiche B16, pour Orange Côte d'Ivoire. Version 1.0, octobre 2026.

L'API Souscriptions est **fictive** : données inventées, aucun lien avec un système réel d'opérateur.

## Démarrage rapide (Windows, PowerShell, depuis ce dossier)

```powershell
outils\installer_poste.bat                 # environnement .venv et paquets aux versions figées
.venv\Scripts\Activate.ps1                 # ou appeler directement .venv\Scripts\python.exe
outils\lancer_api.bat                      # dans une seconde fenêtre, laisser ouverte
powershell -File outils\verifier_poste.ps1 # chaque ligne doit afficher OK
python -m robot -d resultats --variablefile robot\env\local.py robot\tests
```

Documentation interactive : http://localhost:8000/docs

## Arborescence

| Dossier | Contenu |
|---|---|
| api/ | L'API fil rouge (FastAPI, un seul fichier main.py) |
| robot/resources/ | Keywords partagés : jeton, sessions, couche métier |
| robot/libraries/ | ContractLibrary.py, validation des réponses contre le contrat OpenAPI |
| robot/env/ | Un fichier de variables par environnement (local, salle) |
| robot/tests/ | Corrigés des jours 4 et démonstration D05 |
| robot/j3/ | Supports du jour 3 : librairie forfaits.py, E09 à E12 |
| robot/cas_final/ | Corrigé de référence du cas final E17 |
| exercices/ | Énoncés et corrigés E02 à E17, quiz |
| demos/ | Commandes et scripts des démonstrations D01 à D07 |
| ci/ | Pipelines Jenkins, GitLab CI, Azure DevOps et scripts d'exécution |
| outils/ | Installation, lancement de l'API, contrôle des postes, génération des supports |

## Identifiants de formation

| Client OAuth2 | Secret | Usage |
|---|---|---|
| appli-partenaire | secret-partenaire | Toutes les portées métier |
| appli-lecture | secret-lecture | Lecture seule, pour les tests 403 |
| appli-abonne-1 | secret-abonne-1 | Lié à l'abonné 1, pour l'accès à l'objet d'autrui |
| appli-expiration | secret-expiration | Jetons de 5 secondes, pour le jeton expiré |
| appli-admin | secret-admin | Réinitialisation des données |

Clés d'API : `cle-demo-001`, `cle-demo-002`. Limite : 20 requêtes par minute et par clé sur /v1/offres.

## Variables d'environnement de l'API

| Variable | Effet |
|---|---|
| ACTIVER_TRANSFERTS=1 | Active l'implémentation de référence des transferts (E17, variante B) |
| MODE_CONTRAT_CASSE=1 | Renomme msisdn en numero dans les réponses (D06) |
| LIMITE_PAR_MINUTE | Plafond de requêtes par clé (défaut 20) |
| DUREE_JETON | Durée de vie d'un jeton en secondes (défaut 3600) |
