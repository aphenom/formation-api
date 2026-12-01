*** Settings ***
Documentation    E13, corrigé : automatisation des 12 cas de test manuels de E08 sur /souscriptions.
...              Chaque test porte l'identifiant du cas manuel (CT01 à CT12).

Resource         ../resources/api_souscriptions.resource

Suite Setup      Preparer La Suite


*** Variables ***
${ABONNE_ACTIF}         1
${ABONNE_PAUVRE}        4
${ABONNE_RESILIE}       3
${ABONNE_INEXISTANT}    999
${OFFRE_SEMAINE}        2
${OFFRE_INEXISTANTE}    999


*** Test Cases ***
CT01 Lister Les Souscriptions D'Un Abonne Existant
    [Tags]    smoke    positif
    ${reponse}=    GET On Session    api    /v1/abonnes/${ABONNE_ACTIF}/souscriptions
    Status Should Be    200    ${reponse}
    Should Not Be Empty    ${reponse.json()}

CT02 Souscrire Une Offre Valide Debite Le Credit
    [Tags]    smoke    positif
    ${credit_avant}=    Lire Le Credit    ${ABONNE_ACTIF}
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_ACTIF}    ${OFFRE_SEMAINE}
    Status Should Be    201    ${reponse}
    Should Start With    ${reponse.headers}[Location]    /v1/abonnes/${ABONNE_ACTIF}/souscriptions/
    Should Be Equal As Integers    ${reponse.json()}[prix_paye]    1000
    ${credit_apres}=    Lire Le Credit    ${ABONNE_ACTIF}
    Should Be Equal As Integers    ${credit_apres}    ${credit_avant - 1000}

CT03 Souscrire Une Offre Inexistante Est Refuse
    [Tags]    negatif
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_ACTIF}    ${OFFRE_INEXISTANTE}
    L'Erreur Doit Etre    ${reponse}    422    offre-inconnue

CT04 Souscrire Pour Un Abonne Inexistant Est Refuse
    [Tags]    negatif
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_INEXISTANT}    ${OFFRE_SEMAINE}
    L'Erreur Doit Etre    ${reponse}    404    abonne-introuvable

CT05 Un Abonne Resilie Ne Peut Pas Souscrire
    [Tags]    negatif
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_RESILIE}    ${OFFRE_SEMAINE}
    L'Erreur Doit Etre    ${reponse}    409    abonne-inactif

CT06 Un Credit Insuffisant Bloque La Souscription
    [Tags]    negatif
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_PAUVRE}    ${OFFRE_SEMAINE}
    L'Erreur Doit Etre    ${reponse}    409    credit-insuffisant

CT07 Un Corps Sans Offre Est Refuse
    [Tags]    negatif
    VAR    &{vide}=    &{EMPTY}
    ${reponse}=    POST On Session    api    /v1/abonnes/${ABONNE_ACTIF}/souscriptions
    ...    json=${vide}    expected_status=anything
    L'Erreur Doit Etre    ${reponse}    422    donnees-invalides

CT08 Un Identifiant D'Offre Non Numerique Est Refuse
    [Tags]    negatif
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_ACTIF}    abc
    L'Erreur Doit Etre    ${reponse}    422    donnees-invalides

CT09 Un Appel Sans Jeton Est Refuse
    [Tags]    smoke    securite
    ${reponse}=    GET    ${BASE_URL}/v1/abonnes/${ABONNE_ACTIF}/souscriptions    expected_status=anything
    L'Erreur Doit Etre    ${reponse}    401    jeton-absent
    Should Be Equal    ${reponse.headers}[WWW-Authenticate]    Bearer

CT10 Un Jeton En Lecture Seule Ne Peut Pas Souscrire
    [Tags]    securite
    ${reponse}=    Souscrire Un Forfait    ${ABONNE_ACTIF}    ${OFFRE_SEMAINE}    session=lecture
    L'Erreur Doit Etre    ${reponse}    403    portee-insuffisante

CT11 Un Abonne Ne Voit Pas Les Souscriptions D'Un Autre
    [Tags]    securite
    ${reponse}=    GET On Session    abonne1    /v1/abonnes/2/souscriptions    expected_status=anything
    L'Erreur Doit Etre    ${reponse}    404    abonne-introuvable

CT12 Lister Les Souscriptions D'Un Abonne Inexistant
    [Tags]    negatif
    ${reponse}=    GET On Session    api    /v1/abonnes/${ABONNE_INEXISTANT}/souscriptions    expected_status=anything
    L'Erreur Doit Etre    ${reponse}    404    abonne-introuvable


*** Keywords ***
Preparer La Suite
    [Documentation]    Ouvre trois sessions : partenaire (api), lecture seule (lecture), abonné 1 (abonne1).
    Ouvrir Une Session Authentifiee
    Ouvrir Une Session Authentifiee    appli-lecture    secret-lecture    alias=lecture
    Ouvrir Une Session Authentifiee    appli-abonne-1    secret-abonne-1    alias=abonne1
