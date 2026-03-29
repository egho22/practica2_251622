*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_04_Verificar_Envio_Formulario_Contacto
    Open Browser    https://www.saucedemo.com/    chrome
    Input Text      id=user-name    standard_user
    Input Password  id=password     secret_sauce
    Click Button    id=login-button
    Go To           https://www.saucedemo.com/checkout-step-one.html
    Input Text      id=first-name    Robot
    Input Text      id=last-name     Tester
    Input Text      id=postal-code   00000
    Click Button    id=continue
    Page Should Not Contain    Error
    Close Browser