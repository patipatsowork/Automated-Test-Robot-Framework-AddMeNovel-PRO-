*** Settings ***
Documentation    Unit tests for escapeRegExp() JavaScript function in app.js
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application

*** Test Cases ***
escapeRegExp Leaves Normal Text Unchanged
    [Documentation]    ข้อความที่ไม่มี special regex chars ต้องไม่เปลี่ยน
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('hello world')
    Should Be Equal As Strings    ${result}    hello world

escapeRegExp Handles Empty String
    [Documentation]    string ว่างต้องคืน string ว่าง
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('')
    Should Be Empty    ${result}

escapeRegExp Escapes Dot Character
    [Documentation]    จุด (.) ต้องถูก escape เป็น \.
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('file.txt')
    Should Contain    ${result}    \\.

escapeRegExp Escapes Asterisk
    [Documentation]    ดอกจัน (*) ต้องถูก escape เป็น \*
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('a*b')
    Should Contain    ${result}    \\*

escapeRegExp Escapes Plus Sign
    [Documentation]    เครื่องหมายบวก (+) ต้องถูก escape เป็น \+
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('a+b')
    Should Contain    ${result}    \\+

escapeRegExp Escapes Question Mark
    [Documentation]    เครื่องหมายคำถาม (?) ต้องถูก escape เป็น \?
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('maybe?')
    Should Contain    ${result}    \\?

escapeRegExp Escapes Opening Parenthesis
    [Documentation]    วงเล็บเปิด (() ต้องถูก escape เป็น \(
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('(test)')
    Should Contain    ${result}    \\(

escapeRegExp Escapes Closing Parenthesis
    [Documentation]    วงเล็บปิด ()) ต้องถูก escape เป็น \)
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('(test)')
    Should Contain    ${result}    \\)

escapeRegExp Escapes Opening Square Bracket
    [Documentation]    วงเล็บเหลี่ยมเปิด ([) ต้องถูก escape
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('[abc]')
    Should Contain    ${result}    \\[

escapeRegExp Escapes Caret Character
    [Documentation]    เครื่องหมาย ^ ต้องถูก escape
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('^start')
    Should Contain    ${result}    \\^

escapeRegExp Escapes Dollar Sign
    [Documentation]    เครื่องหมาย $ ต้องถูก escape
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('end$')
    Should Contain    ${result}    \\$

escapeRegExp Escapes Curly Braces
    [Documentation]    วงเล็บปีกกา {} ต้องถูก escape
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('{3}')
    Should Contain    ${result}    \\{

escapeRegExp Escapes Pipe Character
    [Documentation]    เครื่องหมาย | ต้องถูก escape
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript    return escapeRegExp('a|b')
    Should Contain    ${result}    \\|

escapeRegExp Result Can Be Used In RegExp Constructor Without Error
    [Documentation]    ผลลัพธ์ต้องใช้สร้าง RegExp ได้โดยไม่ throw error
    [Tags]    unit    escape_regex
    ${result}=    Execute JavaScript
    ...    var escaped = escapeRegExp('Mr. (Smith) [hero] a+b'); new RegExp(escaped); return 'ok';
    Should Be Equal As Strings    ${result}    ok
