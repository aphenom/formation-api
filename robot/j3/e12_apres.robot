*** Settings ***
Documentation    E12, corrigé : la suite e12_avant.robot refactorisée.
...              Un test vérifie un comportement, les noms disent ce qui est attendu, aucune pause fixe.

Library          forfaits.py


*** Test Cases ***
Les Numeros Saisis Librement Sont Normalises
    [Template]    Le Numero Doit Devenir
    07 00 00 00 01    +2250700000001
    00225 0700000001    +2250700000001

Le Prix Sans Remise Est Le Prix Unitaire
    Le Prix Doit Valoir    prix=1000    quantite=1    remise=0    attendu=1000

Les Remises S'Appliquent Au Total
    [Template]    Le Prix Doit Valoir
    prix=1500    quantite=3    remise=10    attendu=4050
    prix=1500    quantite=3    remise=20    attendu=3600

Les Volumes Sont Convertis En Mo
    [Template]    Le Volume Doit Valoir
    1,5 Go    1536
    500 Mo    500


*** Keywords ***
Le Numero Doit Devenir
    [Documentation]    Vérifie la normalisation d'un numéro saisi.
    [Arguments]    ${saisi}    ${attendu}
    ${obtenu}=    Normaliser Numero    ${saisi}
    Should Be Equal    ${obtenu}    ${attendu}

Le Prix Doit Valoir
    [Documentation]    Vérifie le prix total pour une quantité et une remise.
    [Arguments]    ${prix}    ${quantite}    ${remise}    ${attendu}
    ${obtenu}=    Calculer Prix    ${prix}    ${quantite}    ${remise}
    Should Be Equal As Integers    ${obtenu}    ${attendu}

Le Volume Doit Valoir
    [Documentation]    Vérifie la conversion d'un volume en Mo.
    [Arguments]    ${texte}    ${mo}
    ${obtenu}=    Convertir Volume En Mo    ${texte}
    Should Be Equal As Integers    ${obtenu}    ${mo}
