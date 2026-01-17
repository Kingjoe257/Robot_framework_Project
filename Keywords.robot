*** Settings ***
Documentation  Variables and Keywords for Homepage practice project
Library  SeleniumLibrary
Library  FakerLibrary
Resource  Variables.robot

*** Keywords ***
Verify log and add to cart are displayed
    Open Browser  ${URL}  ${BROWSER}
     Maximize Browser Window
     Wait Until Element Is Visible    ${HOMEPAGE_LOGO}  10s
     Wait Until Element Is Visible    ${SHOP_CART}  10s

Valid login
  [Arguments]  ${USERNAME}  ${PASSWORD}
    Open Browser  ${URL}  ${BROWSER}
      Maximize Browser Window
      Wait and Click Element    ${SIGNIN_BTN}
      Wait and Input Text   ${EMAIL}    ${USERNAME}
      Wait and Input Text    ${PASSWD}    ${PASSWORD}
      Wait and Click Element   ${LOGIN_BTN}
      Page Should Contain    ${ASSERT}

Invalid login
   [Arguments]  ${USERNAME}  ${PASSWORD}
     Open Browser  ${URL}  ${BROWSER}
      Maximize Browser Window
      Wait and Click Element    ${SIGNIN_BTN}
      Wait and Input Text     ${EMAIL}    ${USERNAME}
      Wait and Input Text     ${PASSWD}    ${PASSWORD}
      Wait and Click Element    ${LOGIN_BTN}
      Page Should Not Contain    ${ASSERT}
      Capture Page Screenshot

Invalid login2
   [Arguments]  ${USERNAME}  ${PASSWORD}
   Open Browser  ${URL}  ${BROWSER}
      Maximize Browser Window
      Wait and Click Element    ${SIGNIN_BTN}
      Wait and Input Text   ${EMAIL}    ${USERNAME}
      Wait and Input Text   ${PASSWD}    ${PASSWORD}
      Wait and Click Element   ${LOGIN_BTN}
      Page Should Not Contain     ${ASSERT}

Verify error messsages for different invalid login scenarios
  [Arguments]  ${Username}  ${Password}  ${Errormessage}
     Open Browser  ${URL}  ${BROWSER}
     Maximize Browser Window
     Wait and Click Element    ${SIGNIN_BTN}
     Wait and Input Text   ${EMAIL}    ${Username}
     Wait and Input Text    ${PASSWD}    ${Password}
     Wait and Click Element    ${LOGIN_BTN}
     Page Should Contain    ${Errormessage}

Get to a login page
   Open Browser  ${URL}  ${BROWSER}
   Maximize Browser Window
   Wait and Click Element    ${SIGNIN_BTN}

Wait and Click Element
  [Documentation]  wait until element is enabled before clicking
  [Arguments]  ${Selector}  ${Timeouts}=10
  Wait Until Element Is Enabled    ${Selector}
  Click Element    ${Selector}
  
Wait and Input Text
  [Documentation]  wait until element is enabled before inputting text
  [Arguments]  ${Selector}  ${text}  ${Timeouts}=10
  Wait Until Element Is Enabled    ${Selector}
  Input Text   ${Selector}  ${text}

Enter Email for New User and Click on Create account Btn
   ${email}=  FakerLibrary.email
   log  ${email}
   Set Test Variable    ${email}
   Wait and Input Text   ${EMAIL_ACCT_CREATE}  ${email}
   Wait and Click Element  ${CREATE_ACCT_BTN}
   
Enter Gender
  Wait and Click Element    ${MALE_GENDER}
  Sleep    5

Enter firstname, lastname and password
    [Arguments]  ${firstname}  ${lastname}  ${Password}
    Wait and Input Text    ${USER_FIRSTNAME}      ${firstname}
    Wait and Input Text    ${USER_LASTNAME}       ${lastname}
    Wait and Input Text    ${CREATE_ACC_PASSWORD}      ${Password}

Select DOB days, month, year
     Sleep    6
    Select From List By Index    ${DOB_DAYS}  10
     Sleep    4
    Select From List By Index    ${DOB_MONTH}  10
     Sleep    5
    Select From List By Value    ${DOB_YEARS}   2002
    
Click on Register and Assertain
  Wait and Click Element  ${REGISTER_BTN}
  Wait Until Page Contains    Kalu Samuel


LOGIN
  [Arguments]  ${USERNAME}  ${PASSWORD}
      Wait and Input Text   ${EMAIL}    ${USERNAME}
      Wait and Input Text    ${PASSWD}    ${PASSWORD}
      Wait and Click Element   ${LOGIN_BTN}
      Page Should Contain    ${ASSERT}

Add a new address
   Wait and Click Element    ${MY_ADDRESS}
   Wait and Click Element    ${ADD_NEW_ADDRESS}
   Wait and Input Text    ${ADREX}    N0 4 Obi street
   Wait and Input Text    ${CITY}    Abuja
   Sleep    5
   Wait Until Element Is Enabled    ${STATE}
   Select From List By Label    ${STATE}   Maryland
   Wait Until Element Is Visible    ${POSTCODE}   10s
   Wait and Input Text    ${POSTCODE}   40101
   Wait and Input Text    ${PHONENUMBER}    09077338383
   Sleep    5
   Clear Element Text    ${ALIAS}
   Wait and Input Text    ${ALIAS}    Havard
   Wait and Click Element    ${SAVE_BTN}

    





