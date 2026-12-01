# E05 : concevoir la ressource recharges

**Besoin** : un abonné recharge son compte de crédit (100 à 100 000 FCFA, par mobile money, carte prépayée ou en agence), consulte l'historique de ses recharges et peut annuler une recharge dans les 10 minutes.

**Consigne** (groupes mixtes, 45 min puis 25 min de relecture croisée) : produire un tableau endpoint, méthode, paramètres, statut de succès, erreurs possibles.
- Variante A : avec pagination et filtrage par période sur l'historique.
- Variante B : opérations de base et erreurs.

## Corrigé (variante A)

| Endpoint | Méthode | Paramètres | Succès | Erreurs |
|---|---|---|---|---|
| /v1/abonnes/{id}/recharges | POST | corps : montant, moyen | 201 + Location | 401, 403, 404 abonné, 409 abonné inactif, 422 montant ou moyen invalide |
| /v1/abonnes/{id}/recharges | GET | depuis, jusqu_a, offset, limit | 200, page | 401, 403, 404, 422 dates invalides |
| /v1/abonnes/{id}/recharges/{rid} | GET | | 200 | 401, 403, 404 |
| /v1/abonnes/{id}/recharges/{rid}/annulation | POST | | 200, recharge au statut annulee | 401, 403, 404, 409 délai dépassé ou déjà annulée |

**Le point de débat attendu : l'annulation.** Trois modélisations se défendent :
1. DELETE sur la recharge : simple, mais la trace comptable disparaît.
2. PATCH statut=annulee : conserve la trace, mais mélange une règle métier (10 minutes) avec une modification de champ.
3. POST sur une sous-ressource annulation : l'action est explicite et l'historique conservé. C'est le choix du corrigé E06.

Accepter toute proposition argumentée. Le critère : la trace de l'opération est-elle conservée, et la règle des 10 minutes est-elle exprimable ?
