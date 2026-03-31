*** Settings ***
Library    Browser
Resource    commun.robot

*** Variables ***
${URL_DONNEES_LIBRE_ACCES}    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces

*** Keywords ***
Ouvrir La Page Des Donnees En Libre Acces
    New Browser    chromium    headless=true
    New Page    ${URL_DONNEES_LIBRE_ACCES}

Le Titre Devrait Indiquer La Consultation Des Donnees
    Get Text    css=h2.feuillet-title    contains    2. Consulter les données en libre accès

Un Lien Vers Le Registre En Ligne Devrait Etre Present
    Get Element Count    css=.field--name-body a[href="https://app2.ge.ch/ecohrcinternet/"]    >=    1

La Section Voir Aussi Devrait Etre Visible
    Get Text    css=.col-md-4 h3    contains    Voir aussi
