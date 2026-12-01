# E16 : analyser trois campagnes de tests

**Consigne** (groupes de 3, 25 min) : ouvrir les trois report.html (campagne_1_lundi, campagne_2_mardi, campagne_3_mercredi). Rédiger une synthèse d'une page pour le chef de projet : état de l'API, anomalies, fiabilité des tests, 3 recommandations.

Indices à ne pas donner d'emblée : regarder le nombre de tests exécutés, les métadonnées (version de l'API, déclencheur), et les tags.

## Corrigé

| Campagne | Version API | Tests | Résultat |
|---|---|---|---|
| Lundi, exécution de nuit | 1.0.0 | 27 | 27 réussis |
| Mardi, après fusion | 1.1.0 | 27 | 24 réussis, 3 échecs |
| Mercredi, après fusion | 1.1.1 | 5 | 5 réussis |

**Mardi** : deux échecs de contrat (Contrat D'Un Abonne, Contrat De La Liste Des Abonnes : le champ msisdn est absent, renommé en numero) et un échec de temps de réponse. Les 20 tests fonctionnels passent : seul le test de contrat a vu la régression. Pour les consommateurs qui lisent msisdn, c'est une rupture.

**Mercredi** : 100 % de réussite, mais seulement les 5 tests smoke ont été exécutés. Le contrat de l'abonné fait partie du smoke et passe : la régression de mardi est corrigée. En revanche, la liste des abonnés n'a pas été revérifiée, ni rien d'autre.

**Le test de temps de réponse** a un seuil qui dépend de la charge du poste : il passe lundi, échoue mardi. Sans autre exécution, on ne peut pas conclure à une dégradation : c'est un candidat test instable.

**Recommandations attendues**
1. Relancer la campagne complète sur la version 1.1.1 avant toute décision de livraison : 100 % sur 5 tests ne dit rien des 22 autres.
2. Rendre le test de contrat bloquant dans le pipeline à chaque fusion : c'est le seul qui a détecté la rupture.
3. Sortir le test de temps de réponse de la campagne de non-régression, ou le remplacer par une mesure sur un environnement stable avec un seuil documenté.

Message clé : un taux de réussite se lit toujours avec le nombre de tests exécutés et leur périmètre.
