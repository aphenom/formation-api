*** Settings ***
Documentation    E14, corrigé : POST /souscriptions piloté par les données, jeton obtenu en préparation de suite.
...              Chaque abonné de test est créé par le test lui-même : aucun test ne dépend d'un autre.

Resource         ../resources/api_souscriptions.resource

Suite Setup      Ouvrir Une Session Authentifiee
Test Template    Une Souscription Doit Produire


*** Test Cases ***    STATUT_ABONNE    CREDIT    OFFRE    STATUT_HTTP    CODE_ERREUR
Offre Data Avec Credit Suffisant    actif    5000    2    201    ${EMPTY}
Offre Voix Avec Credit Exact    actif    300    5    201    ${EMPTY}
Offre Mixte Premium Avec Gros Credit    actif    20000    12    201    ${EMPTY}
Credit Inferieur D'Un Franc    actif    199    1    409    credit-insuffisant
Credit Nul    actif    0    1    409    credit-insuffisant
Offre Inexistante    actif    5000    999    422    offre-inconnue
Abonne Suspendu    suspendu    5000    2    409    abonne-inactif
Abonne Resilie    resilie    5000    2    409    abonne-inactif


*** Keywords ***
Une Souscription Doit Produire
    [Documentation]    Gabarit E14 : crée un abonné dans l'état voulu, souscrit, vérifie le résultat, nettoie.
    [Arguments]    ${statut_abonne}    ${credit}    ${offre}    ${statut_http}    ${code_erreur}
    ${abonne}=    Creer Un Abonne Avec Statut    ${statut_abonne}    ${credit}
    ${reponse}=    Souscrire Un Forfait    ${abonne}    ${offre}
    IF    $code_erreur
        L'Erreur Doit Etre    ${reponse}    ${statut_http}    ${code_erreur}
    ELSE
        Status Should Be    ${statut_http}    ${reponse}
    END
    [Teardown]    DELETE On Session    api    /v1/abonnes/${abonne}    expected_status=204

Creer Un Abonne Avec Statut
    [Documentation]    Crée un abonné avec le crédit donné, puis le passe au statut demandé.
    [Arguments]    ${statut}    ${credit}
    ${msisdn}=    Generer Un Numero De Test
    ${id}=    Creer Un Abonne    ${msisdn}    credit=${{int($credit)}}
    IF    $statut != 'actif'
        VAR    &{corps}=    statut=${statut}
        PATCH On Session    api    /v1/abonnes/${id}    json=${corps}
    END
    RETURN    ${id}

Generer Un Numero De Test
    [Documentation]    Numéro aléatoire en +22508, pour que chaque test crée un abonné distinct.
    ${suffixe}=    Evaluate    random.randint(10000000, 99999999)    modules=random
    RETURN    +22508${suffixe}
