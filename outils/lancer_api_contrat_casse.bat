@echo off
rem Démonstration D06 : le champ msisdn est renommé numero dans les réponses, le contrat ne change pas.
cd /d "%~dp0..\api"
set MODE_CONTRAT_CASSE=1
python -m uvicorn main:app --port 8000
