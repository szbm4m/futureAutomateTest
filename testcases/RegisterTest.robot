*** Settings ***
Library     SeleniumLibrary
Resource    ../keywords/RegisterPageKeywords.robot

*** Variables ***
${TEST_EMAIL}    QAtest_01@gmail.com
${TEST_NAME}     RobotQA
${TEST_LAST}     TestFramework
${TEST_PHONE}    0808696541
${TEST_PASS}     Test1234

*** Test Cases ***
Case: สมัครสมาชิกของ Future Skill
    [Documentation]    ทดสอบ Flow การสมัครสมาชิกตาม
    # Step 1
    Open Future Skill Website
    # Step 2
    Click Register Button On Home Page
    # Step 3
    Input Registration Data    ${TEST_EMAIL}    ${TEST_NAME}    ${TEST_LAST}    ${TEST_PHONE}    ${TEST_PASS}
    # Step 4
    Wait Until Element Is Visible    name=consent
    Click Element                    name=consent
    # Step 5
    Submit Registration Info
    # Step 6
    Verify OTP Page Message
    [Teardown]    Close Browser