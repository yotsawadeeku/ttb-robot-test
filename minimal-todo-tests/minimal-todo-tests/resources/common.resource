*** Settings ***
Library     AppiumLibrary
Library     Collections
Library     Dialogs
Library     ../libraries/gestures.py
Resource    locators.resource

*** Variables ***
${APPIUM_URL}    http://127.0.0.1:4723
${APP}           ${CURDIR}/../apk/app-debug.apk
${APP_ID}        com.avjindersinghsekhon.minimaltodo
${TIMEOUT}       10s

*** Keywords ***
Start Session
    Open Application    ${APPIUM_URL}    platformName=Android    automationName=UiAutomator2
    ...    app=${APP}    autoGrantPermissions=${True}    appWaitActivity=*

Start Clean App
    Reset App    ${APP_ID}
    Wait Until Page Contains Element    ${FAB_ADD}    ${TIMEOUT}

Open New Todo Screen
    Click Element    ${FAB_ADD}
    Wait Until Page Contains Element    ${TITLE_INPUT}    ${TIMEOUT}

Save Todo
    Run Keyword And Ignore Error    Hide Keyboard
    Click Element    ${FAB_SAVE}

Add Todo
    [Arguments]    ${title}
    Open New Todo Screen
    Input Text    ${TITLE_INPUT}    ${title}
    Save Todo
    Wait Until Keyword Succeeds    ${TIMEOUT}    1s    Todo List Should Contain    ${title}

Todo List Should Contain
    [Arguments]    ${title}
    ${titles}    Get Todo Titles
    List Should Contain Value    ${titles}    ${title}

Todo Titles Should Be
    [Arguments]    @{expected}
    ${actual}    Get Todo Titles
    Lists Should Be Equal    ${actual}    ${expected}

Open Menu Item
    [Arguments]    ${item}
    Click Element    ${OVERFLOW}
    Wait Until Page Contains Element    ${item}    ${TIMEOUT}
    Click Element    ${item}

