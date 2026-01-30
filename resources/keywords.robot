*** Settings ***
Resource    ../resources/common.robot
# Test Teardown    Wait 5 Seconds On Failure

*** Keywords ***
Open The Form Page
    New Browser    chromium    headless=False
    New Page       https://www.roboform.com/filling-test-all-fields

Fill The Form With Data
    [Arguments]    ${data}
    Fill Text      input[name="01___title"]             ${data["title"]}
    Fill Text      input[name="02frstname"]        ${data["first_name"]}
    Fill Text      input[name="03middle_i"]       ${data["middle_initial"]}
    Fill Text      input[name="04lastname"]         ${data["last_name"]}
    Fill Text      input[name="04fullname"]         ${data["full_name"]}
    Fill Text      input[name="05_company"]          ${data["company"]}
    Fill Text      input[name="06position"]             ${data["position"]}
    Fill Text      input[name="10address1"]           ${data["address1"]}
    Fill Text      input[name="11address2"]           ${data["address2"]}
    Fill Text      input[name="13adr_city"]              ${data["city"]}
    Fill Text      input[name="14adrstate"]             ${data["state"]}
    Fill Text      input[name="15_country"]           ${data["country"]}
    Fill Text      input[name="16addr_zip"]               ${data["zip"]}
    Fill Text      input[name="20homephon"]             ${data["phone"]}
    Fill Text      input[name="21workphon"]             ${data["work_phone"]}
    Fill Text      input[name="22faxphone"]             ${data["fax"]}
    Fill Text      input[name="23cellphon"]           ${data["cell_phone"]}
    Fill Text      input[name="24emailadr"]            ${data["email"]}
    Fill Text      input[name="25web_site"]             ${data["website"]}
    Fill Text      input[name="30_user_id"]             ${data["user_id"]}
    Fill Text      input[name="31password"]             ${data["password"]} 
    Sleep          3s
    Take Screenshot
    Close Browser
