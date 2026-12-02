# E01 : cartographier les API d'un parcours de souscription

**Consigne** (groupes de 3, 15 minutes) : un abonné souscrit un pass internet depuis l'application mobile de son opérateur. Quels appels d'API se produisent, entre quels systèmes, dans quel ordre ?

Produire au paperboard un schéma : les systèmes en colonnes, les appels en flèches numérotées. Pour chaque flèche : qui appelle qui, et pour quoi faire.

Pistes si un groupe bloque :
- Comment l'application prouve-t-elle qui est l'abonné ?
- Comment le crédit est-il vérifié et débité ?
- Comment le forfait devient-il actif sur le réseau ?
- Comment l'abonné est-il prévenu ?

## Corrigé

> Architecture générique d'opérateur, construite pour l'exercice. Elle ne décrit pas le système d'information d'Orange Côte d'Ivoire. Si des participants connaissent le leur, les inviter à dire ce qui diffère, sans entrer dans des informations confidentielles.

### Les systèmes en jeu

| Système | Rôle |
|---|---|
| Application mobile | Le client : ce que voit l'abonné |
| Passerelle d'API | Point d'entrée unique : vérifie le jeton, applique les quotas, oriente vers la bonne API |
| Serveur d'autorisation | Authentifie l'abonné et délivre les jetons |
| API Catalogue | Liste des offres et de leurs prix |
| API Compte | Solde et informations de l'abonné |
| API Souscriptions | Orchestre la souscription |
| Système de facturation | Débite le crédit, ou encaisse un paiement mobile money |
| Plateforme d'activation réseau | Active le forfait sur le réseau |
| Service de notification | Envoie le SMS ou la notification de confirmation |

### Les appels, dans l'ordre

```
Appli        Autorisation   Catalogue   Compte   Souscriptions   Facturation   Activation   Notification
  |--(1) connexion---->|
  |<---- jeton --------|
  |--(2) GET /offres?type=data----->|
  |--(3) GET /abonnes/{id}/solde------------->|
  |--(4) POST /abonnes/{id}/souscriptions --------------->|
  |                                                       |--(5) débit----->|
  |                                                       |--(6) activation------------->|
  |<----------- 201 Created (ou 202 Accepted) ------------|
  |                                                       |--(7) envoi SMS----------------------------->|
  |--(8) GET /abonnes/{id}/souscriptions ---------------->|
```

| N° | Appelant | Appelé | Objet | Exposée à l'appli ou interne |
|---|---|---|---|---|
| 1 | Application | Serveur d'autorisation | Authentifier l'abonné (mot de passe ou code SMS), obtenir un jeton | Exposée |
| 2 | Application | API Catalogue | Afficher les pass internet disponibles | Exposée |
| 3 | Application | API Compte | Afficher le solde avant l'achat | Exposée |
| 4 | Application | API Souscriptions | Demander la souscription de l'offre choisie | Exposée |
| 5 | API Souscriptions | Facturation | Vérifier et débiter le crédit | Interne |
| 6 | API Souscriptions | Activation réseau | Activer le forfait | Interne |
| 7 | API Souscriptions | Notification | Confirmer par SMS | Interne |
| 8 | Application | API Souscriptions | Rafraîchir la liste des forfaits actifs | Exposée |

**Seuil de réussite** : au moins 4 appels identifiés, à savoir l'authentification, le catalogue, la souscription et la notification. Un groupe qui distingue les appels exposés à l'application des appels internes entre systèmes a compris l'essentiel.

### Les points à faire ressortir à la restitution

- **Un geste simple pour l'abonné mobilise 6 à 8 appels.** Chacun est un contrat entre deux systèmes : si l'un change sans prévenir, le parcours casse. C'est le fil de toute la semaine.
- **API exposées contre API internes.** L'application ne parle jamais directement à la facturation : l'API Souscriptions orchestre. Les API exposées sont celles qu'on protège le plus (module 5).
- **Synchrone ou asynchrone.** L'activation réseau et le SMS peuvent prendre plusieurs secondes. L'API peut alors répondre 202 Accepted (« demande prise en compte ») plutôt que 201 Created (« c'est fait »). Ce choix se discute au module 2.
- **Ce qui peut échouer.** Crédit insuffisant (409), offre inexistante (422), jeton expiré (401), activation en panne après le débit. Chaque cas est une erreur à concevoir (module 3) et à tester (modules 6 et 12).
- **Le lien avec l'API fil rouge.** Elle reproduit les appels 2, 3, 4 et 8 : catalogue, abonnés, souscriptions. Les appels internes 5 à 7 sont simulés à l'intérieur de l'API.

### Variantes acceptables

- La passerelle d'API absente du schéma : accepter, c'est un composant d'infrastructure souvent invisible pour les profils fonctionnels. La mentionner à la correction.
- Le paiement par mobile money plutôt que par crédit : accepter, il ajoute un appel vers le service de paiement et souvent une réponse asynchrone.
- Le solde (appel 3) oublié : accepter, il n'est pas indispensable au parcours.
