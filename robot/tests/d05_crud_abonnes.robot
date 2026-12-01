*** Settings ***
Documentation    D05 : démonstration en direct d'un parcours CRUD complet sur /v1/abonnes.

Resource         ../resources/api_souscriptions.resource

Suite Setup      Ouvrir Une Session Authentifiee


*** Test Cases ***
Cycle De Vie Complet D'Un Abonne
    [Tags]    demo    crud
    # POST : création
    VAR    &{corps}    msisdn=+2250799990001    nom=Demo    prenom=Direct    credit=${2000}
    ${reponse}    POST On Session    api    /v1/abonnes    json=${corps}
    Status Should Be    201    ${reponse}
    Dictionary Should Contain Key    ${reponse.headers}    Location
    VAR    ${id}    ${reponse.json()}[id]

    # GET : lecture
    ${reponse}    GET On Session    api    /v1/abonnes/${id}
    Should Be Equal    ${reponse.json()}[nom]    Demo
    Should Be Equal    ${reponse.json()}[statut]    actif

    # PUT : remplacement complet
    VAR    &{corps}    msisdn=+2250799990001    nom=Demo    prenom=Remplace
    ${reponse}    PUT On Session    api    /v1/abonnes/${id}    json=${corps}
    Should Be Equal    ${reponse.json()}[prenom]    Remplace

    # PATCH : modification partielle
    VAR    &{corps}    statut=suspendu
    ${reponse}    PATCH On Session    api    /v1/abonnes/${id}    json=${corps}
    Should Be Equal    ${reponse.json()}[statut]    suspendu
    Should Be Equal    ${reponse.json()}[prenom]    Remplace

    # DELETE : suppression, puis vérification
    DELETE On Session    api    /v1/abonnes/${id}    expected_status=204
    GET On Session    api    /v1/abonnes/${id}    expected_status=404
