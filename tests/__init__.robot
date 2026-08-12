*** Settings ***
Documentation    Master Suite Setup/Teardown — starts server once for all tests
Library          Process
Library          RequestsLibrary
Library          OperatingSystem

Suite Setup      Start Novel Audio Server
Suite Teardown   Stop Novel Audio Server

*** Variables ***
${BASE_URL}        http://localhost:8888
${SERVER_SCRIPT}   ${CURDIR}${/}..${/}server.py

*** Keywords ***
Start Novel Audio Server
    ${is_up}=    Run Keyword And Return Status    Server Is Reachable
    IF    not ${is_up}
        Start Process    python    ${SERVER_SCRIPT}    alias=novel_server    shell=True
        Sleep    2s    # Wait for server to bind to port
        Log    Server started via Robot Framework
    ELSE
        Log    Server already running — skipping Start Process
    END

Stop Novel Audio Server
    ${result}=    Run Keyword And Return Status    Is Process Running    novel_server
    IF    ${result}
        Terminate Process    novel_server
        Log    Server stopped
    END

Server Is Reachable
    Create Session    ping_session    ${BASE_URL}    verify=${FALSE}
    GET On Session    ping_session    /index.html    expected_status=any
    Delete All Sessions
