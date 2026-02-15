*** Settings ***
Resource    ../../testdata/environment.robot
Resource    ../../testdata/test_data_hotel_booking.robot
Library    SeleniumLibrary


*** Keywords ***
Open Hotel Browser
    Open Browser    ${WEB_URL}     ${WEB_BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    //*[@id="input_comp-lt33fcq41"]

Input firstname
    Input Text    //*[@id="input_comp-lt33fcq41"]    ${hotel_booking_firstname}

Input lastname
    Input Text    //*[@id="input_comp-lt33fcs1"]    ${hotel_booking_lastname} 

Input phone
    Input Text    //*[@id="input_comp-lt33fcsi1"]    ${hotel_booking_mobile_phone}

Input email
    Input Text    //*[@id="input_comp-lt33fcsf1"]    ${hotel_booking_email}

Number of adults
    Wait Until Element Is Visible    //*[@id="collection_comp-lt33fcsl1"]
    Click Element    //*[@id="collection_comp-lt33fcsl1"]
    Wait Until Element Is Visible    //*[@class="P6sHUt"] 
    Click Element    //*[@class="P6sHUt" and contains(text(), '${number_of_adults}')]    

Input pet
    Click Element    //*[@class='MnMHAd wixui-radio-button-group__input-selection']

Input note
    Input Text     //*[@id="input_comp-lt33fct3"]    ${hotel_booking_note} 

Input accept
    Click Element    //*[@class="cCdhN7"]    

Input submit
    Click Element    //*[@class="l7_2fn wixui-button__label"]