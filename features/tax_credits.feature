@tax_withholding_estimator @priority_medium
Feature: Tax Withholding Estimator - Tax Credits Section
  As a taxpayer
  I want to enter my eligible tax credits
  So that my withholding estimate reflects all available credits

  Background:
    Given the user navigates to the Tax Withholding Estimator
    And the user has completed previous steps up to "Tax Credits"
    And the user is on the "Tax Credits" step

  @smoke @child_tax_credit
  Scenario: User enters child tax credit information
    Given the user is on the tax credits page
    When the user indicates they have "2" qualifying children
    And the user clicks the "Next" button
    Then the user should be navigated to the "Results" step
    And the child tax credit should be calculated and saved

  @regression @multiple_credits
  Scenario: User enters multiple tax credits
    Given the user is on the tax credits page
    When the user indicates they have "1" qualifying child
    And the user indicates they paid childcare expenses of "8000"
    And the user indicates they have education credits of "2500"
    And the user clicks the "Next" button
    Then the user should be navigated to the "Results" step
    And all tax credits should be calculated and saved

  @regression @no_credits
  Scenario: User proceeds without claiming credits
    Given the user is on the tax credits page
    When the user does not claim any tax credits
    And the user clicks the "Next" button
    Then the user should be navigated to the "Results" step
    And no credits should be applied

  @regression @earned_income_credit
  Scenario: User qualifies for earned income tax credit
    Given the user has low to moderate income
    And the user is on the tax credits page
    When the user enters qualifying information for EITC
    And the user clicks the "Next" button
    Then the earned income tax credit should be calculated
    And the user should be navigated to the "Results" step
