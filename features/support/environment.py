from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

def before_all(context):
    """Setup before all tests."""
    context.base_url = "https://apps.irs.gov/app/tax-withholding-estimator"
    context.timeout = 10

def before_feature(context, feature):
    """Setup before each feature."""
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    chrome_options.add_argument("--disable-gpu")
    chrome_options.add_argument("--window-size=1920,1080")
    
    # Add headless mode if environment variable is set
    if os.getenv("HEADLESS", "false").lower() == "true":
        chrome_options.add_argument("--headless")
    
    # Initialize the driver
    service = Service(ChromeDriverManager().install())
    context.driver = webdriver.Chrome(service=service, options=chrome_options)
    context.driver.implicitly_wait(context.timeout)
    context.driver.maximize_window()

def after_feature(context, feature):
    """Cleanup after each feature."""
    if hasattr(context, 'driver'):
        context.driver.quit()

def after_scenario(context, scenario):
    """Cleanup after each scenario."""
    if scenario.status == "failed" and hasattr(context, 'driver'):
        # Take screenshot on failure
        screenshot_dir = "reports/screenshots"
        os.makedirs(screenshot_dir, exist_ok=True)
        screenshot_path = f"{screenshot_dir}/{scenario.name.replace(' ', '_')}.png"
        context.driver.save_screenshot(screenshot_path)
        print(f"Screenshot saved: {screenshot_path}")
