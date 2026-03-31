*** Settings ***
Library    Browser

*** Test Cases ***
Le champ de recherche invite a saisir un nom d'entreprise
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Attribute    css=input.search-bar.form-control[name="search-bar"]    placeholder    contains    Recherche d'entreprises dans le canton
    Close Browser

Le portail est disponible en francais par defaut
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Attribute    css=span.hrc-search-search-bar-language-option.is-selected    aria-label    ==    Français
    Close Browser

Le terme recherche est mis en evidence dans les resultats
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=mark.text-mark >> nth=0    visible    timeout=10s
    Get Element Count    css=mark.text-mark    >=    1
    Close Browser

Le nombre total de resultats est affiche apres une recherche
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=.mat-paginator-range-label >> nth=0    visible    timeout=10s
    Get Text    css=.mat-paginator-range-label >> nth=0    contains    sur
    Close Browser

La fiche detaillee d'une entreprise s'affiche au clic sur un resultat
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=dl.row.hrc-complex-line >> nth=0    visible    timeout=10s
    Click    css=dl.row.hrc-complex-line >> nth=0
    Wait For Elements State    css=.hrc-side-panel div.title    visible    timeout=10s
    Get Element Count    css=.hrc-side-panel div.title    >=    1
    Close Browser

Le portail propose quatre langues de consultation
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Element Count    css=span.hrc-search-search-bar-language-option[aria-label]    ==    4
    Close Browser

Cinq filtres de recherche complementaires sont disponibles
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Element Count    css=.search-also-in label.checkbox-label    ==    5
    Close Browser

Les resultats affichent le siege et la nature juridique de chaque entreprise
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=dt.mat-sort-header >> nth=0    visible    timeout=10s
    Get Element Count    css=dt.mat-sort-header    >=    4
    Close Browser

La fiche detaillee affiche le numero IDE de l'entreprise
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=dl.row.hrc-complex-line >> nth=0    visible    timeout=10s
    Click    css=dl.row.hrc-complex-line >> nth=0
    Wait For Elements State    css=.hrc-side-panel div.sub-title    visible    timeout=10s
    Get Text    css=.hrc-side-panel div.sub-title    contains    CHE-
    Close Browser

Des suggestions apparaissent pendant la saisie d'un nom
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rol
    Wait For Elements State    css=.hrc-search-main-result .hrc-search-result-line >> nth=0    visible    timeout=10s
    Get Element Count    css=.hrc-search-main-result .hrc-search-result-line    >=    1
    Close Browser

Une entreprise peut etre trouvee par son numero IDE
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    CHE-105.962.823
    Keyboard Key    press    Enter
    Wait For Elements State    css=dl.row.hrc-complex-line >> nth=0    visible    timeout=10s
    Get Element Count    css=dl.row.hrc-complex-line    >=    1
    Close Browser

Le filtre entreprises radiees est disponible
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Element Count    css=.checkbox-block label.checkbox-label    >=    1
    Close Browser

Le bouton filtres permet d'affiner la recherche
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Element Count    css=span[role="button"][aria-label*="Filtres"]    ==    1
    Close Browser

Les options de recherche elargie sont decochees par defaut
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Element Count    css=.search-also-in label.checkbox-label input:not(:checked)    ==    5
    Close Browser

Les boutons imprimer et exporter sont disponibles apres une recherche
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=.show-print >> nth=0    visible    timeout=10s
    Wait For Elements State    css=.show-download >> nth=0    visible    timeout=10s
    Close Browser

Les resultats sont tries par raison sociale par defaut
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=dt.mat-sort-header[aria-sort="ascending"] >> nth=0    visible    timeout=10s
    Close Browser
