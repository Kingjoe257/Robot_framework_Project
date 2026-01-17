*** Settings ***
Documentation    Verifying new user functionality
Library   SeleniumLibrary
Resource  Keywords.robot
Resource  Variables.robot
Resource    Keywords.robot
Suite Setup  Get to a login page
Suite Teardown   Close All Browsers

*** Test Cases ***
Verify that user can create an account
   Enter Email for New User and Click on Create account Btn
   Enter Gender
   Enter firstname, lastname and password   Kalu   Samuel  tdgshshg67
   Select DOB days, month, year
   Click on Register and Assertain

Add new address
    [Tags]  RUN
   LOGIN  ${USERNAME}  ${PASSWORD}
   Add a new address






