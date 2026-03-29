*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_08_Verificar_Actualizacion_Carrito
    Open Browser    https://www.saucedemo.com/    chrome
    Input Text      id=user-name    standard_user
    Input Password  id=password     secret_sauce
    Click Button    id=login-button
    Click Button    id=add-to-cart-sauce-labs-backpack
    Click Button    id=remove-sauce-labs-backpack
    Page Should Not Contain Element    class:shopping_cart_badge
    Close Browser