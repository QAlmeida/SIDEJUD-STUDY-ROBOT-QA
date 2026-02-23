*** Settings ***
Resource    ../../../resources/config/environments.resource
Resource    ../../../resources/keywords/Common/Browser.resource
Suite Setup     Setup Suite
Suite Teardown  Teardown Suite

*** Keywords ***
Setup Suite
    Configurar Ambiente
    Abrir Navegador

Teardown Suite
    Fechar Navegador
