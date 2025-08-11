@tax_withholding_estimator @priority_medium
Feature: Tax Withholding Estimator - Adjustments Section
  As a taxpayer
  I want to enter my tax adjustments and deductions
  So that my withholding estimate reflects my actual tax situation

  Background:
    Given the user navigates to the Tax Withholding Estimator
    And the user has completed the "About You" step with "Single" filing status
    And the user has completed the "Income & Withholding" step with income "75000"
    And the user is on the "Adjustments" step

  @smoke @adjustments_entry
  Scenario: User enters standard adjustments
    Given the user is on the adjustments page
    When the user enters IRA contributions of "6000"
    And the user enters student loan interest of "2500"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Deductions" step
    And the adjustment information should be saved

  @regression @multiple_adjustments
  Scenario: User enters multiple types of adjustments
    Given the user is on the adjustments page
    When the user enters traditional IRA contributions of "6000"
    And the user enters HSA contributions of "3500"
    And the user enters student loan interest of "2000"
    And the user enters educator expenses of "250"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Deductions" step
    And all adjustment entries should be saved

  @regression @no_adjustments
  Scenario: User proceeds without entering adjustments
    Given the user is on the adjustments page
    When the user does not enter any adjustments
    And the user clicks the "Next" button
    Then the user should be navigated to the "Deductions" step
    And no adjustments should be recorded

  @negative @validation
  Scenario: User enters invalid adjustment amount
    Given the user is on the adjustments page
    When the user enters IRA contributions of "-1000"
    And the user clicks the "Next" button
    Then an error message should be displayed
    And the error message should indicate invalid adjustment amount
    And the user should remain on the "Adjustments" step

  @regression @contribution_limits
  Scenario: User enters adjustment amounts at contribution limits
    Given the user is on the adjustments page
    When the user enters traditional IRA contributions of "7000"
    And the user enters HSA contributions of "4150"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Deductions" step
    And the maximum contribution amounts should be accepted
