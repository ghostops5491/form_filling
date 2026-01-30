*** Settings ***
Resource    ../resources/common.robot
Variables    ../env/default.yaml

*** Variables ***
${tst_env}    default
${env}    ${EXECDIR}\\env\\${tst_env}.yaml

*** Keywords ***
Open TVS login Page
    New Browser    chromium    headless=False
    New Page       ${tvs_url}

Login to TVS Page
    Fill Text    ${loc_dealer_code_input}    ${tvs_dealer_code}
    Click    ${loc_role_selection_dropdown}
    Select Dropdown By Text    ${loc_role_selection_dropdown}    ${tvs_role}
    Click    ${loc_branch_dropdown}
    Select Dropdown By Text    ${loc_branch_dropdown}    ${tvs_branch}
    Fill Text    ${loc_username_input}    ${tvs_user_id}
    Fill Text    ${loc_password_input}   ${tvs_password}
    Fill Text    ${loc_otp_input}    ${tvs_otp}
    Evaluate JavaScript    ${loc_login_button}    (element) => element.click()
    Wait For Load State    domcontentloaded    timeout=20s
    Wait Until Location Is    https://www.advantagetvs.in/LiteApp/homedashboard/home-dashboard    20s
    Click    ${Ok_button}
    
Search Customer Inquiry
    Click    ${hamburger_menu}
    Click    ${sales_slide}
    Click By Text and instance    ${customer_enquiry}
    Wait Until Element Not Visible    ${loader_spinner}
    Click By Text and instance    ${This_week}
    Click By Text and instance    ${custom}
    Click By Text and instance    ${enquiry_no}
    Click By Text and instance    ${mobile_no}
    Fill Text    ${search_bar}    ${tvs_search_mobile}
    # Click    ${search_button}
    # Wait Until Element Not Visible    ${loader_spinner}

Search Customer Inquiry By Enquiry Number
    Click    ${hamburger_menu}
    Click    ${sales_slide}
    Click By Text and instance    ${customer_enquiry}
    Wait Until Element Not Visible    ${loader_spinner}
    Fill Text    ${search_bar}    ${tvs_search_enquiry}
    Press Keys    ${search_bar}    Enter
    Wait Until Element Not Visible    ${loader_spinner}

Perform Booking Action
    Click    ${hamburger_menu}
    Click    ${sales_slide}
    Click By Text and instance    ${customer_booking}
    Wait Until Element Not Visible    ${loader_spinner}
    Click By Text and instance    ${create_new_booking}
    Fill Text    ${booking_search_enquiry}    ${tvs_search_enquiry}
    Press Keys    ${booking_search_enquiry}    Enter
    Wait Until Element Not Visible    ${loader_spinner}
    Click By Text and instance    ${create_new_cancel}    1


Perform View Action
    Sleep    2s
    Click By JS    ${more_options}
    Click By Text and instance    ${view}

Perform Modify Action
    Sleep    2s
    Click By JS    ${more_options}
    Click By Text and instance    ${modify}