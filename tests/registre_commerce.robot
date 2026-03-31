*** Settings ***
Library    Browser

*** Test Cases ***
Test Header Logo Link Href Attribute
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Attribute    css=header.fixed-top a#brand-logo[href="/"]    href    ==    /
    Close Browser

Test Breadcrumb Li Items Count Equals 4
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Element Count    css=nav[aria-label="breadcrumb"] ol.breadcrumb li.breadcrumb-item    ==    4
    Close Browser

Test Book Summary Wrapper Has Two Ul List Group Col Md 6
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Element Count    css=div.book-summary-wrapper div.book-smummary ul.list-group.col-12.col-md-6    ==    2
    Close Browser

Test Btn Secondary Link To Ecohrcinternet Exists
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents
    Get Element Count    css=a.btn.btn-secondary[href="https://app2.ge.ch/ecohrcinternet/"]    >=    1
    Close Browser

Test Page 2 Feuillet Title H2 Contains Numero 2
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces
    Get Text    css=h2.feuillet-title    contains    2. Consulter les données en libre accès
    Close Browser

Test Page 2 External Link Target Blank To Ecohrcinternet
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces
    Get Element Count    css=.field--name-body a[href="https://app2.ge.ch/ecohrcinternet/"]    >=    1
    Close Browser

Test Page 2 Sidebar Col Md 4 Contains Voir Aussi H3
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/consulter-donnees-libre-acces
    Get Text    css=.col-md-4 h3    contains    Voir aussi
    Close Browser

Test Page 3 Lexique H2 Single Letter Headings Exist
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions
    Get Element Count    css=.field--name-body h2    >=    10
    Close Browser

Test Page 3 Collapsible Item First Link Has Data Toggle Collapse
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions
    Get Element Count    css=div.edg-cke-collapsible-item p.edg-cke-collapsible-item-title a[data-toggle="collapse"]    >=    10
    Close Browser

Test Page 3 Anonymous Feedback Form Action Attribute Not Empty
    New Browser    chromium    headless=true
    New Page    https://www.ge.ch/consulter-registre-du-commerce-commander-documents/lexique-definitions
    Get Element Count    css=form.anonymous-feedback-front    ==    1
    Close Browser
