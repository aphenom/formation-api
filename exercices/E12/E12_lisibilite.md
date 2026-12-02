# E12 : refactoriser une suite désordonnée

**Jour 3, séquence 3.5. Binômes, 45 minutes, puis 10 minutes de correction comparée.**

**Fichier de départ** : `robot/j3/e12_avant.robot`

**Consigne** : rendre la suite lisible par quelqu'un qui ne l'a pas écrite, sans changer ce qu'elle vérifie. Puis la passer à Robocop :

```powershell
robocop check --config robot\robocop.toml robot\j3\e12_avant.robot
```

Défauts à trouver dans la suite de départ :
- des noms de tests qui ne disent rien (`test1`, `test2`) ;
- un test qui vérifie plusieurs comportements à la fois ;
- une pause fixe (`Sleep 2s`) sans raison ;
- des vérifications par `Should Be True ${x}==4050`, au message d'échec illisible ;
- des répétitions qu'un keyword ou un gabarit supprimerait.

## Corrigé

**Fichier** : `robot/j3/e12_apres.robot`

| Avant | Après |
|---|---|
| 3 tests nommés `test1`, `test2`, `test 3 volumes` | 4 tests dont le nom dit ce qui est attendu |
| Normalisation, prix et pause mélangés dans `test1` | Un comportement par test |
| `Sleep 2s` | Supprimé : aucune attente n'était nécessaire |
| Vérifications répétées à la main | 3 keywords et des gabarits `[Template]`, une ligne par cas |
| `Should Be True ${x}==4050` | `Should Be Equal As Integers`, qui affiche les deux valeurs en cas d'échec |
| 11 alertes Robocop | Aucune alerte |

**Ce qu'il faut faire dire au groupe** : la suite « après » vérifie exactement les mêmes choses. Seule la lisibilité a changé, et c'est ce qui décide si un test sera maintenu ou désactivé dans six mois.
