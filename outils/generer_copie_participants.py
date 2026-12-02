"""Génère la copie du dépôt destinée aux participants, sans les corrigés.

Usage, depuis la racine du dépôt complet :
    python outils\\generer_copie_participants.py              -> ..\\formation-api-participants
    python outils\\generer_copie_participants.py <dossier>     -> dans le dossier indiqué

Si le dossier cible est déjà un dépôt Git, son contenu est remplacé et son historique conservé :
il suffit ensuite de git add, commit et push pour publier la mise à jour.

Le dépôt complet n'est jamais modifié.
"""
import re
import shutil
import sys
from pathlib import Path

SOURCE = Path(__file__).resolve().parent.parent
CIBLE = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else SOURCE.parent / "formation-api-participants"

# Ce qui ne part jamais chez les participants
EXCLURE = [
    ".git", ".venv", ".venv-ci", "resultats", "wheelhouse", "__pycache__", ".robocop_cache",
    "exercices/quiz",                            # questions des quiz : remises sur papier, en séance
    "exercices/E06/recharges_corrige.yaml",
    "exercices/E08/E08_fiche_tests_corrige.md",  # remplacée par une consigne, plus bas
    "robot/cas_final",                           # corrigé du cas final
    "robot/j3/e11_forfaits_corrige.robot",
    "robot/j3/e12_apres.robot",
    "robot/j3/e10_suite_en_echec.robot",         # révèle la cause de l'échec à trouver en E10
    "robot/tests/d05_crud_abonnes.robot",
    "robot/tests/e13_souscriptions.robot",
    "robot/tests/e14_parametres.robot",
    "robot/tests/e15_contrat.robot",
    "demos/README_demonstrations.md",            # notes du formateur
    "outils/generer_supports_E10_E16.sh",
    "outils/generer_supports_E10_E16.ps1",
    "outils/generer_copie_participants.py",
    "outils/lancer_api_contrat_casse.bat",       # démonstration D06 du formateur
]

CONSIGNE_E08 = """# E08 : fiche de 12 cas de test manuels sur /souscriptions

**Jour 2, séquence 2.6. Binômes, 30 minutes.**

**Consigne** : rédiger 12 cas de test sur les souscriptions, positifs et négatifs, puis les exécuter à la main (curl.exe ou Swagger UI) et noter le résultat obtenu.

Pour chaque cas : un identifiant (CT01 à CT12), les préconditions, la requête, et le résultat attendu écrit **avant** l'exécution (statut HTTP et au moins un champ ou un code d'erreur).

Données de départ de l'API (réinitialisées à chaque redémarrage) :

| Abonné | Statut | Crédit |
|---|---|---|
| 1 | actif | 12 000 FCFA |
| 2 | actif | 3 000 FCFA |
| 3 | résilié | 5 000 FCFA |
| 4 | actif | 150 FCFA |
| 5 | actif | 50 000 FCFA |

L'offre 2 (Pass Semaine 2 Go) coûte 1 000 FCFA. Les identifiants de connexion sont dans le README.

Gardez cette fiche : elle sera automatisée le jour 4.
"""

