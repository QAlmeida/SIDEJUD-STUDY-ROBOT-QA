*** Settings ***
Library    FakerLibrary

*** Keywords ***
Gerar Email Aleatorio
    ${email}=    FakerLibrary.Generate Random String    8    [LOWER]
    ${email}=    Set Variable    ${email}@exemplo.com
    [Return]     ${email}
