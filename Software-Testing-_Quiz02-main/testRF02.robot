*** Settings ***
Library             SeleniumLibrary

Suite Setup         Open Browser    https://reg.up.ac.th/app/main    chrome
Suite Teardown      Close Browser


*** Variables ***
${USERNAME}     standard_user
${PASSWORD}     secret_sauce


*** Test Cases ***
Login with Standard User
    Input UserName
    Input Password
    Click Login Button


*** Keywords ***
Input UserName
    [Arguments]    ${user}=${USERNAME}
    Input Text    xpath=//*[@id="user-name"]    ${user}

Input Password
    [Arguments]    ${pass}=${PASSWORD}
    Input Text    xpath=//*[@id="password"]    ${pass}

Click Login Button
    Click Button    xpath=//*[@id="login-button"]
