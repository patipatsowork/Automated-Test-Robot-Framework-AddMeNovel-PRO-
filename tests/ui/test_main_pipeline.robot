*** Settings ***
Documentation    Test cases for the main processing pipeline UI flow
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application

*** Test Cases ***
Process Button Is Present And Enabled Initially
    [Documentation]    ปุ่มหลักต้องปรากฏและ enabled เมื่อแอปเปิดใหม่
    [Tags]    ui    pipeline    smoke
    Element Should Be Visible    id=btnProcessBatch
    Element Should Be Enabled    id=btnProcessBatch

Progress Card Is Hidden Initially
    [Documentation]    progress card ต้องซ่อนอยู่ก่อนกดประมวลผล
    [Tags]    ui    pipeline
    Element Should Not Be Visible    id=batchProgressCard

Status Badge Shows Ready State Initially
    [Documentation]    status badge ต้องแสดง "พร้อมทำงาน" ตอนเริ่ม
    [Tags]    ui    pipeline
    ${badge_text}=    Get Text    id=statStatusBadge
    Should Contain    ${badge_text}    พร้อมทำงาน

Output Box Shows Empty State Initially
    [Documentation]    output box ต้องแสดง empty state ตอนเริ่ม
    [Tags]    ui    pipeline
    ${text}=    Get Text    id=outputResultBox
    Should Contain    ${text}    พร้อมสร้างไฟล์เสียง

Process Button Disabled Immediately After Click
    [Documentation]    ปุ่มต้องถูก disabled ทันทีที่เริ่มประมวลผล
    [Tags]    ui    pipeline
    Type Novel Text    สวัสดีครับ ทดสอบการแปลงเสียงพากย์ไทย
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=batchProgressCard    timeout=5s
    Element Should Be Disabled    id=btnProcessBatch
    [Teardown]    Reload Page

Progress Card Appears When Processing Starts
    [Documentation]    progress card ต้องแสดงหลังจากกดปุ่มประมวลผล
    [Tags]    ui    pipeline
    Type Novel Text    ทดสอบข้อความสำหรับแปลงเสียง
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=batchProgressCard    timeout=5s
    Element Should Be Visible    id=batchProgressCard
    [Teardown]    Reload Page

Progress Bar Fill Element Is Visible During Processing
    [Documentation]    progress bar fill ต้องปรากฏระหว่างประมวลผล
    [Tags]    ui    pipeline
    Type Novel Text    ทดสอบ progress bar
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=progressBarFill    timeout=5s
    Element Should Be Visible    id=progressBarFill
    [Teardown]    Reload Page

Status Badge Changes During Processing
    [Documentation]    status badge ต้องเปลี่ยนเป็น "กำลังประมวลผล" ระหว่างทำงาน
    [Tags]    ui    pipeline
    Type Novel Text    ทดสอบสถานะระหว่างประมวลผล
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=batchProgressCard    timeout=5s
    ${badge_text}=    Get Text    id=statStatusBadge
    Should Contain    ${badge_text}    กำลังประมวลผล
    [Teardown]    Reload Page

Progress Status Text Shows Message During Processing
    [Documentation]    progressStatusText ต้องแสดงข้อความสถานะที่ไม่ว่าง
    [Tags]    ui    pipeline
    Type Novel Text    ทดสอบข้อความสถานะ
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=progressStatusText    timeout=5s
    ${status_text}=    Get Text    id=progressStatusText
    Should Not Be Empty    ${status_text}
    [Teardown]    Reload Page

Progress Percent Text Appears During Processing
    [Documentation]    percent text ต้องแสดงค่าระหว่าง 0-100 ระหว่างประมวลผล
    [Tags]    ui    pipeline
    Type Novel Text    ทดสอบ percent display
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=progressPercentText    timeout=5s
    ${pct_text}=    Get Text    id=progressPercentText
    Should Contain    ${pct_text}    %
    [Teardown]    Reload Page

Audio Player Appears In Output Card After Processing
    [Documentation]    หลังประมวลผลสำเร็จต้องมี audio player ปรากฏ (ต้องมี internet)
    [Tags]    ui    pipeline    integration
    Type Novel Text    สวัสดีครับ
    Click Button    id=btnProcessBatch
    Wait Until Element Is Visible    id=mainAudioPlayer    timeout=90s
    Element Should Be Visible    id=mainAudioPlayer

Download Link Appears With mp3 Filename After Processing
    [Documentation]    ต้องมีปุ่มดาวน์โหลด .mp3 หลังจากประมวลผลสำเร็จ
    [Tags]    ui    pipeline    integration
    Wait Until Element Is Visible    xpath=//a[contains(@download,'.mp3')]    timeout=90s
    ${download_attr}=    Get Element Attribute    xpath=//a[contains(@download,'.mp3')]    download
    Should Contain    ${download_attr}    .mp3
