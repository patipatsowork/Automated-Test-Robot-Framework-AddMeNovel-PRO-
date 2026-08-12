*** Settings ***
Documentation    Test cases for speed slider and preset chip buttons
Library          SeleniumLibrary
Resource         ../resources/common.resource
Resource         ../resources/ui_keywords.resource

Suite Setup      Open Application
Suite Teardown   Close Application
Test Teardown    Execute JavaScript    setSpeed(2.0)

*** Test Cases ***
Speed Display Shows Default Value 2.0x
    [Documentation]    ค่าเริ่มต้นของ speed display ต้องเป็น "2.0x"
    [Tags]    ui    speed    smoke
    ${speed_text}=    Get Text    id=speedVal
    Should Contain    ${speed_text}    2.0x

Speed Slider Default Value Is 2.0
    [Documentation]    input range ต้องมีค่าเริ่มต้น 2.0
    [Tags]    ui    speed
    ${value}=    Get Value    id=ttsSpeed
    Should Be Equal As Numbers    ${value}    2.0

Speed Chip 2.0x Has Active Class By Default
    [Documentation]    chip "2.0x" ต้องมี class "active" เป็นค่าเริ่มต้น
    [Tags]    ui    speed
    ${active_text}=    Get Text    xpath=//span[contains(@class,'chip') and contains(@class,'active')]
    Should Contain    ${active_text}    2.0x

Speed Slider Min Attribute Is 0.75
    [Documentation]    min ของ range ต้องเป็น 0.75
    [Tags]    ui    speed
    ${min}=    Get Element Attribute    id=ttsSpeed    min
    Should Be Equal As Numbers    ${min}    0.75

Speed Slider Max Attribute Is 3.0
    [Documentation]    max ของ range ต้องเป็น 3.0
    [Tags]    ui    speed
    ${max}=    Get Element Attribute    id=ttsSpeed    max
    Should Be Equal As Numbers    ${max}    3.0

Speed Slider Step Attribute Is 0.25
    [Documentation]    step ของ range ต้องเป็น 0.25
    [Tags]    ui    speed
    ${step}=    Get Element Attribute    id=ttsSpeed    step
    Should Be Equal As Numbers    ${step}    0.25

setSpeed 1.0 Updates Display Text To 1.0x
    [Documentation]    เรียก setSpeed(1.0) แล้ว display ต้องแสดง "1.0x"
    [Tags]    ui    speed
    Execute JavaScript    setSpeed(1.0)
    ${speed_text}=    Get Text    id=speedVal
    Should Contain    ${speed_text}    1.0x



setSpeed 1.0 Makes 1.0x Chip Active
    [Documentation]    setSpeed(1.0) ต้องทำให้ chip "1.0x" มี class active
    [Tags]    ui    speed
    Execute JavaScript    setSpeed(1.0)
    ${active_text}=    Get Text    xpath=//span[contains(@class,'chip') and contains(@class,'active')]
    Should Contain    ${active_text}    1.0x

setSpeed 1.5 Makes 1.5x Chip Active
    [Documentation]    setSpeed(1.5) ต้องทำให้ chip "1.5x" มี class active
    [Tags]    ui    speed
    Execute JavaScript    setSpeed(1.5)
    ${active_text}=    Get Text    xpath=//span[contains(@class,'chip') and contains(@class,'active')]
    Should Contain    ${active_text}    1.5x

setSpeed 2.0 Makes 2.0x Chip Active
    [Documentation]    setSpeed(2.0) ต้องทำให้ chip "2.0x" มี class active
    [Tags]    ui    speed
    Execute JavaScript    setSpeed(2.0)
    ${active_text}=    Get Text    xpath=//span[contains(@class,'chip') and contains(@class,'active')]
    Should Contain    ${active_text}    2.0x

setSpeed Updates Slider Value
    [Documentation]    setSpeed(1.5) ต้องอัปเดต input range value ด้วย
    [Tags]    ui    speed
    Execute JavaScript    setSpeed(1.5)
    ${slider_value}=    Get Value    id=ttsSpeed
    Should Be Equal As Numbers    ${slider_value}    1.5

Speed Presets Section Has Four Chips
    [Documentation]    ต้องมี preset chips 4 ตัว (1.0x, 1.5x, 2.0x, 2.5x)
    [Tags]    ui    speed
    ${chip_count}=    Get Element Count    xpath=//div[@class='speed-presets']/span[@class='chip' or contains(@class,'chip')]
    Should Be True    ${chip_count} >= 4
