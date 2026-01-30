*** Settings ***
Resource    ../resources/common.robot
Resource    ../resources/keywords.robot
Resource    ../resources/tvs.robot
Test Teardown    Capture Page Screenshot

*** Variables ***
${tst_env}    default
${env}    ${EXECDIR}/env/${tst_env}.yaml
${DATA_PATH}    ${EXECDIR}/data/form_data.yaml
${SCREENSHOT_DIR}      ${EXECDIR}/output


*** Test Cases ***

Fill TVS Page
    Open TVS login Page
    Login to TVS Page
    Search Customer Inquiry
    # Perform View Action
    Sleep    10s

Fill TVS Booking Page
    Open TVS login Page
    Login to TVS Page
    Perform Booking Action
    
Fill TVS Enquiry Search
    Open TVS login Page
    Login to TVS Page
    Search Customer Inquiry By Enquiry Number
    Sleep    30s

Fill Roboform Test Page From YAML
    Open The Form Page
    Fill The Form With Data    ${DATA_PATH}

