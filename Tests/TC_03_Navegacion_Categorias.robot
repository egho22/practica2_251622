*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_03_Verificar_Navegacion_Entre_Categorias
    Open Browser    https://www.saucedemo.com/    chrome
    Input Text      id=user-name    standard_user
    Input Password  id=password     secret_sauce
    Click Button    id=login-button
    Select From List By Value    class:product_sort_container    za
    Element Should Contain    class:inventory_item_name    Test.allTheThings() T-Shirt (Red)
    Close Browser