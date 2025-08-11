from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.common.by import By
from selenium.common.exceptions import TimeoutException, NoSuchElementException
import time

class BasePage:
    """Base page class containing common functionality for all pages."""
    
    def __init__(self, driver):
        self.driver = driver
        self.wait = WebDriverWait(driver, 10)
    
    def navigate_to(self, url):
        """Navigate to a specific URL."""
        self.driver.get(url)
        time.sleep(2)  # Allow page to load
    
    def find_element(self, locator):
        """Find element using WebDriverWait."""
        try:
            return self.wait.until(EC.presence_of_element_located(locator))
        except TimeoutException:
            raise NoSuchElementException(f"Element not found: {locator}")
    
    def find_elements(self, locator):
        """Find multiple elements."""
        return self.driver.find_elements(*locator)
    
    def click_element(self, locator):
        """Click an element after waiting for it to be clickable."""
        element = self.wait.until(EC.element_to_be_clickable(locator))
        element.click()
        time.sleep(1)  # Allow for any page transitions
    
    def enter_text(self, locator, text):
        """Enter text into an input field."""
        element = self.find_element(locator)
        element.clear()
        element.send_keys(text)
    
    def get_text(self, locator):
        """Get text from an element."""
        element = self.find_element(locator)
        return element.text
    
    def is_element_present(self, locator):
        """Check if element is present on the page."""
        try:
            self.find_element(locator)
            return True
        except NoSuchElementException:
            return False
    
    def wait_for_page_load(self):
        """Wait for page to load completely."""
        self.wait.until(lambda driver: driver.execute_script("return document.readyState") == "complete")
    
    def get_current_url(self):
        """Get current page URL."""
        return self.driver.current_url
    
    def get_page_title(self):
        """Get page title."""
        return self.driver.title
