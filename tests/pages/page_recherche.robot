*** Settings ***
Library    Browser
Resource    commun.robot

*** Variables ***
${URL_RECHERCHE}    https://app2.ge.ch/ecohrcinternet/

*** Keywords ***
Ouvrir Le Portail De Recherche Du Registre
    New Browser    chromium    headless=true
    New Page    ${URL_RECHERCHE}

Saisir Un Terme De Recherche
    [Arguments]    ${terme}
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    ${terme}

Rechercher Une Entreprise Par Nom
    [Arguments]    ${nom}
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    ${nom}
    Keyboard Key    press    Enter
    Wait For Elements State    css=mark.text-mark >> nth=0    visible    timeout=10s

Selectionner Le Premier Resultat
    Wait For Elements State    css=dl.row.hrc-complex-line >> nth=0    visible    timeout=10s
    Click    css=dl.row.hrc-complex-line >> nth=0
    Wait For Elements State    css=.hrc-side-panel div.title    visible    timeout=10s

Le Champ De Recherche Devrait Inviter A Chercher Une Entreprise
    Get Attribute    css=input.search-bar.form-control[name="search-bar"]    placeholder    contains    Recherche d'entreprises dans le canton

La Langue Francaise Devrait Etre Selectionnee Par Defaut
    Get Attribute    css=span.hrc-search-search-bar-language-option.is-selected    aria-label    ==    Français

Les Resultats Devraient Mettre En Evidence Le Terme Recherche
    Get Element Count    css=mark.text-mark    >=    1

Le Nombre Total De Resultats Devrait Etre Affiche
    Wait For Elements State    css=.mat-paginator-range-label >> nth=0    visible    timeout=10s
    Get Text    css=.mat-paginator-range-label >> nth=0    contains    sur

La Fiche D'Une Entreprise Devrait S'Afficher Au Clic
    Selectionner Le Premier Resultat
    Get Element Count    css=.hrc-side-panel div.title    >=    1

Le Portail Devrait Proposer Quatre Langues
    Get Element Count    css=span.hrc-search-search-bar-language-option[aria-label]    ==    4

Cinq Filtres De Recherche Devraient Etre Disponibles
    Get Element Count    css=.search-also-in label.checkbox-label    ==    5

Les Colonnes De Resultats Devraient Etre Triables
    Wait For Elements State    css=dt.mat-sort-header >> nth=0    visible    timeout=10s
    Get Element Count    css=dt.mat-sort-header    >=    4

La Fiche Devrait Afficher Le Numero IDE
    Selectionner Le Premier Resultat
    Get Text    css=.hrc-side-panel div.sub-title    contains    CHE-

Des Suggestions Devraient Apparaitre Pendant La Saisie
    Wait For Elements State    css=.hrc-search-main-result .hrc-search-result-line >> nth=0    visible    timeout=10s
    Get Element Count    css=.hrc-search-main-result .hrc-search-result-line    >=    1

Rechercher Une Entreprise Par IDE
    [Arguments]    ${ide}
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    ${ide}
    Keyboard Key    press    Enter
    Wait For Elements State    css=dl.row.hrc-complex-line >> nth=0    visible    timeout=10s
    Get Element Count    css=dl.row.hrc-complex-line    >=    1

Le Filtre Entreprises Radiees Devrait Etre Disponible
    Get Element Count    css=.checkbox-block label.checkbox-label    >=    1

Le Bouton Filtres Devrait Etre Present
    Get Element Count    css=span[role="button"][aria-label*="Filtres"]    ==    1

Les Options Aussi Dans Devraient Etre Decochees Par Defaut
    Get Element Count    css=.search-also-in label.checkbox-label input:not(:checked)    ==    5

Le Bouton Imprimer Devrait Etre Visible
    Wait For Elements State    css=.show-print >> nth=0    visible    timeout=10s

Le Bouton Exporter Devrait Etre Visible
    Wait For Elements State    css=.show-download >> nth=0    visible    timeout=10s

Les Resultats Devraient Etre Tries Par Raison Sociale Par Defaut
    Wait For Elements State    css=dt.mat-sort-header[aria-sort="ascending"] >> nth=0    visible    timeout=10s
