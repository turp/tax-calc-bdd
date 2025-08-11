from selenium.webdriver.common.by import By
from features.pages.base_page import BasePage

class AboutYouPage(BasePage):
    """Page object for the About You section of the Tax Withholding Estimator."""
    
    # Locators
    FILING_STATUS_SINGLE = (By.XPATH, "//input[@value='single' or contains(@id, 'single')]")
    FILING_STATUS_MARRIED_JOINTLY = (By.XPATH, "//input[@value='marriedFilingJointly' or contains(@id, 'married-jointly')]")
    FILING_STATUS_MARRIED_SEPARATELY = (By.XPATH, "//input[@value='marriedFilingSeparately' or contains(@id, 'married-separately')]")
    FILING_STATUS_HEAD_OF_HOUSEHOLD = (By.XPATH, "//input[@value='headOfHousehold' or contains(@id, 'head-household')]")
    FILING_STATUS_QUALIFYING_WIDOW = (By.XPATH, "//input[@value='qualifyingWidow' or contains(@id, 'qualifying-widow')]")
    
    # Alternative locators if the above don't work
    FILING_STATUS_LABELS = (By.XPATH, "//label[contains(text(), 'filing')]")
    RADIO_BUTTONS = (By.XPATH, "//input[@type='radio']")
    
    NEXT_BUTTON = (By.XPATH, "//button[contains(text(), 'Next') or contains(text(), 'NEXT')]")
    ERROR_MESSAGE = (By.XPATH, "//*[contains(@class, 'error') or contains(@class, 'alert')]")
    PAGE_HEADING = (By.XPATH, "//h1 | //h2 | //*[contains(text(), 'Information About You')]")
    
    # Step navigation
    STEP_1_LINK = (By.XPATH, "//a[contains(text(), 'About You') or contains(@href, 'about-you')]")
    STEP_2_LINK = (By.XPATH, "//a[contains(text(), 'Income') or contains(@href, 'income')]")
    
    def __init__(self, driver):
        super().__init__(driver)
        self.page_url = "/about-you/"
    
    def navigate_to_page(self):
        """Navigate to the About You page."""
        full_url = f"https://apps.irs.gov/app/tax-withholding-estimator{self.page_url}"
        self.navigate_to(full_url)
        self.wait_for_page_load()
    
    def select_filing_status(self, filing_status):
        """Select a filing status option."""
        filing_status_lower = filing_status.lower()
        
        if "single" in filing_status_lower:
            locator = self.FILING_STATUS_SINGLE
        elif "married" in filing_status_lower and "jointly" in filing_status_lower:
            locator = self.FILING_STATUS_MARRIED_JOINTLY
        elif "married" in filing_status_lower and "separately" in filing_status_lower:
            locator = self.FILING_STATUS_MARRIED_SEPARATELY
        elif "head" in filing_status_lower:
            locator = self.FILING_STATUS_HEAD_OF_HOUSEHOLD
        elif "widow" in filing_status_lower:
            locator = self.FILING_STATUS_QUALIFYING_WIDOW
        else:
            # Fallback: try to find by text content
            locator = (By.XPATH, f"//label[contains(text(), '{filing_status}')]/input | //input[following-sibling::text()[contains(., '{filing_status}')]]")
        
        try:
            self.click_element(locator)
        except:
            # Alternative approach: find all radio buttons and match by nearby text
            radio_buttons = self.find_elements(self.RADIO_BUTTONS)
            for radio in radio_buttons:
                # Look for text near the radio button
                parent = radio.find_element(By.XPATH, "./..")
                if filing_status.lower() in parent.text.lower():
                    radio.click()
                    break
            else:
                raise Exception(f"Could not find filing status option: {filing_status}")
    
    def click_next_button(self):
        """Click the Next button."""
        self.click_element(self.NEXT_BUTTON)
    
    def is_error_message_displayed(self):
        """Check if an error message is displayed."""
        return self.is_element_present(self.ERROR_MESSAGE)
    
    def get_error_message_text(self):
        """Get the error message text."""
        if self.is_error_message_displayed():
            return self.get_text(self.ERROR_MESSAGE)
        return ""
    
    def is_on_about_you_page(self):
        """Verify if currently on the About You page."""
        return "about-you" in self.get_current_url().lower() or \
               "information about you" in self.get_page_title().lower()
    
    def get_selected_filing_status(self):
        """Get the currently selected filing status."""
        try:
            # Find the selected radio button
            selected_radio = self.driver.find_element(By.XPATH, "//input[@type='radio' and @checked]")
            # Get the associated label text
            label = self.driver.find_element(By.XPATH, f"//label[@for='{selected_radio.get_attribute('id')}']")
            return label.text.strip()
        except:
            # Alternative approach
            radio_buttons = self.find_elements(self.RADIO_BUTTONS)
            for radio in radio_buttons:
                if radio.is_selected():
                    parent = radio.find_element(By.XPATH, "./..")
                    return parent.text.strip()
            return None
