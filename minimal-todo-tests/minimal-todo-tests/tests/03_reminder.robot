*** Settings ***
Resource          ../resources/common.resource
Suite Setup       Start Session
Suite Teardown    Close All Applications
Test Setup        Start Clean App
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot

*** Test Cases ***
TC011 
    [Documentation]    Reminder Switch Shows Date And Time
    Open New Todo Screen
    Run Keyword And Ignore Error    Hide Keyboard
    Page Should Not Contain Element    ${DATE_FIELD}
    Click Element    ${REMINDER_SWITCH}
    Wait Until Page Contains Element    ${DATE_FIELD}    ${TIMEOUT}
    Page Should Contain Element    ${TIME_FIELD}

TC012 
    [Documentation]    Reminder Switch Off Hides Date And Time
    Open New Todo Screen
    Run Keyword And Ignore Error    Hide Keyboard
    Click Element    ${REMINDER_SWITCH}
    Wait Until Page Contains Element    ${DATE_FIELD}    ${TIMEOUT}
    Click Element    ${REMINDER_SWITCH}
    Wait Until Page Does Not Contain Element    ${DATE_FIELD}    ${TIMEOUT}
