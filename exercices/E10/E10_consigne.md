# E10 : trouver la cause d'un échec dans log.html

**Consigne** (individuel, 20 min) : ouvrir log.html dans ce dossier. Sans ouvrir le fichier .robot, répondre :
1. Quel test échoue ?
2. Quelle valeur était attendue, quelle valeur a été obtenue ?
3. Dans quel keyword se trouve la cause ?
4. Quelle correction proposez-vous ?

## Corrigé

1. Prix De Trois Pass Avec Remise Fidelite.
2. Attendu 2700, obtenu 2550 (message « 2550 != 2700 »).
3. Dans le keyword utilisateur Calculer Prix Fidelite : en dépliant, on voit l'appel Calculer Prix avec les arguments 1000, 3, 15.
4. La remise fidélité est de 10 % : 3 x 1000 x 0,90 = 2700. Remplacer 15 par 10. Mieux : en faire une variable nommée ${REMISE_FIDELITE}.

Ce que l'exercice apprend : le report dit que c'est rouge, le log dit pourquoi, et il faut déplier le keyword métier pour trouver l'argument en cause.
