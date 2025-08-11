@tax_withholding_estimator @priority_high
Feature: Tax Withholding Estimator - Income and Withholding Section
  As a taxpayer
  I want to enter my income and current withholding information
  So that I can calculate accurate tax withholding estimates

  Background:
    Given the user navigates to the Tax Withholding Estimator
    And the user has completed the "About You" step with "Single" filing status
    And the user is on the "Income & Withholding" step

  @smoke @income_entry
  Scenario: User enters valid annual income
    Given the user is on the income and withholding page
    When the user enters annual income of "75000"
    And the user enters current withholding of "8500"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Adjustments" step
    And the income information should be saved

  @regression @multiple_jobs
  Scenario: User adds multiple income sources
    Given the user is on the income and withholding page
    When the user enters primary job income of "60000"
    And the user adds a second job with income of "15000"
    And the user enters total current withholding of "9000"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Adjustments" step
    And all income sources should be saved

  @regression @spouse_income
  Scenario: Married user enters spouse income information
    Given the user has selected "Married filing jointly" filing status
    And the user is on the income and withholding page
    When the user enters their income of "50000"
    And the user enters spouse income of "45000"
    And the user enters combined withholding of "11000"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Adjustments" step
    And both spouse incomes should be saved

  @negative @validation
  Scenario: User enters invalid income amount
    Given the user is on the income and withholding page
    When the user enters annual income of "abc123"
    And the user clicks the "Next" button
    Then an error message should be displayed
    And the error message should indicate invalid income format
    And the user should remain on the "Income & Withholding" step

  @negative @validation
  Scenario: User attempts to proceed without required income information
    Given the user is on the income and withholding page
    And no income information is entered
    When the user clicks the "Next" button
    Then an error message should be displayed
    And the error message should indicate that income is required
    And the user should remain on the "Income & Withholding" step

  @regression @pay_frequency
  Scenario Outline: User selects different pay frequencies
    Given the user is on the income and withholding page
    When the user enters annual income of "72000"
    And the user selects pay frequency as "<pay_frequency>"
    And the user enters corresponding withholding information
    And the user clicks the "Next" button
    Then the user should be navigated to the "Adjustments" step
    And the pay frequency should be saved as "<pay_frequency>"

    Examples:
      | pay_frequency |
      | Weekly        |
      | Bi-weekly     |
      | Semi-monthly  |
      | Monthly       |
      | Quarterly     |
      | Annually      |

  @regression @self_employment
  Scenario: User enters self-employment income
    Given the user is on the income and withholding page
    When the user indicates they have self-employment income
    And the user enters self-employment income of "25000"
    And the user enters estimated quarterly tax payments of "3000"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Adjustments" step
    And the self-employment income should be saved

  @edge_case @high_income
  Scenario: User enters very high income amount
    Given the user is on the income and withholding page
    When the user enters annual income of "999999"
    And the user enters current withholding of "350000"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Adjustments" step
    And the high income amount should be accepted and saved
