*** Settings ***
Library    Browser

*** Keywords ***
Abrir Navegador
    New Browser    chromium    headless=${HEADLESS_EXEC}    slowMo=0
    New Context    viewport={'width': 1366, 'height': 768}
    New Page       ${BASE_URL}

Fechar Navegador
    Close Browser
