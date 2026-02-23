*** Settings ***
Library    OperatingSystem

*** Variables ***
${ENV}                   %{ENV}
${DEFAULT_ENV}           STG

${BASE_URL_STG}          %{SIDEJUD_BASE_URL_STG}
${BASE_URL_RLS}          %{SIDEJUD_BASE_URL_RLS}

${HEADLESS}              %{HEADLESS}

${SIDEJUD_USER}          %{SIDEJUD_USER}
${SIDEJUD_PASSWORD}      %{SIDEJUD_PASSWORD}

*** Keywords ***
Configurar Ambiente
    ${env_cli}=    Set Variable If    "${ENV}" != "None" and "${ENV}" != ""    ${ENV}    %{SIDEJUD_ENV}
    ${env_final}=  Set Variable If    "${env_cli}" != "None" and "${env_cli}" != ""    ${env_cli}    ${DEFAULT_ENV}
    Set Suite Variable    ${ENV_ATUAL}    ${env_final}

    Run Keyword If    "${ENV_ATUAL}" == "STG"    Set Suite Variable    ${BASE_URL}    ${BASE_URL_STG}
    ...    ELSE    Set Suite Variable    ${BASE_URL}    ${BASE_URL_RLS}

    ${headless}=    Set Variable If    "${HEADLESS}" == "0"    0    1
    Set Suite Variable    ${HEADLESS_EXEC}    ${headless}
