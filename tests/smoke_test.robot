*** Settings ***
Library    Browser

*** Test Cases ***
Homepage Should Load Successfully
    New Browser    chromium    headless=true
    New Page    https://demoblaze.com/index.html
    Get Title    contains    STORE
    Get Element Count    css=#tbodyid .card    >=    1
    Close Browser
