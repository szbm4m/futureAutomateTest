# *** Settings ***
# Library    SeleniumLibrary

# *** Variables ***
# ${URL}          https://futureskill.co/
# ${BROWSER}      chrome
# # ข้อมูลสมมติสำหรับสมัครสมาชิก
# ${EMAIL}        test_robot_123@gmail.com
# ${FIRST_NAME}   นายโรบอท
# ${LAST_NAME}    ทดสอบ
# ${PHONE}        0812345678
# ${PASSWORD}     Password1234
# ${CONFIRM_PW}   Password1234

# *** Test Cases ***
# Register New Member Account
#     [Documentation]    ทดสอบการสมัครสมาชิก Future Skill
#     # Step 1: เข้า Web Future Skill [cite: 717]
#     Open Browser    ${URL}    ${BROWSER}
#     Maximize Browser Window
    
#     # Step 2: กดปุ่ม "สมัครสมาชิก" [cite: 719]
#     # หมายเหตุ: ต้องแก้ xpath ให้ตรงกับหน้าเว็บจริง
#     Wait Until Element Is Visible    xpath=//button[contains(text(), 'สมัครสมาชิก')]
#     Click Element                    xpath=//button[contains(text(), 'สมัครสมาชิก')]

#     # Step 3: กรอกข้อมูลสมัครสมาชิก [cite: 720]
#     Wait Until Element Is Visible    name=email
#     Input Text      name=email              ${EMAIL}
#     Input Text      name=firstName          ${FIRST_NAME}
#     Input Text      name=lastName           ${LAST_NAME}
#     Input Text      name=phoneNumber        ${PHONE}
#     Input Text      name=newPassword        ${PASSWORD}
#     Input Text      name=confirmPassword    ${CONFIRM_PW}
#     # อาจต้องมีการติ๊กถูกยอมรับเงื่อนไข (ถ้ามี)
#     # Click Element    xpath=//input[@type='checkbox']

#     # Step 4: กดปุ่ม "สมัครสมาชิก" (ยืนยัน) [cite: 722]
#     Click Button    xpath=//button[@type='submit']

#     # Step 5: ตรวจสอบข้อความ OTP [cite: 724, 725]
#     Wait Until Page Contains    ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์    10s
    
#     [Teardown]    Close Browser