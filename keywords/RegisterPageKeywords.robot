*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot

*** Keywords ***
Open Future Skill Website
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Click Register Button On Home Page
    Wait Until Element Is Visible    xpath=//button[contains(text(), 'สมัครสมาชิก')]
    Click Element                    xpath=//button[contains(text(), 'สมัครสมาชิก')]

Input Registration Data
    [Arguments]    ${email}    ${fname}    ${lname}    ${phone}    ${password}
    Input Text      name=email              ${email}
    Input Text      name=firstName          ${fname}
    Input Text      name=lastName           ${lname}
    Input Text      name=phoneNumber        ${phone}
    Input Text      name=newPassword        ${password}
    Input Text      name=confirmPassword    ${password}
    
Submit Registration Info
    Click Button    xpath=//button[@type='submit']

Verify OTP Page Message
    Wait Until Page Contains    ${VALID_OTP_MSG}    10s