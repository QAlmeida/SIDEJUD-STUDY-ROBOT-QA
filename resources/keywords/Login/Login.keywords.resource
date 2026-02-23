*** Settings ***
Resource    ../Common/Browser.resource
Resource    ../Common/Utils.resource
Resource    ./Login.locators.resource
Resource    ./Login.page.resource
Library     Browser

*** Keywords ***
DADO QUE ACESSO A PÁGINA DE LOGIN
    Go To    ${BASE_URL}

QUANDO INFORMO CREDENCIAIS VÁLIDAS
    Preencher Credenciais    ${SIDEJUD_USER}    ${SIDEJUD_PASSWORD}

E SUBMETO O FORMULÁRIO DE LOGIN
    Submeter Login

ENTÃO VEJO A TELA INICIAL AUTENTICADA
    Wait For Elements State    ${LBL_BOAS_VINDAS}    visible    timeout=10s
