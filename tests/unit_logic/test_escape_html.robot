*** Settings ***
Documentation    Unit tests for escapeHtml() JavaScript function in app.js
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application

*** Test Cases ***
escapeHtml Converts Ampersand To &amp;
    [Documentation]    ตัวอักษร & ต้องถูกแปลงเป็น &amp;
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('a & b')
    Should Be Equal As Strings    ${result}    a &amp; b

escapeHtml Converts Less-Than To &lt;
    [Documentation]    ตัวอักษร < ต้องถูกแปลงเป็น &lt;
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('<script>')
    Should Contain    ${result}    &lt;
    Should Contain    ${result}    &gt;

escapeHtml Converts Greater-Than To &gt;
    [Documentation]    ตัวอักษร > ต้องถูกแปลงเป็น &gt;
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('value > 0')
    Should Contain    ${result}    &gt;
    Should Not Contain    ${result}    >

escapeHtml Converts Double Quote To &quot;
    [Documentation]    เครื่องหมาย " ต้องถูกแปลงเป็น &quot;
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('"quoted"')
    Should Contain    ${result}    &quot;
    Should Not Contain    ${result}    "

escapeHtml Leaves Normal Alphanumeric Text Unchanged
    [Documentation]    ข้อความปกติที่ไม่มี special chars ต้องไม่เปลี่ยนแปลง
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('hello world 123')
    Should Be Equal As Strings    ${result}    hello world 123

escapeHtml Handles Empty String
    [Documentation]    string ว่างต้องคืนค่า string ว่าง
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('')
    Should Be Empty    ${result}

escapeHtml Handles Thai Text Without Modification
    [Documentation]    ข้อความภาษาไทยต้องไม่ถูกแก้ไข
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('สวัสดีครับ')
    Should Be Equal As Strings    ${result}    สวัสดีครับ

escapeHtml Converts Multiple Special Chars In One String
    [Documentation]    string ที่มี special chars หลายตัวต้องแปลงได้ครบ
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('<b>bold & "text"</b>')
    Should Contain    ${result}    &lt;b&gt;
    Should Contain    ${result}    &amp;
    Should Contain    ${result}    &quot;
    Should Not Contain    ${result}    <b>

escapeHtml Converts All Occurrences In String
    [Documentation]    ต้องแปลง & ทุกตัวในข้อความ ไม่ใช่แค่ตัวแรก
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('a & b & c')
    ${count}=    Evaluate    '${result}'.count('&amp;')
    Should Be True    ${count} == 2

escapeHtml Result Is Safe To Insert Into HTML
    [Documentation]    ผลลัพธ์ต้องไม่มี raw < > & " characters
    [Tags]    unit    escape_html
    ${result}=    Execute JavaScript    return escapeHtml('<script>alert("xss")</script>')
    Should Not Contain    ${result}    <script>
    Should Not Contain    ${result}    </script>
    Should Contain    ${result}    &lt;script&gt;
