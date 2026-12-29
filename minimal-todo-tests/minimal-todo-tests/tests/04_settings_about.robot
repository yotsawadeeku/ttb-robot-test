*** Settings ***
Resource          ../resources/common.resource
Suite Setup       Start Session
Suite Teardown    Close All Applications
Test Setup        Start Clean App
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot

*** Test Cases ***
TC013 
    [Documentation]    Night Mode Setting Persists
    Open Menu Item    ${MENU_SETTINGS}
    Wait Until Page Contains Element    ${NIGHT_MODE}    ${TIMEOUT}
    Click Element    ${NIGHT_MODE}
    Restart App    ${APP_ID}
    Wait Until Page Contains Element    ${OVERFLOW}    ${TIMEOUT}
    Open Menu Item    ${MENU_SETTINGS}
    Wait Until Page Contains Element    ${CHECKBOX}    ${TIMEOUT}
    Element Attribute Should Match    ${CHECKBOX}    checked    true

TC014 
    [Documentation]    About Screen Opens And Returns
    Open Menu Item    ${MENU_ABOUT}
    Wait Until Page Contains Element    ${CLOSE_BUTTON}    ${TIMEOUT}
    Click Element    ${CLOSE_BUTTON}
    Wait Until Page Contains Element    ${FAB_ADD}    ${TIMEOUT}
