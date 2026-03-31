*** Settings ***
Library    Browser
Resource    commun.robot

*** Variables ***
${URL_ESSENTIEL}    https://www.ge.ch/consulter-registre-du-commerce-commander-documents

*** Keywords ***
Ouvrir La Page Essentiel Du Registre
    New Browser    chromium    headless=true
    New Page    ${URL_ESSENTIEL}

Le Logo Devrait Renvoyer Vers La Page D'Accueil
    Get Attribute    css=header.fixed-top a#brand-logo[href="/"]    href    ==    /

Le Fil D'Ariane Devrait Afficher Le Chemin Complet
    Get Element Count    css=nav[aria-label="breadcrumb"] ol.breadcrumb li.breadcrumb-item    ==    4

Le Sommaire Devrait Presenter Deux Colonnes De Navigation
    Get Element Count    css=div.book-summary-wrapper div.book-smummary ul.list-group.col-12.col-md-6    ==    2

Un Lien Devrait Permettre D'Acceder Au Registre En Ligne
    Get Element Count    css=a.btn.btn-secondary[href="https://app2.ge.ch/ecohrcinternet/"]    >=    1
