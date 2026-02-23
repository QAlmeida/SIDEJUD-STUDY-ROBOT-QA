*** Settings ***
Library    Browser

*** Keywords ***
Preencher Credenciais
    [Arguments]    ${usuario}    ${senha}
    Fill Text    ${INPUT_USUARIO}    ${usuario}
    Fill Text    ${INPUT_SENHA}      ${senha}

Submeter Login
    Click    ${BTN_ENTRAR}
