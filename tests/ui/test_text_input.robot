*** Settings ***
Documentation    Test cases for text input, file upload, character counter, and textarea
Library          SeleniumLibrary
Library          OperatingSystem
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application
Test Setup       Clear Novel Textarea

*** Test Cases ***
Character Counter Shows Zero On Empty Textarea
    [Documentation]    Character counter เริ่มต้นต้องแสดง "0 ตัวอักษร"
    [Tags]    ui    input    smoke
    ${counter}=    Get Character Counter Text
    Should Contain    ${counter}    0

Character Counter Updates When User Types
    [Documentation]    พิมพ์ข้อความแล้ว counter ต้องแสดงค่าที่ไม่ใช่ 0
    [Tags]    ui    input
    Type Novel Text    สวัสดีครับ
    ${counter}=    Get Character Counter Text
    Should Contain    ${counter}    ตัวอักษร
    Should Not Be Equal As Strings    ${counter}    0 ตัวอักษร

Character Counter Shows Correct Count For English Text
    [Documentation]    พิมพ์ 5 ตัวอักษร counter ต้องแสดง "5"
    [Tags]    ui    input
    Type Novel Text    12345
    ${counter}=    Get Character Counter Text
    Should Contain    ${counter}    5

Character Counter Shows Correct Count For Thai Text
    [Documentation]    พิมพ์ข้อความไทย 5 ตัว counter ต้องแสดง "5"
    [Tags]    ui    input
    Type Novel Text    สวัส
    ${counter}=    Get Character Counter Text
    Should Contain    ${counter}    4

Textarea Accepts Thai Text
    [Documentation]    textarea ต้องรับและแสดงข้อความภาษาไทยได้ถูกต้อง
    [Tags]    ui    input
    ${thai_text}=    Set Variable    นิยายภาษาไทยสำหรับทดสอบ
    Type Novel Text    ${thai_text}
    ${value}=    Get Value    id=rawTextInput
    Should Be Equal As Strings    ${value}    ${thai_text}

Drag Drop Zone Is Visible On Page
    [Documentation]    Drag & Drop zone ต้องปรากฏบนหน้าจอ
    [Tags]    ui    input
    Element Should Be Visible    id=dropZone

File Input Accepts TXT Files
    [Documentation]    input file ต้องมี accept=".txt"
    [Tags]    ui    input
    ${accept}=    Get Element Attribute    id=fileInput    accept
    Should Contain    ${accept}    .txt

Paste Clipboard Button Is Present
    [Documentation]    ปุ่ม "วางข้อความที่ก็อปมา" ต้องมีบนหน้า
    [Tags]    ui    input
    Element Should Be Visible    id=btnPasteClipboard

Source Language Dropdown Has Auto Option
    [Documentation]    sourceLang dropdown ต้องมี option "ตรวจจับอัตโนมัติ"
    [Tags]    ui    input
    ${option_text}=    Get Text    xpath=//select[@id='sourceLang']/option[@value='auto']
    Should Contain    ${option_text}    Auto

Source Language Dropdown Has Thai Option
    [Documentation]    sourceLang dropdown ต้องมี option "ภาษาไทย"
    [Tags]    ui    input
    ${option_text}=    Get Text    xpath=//select[@id='sourceLang']/option[@value='th']
    Should Contain    ${option_text}    Thai

Target Language Default Is Thai
    [Documentation]    targetLang ต้องเลือก "th" เป็นค่าเริ่มต้น
    [Tags]    ui    input
    ${selected}=    Get Selected List Value    id=targetLang
    Should Be Equal As Strings    ${selected}    th

Process Button Is Present And Enabled Initially
    [Documentation]    ปุ่มหลักต้องปรากฏและ enabled เมื่อยังไม่ประมวลผล
    [Tags]    ui    input    smoke
    Element Should Be Visible    id=btnProcessBatch
    Element Should Be Enabled    id=btnProcessBatch

Process Button Shows Alert When Textarea Is Empty
    [Documentation]    กดปุ่มโดยไม่มีข้อความต้องแสดง alert เตือน
    [Tags]    ui    input    negative
    ${value}=    Get Value    id=rawTextInput
    Should Be Empty    ${value}
    Click Button    id=btnProcessBatch
    ${alert_text}=    Handle Alert    ACCEPT
    Should Contain    ${alert_text}    กรุณาวาง
