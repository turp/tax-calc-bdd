@tax_withholding_estimator @priority_high
Feature: Tax Withholding Estimator - About You Section
  As a taxpayer
  I want to provide my filing status information
  So that I can estimate my tax withholding accurately

  Background:
    Given the user navigates to the Tax Withholding Estimator
    And the user is on the "About You" step

  @smoke @filing_status
  Scenario: User selects Single filing status
    Given the user is on the filing status selection page
    When the user selects "Single" filing status
    And the user clicks the "Next" button
    Then the user should be navigated to the "Income & Withholding" step
    And the filing status should be saved as "Single"

  @regression @filing_status
  Scenario: User selects Married filing jointly status
    Given the user is on the filing status selection page
    When the user selects "Married filing jointly" filing status
    And the user clicks the "Next" button
    Then the user should be navigated to the "Income & Withholding" step
    And the filing status should be saved as "Married filing jointly"

  @regression @filing_status
  Scenario: User selects Married filing separately status
    Given the user is on the filing status selection page
    When the user selects "Married filing separately" filing status
    And the user clicks the "Next" button
    Then the user should be navigated to the "Income & Withholding" step
    And the filing status should be saved as "Married filing separately"

  @regression @filing_status
  Scenario: User selects Head of Household status
    Given the user is on the filing status selection page
    When the user selects "Head of Household" filing status
    And the user clicks the "Next" button
    Then the user should be navigated to the "Income & Withholding" step
    And the filing status should be saved as "Head of Household"

  @regression @filing_status
  Scenario: User selects Qualifying Widow(er) status
    Given the user is on the filing status selection page
    When the user selects "Qualifying Widow(er)" filing status
    And the user clicks the "Next" button
    Then the user should be navigated to the "Income & Withholding" step
    And the filing status should be saved as "Qualifying Widow(er)"

  @negative @validation
  Scenario: User attempts to proceed without selecting filing status
    Given the user is on the filing status selection page
    And no filing status is selected
    When the user clicks the "Next" button
    Then an error message should be displayed
    And the user should remain on the "About You" step
    And the error message should indicate that filing status is required

  @regression @navigation
  Scenario: User can navigate back to previous step
    Given the user has completed the "About You" step
    And the user is on the "Income & Withholding" step
    When the user clicks on the "About You" step link
    Then the user should be navigated back to the "About You" step
    And the previously selected filing status should be preserved

  @accessibility @keyboard_navigation
  Scenario: User can navigate filing status options using keyboard
    Given the user is on the filing status selection page
    When the user uses tab key to navigate through filing status options
    Then all filing status radio buttons should be focusable
    And the user should be able to select options using space or enter key
    And the selected option should be visually highlighted
