*** Settings ***
Resource          ../resources/common.resource
Suite Setup       Start Session
Suite Teardown    Close All Applications
Test Setup        Start Clean App
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot

*** Test Cases ***
TC001 
    [Documentation]    Empty State On First Launch
    Page Should Contain Element    ${EMPTY_VIEW}

TC002 
    [Documentation]    Add A Todo
    ${TODO_TITLE}    Set Variable    Shopping
    Add Todo    ${TODO_TITLE} 
    Todo Titles Should Be    ${TODO_TITLE} 

TC003 
    [Documentation]    Empty Title Is Not Saved
    ${before}    Get Todo Titles
    Open New Todo Screen
    Save Todo
    Wait Until Page Contains Element    ${FAB_ADD}    ${TIMEOUT}
    Todo Titles Should Be    @{before}

TC004 
    [Documentation]    Close Discards New Todo
    ${before}    Get Todo Titles
    Open New Todo Screen
    Input Text    ${TITLE_INPUT}    Draft item
    Run Keyword And Ignore Error    Hide Keyboard
    Click Element    ${CLOSE_BUTTON}
    Wait Until Page Contains Element    ${EMPTY_VIEW}    ${TIMEOUT}
    Page Should Not Contain Text    Draft item
    Todo Titles Should Be    @{before}

TC005 
    [Documentation]    Long And Special Character Title
    ${title}    Evaluate    "Call @Bob #1 & ทดสอบ " + "x" * 100
    Add Todo    ${title}
    Todo Titles Should Be    ${title}
TC006 
    [Documentation]    Todos Persist After Restart
    Add Todo    Persist me
    Press Keycode    3
    Restart App    ${APP_ID}
    Wait Until Page Contains    Persist me    ${TIMEOUT}
