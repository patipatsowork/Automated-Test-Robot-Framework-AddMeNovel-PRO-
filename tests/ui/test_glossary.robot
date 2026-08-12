*** Settings ***
Documentation    Test cases for Glossary management — เพิ่ม/ลบ/แสดงคำศัพท์
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Run Keywords    Open Application    AND    Clear Glossary Via LocalStorage
Suite Teardown   Close Application
Test Teardown    Run Keywords
...    Run Keyword And Ignore Error    Close Glossary Modal
...    AND    Clear Glossary Via LocalStorage

*** Test Cases ***
Glossary Modal Opens When Button Clicked
    [Documentation]    คลิก "พจนานุกรมชื่อตัวละคร" ต้องเปิด modal
    [Tags]    ui    glossary    smoke
    Open Glossary Modal
    Element Should Be Visible    id=glossaryModal

Glossary Modal Closes When X Button Clicked
    [Documentation]    กดปุ่ม × ต้องปิด modal
    [Tags]    ui    glossary
    Open Glossary Modal
    Close Glossary Modal
    Element Should Not Be Visible    id=glossaryModal

Empty Glossary Shows Placeholder Message
    [Documentation]    เมื่อยังไม่มี entry ต้องแสดงข้อความ placeholder
    [Tags]    ui    glossary
    Open Glossary Modal
    ${table_text}=    Get Text    id=glossaryTableBody
    Should Contain    ${table_text}    ยังไม่มีรายการคำศัพท์ในพจนานุกรม

Glossary Count Badge Shows Zero Initially
    [Documentation]    จำนวน entry badge ต้องแสดง 0 เมื่อยังไม่มีข้อมูล
    [Tags]    ui    glossary
    ${count}=    Get Text    id=glossaryCount
    Should Be Equal As Strings    ${count}    0

Add Glossary Entry Appears In Table
    [Documentation]    เพิ่ม entry ใหม่แล้วต้องปรากฏในตาราง
    [Tags]    ui    glossary    smoke
    Open Glossary Modal
    Add Glossary Entry    Xiao Yan    เซียวเอ๋อร์
    ${table_text}=    Get Text    id=glossaryTableBody
    Should Contain    ${table_text}    Xiao Yan
    Should Contain    ${table_text}    เซียวเอ๋อร์

Glossary Count Badge Increments After Adding Entry
    [Documentation]    badge จำนวน entry ต้องเพิ่มขึ้น 1 หลังจากเพิ่ม entry
    [Tags]    ui    glossary
    ${count_before}=    Get Text    id=glossaryCount
    Open Glossary Modal
    Add Glossary Entry    TestKey    TestValue
    Close Glossary Modal
    ${count_after}=    Get Text    id=glossaryCount
    ${before_int}=    Convert To Integer    ${count_before}
    ${after_int}=    Convert To Integer    ${count_after}
    Should Be True    ${after_int} == ${before_int} + 1

Add Glossary Without Key Shows Alert
    [Documentation]    กด "เพิ่ม" โดยไม่กรอก key ต้องแสดง alert เตือน
    [Tags]    ui    glossary    negative
    Open Glossary Modal
    Input Text    id=glossaryKey    ${EMPTY}
    Input Text    id=glossaryVal    SomeValue
    Click Button    id=btnAddGlossary
    ${alert_text}=    Handle Alert    ACCEPT
    Should Contain    ${alert_text}    กรุณากรอก

Add Glossary Without Value Shows Alert
    [Documentation]    กด "เพิ่ม" โดยไม่กรอก value ต้องแสดง alert เตือน
    [Tags]    ui    glossary    negative
    Open Glossary Modal
    Input Text    id=glossaryKey    SomeKey
    Input Text    id=glossaryVal    ${EMPTY}
    Click Button    id=btnAddGlossary
    ${alert_text}=    Handle Alert    ACCEPT
    Should Contain    ${alert_text}    กรุณากรอก

Remove Glossary Entry Removes Row From Table
    [Documentation]    กดปุ่มลบ entry แล้วต้องหายจากตาราง
    [Tags]    ui    glossary
    Open Glossary Modal
    Add Glossary Entry    DeleteMe    ลบฉัน
    ${rows_before}=    Get Element Count    xpath=//tbody[@id='glossaryTableBody']/tr[not(contains(.,'ยังไม่มี'))]
    Click Element    xpath=//tbody[@id='glossaryTableBody']//button[contains(@class,'btn-outline-danger')][last()]
    Sleep    0.3s
    ${rows_after}=    Get Element Count    xpath=//tbody[@id='glossaryTableBody']/tr[not(contains(.,'ยังไม่มี'))]
    Should Be True    ${rows_after} < ${rows_before}

Add Multiple Glossary Entries All Appear In Table
    [Documentation]    เพิ่ม 3 entry ต้องปรากฏทั้งหมดในตาราง
    [Tags]    ui    glossary
    Open Glossary Modal
    Add Glossary Entry    Alpha    อัลฟ่า
    Add Glossary Entry    Beta    เบต้า
    Add Glossary Entry    Gamma    แกมม่า
    ${table_text}=    Get Text    id=glossaryTableBody
    Should Contain    ${table_text}    Alpha
    Should Contain    ${table_text}    Beta
    Should Contain    ${table_text}    Gamma
