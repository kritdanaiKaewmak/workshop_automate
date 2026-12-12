*** Settings ***
Resource    ${CURDIR}/../resources/import.robot

*** Test Cases ***
Test : Login Pass
    [Tags]    login
    Open browser