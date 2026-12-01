# Régénère les rapports fournis aux participants pour E10 et E16 (équivalent Windows de generer_supports_E10_E16.sh).
# À lancer depuis la racine du dépôt, environnement .venv activé, API arrêtée.
Set-Location (Split-Path $PSScriptRoot -Parent)
function Demarrer($variable) {
  if ($variable) { Set-Item -Path "env:$variable" -Value "1" }
  $script:api = Start-Process python -ArgumentList "-m","uvicorn","main:app","--port","8000" -WorkingDirectory "api" -PassThru -WindowStyle Hidden
  if ($variable) { Remove-Item -Path "env:$variable" }
  Start-Sleep 3
}
function Arreter { Stop-Process -Id $script:api.Id; Start-Sleep 1 }

python -m robot -d exercices/E10 robot/j3/e10_suite_en_echec.robot | Out-Null
Remove-Item -Recurse -Force exercices/E16/campagne_* -ErrorAction SilentlyContinue
$R = @("-m","robot","--variablefile","robot/env/local.py")

Demarrer $null
python @R -d exercices/E16/campagne_1_lundi --name "Campagne lundi" -M Version_API:1.0.0 -M Declencheur:nuit robot/tests | Out-Null
Arreter
Demarrer "MODE_CONTRAT_CASSE"
python @R -d exercices/E16/campagne_2_mardi --name "Campagne mardi" -M Version_API:1.1.0 -M Declencheur:fusion -v SEUIL_MS:0.01 robot/tests | Out-Null
Arreter
Demarrer $null
python @R -d exercices/E16/campagne_3_mercredi --name "Campagne mercredi" -M Version_API:1.1.1 -M Declencheur:fusion -i smoke robot/tests | Out-Null
Arreter
Write-Host "Supports E10 et E16 régénérés."
