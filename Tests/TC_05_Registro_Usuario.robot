*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_05_Verificar_Registro_Usuario
    [Documentation]    SauceDemo no tiene registro real, validamos que el formulario de acceso sea visible.
    Open Browser    https://www.saucedemo.com/    chrome
    Element Should Be Visible    id=login-button
    Element Should Be Visible    id=user-name
    Log    El sistema SauceDemo usa usuarios predefinidos, no permite registro manual.
    Close Browser