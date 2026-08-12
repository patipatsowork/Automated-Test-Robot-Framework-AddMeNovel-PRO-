*** Settings ***
Documentation    Test cases for server error handling and edge cases
Library          RequestsLibrary
Library          Collections
Resource         ../resources/common.resource
Resource         ../resources/api_keywords.resource

Suite Setup      Create API Session
Suite Teardown   Delete API Session

*** Test Cases ***
Unknown POST Endpoint Should Return 404
    [Documentation]    POST ไปยัง path ที่ไม่มีควรได้รับ 404
    [Tags]    api    errors    negative
    ${body}=        Create Dictionary    test=data
    ${response}=    POST On Session    novel_api    /api/not_exist    json=${body}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    404

Server Should Serve Static index.html File
    [Documentation]    GET /index.html ต้องได้รับ 200 (static file serving)
    [Tags]    api    static
    ${response}=    GET On Session    novel_api    /index.html    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    200

Server Should Return HTML Content For index.html
    [Documentation]    Content ของ /index.html ต้องมีข้อความ HTML
    [Tags]    api    static
    ${response}=    GET On Session    novel_api    /index.html    expected_status=any
    ${body}=    Convert To String    ${response.text}
    Should Contain    ${body}    AddMeNovel

OPTIONS Request Should Return 200 For CORS Preflight
    [Documentation]    OPTIONS request สำหรับ CORS preflight ต้องได้รับ 200
    [Tags]    api    cors
    ${response}=    OPTIONS On Session    novel_api    /api/tts    timeout=5    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    200
    ${cors}=    Get From Dictionary    ${response.headers}    Access-Control-Allow-Origin
    Should Be Equal As Strings    ${cors}    *

Server TTS Response Should Contain Proper Audio Headers
    [Documentation]    ตรวจสอบ headers ที่จำเป็นทั้งหมดใน TTS response
    [Tags]    api    headers
    ${body}=        Create Dictionary    text=ทดสอบ header    lang=th
    ${response}=    POST On Session    novel_api    /api/tts    json=${body}    timeout=30    expected_status=any
    ${headers}=     Set Variable    ${response.headers}
    Dictionary Should Contain Key    ${headers}    Content-Type
    Dictionary Should Contain Key    ${headers}    Access-Control-Allow-Origin
    Dictionary Should Contain Key    ${headers}    Cache-Control

Cache-Control Header Should Be no-cache
    [Documentation]    Cache-Control ต้องเป็น no-cache เพื่อป้องกันการ cache audio เก่า
    [Tags]    api    headers
    ${body}=        Create Dictionary    text=ทดสอบ    lang=th
    ${response}=    POST On Session    novel_api    /api/tts    json=${body}    timeout=30    expected_status=any
    ${cache}=    Get From Dictionary    ${response.headers}    Cache-Control
    Should Contain    ${cache}    no-cache

Translate Response Should Have application/json Content-Type
    [Documentation]    /api/translate ต้องคืน Content-Type: application/json
    ...    ใช้ข้อความภาษาไทย (src=th, tgt=th) เพื่อ short-circuit ไม่เรียก Google Translate
    [Tags]    api    headers
    ${body}=        Create Dictionary    text=สวัสดีครับ    src=th    tgt=th
    ${response}=    POST On Session    novel_api    /api/translate    json=${body}    timeout=10    expected_status=any
    ${content_type}=    Get From Dictionary    ${response.headers}    Content-Type
    Should Contain    ${content_type}    application/json
