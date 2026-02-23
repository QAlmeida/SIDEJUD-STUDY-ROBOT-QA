*** Settings ***
Resource    ../../../resources/keywords/Login/Login.keywords.resource
Force Tags  web    sidejud    login    smoke

*** Test Cases ***
CT01 – LOGIN COM CREDENCIAIS VÁLIDAS (tentativa 1, dia 1 – 00h)
    DADO QUE ACESSO A PÁGINA DE LOGIN
    QUANDO INFORMO CREDENCIAIS VÁLIDAS
    E SUBMETO O FORMULÁRIO DE LOGIN
    ENTÃO VEJO A TELA INICIAL AUTENTICADA
