*** Settings ***
Documentation    Test cases for Settings modal — engine selection and API key field
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application
Test Teardown    Run Keyword And Ignore Error    Close Settings Modal Via Cancel

*** Test Cases ***
Settings Gear Button Is Visible In Header
    [Documentation]    ปุ่ม gear settings ต้องปรากฏใน header
    [Tags]    ui    settings    smoke
    Element Should Be Visible    id=btnSettingsModal

Settings Modal Opens When Gear Button Clicked
    [Documentation]    คลิก gear ต้องเปิด settingsModal
    [Tags]    ui    settings    smoke
    Open Settings Modal
    Element Should Be Visible    id=settingsModal

Settings Modal Has Translation Engine Select
    [Documentation]    modal ต้องมี dropdown เลือก translation engine
    [Tags]    ui    settings
    Open Settings Modal
    Element Should Be Visible    id=translationEngine

Settings Engine Default Is Free
    [Documentation]    ค่าเริ่มต้นของ engine ต้องเป็น "free"
    [Tags]    ui    settings
    Open Settings Modal
    ${selected}=    Get Selected List Value    id=translationEngine
    Should Be Equal As Strings    ${selected}    free

Gemini API Key Field Hidden When Engine Is Free
    [Documentation]    เมื่อเลือก engine "free" ช่อง API key ต้องซ่อน
    [Tags]    ui    settings
    Open Settings Modal
    Select From List By Value    id=translationEngine    free
    Element Should Not Be Visible    id=geminiApiKeyGroup

Gemini API Key Field Becomes Visible When Engine Is Gemini
    [Documentation]    เมื่อเลือก engine "gemini" ช่อง API key ต้องแสดง
    [Tags]    ui    settings
    Open Settings Modal
    Select From List By Value    id=translationEngine    gemini
    Wait Until Element Is Visible    id=geminiApiKeyGroup    timeout=3s
    Element Should Be Visible    id=geminiApiKeyGroup

Gemini API Key Field Hides Again When Switching Back To Free
    [Documentation]    สลับกลับจาก gemini → free ช่อง API key ต้องซ่อน
    [Tags]    ui    settings
    Open Settings Modal
    Select From List By Value    id=translationEngine    gemini
    Wait Until Element Is Visible    id=geminiApiKeyGroup    timeout=3s
    Select From List By Value    id=translationEngine    free
    Wait Until Element Is Not Visible    id=geminiApiKeyGroup    timeout=3s
    Element Should Not Be Visible    id=geminiApiKeyGroup

Gemini API Key Input Is Password Type
    [Documentation]    input สำหรับ API key ต้องเป็น type="password"
    [Tags]    ui    settings
    Open Settings Modal
    ${input_type}=    Get Element Attribute    id=geminiApiKey    type
    Should Be Equal As Strings    ${input_type}    password

Translation Engine Dropdown Has Gemini Option
    [Documentation]    dropdown ต้องมี option สำหรับ gemini
    [Tags]    ui    settings
    Open Settings Modal
    Page Should Contain Element    xpath=//select[@id='translationEngine']/option[@value='gemini']

Save Settings Closes Modal And Shows Alert
    [Documentation]    กดบันทึกต้องปิด modal และแสดง alert ยืนยัน
    [Tags]    ui    settings
    Open Settings Modal
    Click Element    xpath=//div[@id='settingsModal']//button[contains(text(),'บันทึก')]
    ${alert_text}=    Handle Alert    ACCEPT
    Should Contain    ${alert_text}    บันทึก
    Wait Until Element Is Not Visible    id=settingsModal    timeout=5s

Cancel Button Closes Settings Modal Without Alert
    [Documentation]    กดยกเลิกต้องปิด modal โดยไม่ alert
    [Tags]    ui    settings
    Open Settings Modal
    Click Element    xpath=//div[@id='settingsModal']//button[text()='ยกเลิก']
    Wait Until Element Is Not Visible    id=settingsModal    timeout=5s
    Element Should Not Be Visible    id=settingsModal
