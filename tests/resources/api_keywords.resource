*** Settings ***
Documentation    Keywords for calling the Python backend API endpoints
Library          RequestsLibrary
Library          Collections
Resource         common.resource

*** Keywords ***
Create API Session
    Create Session    novel_api    ${BASE_URL}    verify=${FALSE}

Delete API Session
    Delete All Sessions

Post To TTS API
    [Arguments]    ${text}    ${lang}=th
    [Documentation]    POST ข้อความไปยัง /api/tts แล้วคืน response object
    ${body}=        Create Dictionary    text=${text}    lang=${lang}
    ${response}=    POST On Session    novel_api    /api/tts    json=${body}    expected_status=any
    RETURN    ${response}

Post To Translate API
    [Arguments]    ${text}    ${src}=en    ${tgt}=th
    [Documentation]    POST ข้อความไปยัง /api/translate แล้วคืน response object
    ${body}=        Create Dictionary    text=${text}    src=${src}    tgt=${tgt}
    ${response}=    POST On Session    novel_api    /api/translate    json=${body}    expected_status=any
    RETURN    ${response}

Response Should Be OK
    [Arguments]    ${response}
    Should Be Equal As Integers    ${response.status_code}    200

Response Should Have CORS Header
    [Arguments]    ${response}
    ${cors}=    Get From Dictionary    ${response.headers}    Access-Control-Allow-Origin
    Should Be Equal As Strings    ${cors}    *
