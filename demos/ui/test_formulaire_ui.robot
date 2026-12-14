*** Settings ***
Documentation       Démonstration bonus : tester une interface web avec Robot Framework et SeleniumLibrary.
...                 Même outil, même syntaxe que pour les API : seule la librairie change.
...                 La page testée est le fichier souscription.html, ouvert directement, sans serveur.

Library             SeleniumLibrary
Suite Setup         Ouvrir Le Formulaire
Suite Teardown      Close All Browsers
Test Setup          Recharger Le Formulaire


*** Variables ***
${NAVIGATEUR}       edge
${DELAI}            5s


*** Test Cases ***
Une Souscription Valide Affiche La Confirmation
    [Tags]    smoke
    Saisir Le Numero    07 00 00 00 01
    Sleep    3s    # pour voir la confirmation avant que le navigateur se ferme
    Choisir Le Forfait    Pass Semaine 2 Go : 1 000 FCFA
    Sleep    3s    # pour voir la confirmation avant que le navigateur se ferme
    Valider Le Formulaire
    Sleep    3s    # pour voir la confirmation avant que le navigateur se ferme
    La Confirmation Doit Indiquer    Souscription enregistrée pour +2250700000001 : Pass Semaine 2 Go.
    Sleep    3s    # pour voir la confirmation avant que le navigateur se ferme

Un Numero Trop Court Est Refuse
    Saisir Le Numero    0700
    Choisir Le Forfait    Pass Jour 500 Mo : 200 FCFA
    Valider Le Formulaire
    Le Message D'Erreur Doit Etre    erreur-numero    Numéro invalide : 10 chiffres attendus.
    Element Should Not Be Visible    id:confirmation
    Sleep    5s    # pour voir la confirmation avant que le navigateur se ferme

Un Formulaire Vide Signale Les Deux Champs
    Valider Le Formulaire
    Le Message D'Erreur Doit Etre    erreur-numero    Le numéro est obligatoire.
    Le Message D'Erreur Doit Etre    erreur-offre    Choisissez un forfait.
    Sleep    5s    # pour voir la confirmation avant que le navigateur se ferme


*** Keywords ***
Ouvrir Le Formulaire
    [Documentation]    Ouvre la page locale dans le navigateur choisi (edge par défaut, -v NAVIGATEUR:chrome sinon).
    ${url}    Evaluate    pathlib.Path(r'${CURDIR}/souscription.html').as_uri()    modules=pathlib
    Open Browser    ${url}    ${NAVIGATEUR}
    Set Selenium Timeout    ${DELAI}

Recharger Le Formulaire
    [Documentation]    Chaque test part d'un formulaire vide : les tests restent indépendants.
    Reload Page
    Wait Until Element Is Visible    id:valider

Saisir Le Numero
    [Arguments]    ${numero}
    Input Text    id:numero    ${numero}

Choisir Le Forfait
    [Arguments]    ${libelle}
    Select From List By Label    id:offre    ${libelle}

Valider Le Formulaire
    Click Button    id:valider

La Confirmation Doit Indiquer
    [Documentation]    Attend la réponse au lieu de faire une pause fixe : le serveur simulé met 0,8 seconde.
    [Arguments]    ${texte}
    Wait Until Element Is Visible    id:confirmation
    Element Text Should Be    id:confirmation    ${texte}

Le Message D'Erreur Doit Etre
    [Arguments]    ${champ}    ${texte}
    Element Text Should Be    id:${champ}    ${texte}
