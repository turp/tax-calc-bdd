@tax_withholding_estimator @priority_medium
Feature: Tax Withholding Estimator - Deductions Section
  As a taxpayer
  I want to specify my deduction preferences
  So that my withholding calculation accounts for my deduction strategy

  Background:
    Given the user navigates to the Tax Withholding Estimator
    And the user has completed previous steps up to "Deductions"
    And the user is on the "Deductions" step

  @smoke @standard_deduction
  Scenario: User selects standard deduction
    Given the user is on the deductions page
    When the user selects "Standard deduction"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Tax Credits" step
    And the standard deduction should be saved

  @regression @itemized_deduction
  Scenario: User selects itemized deductions
    Given the user is on the deductions page
    When the user selects "Itemized deductions"
    And the user enters mortgage interest of "12000"
    And the user enters state and local taxes of "10000"
    And the user enters charitable contributions of "5000"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Tax Credits" step
    And the itemized deduction amounts should be saved

  @regression @itemized_vs_standard
  Scenario: System recommends better deduction option
    Given the user is on the deductions page
    When the user enters itemized deductions totaling less than standard deduction
    Then the system should display a recommendation to use standard deduction
    And the user should be able to switch to standard deduction

  @negative @validation
  Scenario: User enters invalid itemized deduction amounts
    Given the user is on the deductions page
    When the user selects "Itemized deductions"
    And the user enters mortgage interest of "abc"
    And the user clicks the "Next" button
    Then an error message should be displayed
    And the user should remain on the "Deductions" step
