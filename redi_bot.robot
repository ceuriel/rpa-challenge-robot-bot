*** Settings ***
Library             RPA.Browser.Selenium    auto_close=${FALSE}
Library             RPA.HTTP
Library             RPA.Excel.Files


*** Variables ***
${CHALLENGE_URL}            https://rpachallenge.com/
${ORDERS_FILE}              ${OUTPUT_DIR}${/}challenge.xlsx
${RESULT_SCREENSHOT_FILE}   ${OUTPUT_DIR}${/}bot_result.png
${BROWSER}                  Chrome
${FIRST_NAME_INPUT}         xpath=//label[normalize-space()='First Name']/following-sibling::input
${LAST_NAME_INPUT}          xpath=//label[normalize-space()='Last Name']/following-sibling::input
${COMPANY_INPUT}            xpath=//label[normalize-space()='Company Name']/following-sibling::input
${ROLE_INPUT}               xpath=//label[normalize-space()='Role in Company']/following-sibling::input
${ADDRESS_INPUT}            xpath=//label[normalize-space()='Address']/following-sibling::input
${EMAIL_INPUT}              xpath=//label[normalize-space()='Email']/following-sibling::input
${PHONE_INPUT}              xpath=//label[normalize-space()='Phone Number']/following-sibling::input
${START_BUTTON}             xpath=//button[normalize-space()='Start']
${SUBMIT_BUTTON}            xpath=//input[@value='Submit']
${SUCCESS_PANEL}            xpath=//div[contains(@class,'congratulations')]


*** Tasks ***
Download file and upload the details in RPA Challenge
    Download the Orders
    Open Browser RPA Challenge
    Submit Orders
    Make a Screenshot
    [Teardown]    Close All Browsers


*** Keywords ***
Open Browser RPA Challenge
    Open Browser    ${CHALLENGE_URL}    browser=${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${START_BUTTON}    timeout=20s
    Click Button    ${START_BUTTON}

Download the Orders
    Download
    ...    https://rpachallenge.com/assets/downloadFiles/challenge.xlsx
    ...    ${ORDERS_FILE}
    ...    overwrite=True
    ...    verify=False

Submit Orders
    Open Workbook    ${ORDERS_FILE}
    ${orders}=    Read Worksheet As Table    header=True
    Close Workbook
    FOR    ${order}    IN    @{orders}
        Fill the Form    ${order}
    END

Fill the Form
    [Arguments]    ${order}
    Wait Until Element Is Visible    ${FIRST_NAME_INPUT}    timeout=10s
    Input Text    ${FIRST_NAME_INPUT}    ${order}[First Name]
    Input Text    ${LAST_NAME_INPUT}    ${order}[Last Name]
    Input Text    ${COMPANY_INPUT}    ${order}[Company Name]
    Input Text    ${ROLE_INPUT}    ${order}[Role in Company]
    Input Text    ${ADDRESS_INPUT}    ${order}[Address]
    Input Text    ${EMAIL_INPUT}    ${order}[Email]
    Input Text    ${PHONE_INPUT}    ${order}[Phone Number]
    Click Button    ${SUBMIT_BUTTON}

Make a Screenshot
    Wait Until Element Is Visible    ${SUCCESS_PANEL}    timeout=20s
    Capture Element Screenshot    ${SUCCESS_PANEL}    ${RESULT_SCREENSHOT_FILE}
