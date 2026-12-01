# Exécution des tests en intégration continue sur un agent Windows (Jenkins sur le poste formateur).
# Même logique que executer_tests.sh.
$ErrorActionPreference = "Continue"
Set-Location (Split-Path $PSScriptRoot -Parent)
python -m pip install --quiet -r requirements.txt

$api = Start-Process -FilePath python -ArgumentList "-m","uvicorn","main:app","--port","8000" `
  -WorkingDirectory "api" -PassThru -WindowStyle Hidden
for ($i = 0; $i -lt 20; $i++) {
  try { Invoke-WebRequest -UseBasicParsing http://localhost:8000/openapi.json | Out-Null; break } catch { Start-Sleep 1 }
}

New-Item -ItemType Directory -Force resultats | Out-Null
python -m robot --outputdir resultats --output smoke.xml --report NONE --log NONE `
  --include smoke --variablefile robot/env/local.py robot/tests
if ($LASTEXITCODE -ne 0) {
  python -m robot.rebot --outputdir resultats --xunit xunit.xml resultats/smoke.xml
  Stop-Process -Id $api.Id
  exit 1
}
python -m robot --outputdir resultats --output complet.xml --report NONE --log NONE `
  --variablefile robot/env/local.py robot/tests
$code = $LASTEXITCODE
python -m robot.rebot --outputdir resultats --output output.xml --xunit xunit.xml `
  --name "Non-regression API Souscriptions" resultats/complet.xml
Stop-Process -Id $api.Id
exit $code
