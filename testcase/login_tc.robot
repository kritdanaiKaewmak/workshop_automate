*** Settings ***
Resource    ${CURDIR}/../resources/import.robot

*** Test Cases ***
AT0001: Verify login with valid username and password
    [Tags]    login
    common.Open Saucedemo Web