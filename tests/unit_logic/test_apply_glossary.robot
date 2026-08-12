*** Settings ***
Documentation    Unit tests for applyGlossary() JavaScript function in app.js
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application
Test Teardown    Execute JavaScript    state.glossary = []

*** Test Cases ***
applyGlossary Returns Original Text When Glossary Is Empty
    [Documentation]    ถ้า glossary ว่างต้องคืนข้อความเดิมโดยไม่แก้ไข
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = []
    ${result}=    Execute JavaScript    return applyGlossary('This text should not change')
    Should Be Equal As Strings    ${result}    This text should not change

applyGlossary Replaces Matched Key With Value
    [Documentation]    คำที่ match key ใน glossary ต้องถูกแทนที่ด้วย value
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'Xiao Yan', val: 'เซียวเอ๋อร์'}]
    ${result}=    Execute JavaScript    return applyGlossary('Xiao Yan went to school')
    Should Contain    ${result}    เซียวเอ๋อร์
    Should Not Contain    ${result}    Xiao Yan

applyGlossary Is Case Insensitive
    [Documentation]    การแทนที่ต้องทำงานโดยไม่คำนึงถึง case ของตัวอักษร
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'hello', val: 'สวัสดี'}]
    ${result}=    Execute JavaScript    return applyGlossary('HELLO World')
    Should Contain    ${result}    สวัสดี

applyGlossary Does Not Replace Non-Matching Text
    [Documentation]    คำที่ไม่ match ต้องไม่ถูกแก้ไข
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'dragon', val: 'มังกร'}]
    ${result}=    Execute JavaScript    return applyGlossary('The phoenix soared')
    Should Contain    ${result}    phoenix
    Should Not Contain    ${result}    มังกร

applyGlossary Applies Multiple Entries
    [Documentation]    มี glossary หลาย entry ทุกคำต้องถูกแทนที่
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'fire', val: 'ไฟ'}, {key: 'water', val: 'น้ำ'}]
    ${result}=    Execute JavaScript    return applyGlossary('fire and water')
    Should Contain    ${result}    ไฟ
    Should Contain    ${result}    น้ำ

applyGlossary Handles Special Regex Chars In Key
    [Documentation]    key ที่มี special regex chars เช่น จุด ต้องทำงานได้ถูกต้อง
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'Mr. Smith', val: 'มิสเตอร์สมิธ'}]
    ${result}=    Execute JavaScript    return applyGlossary('Mr. Smith arrived today')
    Should Contain    ${result}    มิสเตอร์สมิธ

applyGlossary Replaces All Occurrences In Text
    [Documentation]    คำที่ match ต้องถูกแทนที่ทุกตำแหน่งในข้อความ
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'sword', val: 'ดาบ'}]
    ${result}=    Execute JavaScript    return applyGlossary('He held the sword. The sword was sharp.')
    ${count}=    Evaluate    '${result}'.count('ดาบ')
    Should Be True    ${count} >= 2

applyGlossary Ignores Entry With Empty Key
    [Documentation]    entry ที่ key ว่างต้องถูกข้ามไป ไม่ทำให้ crash
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: '', val: 'nothing'}]
    ${result}=    Execute JavaScript    return applyGlossary('test text here')
    Should Be Equal As Strings    ${result}    test text here

applyGlossary Ignores Entry With Empty Value
    [Documentation]    entry ที่ val ว่างต้องถูกข้ามไป ไม่ลบข้อความต้นฉบับ
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: 'test', val: ''}]
    ${result}=    Execute JavaScript    return applyGlossary('this is a test sentence')
    Should Not Be Empty    ${result}

applyGlossary Handles Parentheses In Key
    [Documentation]    key ที่มี parentheses ต้องถูก escape ถูกต้อง ไม่ throw regex error
    [Tags]    unit    glossary_logic
    Execute JavaScript    state.glossary = [{key: '(hero)', val: 'ฮีโร่'}]
    ${result}=    Execute JavaScript    return applyGlossary('The (hero) fights')
    Should Contain    ${result}    ฮีโร่
