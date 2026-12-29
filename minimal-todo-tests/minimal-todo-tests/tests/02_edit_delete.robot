*** Settings ***
Resource          ../resources/common.resource
Suite Setup       Start Session
Suite Teardown    Close All Applications
Test Setup        Start Clean App
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot

*** Test Cases ***
TC007 
    [Documentation]    Edit A Todo
    Add Todo    Old title
    Click Text    Old title
    Wait Until Page Contains Element    ${TITLE_INPUT}    ${TIMEOUT}
    Clear Text    ${TITLE_INPUT}
    Input Text    ${TITLE_INPUT}    New title
    Save Todo
    Wait Until Page Contains    New title    ${TIMEOUT}
    Todo Titles Should Be    New title

TC008 
    [Documentation]    Swipe Deletes A Todo
    Add Todo    Remove me
    Swipe Todo Away    Remove me
    Wait Until Page Contains Element    ${EMPTY_VIEW}    ${TIMEOUT}

TC009 
    [Documentation]    Undo Restores Deleted Todo
    Add Todo    Bring me back
    Swipe Todo Away    Bring me back
    Wait Until Page Contains Element    ${UNDO}    ${TIMEOUT}
    Click Element    ${UNDO}
    Wait Until Page Contains    Bring me back    ${TIMEOUT}

TC010 
    [Documentation]    Cannot Drag Reorders Todos
    Add Todo    First
    Add Todo    Second
    Drag Todo Onto    Second    First
    Todo Titles Should Be    First    Second
