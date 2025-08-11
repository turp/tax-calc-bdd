@tax_withholding_estimator @priority_medium
Feature: Tax Withholding Estimator - Navigation and Usability
  As a taxpayer
  I want to easily navigate through the estimator
  So that I can complete my withholding calculation efficiently

  Background:
    Given the user navigates to the Tax Withholding Estimator

  @smoke @step_navigation
  Scenario: User can navigate between steps
    Given the user is on any step of the estimator
    When the user clicks on a previous step in the progress indicator
    Then the user should be navigated to that step
    And the previously entered data should be preserved

  @regression @progress_indicator
  Scenario: Progress indicator shows current step
    Given the user is on the "Income & Withholding" step
    Then the progress indicator should highlight the current step
    And completed steps should be marked as complete
    And future steps should be shown as pending

  @accessibility @screen_reader
  Scenario: Screen reader users can navigate the estimator
    Given the user is using a screen reader
    When the user navigates through the estimator
    Then all form fields should have proper labels
    And step headings should be properly marked
    And error messages should be announced

  @usability @mobile_responsive
  Scenario: Estimator works on mobile devices
    Given the user is accessing the estimator on a mobile device
    When the user navigates through the steps
    Then all form elements should be properly sized
    And the layout should be mobile-friendly
    And all functionality should work with touch input

  @regression @data_persistence
  Scenario: User data persists during session
    Given the user has entered information in multiple steps
    When the user refreshes the browser page
    Then the previously entered data should be preserved
    And the user should remain on the current step

  @negative @session_timeout
  Scenario: User session expires after inactivity
    Given the user has been inactive for an extended period
    When the user tries to continue with the estimator
    Then the user should be notified of session expiration
    And the user should be able to restart the process

  @usability @help_information
  Scenario: User can access help information
    Given the user is on any step of the estimator
    When the user clicks on help or information icons
    Then contextual help should be displayed
    And the help should explain the current field or step
