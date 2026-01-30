*** Settings ***
Library           Browser
Library           Collections
Library           OperatingSystem
Library           yaml   # custom YAML loader (we’ll add next)
Resource    ../pageObjects/tvs_login_page.robot

*** Keywords ***
Select Dropdown By Text
    [Arguments]    ${locator}    ${option_text}
    Select Options By    ${locator}    label    ${option_text}

Click By Text and Instance
    [Arguments]    ${text}    ${instance}=0
    Click    text="${text}" >> nth=${instance}

Click By JS
    [Arguments]    ${locator}
    Evaluate JavaScript    ${locator}    (element) => element.click()

Capture Page Screenshot
    Take Screenshot

Wait Until Element Not Visible
    [Arguments]    ${locator}    ${timeout}=30s
    Wait For Elements State    ${locator}    hidden    timeout=${timeout}

Wait Until Location Is
    [Arguments]    ${expected_url}    ${timeout}=20s
    ${seconds}=    Convert To Integer    ${timeout.replace('s','')}
    FOR    ${index}    IN RANGE    ${seconds}
        ${current_url}=    Get Url
        Run Keyword And Ignore Error    Should Be Equal    ${current_url}    ${expected_url}
        Exit For Loop If    '${current_url}' == '${expected_url}'
        Sleep    1s
    END
    ${current_url}=    Get Url
    Should Be Equal    ${current_url}    ${expected_url}