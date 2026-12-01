*** Settings ***
Documentation       E17, corrigé de référence : tests de la ressource transferts de crédit.
...                 À exécuter contre une API lancée avec ACTIVER_TRANSFERTS=1.
...                 Règles : montant minimum 100 FCFA, plafond 5000 FCFA par transfert, 20000 FCFA par jour,
...                 émetteur et destinataire actifs, pas de transfert vers soi-même, pas d'annulation.

Resource            ../resources/api_souscriptions.resource
Library             ../libraries/ContractLibrary.py    ${BASE_URL}/openapi.json

Suite Setup         Preparer Le Cas Final


*** Variables ***
${EMETTEUR}             5
${DEST_ACTIF}           +2250700000002
${DEST_RESILIE}         +2250700000003
${DEST_INCONNU}         +2250799999999
${NUMERO_EMETTEUR}      +2250700000005


*** Test Cases ***
TR01 Un Transfert Valide Debite L'Emetteur Et Credite Le Destinataire
    [Tags]    smoke    positif
    ${credit_emetteur}    Lire Le Credit    ${EMETTEUR}
    ${credit_dest}    Lire Le Credit    2
    ${reponse}    Transferer    ${EMETTEUR}    ${DEST_ACTIF}    1000
    Status Should Be    201    ${reponse}
    La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes/{abonne_id}/transferts    post
    ${apres_emetteur}    Lire Le Credit    ${EMETTEUR}
    ${apres_dest}    Lire Le Credit    2
    Should Be Equal As Integers    ${apres_emetteur}    ${credit_emetteur - 1000}
    Should Be Equal As Integers    ${apres_dest}    ${credit_dest + 1000}

TR02 Le Transfert Apparait Dans L'Historique
    [Tags]    positif
    ${reponse}    GET On Session    api    /v1/abonnes/${EMETTEUR}/transferts
    Should Not Be Empty    ${reponse.json()}
    La Reponse Respecte Le Contrat    ${reponse}    /v1/abonnes/{abonne_id}/transferts    get

TR03 Les Regles Metier Sont Appliquees
    [Tags]    negatif
    [Template]    Un Transfert Doit Etre Refuse
    ${DEST_ACTIF}           99      422    donnees-invalides
    ${DEST_ACTIF}           5001    409    plafond-transfert
    ${DEST_INCONNU}         500     422    destinataire-inconnu
    ${DEST_RESILIE}         500     409    abonne-inactif
    ${NUMERO_EMETTEUR}      500     422    transfert-vers-soi
    0700000002              500     422    donnees-invalides

TR04 Le Plafond Journalier Est Respecte
    [Documentation]    TR01 a déjà transféré 1000 FCFA. Trois transferts de 5000 portent le total à 16000,
    ...    le quatrième à 21000 dépasse le plafond de 20000.
    [Tags]    negatif
    FOR    ${_}    IN RANGE    3
        ${reponse}    Transferer    ${EMETTEUR}    ${DEST_ACTIF}    5000
        Status Should Be    201    ${reponse}
    END
    ${reponse}    Transferer    ${EMETTEUR}    ${DEST_ACTIF}    5000
    L'Erreur Doit Etre    ${reponse}    409    plafond-journalier

TR05 Un Transfert Sans Portee Adequate Est Refuse
    [Tags]    securite
    ${reponse}    Transferer    ${EMETTEUR}    ${DEST_ACTIF}    500    session=lecture
    L'Erreur Doit Etre    ${reponse}    403    portee-insuffisante

TR06 Un Transfert Ne Peut Pas Etre Annule
    [Documentation]    Aucune opération DELETE n'est exposée sur un transfert : l'API répond 404 ou 405.
    [Tags]    negatif
    ${reponse}    DELETE On Session    api    /v1/abonnes/${EMETTEUR}/transferts/1    expected_status=anything
    Should Be True    ${reponse.status_code} in (404, 405)    Statut ${reponse.status_code} inattendu


*** Keywords ***
Preparer Le Cas Final
    [Documentation]    Données remises à zéro, puis sessions partenaire et lecture seule.
    Reinitialiser Les Donnees
    Ouvrir Une Session Authentifiee
    Ouvrir Une Session Authentifiee    appli-lecture    secret-lecture    alias=lecture

Transferer
    [Documentation]    Couche métier. Envoie un transfert et retourne la réponse, sans présumer du statut.
    [Arguments]    ${emetteur}    ${destinataire}    ${montant}    ${session}=api
    VAR    &{corps}    destinataire_msisdn=${destinataire}    montant=${{int($montant)}}
    ${reponse}    POST On Session    ${session}    /v1/abonnes/${emetteur}/transferts
    ...    json=${corps}    expected_status=anything
    RETURN    ${reponse}

Un Transfert Doit Etre Refuse
    [Documentation]    Gabarit TR03 : vérifie le statut et le code d'erreur d'un transfert refusé.
    [Arguments]    ${destinataire}    ${montant}    ${statut}    ${code}
    ${reponse}    Transferer    ${EMETTEUR}    ${destinataire}    ${montant}
    L'Erreur Doit Etre    ${reponse}    ${statut}    ${code}
