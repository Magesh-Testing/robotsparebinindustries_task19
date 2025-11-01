*** Settings ***
Library    SeleniumLibrary
Library    BuiltIn

*** Variables ***
${URL}              https://robotsparebinindustries.com/
${BROWSER}          chrome
${USERNAME}         maria
${PASSWORD}         thoushallnotpass

*** Keywords ***
Open Browser To Login Page
    [Documentation]    Opens the browser and navigates to RobotSpareBin login page.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    id:username    10s

Input Credentials And Submit
    [Documentation]    Enters username and password, then clicks submit.
    Input Text    id:username    ${USERNAME}
    Input Text    id:password    ${PASSWORD}
    Click Button    xpath=//button[@type='submit']

Verify Successful Login
    [Documentation]    Verifies successful login by checking for the welcome header.
    Wait Until Page Contains Element    xpath=//span[@class="username"]     10s
    #//h1[contains(.,'RobotSpareBin Industries Inc.')]

Logout From Application
    [Documentation]    Logs out and confirms the login page appears again.
    Click Button    id:logout
    Wait Until Page Contains Element    id:username    10s

Close Browser Session
    [Documentation]    Closes all browser windows.
    Close Browser