README = """# Formation Développement API et Robot Framework

Dépôt de travail des participants. TestPro, pour Orange Côte d'Ivoire.

L'API Souscriptions est **fictive** : données inventées, aucun lien avec un système réel d'opérateur.

## Démarrage (Windows, PowerShell, depuis ce dossier)

```powershell
outils\\installer_poste.bat                 # environnement .venv et paquets aux versions figées
.venv\\Scripts\\Activate.ps1                 # ou appeler directement .venv\\Scripts\\python.exe
outils\\lancer_api.bat                      # dans une seconde fenêtre, à laisser ouverte
powershell -File outils\\verifier_poste.ps1 # chaque ligne doit afficher OK
```

Documentation interactive de l'API : http://localhost:8000/docs

## Arborescence

| Dossier | Contenu |
|---|---|
| api/ | L'API fil rouge, à lancer, pas à modifier (sauf cas final, variante A) |
| exercices/ | Une fiche par exercice, E01 à E17 |
| robot/resources/ | Keywords partagés : jeton, sessions, souscriptions |
| robot/libraries/ | ContractLibrary.py, pour les tests de contrat (E15) |
| robot/env/ | Un fichier de variables par environnement |
| robot/j3/ | Fichiers de départ du jour 3 |
| robot/tests/ | Vos suites des jours 4 et 5 |
| ci/ | Modèles de pipelines Jenkins, GitLab CI, Azure DevOps |
| outils/ | Installation et lancement de l'API |

## Identifiants de formation

| Client OAuth2 | Secret | Usage |
|---|---|---|
| appli-partenaire | secret-partenaire | Toutes les portées métier |
| appli-lecture | secret-lecture | Lecture seule |
| appli-abonne-1 | secret-abonne-1 | Lié à l'abonné 1 |
| appli-expiration | secret-expiration | Jetons de 5 secondes |
| appli-admin | secret-admin | Réinitialisation des données |

Clés d'API : `cle-demo-001`, `cle-demo-002`. Limite : 20 requêtes par minute et par clé sur /v1/offres.

## Lancer l'API dans un autre mode

| Commande | Usage |
|---|---|
| outils\\lancer_api.bat | Mode normal, toute la semaine |
| outils\\lancer_api_transferts.bat | Cas final E17, variante B |

## Exécuter vos tests

```powershell
python -m robot -d resultats --variablefile robot\\env\\local.py robot\\tests
```

Les scripts du dossier ci/ exécutent les suites de robot/tests : ils échouent tant que vous n'y avez pas placé de tests.
"""


# Seuls ces dossiers et fichiers de premier niveau sont copiés : tout le reste (résultats d'exécution,
# environnements, essais personnels) reste dans le dépôt complet.
RACINE_AUTORISEE = {"api", "ci", "demos", "exercices", "outils", "robot", ".gitignore", "README.md", "requirements.txt"}


def exclu(rel):
    if rel.parts[0] not in RACINE_AUTORISEE:
        return True
    parties = rel.parts
    if any(p in ("__pycache__", ".git", ".venv", ".venv-ci", ".robocop_cache", "resultats", "wheelhouse") for p in parties):
        return True
    chaine = rel.as_posix()
    return any(chaine == e or chaine.startswith(e + "/") for e in EXCLURE)


def sans_corrige(texte):
    """Retire la section '## Corrigé' et tout ce qui suit, ainsi que les renvois au corrigé."""
    texte = re.split(r"\n## Corrig", texte)[0]
    texte = "\n".join(l for l in texte.splitlines() if "Corrigé de référence" not in l)
    return texte.rstrip() + "\n"


def main():
    if CIBLE.exists():
        contenu = [x for x in CIBLE.iterdir() if x.name != ".git"]
        if contenu and not (CIBLE / ".git").exists():
            sys.exit(f"Le dossier {CIBLE} existe, n'est pas vide et n'est pas un dépôt Git : choisir un autre dossier.")
        # Dépôt participants existant : on remplace son contenu, en gardant son historique Git
        for x in contenu:
            shutil.rmtree(x) if x.is_dir() else x.unlink()
    copies = 0
    for f in sorted(SOURCE.rglob("*")):
        rel = f.relative_to(SOURCE)
        if f.is_dir() or exclu(rel):
            continue
        dest = CIBLE / rel
        if rel.name == "E16_consigne_et_corrige.md":
            dest = dest.with_name("E16_consigne.md")
        dest.parent.mkdir(parents=True, exist_ok=True)
        if rel.as_posix().startswith("exercices/") and f.suffix == ".md":
            dest.write_text(sans_corrige(f.read_text(encoding="utf-8")), encoding="utf-8")
        else:
            shutil.copy2(f, dest)
        copies += 1
    (CIBLE / "exercices/E08").mkdir(parents=True, exist_ok=True)
    (CIBLE / "exercices/E08/E08_consigne.md").write_text(CONSIGNE_E08, encoding="utf-8")
    (CIBLE / "README.md").write_text(README, encoding="utf-8")
    (CIBLE / "robot/tests").mkdir(parents=True, exist_ok=True)
    print(f"Copie participants générée : {CIBLE} ({copies + 1} fichiers)")


if __name__ == "__main__":
    main()
