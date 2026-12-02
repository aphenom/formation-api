# E11 : première suite sur la librairie forfaits.py

**Jour 3, séquence 3.4. Individuel, 30 minutes.**

La librairie `robot/j3/forfaits.py` contient trois fonctions métier, qui deviennent automatiquement des keywords :

| Fonction Python | Keyword Robot Framework | Rôle |
|---|---|---|
| `normaliser_numero` | Normaliser Numero | « 07 00 00 00 01 » devient « +2250700000001 » ; erreur si le numéro est invalide |
| `calculer_prix` | Calculer Prix | Prix total avec remise de 0 à 50 % ; erreur au-delà |
| `convertir_volume_en_mo` | Convertir Volume En Mo | « 1,5 Go » devient 1536 |

**Consigne**
- **Variante A** : écrire une suite de 8 tests et 2 keywords personnalisés, qui couvre les cas normaux et les cas d'erreur.
- **Variante B** : compléter les 6 tests du fichier `robot/j3/e11_forfaits_variante_b.robot`, aux lignes marquées « A COMPLETER ».

## Corrigé

**Fichier** : `robot/j3/e11_forfaits_corrige.robot`, 8 tests qui passent.

| Test | Ce qu'il montre |
|---|---|
| Un Numero Avec Espaces Est Normalise | Cas nominal, via un keyword personnalisé |
| Un Numero Deja International Est Conserve | Une entrée déjà correcte n'est pas modifiée |
| Un Numero Avec Prefixe 00225 Est Normalise | Une variante de saisie |
| Un Numero Trop Court Est Refuse | Erreur attendue avec `Run Keyword And Expect Error` |
| Le Prix Avec Remise Est Arrondi | 3 × 1500 FCFA à 10 % de remise = 4050 |
| Une Remise Superieure A 50 Pourcent Est Refusee | Erreur attendue avec `TRY` / `EXCEPT` / `ELSE` |
| Les Volumes En Go Sont Convertis En Mo | Deux vérifications dans un test, via un keyword |
| Les Volumes En Mo Restent Inchanges | Le cas sans conversion |

**Les 2 keywords** : `Le Numero Doit Devenir` et `Le Volume Doit Valoir`. Leur nom se lit comme une phrase, et chacun porte un message d'échec explicite (`msg=`).

**Points à vérifier dans les productions** : au moins un cas d'erreur testé ; des keywords nommés en langage métier ; aucun nombre « magique » non expliqué.
