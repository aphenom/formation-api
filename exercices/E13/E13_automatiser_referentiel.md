# E13 : automatiser le référentiel de tests

**Jour 4, séquence 4.3. Binômes, 75 minutes, puis 25 minutes de démonstration par deux binômes.**

**Point de départ** : la fiche de 12 cas de test manuels rédigée le jour 2 (E08).

**Consigne** : écrire un test automatisé par cas de la fiche, avec le même identifiant (CT01 à CT12). L'API fil rouge doit tourner.
- **Variante A** : partir d'un fichier vide.
- **Variante B** : partir de `exercices/E13/e13_depart_B.robot`. La session et les keywords métier sont fournis par `robot/resources/api_souscriptions.resource` ; 3 tests sont déjà écrits.

```powershell
python -m robot -d resultats --variablefile robot\env\local.py <votre fichier>.robot
```

## Corrigé

**Fichier** : `robot/tests/e13_souscriptions.robot`, 12 tests qui passent.

| Id | Statut attendu | Ce que le test apprend |
|---|---|---|
| CT01, CT02 | 200, 201 | Lecture, puis création avec vérification du crédit avant et après |
| CT03, CT07, CT08 | 422 | Données invalides : `expected_status=anything`, puis vérification du code d'erreur |
| CT04, CT12 | 404 | Abonné inexistant |
| CT05, CT06 | 409 | Règles métier : abonné résilié, crédit insuffisant |
| CT09 | 401 | Appel sans jeton, hors session |
| CT10 | 403 | Seconde session avec un client en lecture seule |
| CT11 | 404 | Accès à l'objet d'autrui, avec le client lié à l'abonné 1 |

**L'erreur que tout le monde fera** : oublier `expected_status` sur un cas négatif. RequestsLibrary échoue alors sur le statut 409 ou 422 avant que l'assertion soit atteinte.

**À montrer à la correction** : le keyword `L'Erreur Doit Etre`, qui vérifie en une ligne le statut, le format Problem Details et le code d'erreur.
