# E14 : tests paramétrés et authentifiés

**Jour 4, séquence 4.5. Binômes, 30 minutes.**

**Consigne** : tester `POST /v1/abonnes/{id}/souscriptions` avec 8 combinaisons, en un seul test écrit sous forme de gabarit (`Test Template`). Le jeton est obtenu une fois, en préparation de suite. Chaque cas crée son propre abonné et le supprime à la fin.

Combinaisons à couvrir : offre valide avec crédit suffisant, crédit exactement égal au prix, crédit inférieur d'un franc, crédit nul, offre inexistante, abonné suspendu, abonné résilié, offre la plus chère.

## Corrigé

**Fichier** : `robot/tests/e14_parametres.robot`, 8 cas qui passent.

| Cas | Statut de l'abonné | Crédit | Offre | Résultat attendu |
|---|---|---|---|---|
| Offre Data Avec Credit Suffisant | actif | 5000 | 2 | 201 |
| Offre Voix Avec Credit Exact | actif | 300 | 5 (300 FCFA) | 201 |
| Offre Mixte Premium Avec Gros Credit | actif | 20000 | 12 | 201 |
| Credit Inferieur D'Un Franc | actif | 199 | 1 (200 FCFA) | 409 credit-insuffisant |
| Credit Nul | actif | 0 | 1 | 409 credit-insuffisant |
| Offre Inexistante | actif | 5000 | 999 | 422 offre-inconnue |
| Abonne Suspendu | suspendu | 5000 | 2 | 409 abonne-inactif |
| Abonne Resilie | resilie | 5000 | 2 | 409 abonne-inactif |

**Ce qu'il faut faire remarquer**
- Les valeurs limites (300 pour 300, 199 pour 200) trouvent les erreurs d'arrondi et de comparaison (`<` au lieu de `<=`).
- Chaque cas est indépendant : il crée son abonné et le supprime en `[Teardown]`. On peut en relancer un seul sans les autres.
- Ajouter un neuvième cas coûte une ligne.
