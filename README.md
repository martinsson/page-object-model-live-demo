# Page Object Model — acceptance tests example

This repository demonstrates the **Page Object Model (POM)** pattern applied to acceptance tests. POM is a design pattern that can be applied in any test framework (Selenium, Playwright, Cypress, Pytest, JUnit, …). Here it is implemented with **Robot Framework** and the Browser library (Playwright).

The tests target the [Registre du Commerce de Genève](https://app2.ge.ch/ecohrcinternet/) as a convenient public web application to illustrate the pattern. This site is not part of this codebase and is used purely as an example — no affiliation implied.

## What is the Page Object Model?

POM separates *what to test* (test cases) from *how to interact with the UI* (page objects). Each page object encapsulates the selectors and keywords for one screen, so tests read as business scenarios rather than CSS selectors.

```
tests/
├── recherche_registre.robot      # Test cases — business language only
├── registre_commerce.robot
└── pages/
    ├── commun.robot              # Shared keywords (open browser, close)
    ├── page_recherche.robot      # Page object: search page
    ├── page_essentiel.robot      # Page object: company detail panel
    ├── page_donnees_libre_acces.robot
    └── page_lexique.robot
```

### Before POM (tag `technical-tests`)

Each test case opens the browser, drives it with raw CSS selectors, and closes it — all in one block:

```robotframework
Le terme recherche est mis en evidence dans les resultats
    New Browser    chromium    headless=true
    New Page    https://app2.ge.ch/ecohrcinternet/
    Fill Text    css=input.search-bar.form-control[name="search-bar"]    Rolex
    Keyboard Key    press    Enter
    Wait For Elements State    css=mark.text-mark >> nth=0    visible    timeout=10s
    Get Element Count    css=mark.text-mark    >=    1
    Close Browser
```

### After POM (this branch)

Test cases express intent; pages encapsulate mechanics:

```robotframework
Le terme recherche est mis en evidence dans les resultats
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    Les Resultats Devraient Mettre En Evidence Le Terme Recherche
```

The keyword `Rechercher Une Entreprise Par Nom` lives in `pages/page_recherche.robot` and owns the selector details.

## Comparing the two approaches

```bash
git diff technical-tests main -- tests/
```

Or browse each snapshot:

| Version | How to access |
|---|---|
| Without POM | `git checkout technical-tests` |
| With POM | `git checkout main` (this branch) |

## Running the tests

```bash
pip install -r requirements.txt
rfbrowser init
robot tests/
```

Results land in `results/`.
