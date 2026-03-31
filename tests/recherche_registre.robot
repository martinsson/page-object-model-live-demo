*** Settings ***
Library    Browser

*** Test Cases ***
Test Search Input Has Placeholder Recherche Entreprises
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Attribute    css=input.search-bar.form-control[name="search-bar"]    placeholder    contains    Recherche d'entreprises dans le canton
    Close Browser

Test Language Span Fr Has Class Is Selected
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Get Attribute    css=span.hrc-search-search-bar-language-option.is-selected    aria-label    ==    Français
    Close Browser

Test Search Rolex Returns Results With Mark Text Mark Highlight
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=mark.text-mark >> nth=0    visible    timeout=10s
    Get Element Count    css=mark.text-mark    >=    1
    Close Browser

Test Search Rolex Mat Paginator Range Label Shows Result Count
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=.mat-paginator-range-label >> nth=0    visible    timeout=10s
    Get Text    css=.mat-paginator-range-label >> nth=0    contains    sur
    Close Browser

Test Click Result Row Shows Hrc Side Panel With Title Div
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=dl.row.hrc-complex-line >> nth=0    visible    timeout=10s
    Click    css=dl.row.hrc-complex-line >> nth=0
    Wait For Elements State    css=.hrc-side-panel div.title    visible    timeout=10s
    Get Element Count    css=.hrc-side-panel div.title    >=    1
    Close Browser
