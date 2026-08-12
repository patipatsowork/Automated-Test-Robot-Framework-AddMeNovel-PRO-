*** Settings ***
Documentation    Test cases for /api/tts endpoint — ทดสอบการสร้างเสียง MP3
Library          RequestsLibrary
Library          Collections
Resource         ../resources/common.resource
Resource         ../resources/api_keywords.resource

Suite Setup      Create API Session
Suite Teardown   Delete API Session

*** Test Cases ***
TTS API Should Return HTTP 200 For Thai Text
    [Documentation]    ส่งข้อความภาษาไทยไปยัง /api/tts ต้องได้รับ status 200
    [Tags]    api    tts    smoke
    ${response}=    Post To TTS API    สวัสดีครับ ทดสอบระบบเสียงพากย์ไทย
    Should Be Equal As Integers    ${response.status_code}    200

TTS API Should Return audio/mpeg Content-Type
    [Documentation]    Response Content-Type ต้องเป็น audio/mpeg
    [Tags]    api    tts
    ${response}=    Post To TTS API    สวัสดีครับ ทดสอบระบบเสียงพากย์ไทย
    ${content_type}=    Get From Dictionary    ${response.headers}    Content-Type
    Should Contain    ${content_type}    audio/mpeg

TTS API Should Return Non-Empty Binary Content
    [Documentation]    Response body ต้องมีข้อมูล MP3 อย่างน้อย 1 byte
    [Tags]    api    tts
    ${response}=    Post To TTS API    สวัสดีครับ ทดสอบระบบเสียงพากย์ภาษาไทยสั้นๆ
    ${length}=    Get Length    ${response.content}
    Should Be True    ${length} > 100    msg=TTS response should contain audio bytes

TTS API Should Include CORS Header
    [Documentation]    Response ต้องมี Access-Control-Allow-Origin: *
    [Tags]    api    tts    cors
    ${response}=    Post To TTS API    ทดสอบ CORS Header
    Response Should Have CORS Header    ${response}

TTS API Should Return Content-Disposition With mp3
    [Documentation]    Response ต้องมี Content-Disposition header ระบุ filename .mp3
    [Tags]    api    tts
    ${response}=    Post To TTS API    ทดสอบ Content-Disposition
    ${disposition}=    Get From Dictionary    ${response.headers}    Content-Disposition
    Should Contain    ${disposition}    mp3

TTS API Should Return Content-Length Header
    [Documentation]    Response ต้องมี Content-Length header
    [Tags]    api    tts
    ${response}=    Post To TTS API    ทดสอบ Content-Length
    ${headers}=    Set Variable    ${response.headers}
    Dictionary Should Contain Key    ${headers}    Content-Length

TTS API Should Handle Short Thai Text
    [Documentation]    ข้อความสั้น (1-5 ตัวอักษร) ต้องทำงานได้
    [Tags]    api    tts    edge
    ${response}=    Post To TTS API    สวัสดี
    Should Be Equal As Integers    ${response.status_code}    200

TTS API Should Return 404 For Unknown Endpoint
    [Documentation]    Path ที่ไม่มีใน server ต้องได้รับ 404
    [Tags]    api    tts    negative
    ${body}=        Create Dictionary    text=test    lang=th
    ${response}=    POST On Session    novel_api    /api/unknown_endpoint    json=${body}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    404

TTS API Should Handle English Text With th Lang
    [Documentation]    ส่งข้อความอังกฤษแต่ระบุภาษา th ต้องได้รับ audio กลับ
    [Tags]    api    tts
    ${response}=    Post To TTS API    Hello this is a test    th
    Should Be Equal As Integers    ${response.status_code}    200
