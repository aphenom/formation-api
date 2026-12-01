*** Settings ***
Documentation       E10 : suite qui sert à produire le log.html fourni aux participants.
...                 Un test échoue : la consigne est d'en trouver la cause dans log.html, sans lire ce fichier.
Library             forfaits.py


*** Test Cases ***
Prix D'Un Pass Semaine Sans Remise
    ${prix}=    Calculer Prix    1000
    Should Be Equal As Integers    ${prix}    1000

Prix De Trois Pass Avec Remise Fidelite
    ${prix}=    Calculer Prix Fidelite    1000    3
    Should Be Equal As Integers    ${prix}    2700

Normalisation D'Un Numero Saisi Avec Espaces
    ${numero}=    Normaliser Numero    07 00 00 00 01
    Should Be Equal    ${numero}    +2250700000001


*** Keywords ***
Calculer Prix Fidelite
    [Arguments]    ${prix}    ${quantite}
    # Erreur volontaire : la remise fidélité est de 10 %, on a saisi 15.
    ${total}=    Calculer Prix    ${prix}    ${quantite}    15
    RETURN    ${total}
