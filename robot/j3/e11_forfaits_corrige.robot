*** Settings ***
Documentation    E11, corrigé variante A : 8 tests et 2 keywords sur la librairie forfaits.py.

Library          forfaits.py


*** Test Cases ***
Un Numero Avec Espaces Est Normalise
    Le Numero Doit Devenir    07 00 00 00 01    +2250700000001

Un Numero Deja International Est Conserve
    Le Numero Doit Devenir    +2250700000001    +2250700000001

Un Numero Avec Prefixe 00225 Est Normalise
    Le Numero Doit Devenir    00225 0700000001    +2250700000001

Un Numero Trop Court Est Refuse
    Run Keyword And Expect Error    ValueError: Numéro invalide*    Normaliser Numero    0700

Le Prix Avec Remise Est Arrondi
    ${prix}=    Calculer Prix    1500    3    10
    Should Be Equal As Integers    ${prix}    4050

Une Remise Superieure A 50 Pourcent Est Refusee
    TRY
        Calculer Prix    1000    1    60
    EXCEPT    ValueError: La remise*    type=glob    AS    ${erreur}
        Log    Refus attendu : ${erreur}
    ELSE
        Fail    Une remise de 60 % aurait dû être refusée
    END

Les Volumes En Go Sont Convertis En Mo
    Le Volume Doit Valoir    1,5 Go    1536
    Le Volume Doit Valoir    2Go    2048

Les Volumes En Mo Restent Inchanges
    Le Volume Doit Valoir    500 Mo    500


*** Keywords ***
Le Numero Doit Devenir
    [Documentation]    Vérifie la normalisation d'un numéro saisi.
    [Arguments]    ${saisi}    ${attendu}
    ${obtenu}=    Normaliser Numero    ${saisi}
    Should Be Equal    ${obtenu}    ${attendu}    msg=Normalisation de « ${saisi} » incorrecte

Le Volume Doit Valoir
    [Documentation]    Vérifie la conversion d'un volume en Mo.
    [Arguments]    ${texte}    ${mo}
    ${obtenu}=    Convertir Volume En Mo    ${texte}
    Should Be Equal As Integers    ${obtenu}    ${mo}    msg=Conversion de « ${texte} » incorrecte
