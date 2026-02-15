*** Settings ***
Resource    ../../testdata/environment.robot
Resource    ../../testdata/test_data_hotel_booking.robot
Resource    keywordHotel.robot
Library    SeleniumLibrary
Test Teardown    Close All Browsers

*** Test Cases ***
Verify resister hotel with all input
    [Tags]    all_input    valid
    Open Hotel Browser
    Input firstname
    Input lastname
    Input phone
    Input email
    Number of adults
    Input pet
    Input note
    Input accept
    Input submit

Verify resister hotel with empty firstname
    [Tags]    empty    invalid
    Open Hotel Browser
    # Input firstname
    Input lastname
    Input phone
    Input email
    Number of adults
    Input pet
    Input note
    Input accept
    Input submit

Verify resister hotel with empty lastname
    [Tags]    empty    invalid
    Open Hotel Browser
    Input firstname
    # Input lastname
    Input phone
    Input email
    Number of adults
    Input pet
    Input note
    Input accept
    Input submit

Verify resister hotel with empty email
    [Tags]    empty    invalid
    Open Hotel Browser
    Input firstname
    Input lastname
    Input phone
    # Input email
    Number of adults
    Input pet
    Input note
    Input accept
    Input submit

Verify resister hotel with empty phone
    [Tags]    empty    invalid
    Open Hotel Browser
    Input firstname
    Input lastname
    # Input phone
    Input email
    Number of adults
    Input pet
    Input note
    Input accept
    Input submit
