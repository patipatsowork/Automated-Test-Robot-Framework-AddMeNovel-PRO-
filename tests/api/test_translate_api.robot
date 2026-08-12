*** Settings ***
Documentation    Test cases for /api/translate endpoint — ทดสอบการแปลภาษา
Library          RequestsLibrary
Library          Collections
Resource         ../resources/common.resource
Resource         ../resources/api_keywords.resource

Suite Setup      Create API Session
Suite Teardown   Delete API Session

*** Test Cases ***
Translate API Should Return HTTP 200
    [Documentation]    POST ไปยัง /api/translate ต้องได้รับ status 200
    ...    ใช้ src=en, tgt=en (passthrough) เพื่อไม่เรียก Google Translate
    [Tags]    api    translate    smoke
    ${response}=    Post To Translate API    Hello world    en    en
    Should Be Equal As Integers    ${response.status_code}    200

Translate API Should Return JSON Response
    [Documentation]    Response ต้องเป็น JSON ที่ parse ได้
    ...    ใช้ src=en, tgt=en (passthrough) เพื่อไม่เรียก Google Translate
    [Tags]    api    translate
    ${response}=    Post To Translate API    Hello world    en    en
    ${json}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${json}

Translate API JSON Should Contain translatedText Key
    [Documentation]    JSON response ต้องมี key ชื่อ translatedText
    ...    ใช้ src=en, tgt=en (passthrough) เพื่อไม่เรียก Google Translate
    [Tags]    api    translate
    ${response}=    Post To Translate API    Hello world    en    en
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    translatedText

Translate API Should Return Non-Empty Translation
    [Documentation]    translatedText ต้องไม่ว่างเปล่าหลังแปลจริง (ต้องมี internet)
    [Tags]    api    translate    integration
    ${body}=        Create Dictionary    text=This is a test sentence    src=en    tgt=th
    ${response}=    POST On Session    novel_api    /api/translate    json=${body}    timeout=20    expected_status=any
    ${json}=    Set Variable    ${response.json()}
    ${translated}=    Get From Dictionary    ${json}    translatedText
    Should Not Be Empty    ${translated}

Translate API Thai-to-Thai Should Return Original Text Unchanged
    [Documentation]    ถ้าข้อความเป็นภาษาไทยและเป้าหมายเป็น th ต้องคืนค่าเดิม (no-op)
    [Tags]    api    translate    passthrough
    ${original}=    Set Variable    สวัสดีครับนี่คือข้อความภาษาไทยที่ไม่ควรถูกแปล
    ${response}=    Post To Translate API    ${original}    th    th
    ${json}=    Set Variable    ${response.json()}
    ${translated}=    Get From Dictionary    ${json}    translatedText
    Should Be Equal As Strings    ${translated}    ${original}

Translate API Same Source And Target Should Return Original
    [Documentation]    ถ้า src == tgt ต้องคืนค่าเดิมโดยไม่เรียก Google Translate
    [Tags]    api    translate    passthrough
    ${original}=    Set Variable    Same language passthrough test
    ${response}=    Post To Translate API    ${original}    en    en
    ${json}=    Set Variable    ${response.json()}
    ${translated}=    Get From Dictionary    ${json}    translatedText
    Should Be Equal As Strings    ${translated}    ${original}

Translate API Thai Text With tgt=th Should Return Original
    [Documentation]    ข้อความที่มี Thai characters กับ tgt=th ต้องไม่ส่งออก translate
    [Tags]    api    translate    passthrough
    ${original}=    Set Variable    นิยายภาษาไทย should not be translated
    ${response}=    Post To Translate API    ${original}    auto    th
    ${json}=    Set Variable    ${response.json()}
    ${translated}=    Get From Dictionary    ${json}    translatedText
    Should Be Equal As Strings    ${translated}    ${original}

Translate API Should Handle Empty Text
    [Documentation]    ส่งข้อความว่างต้องไม่ crash (คืน 200 พร้อม empty string)
    [Tags]    api    translate    edge
    ${body}=        Create Dictionary    text=${EMPTY}    src=en    tgt=th
    ${response}=    POST On Session    novel_api    /api/translate    json=${body}    timeout=10    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    200

Translate API Should Include CORS Header
    [Documentation]    Response ต้องมี Access-Control-Allow-Origin: * — ใช้ภาษาไทย (passthrough)
    [Tags]    api    translate    cors
    ${response}=    Post To Translate API    สวัสดีครับ    th    th
    Response Should Have CORS Header    ${response}
