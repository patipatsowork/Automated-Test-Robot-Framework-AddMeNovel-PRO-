*** Settings ***
Documentation    Keywords for UI interactions via SeleniumLibrary (Chrome)
Library          SeleniumLibrary
Resource         common.resource

*** Keywords ***
Open Application
    [Documentation]    เปิดเบราว์เซอร์และรอจนกว่าหน้าแอปโหลดสำเร็จ
    Open Browser    ${APP_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=btnProcessBatch    timeout=${TIMEOUT}

Close Application
    [Documentation]    ปิดเบราว์เซอร์
    Close Browser

Clear Novel Textarea
    [Documentation]    ล้างข้อความใน textarea หลัก
    Clear Element Text    id=rawTextInput

Type Novel Text
    [Arguments]    ${text}
    [Documentation]    พิมพ์ข้อความลงใน textarea นิยาย
    Input Text    id=rawTextInput    ${text}

Get Character Counter Text
    [Documentation]    คืนค่าข้อความจาก character counter
    ${text}=    Get Text    id=charCounter
    RETURN    ${text}

Open Glossary Modal
    [Documentation]    คลิกปุ่ม Glossary และรอ modal เปิด
    Click Button    id=btnGlossaryModal
    Wait Until Element Is Visible    id=glossaryModal    timeout=${TIMEOUT}

Close Glossary Modal
    [Documentation]    ปิด Glossary modal ผ่านปุ่ม X
    Click Element    xpath=//div[@id='glossaryModal']//button[contains(@class,'btn-close')]
    Wait Until Element Is Not Visible    id=glossaryModal    timeout=${TIMEOUT}

Open Settings Modal
    [Documentation]    คลิกปุ่ม Settings และรอ modal เปิด
    Click Button    id=btnSettingsModal
    Wait Until Element Is Visible    id=settingsModal    timeout=${TIMEOUT}

Close Settings Modal Via Cancel
    [Documentation]    ปิด Settings modal ผ่านปุ่มยกเลิก
    Click Element    xpath=//div[@id='settingsModal']//button[text()='ยกเลิก']
    Wait Until Element Is Not Visible    id=settingsModal    timeout=${TIMEOUT}

Add Glossary Entry
    [Arguments]    ${key}    ${value}
    [Documentation]    กรอก key และ value แล้วกดปุ่มเพิ่ม entry ใน glossary
    Input Text    id=glossaryKey    ${key}
    Input Text    id=glossaryVal    ${value}
    Click Button    id=btnAddGlossary

Clear Glossary Via LocalStorage
    [Documentation]    ล้าง glossary ทั้งหมดผ่าน JavaScript localStorage
    Execute JavaScript    localStorage.removeItem('addmenovel_glossary'); state.glossary = []; renderGlossaryTable();

Execute JS And Return
    [Arguments]    ${js_code}
    [Documentation]    รัน JavaScript และคืนค่า
    ${result}=    Execute JavaScript    return ${js_code}
    RETURN    ${result}
