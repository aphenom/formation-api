# Quiz de fin de journée Q1 à Q4

À main levée ou sur papier, 10 minutes, correction immédiate. Noter les questions à plus de 30 % d'erreurs : elles ouvrent la journée suivante.

## Q1, jour 1
1. Différence entre 401 et 403 ? (401 : non identifié ; 403 : identifié sans droit)
2. PUT ou PATCH pour changer seulement le statut d'un abonné ? (PATCH)
3. Pourquoi /v1 dans l'URL ? (versioning visible pour le consommateur, évolutions incompatibles dans une nouvelle version)
4. Quel format standard pour les erreurs ? (Problem Details, RFC 9457)
5. Renommer un champ dans une réponse est-il compatible ? (non : ajouter, déprécier, retirer plus tard)

## Q2, jour 2
1. Swagger ou OpenAPI : lequel est la spécification ? (OpenAPI ; Swagger désigne des outils)
2. Où transmettre une clé d'API ? (en-tête, jamais dans l'URL)
3. Peut-on lire le contenu d'un JWT sans la clé ? (oui, il est signé, pas chiffré)
4. Pourquoi répondre 404 quand un abonné consulte la ressource d'un autre ? (ne pas révéler son existence)
5. Que doit contenir un cas de test avant exécution ? (préconditions, requête, résultat attendu)

## Q3, jour 3
1. Que se passe-t-il avec un seul espace entre un keyword et son argument ? (l'ensemble est lu comme un seul nom de keyword)
2. Pourquoi un environnement virtuel par projet ? (isoler les versions des paquets)
3. Syntaxe actuelle pour retourner une valeur d'un keyword ? (RETURN, [Return] étant dépréciée)
4. Report ou log pour trouver la cause d'un échec ? (log)
5. Quel outil analyse et formate le code Robot Framework ? (Robocop)

## Q4, jour 4
1. Keyword actuel pour un GET dans une session ? (GET On Session ; Get Request est dépréciée)
2. Comment tester un cas négatif sans que la requête échoue ? (expected_status)
3. Où obtenir le jeton pour toute une suite ? (Suite Setup, variable de suite)
4. Comment exécuter uniquement les tests critiques ? (tag smoke et option -i smoke)
5. Que détecte un test de contrat qu'un test fonctionnel ne voit pas ? (un écart entre la réponse réelle et le schéma promis, par exemple un champ renommé)
