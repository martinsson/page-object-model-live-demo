*** Settings ***
Library    Browser
Resource    commun.robot

*** Variables ***
${URL_LEXIQUE}    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions

*** Keywords ***
Ouvrir La Page Du Lexique
    New Browser    chromium    headless=true
    New Page    ${URL_LEXIQUE}

Les Definitions Devraient Etre Classees Par Ordre Alphabetique
    Get Element Count    css=.field--name-body h2    >=    10

Les Termes Devraient Etre Consultables Individuellement
    Get Element Count    css=div.edg-cke-collapsible-item p.edg-cke-collapsible-item-title a[data-toggle="collapse"]    >=    10

Un Formulaire De Satisfaction Devrait Etre Propose
    Get Element Count    css=form.anonymous-feedback-front    ==    1
