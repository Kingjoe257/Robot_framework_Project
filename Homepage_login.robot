*** Settings ***
Documentation    Validate application homepage and login page
Library   SeleniumLibrary
Resource  Keywords.robot
Resource  Variables.robot
Suite Teardown  Close All Browsers

*** Test Cases ***
Verify logo and add to cart are displayed
    Verify log and add to cart are displayed
     #[Teardown]  Close Browser

Valid login test
      Valid login  josephkingjoe257@gmail.com  Kingjoe257

Invalid login test1
     Invalid login  josephking@gmail.com   Kingjoe257
      #[Teardown]  Close Browser

Invalid login test2
      Invalid login2  josephkingjoe257@gmail.com   King257
      #[Teardown]  Close Browser

Valid error message for incorrect login credatials
      [Tags]  ignore
     [Template]  Verify error messsages for different invalid login scenarios
                    josephkingjoe257@gmail.com  Trdas    Authentication failed.
                   josepjoe257@gmail.com       King257   Authentication failed.
                   ${EMPTY}                    fsghsh    An email address required.

login page
     Get to a login page
