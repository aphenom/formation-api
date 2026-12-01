*** Settings ***
Documentation    E15, corrigé : tests de contrat. Le fichier OpenAPI publié par l'API sert d'oracle.

Resource         ../resources/api_souscriptions.resource
Library          ../libraries/ContractLibrary.py    ${BASE_URL}/openapi.json

Suite Setup      Run Keywords    Ouvrir Une Session Authentifiee    AND    Ouvrir Une Session Catalogue


*** Variables ***
${SEUIL_MS}    500


*** Test Cases ***
Contrat Du Catalogue
    [Tags]    contrat    smoke
    ${reponse}=    GET On Session    catalogue    /v1/offres
    La Reponse Respecte Le Contrat    ${reponse}    /v1/offres    get

Contrat D'Un Abonne
    [Tags]    contrat    smoke
    ${reponse}=    GET On Session    api    /v1/abonnes/1
    La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes/{abonne_id}    get

Contrat De La Liste Des Abonnes
    [Tags]    contrat
    ${reponse}=    GET On Session    api    /v1/abonnes
    La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes    get

Contrat D'Une Souscription Creee
    [Tags]    contrat
    ${reponse}=    Souscrire Un Forfait    5    2
    La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes/{abonne_id}/souscriptions    post

Contrat D'Une Erreur 404
    [Tags]    contrat
    ${reponse}=    GET On Session    api    /v1/abonnes/999    expected_status=404
    La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes/{abonne_id}    get

Temps De Reponse Du Catalogue
    [Documentation]    Indicateur, pas une exigence du contrat. Sensible à la charge du poste.
    [Tags]    performance
    ${reponse}=    GET On Session    catalogue    /v1/offres/1
    ${ms}=    Evaluate    $reponse.elapsed.total_seconds() * 1000
    Should Be True    ${ms} < ${SEUIL_MS}    Temps de réponse de ${ms} ms, seuil ${SEUIL_MS} ms
