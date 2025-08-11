@tax_withholding_estimator @priority_high
Feature: Tax Withholding Estimator - Results Section
  As a taxpayer
  I want to see my withholding calculation results
  So that I can adjust my W-4 form appropriately

  Background:
    Given the user navigates to the Tax Withholding Estimator
    And the user has completed all previous steps
    And the user is on the "Results" step

  @smoke @results_display
  Scenario: User views withholding calculation results
    Given the user has completed the withholding estimator
    When the results page is displayed
    Then the estimated tax liability should be shown
    And the current withholding amount should be shown
    And the recommended withholding adjustment should be displayed
    And W-4 form recommendations should be provided

  @regression @refund_scenario
  Scenario: User is projected to receive a refund
    Given the user's current withholding exceeds estimated tax liability
    When the results page is displayed
    Then the projected refund amount should be shown
    And recommendations to reduce withholding should be provided
    And suggested W-4 changes should be displayed

  @regression @owe_taxes_scenario
  Scenario: User is projected to owe additional taxes
    Given the user's current withholding is less than estimated tax liability
    When the results page is displayed
    Then the projected amount owed should be shown
    And recommendations to increase withholding should be provided
    And suggested W-4 changes should be displayed

  @regression @balanced_withholding
  Scenario: User has appropriate withholding
    Given the user's withholding closely matches estimated tax liability
    When the results page is displayed
    Then the results should indicate balanced withholding
    And minimal or no W-4 changes should be recommended

  @functionality @w4_recommendations
  Scenario: User receives specific W-4 form guidance
    Given the user has completed the estimator
    When the results page is displayed
    Then specific W-4 line item recommendations should be shown
    And the additional withholding amount should be calculated
    And instructions for completing Form W-4 should be provided

  @regression @print_save_results
  Scenario: User can save or print results
    Given the user is viewing the results page
    When the user chooses to print the results
    Then a printer-friendly version should be displayed
    And all key calculation details should be included

  @regression @recalculate_scenarios
  Scenario: User can modify inputs and recalculate
    Given the user is viewing the results page
    When the user clicks to modify previous inputs
    Then the user should be able to navigate back to any previous step
    And the results should update based on new inputs
    And the user should see the impact of changes
