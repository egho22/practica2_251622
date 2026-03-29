*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_07_Verificar_Visualizacion_Precios_Productos
    Open Browser    https://www.saucedemo.com/    chrome
    Input Text      id=user-name    standard_user
    Input Password  id=password     secret_sauce
    Click Button    id=login-button
    Element Should Contain    class:inventory_item_price    $
    Close Browser