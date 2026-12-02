# E09 : installer l'environnement et exécuter le premier test

**Jour 3, séquence 3.3. Individuel, 15 minutes.**

**Fichier à exécuter** : `robot/j3/e09_premier_test.robot`

**Consigne** : depuis la racine du dépôt, environnement activé :

```powershell
python -m robot -d resultats robot\j3\e09_premier_test.robot
start resultats\report.html
```

## Corrigé

| Contrôle | Résultat attendu |
|---|---|
| Terminal | `2 tests, 2 passed, 0 failed` et la ligne « Bonjour depuis Robot Framework 7.5 » |
| report.html | Fond vert, 2 tests réussis |

Ce test ne vérifie rien de métier : il prouve que Python, Robot Framework et RequestsLibrary sont installés dans le bon environnement. S'il passe, le poste est prêt pour la suite.

| Symptôme | Cause et solution |
|---|---|
| `robot` ou `python` introuvable | Environnement non activé : `.venv\Scripts\Activate.ps1`, ou appeler `.venv\Scripts\python.exe -m robot` |
| Test « RequestsLibrary Est Installee » en échec | Paquets installés hors de l'environnement : relancer `python -m pip install -r requirements.txt` environnement activé |
