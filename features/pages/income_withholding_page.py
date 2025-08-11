from selenium.webdriver.common.by import By
from features.pages.base_page import BasePage

class IncomeWithholdingPage(BasePage):
    """Page object for the Income & Withholding section."""
    
    # Locators
    PAGE_HEADING = (By.XPATH, "//*[contains(text(), 'Income') and contains(text(), 'Withholding')]")
    NEXT_BUTTON = (By.XPATH, "//button[contains(text(), 'Next') or contains(text(), 'NEXT')]")
    
    def __init__(self, driver):
        super().__init__(driver)
        self.page_url = "/income-and-withholding/"
    
    def is_on_income_withholding_page(self):
        """Verify if currently on the Income & Withholding page."""
        return "income" in self.get_current_url().lower() or \
               self.is_element_present(self.PAGE_HEADING)
