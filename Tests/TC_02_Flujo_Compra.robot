*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_02_Verificar_Flujo_Compra_Producto
    Open Browser    https://www.saucedemo.com/    chrome
    Input Text      id=user-name    standard_user
    Input Password  id=password     secret_sauce
    Click Button    id=login-button
    Click Button    id=add-to-cart-sauce-labs-backpack
    Click Element   class:shopping_cart_link
    Click Button    id=checkout
    Input Text      id=first-name    Test
    Input Text      id=last-name     User
    Input Text      id=postal-code   12345
    Click Button    id=continue
    Click Button    id=finish
    Element Should Contain    class:complete-header    Thank you for your order!
    Close Browser