# Démonstration bonus : tester une interface web

**Hors programme de la fiche B16**, qui porte sur les API. À présenter comme une ouverture, environ 20 minutes, sur le poste du formateur uniquement. Les participants n'ont rien à installer.

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `souscription.html` | Un petit formulaire de souscription : numéro, forfait, bouton. Validation des champs, message de confirmation après un délai simulé de 0,8 seconde. Aucune donnée envoyée, aucun serveur nécessaire |
| `test_formulaire_ui.robot` | 3 tests Robot Framework avec SeleniumLibrary : une souscription valide, un numéro trop court, un formulaire vide |

## Préparation, une seule fois, la veille

Depuis `C:\dev\formation-api`, environnement de travail :

```powershell
.venv\Scripts\python.exe -m pip install robotframework-seleniumlibrary==6.9.0
.venv\Scripts\python.exe -m robot -d resultats_ui demos\ui\test_formulaire_ui.robot
```

Au premier lancement, Selenium télécharge automatiquement le pilote du navigateur : il faut internet. Le lancer la veille, pour que le pilote soit déjà sur le poste le jour de la démonstration.

- Navigateur par défaut : Microsoft Edge, présent sur tout Windows.
- Avec Chrome : ajouter `-v NAVIGATEUR:chrome`.
- Sans fenêtre visible : `-v NAVIGATEUR:headlessedge`.

SeleniumLibrary n'est pas dans `requirements.txt` : elle reste en dehors de l'installation des participants.

## Déroulé proposé (20 minutes)

1. **Montrer la page à la main (2 min).** Ouvrir `souscription.html` dans le navigateur, saisir un numéro invalide, puis un numéro valide.
2. **Lire la suite à côté d'une suite d'API (5 min).** Ouvrir `test_formulaire_ui.robot` et `robot\tests\e13_souscriptions.robot` côte à côte : même structure, mêmes keywords métier. Seule la librairie change : `SeleniumLibrary` au lieu de `RequestsLibrary`.
3. **Exécuter (3 min).** Le navigateur s'ouvre, remplit le formulaire, clique, vérifie. Ouvrir ensuite `log.html` : chaque action y figure, avec une capture d'écran en cas d'échec.
4. **Casser volontairement (5 min).** Changer un mot du message attendu dans le premier test : l'échec s'accompagne d'une capture d'écran. Puis remplacer `Wait Until Element Is Visible` par rien : le test échoue, car la confirmation arrive 0,8 seconde plus tard. C'est la raison d'attendre un élément plutôt que de faire une pause fixe.
5. **Le message de fond (5 min) : la pyramide des tests.**

## Les messages à faire passer

- **Même outil, autre librairie.** Tout ce qui a été vu cette semaine (keywords, variables, tags, rapports, pipeline) s'applique tel quel.
- **Les localisateurs.** `id:numero` désigne un élément de la page. Les identifiants stables sont les plus fiables ; un chemin dépendant de la mise en page casse au moindre changement de design.
- **Attendre, ne pas dormir.** `Wait Until Element Is Visible` attend juste le temps nécessaire ; `Sleep` attend toujours, et parfois pas assez.
- **La pyramide des tests.** Beaucoup de tests d'API, rapides et stables ; peu de tests d'interface, plus lents et plus fragiles, réservés aux parcours qui comptent pour l'utilisateur. C'est pourquoi la formation porte sur les API.

## Question probable : « Et la librairie Browser ? »

La librairie Browser, construite sur Playwright, est plus récente : attentes automatiques, plusieurs navigateurs, traces détaillées. Son installation est plus lourde : Node.js, puis la commande `rfbrowser init`, qui télécharge les navigateurs. SeleniumLibrary a été choisie ici parce qu'elle s'installe avec pip seul et utilise le navigateur déjà présent sur le poste.
