*** Settings ***
Documentation     Test suite to verify login functionality of Robot Spare Bin Industries app.
Library           SeleniumLibrary
Resource          ../resources/keywords.robot
#Suite Setup       Open Browser To Login Page
#Suite Teardown    Close Browser Session

*** Test Cases ***
Test-Case - This test case verifies that a user can login successfully and log out
    Open Browser To Login Page
    Input Credentials And Submit
    Verify Successful Login
    Logout From Application
    Close Browser Session