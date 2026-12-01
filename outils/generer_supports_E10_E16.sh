#!/usr/bin/env bash
# Régénère les rapports fournis aux participants pour E10 et E16, à relancer après toute modification des suites.
set -u
cd "$(dirname "$0")/.."
demarrer() { (cd api && exec env "$@" python -m uvicorn main:app --port 8000 > /tmp/api_gen.log 2>&1) & PID=$!; sleep 3; }
arreter() { kill $PID; wait $PID 2>/dev/null; sleep 1; }
R="python -m robot --variablefile robot/env/local.py"

python -m robot -d exercices/E10 robot/j3/e10_suite_en_echec.robot > /dev/null
rm -rf exercices/E16/campagne_*
demarrer X=1
$R -d exercices/E16/campagne_1_lundi --name "Campagne lundi" -M Version_API:1.0.0 -M Declencheur:nuit robot/tests > /dev/null
arreter
demarrer MODE_CONTRAT_CASSE=1
$R -d exercices/E16/campagne_2_mardi --name "Campagne mardi" -M Version_API:1.1.0 -M Declencheur:fusion -v SEUIL_MS:0.01 robot/tests > /dev/null
arreter
demarrer X=1
$R -d exercices/E16/campagne_3_mercredi --name "Campagne mercredi" -M Version_API:1.1.1 -M Declencheur:fusion -i smoke robot/tests > /dev/null
arreter
echo "Supports E10 et E16 régénérés."
