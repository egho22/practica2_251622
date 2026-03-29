*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_01_Verificar_Funcionalidad_Agregar_Al_Carrito
    Open Browser    https://www.saucedemo.com/    chrome
    Input Text      id=user-name    standard_user
    Input Password  id=password     secret_sauce
    Click Button    id=login-button
    Click Button    id=add-to-cart-sauce-labs-backpack
    Element Text Should Be    class:shopping_cart_badge    1
    Close Browser