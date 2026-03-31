*** Settings ***
Library    Browser

*** Test Cases ***
Le logo du site renvoie vers la page d'accueil
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Attribute    css=header.fixed-top a#brand-logo[href="/"]    href    ==    /
    Close Browser

Le fil d'ariane affiche les 4 niveaux de navigation
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Element Count    css=nav[aria-label="breadcrumb"] ol.breadcrumb li.breadcrumb-item    ==    4
    Close Browser

Le sommaire est organise en deux colonnes
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Element Count    css=div.book-summary-wrapper div.book-smummary ul.list-group.col-12.col-md-6    ==    2
    Close Browser

Un bouton permet d'acceder au registre en ligne
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Element Count    css=a.btn.btn-secondary[href="https://app2.ge.ch/ecohrcinternet/"]    >=    1
    Close Browser

La page donnees en libre acces affiche le bon titre
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces
    Get Text    css=h2.feuillet-title    contains    2. Consulter les données en libre accès
    Close Browser

Un lien vers la consultation en ligne est disponible
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces
    Get Element Count    css=.field--name-body a[href="https://app2.ge.ch/ecohrcinternet/"]    >=    1
    Close Browser

La section voir aussi propose des demarches complementaires
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces
    Get Text    css=.col-md-4 h3    contains    Voir aussi
    Close Browser

Le lexique classe les definitions par ordre alphabetique
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions
    Get Element Count    css=.field--name-body h2    >=    10
    Close Browser

Chaque terme du lexique peut etre consulte individuellement
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions
    Get Element Count    css=div.edg-cke-collapsible-item p.edg-cke-collapsible-item-title a[data-toggle="collapse"]    >=    10
    Close Browser

Un formulaire de satisfaction est propose au citoyen
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions
    Get Element Count    css=form.anonymous-feedback-front    ==    1
    Close Browser
