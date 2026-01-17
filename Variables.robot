*** Settings ***
Documentation  Variables for Homepage_login project

*** Variables ***
${URL}  http://www.automationpractice.pl/index.php
${BROWSER}  chrome
${HOMEPAGE_LOGO}  id:header_logo
${SHOP_CART}   class:shopping_cart
${SIGNIN_BTN}  class:login
${USERNAME}  ${EMPTY}
${PASSWORD}  ${EMPTY}
${LOGIN_BTN}   id:SubmitLogin
${ASSERT}  Agbai Joseph
${EMAIL}  name:email
${PASSWD}  id:passwd
${EMAIL_ACCT_CREATE}  id:email_create
${CREATE_ACCT_BTN}  xpath://*[@id="SubmitCreate"]/span
${MALE_GENDER}  name:id_gender
${USER_FIRSTNAME}  name:customer_firstname
${USER_LASTNAME}  id:customer_lastname
${CREATE_ACC_PASSWORD}  name:passwd
${DOB_DAYS}  name:days
${DOB_MONTH}  id:months
${DOB_YEARS}  id:years
${REGISTER_BTN}  xpath://*[@id="submitAccount"]/span
${LOGGEDIN_USER}  xpath://*[@id="header"]/div[2]/div/div/nav/div[1]/a/span
${MY_ADDRESS}  xpath://*[@id="center_column"]/div/div/ul/li[3]/a/span
${ADD_NEW_ADDRESS}  xpath://span[text()= 'Add a new address']
${ADREX}  id:address1
${CITY}  name:city
${POSTCODE}  name:postcode
${STATE}  id:id_state
${PHONENUMBER}  id:phone
${ALIAS}  id:alias
${SAVE_BTN}  xpath://*[@id="submitAddress"]/span
${POSTCODE}
${POSTCODE}