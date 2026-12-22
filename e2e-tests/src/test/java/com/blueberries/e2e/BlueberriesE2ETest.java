package com.blueberries.e2e;

import java.time.Duration;
import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.Alert;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class BlueberriesE2ETest {
    private static final Duration WAIT_TIMEOUT = Duration.ofSeconds(15);
    private static final String TEST_USER_PASSWORD = "E2eTestPass!2026";

    private WebDriver driver;
    private WebDriverWait wait;

    @BeforeEach
    void startBrowser() {
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--window-size=1440,1000");
        options.addArguments("--disable-dev-shm-usage");
        if ("true".equalsIgnoreCase(System.getenv("HEADLESS"))) {
            options.addArguments("--headless=new");
        }
        driver = new ChromeDriver(options);
        wait = new WebDriverWait(driver, WAIT_TIMEOUT);
    }

    @AfterEach
    void stopBrowser() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    void homePageLoadsAndShowsProducts() {
        open("ProductListServlet");

        assertTrue(driver.findElement(By.cssSelector("meta[name='viewport']")).getAttribute("content")
                .contains("width=device-width"));
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".product-card")));
        List<WebElement> products = driver.findElements(By.cssSelector(".product-card"));

        assertFalse(products.isEmpty(), "The home page should display products");
    }

    @Test
    void catalogCanFilterByCategoryAndSortByPrice() {
        open("ProductListServlet");
        WebElement category = driver.findElement(By.name("category"));
        String categoryId = category.findElements(By.tagName("option")).get(1).getAttribute("value");
        String categoryName = category.findElements(By.tagName("option")).get(1).getText();
        open("ProductListServlet?category=" + categoryId + "&sort=price_asc");
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".product-card")));
        assertTrue(driver.findElements(By.cssSelector(".category-section h2")).stream()
                .allMatch(header -> header.getText().equals(categoryName)));
        assertEquals("price_asc", driver.findElement(By.name("sort")).getAttribute("value"));
    }

    @Test
    void contactFormAcceptsAndConfirmsMessage() {
        open("contact.jsp");
        driver.findElement(By.name("name")).sendKeys("E2E Customer");
        driver.findElement(By.name("email")).sendKeys(uniqueEmail());
        driver.findElement(By.name("phone")).sendKeys("9876543210");
        driver.findElement(By.name("subject")).sendKeys("Test inquiry");
        driver.findElement(By.name("message")).sendKeys("Please contact me about an order.");
        driver.findElement(By.cssSelector(".contact-form button[type='submit']")).click();
        waitForBodyText("Your message has been received");
    }

    @Test
    void searchFindsShirtsAndShowsEmptyStateForUnknownQuery() {
        open("ProductListServlet");
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".product-card")));

        WebElement search = driver.findElement(By.name("q"));
        search.sendKeys("shirt");
        search.submit();
        wait.until(d -> !d.findElements(By.cssSelector(".product-card")).isEmpty());
        assertTrue(driver.findElements(By.cssSelector(".product-card")).stream()
                .anyMatch(card -> card.getText().toLowerCase().contains("shirt")));

        search = driver.findElement(By.name("q"));
        search.clear();
        search.sendKeys("zzzz");
        search.submit();
        waitForBodyText("No products found");
    }

    @Test
    void registrationLoginAndWrongPassword() {
        String email = uniqueEmail();
        registerUser(email);

        loginUser(email, TEST_USER_PASSWORD);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".product-card")));

        driver.get(url("LogoutServlet"));
        wait.until(ExpectedConditions.urlContains("login.jsp"));
        loginUser(email, TEST_USER_PASSWORD + "-wrong");
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(".alert-danger")));
        assertTrue(driver.findElement(By.cssSelector(".alert-danger")).getText().contains("Login Failed"));
    }

    @Test
    void cartCanAddUpdateAndRemoveProduct() {
        registerAndLoginNewUser();
        addShirtToCart();

        WebElement cartItem = wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".cart-item")));
        List<WebElement> quantityButtons = cartItem.findElements(By.cssSelector(".qty-btn"));
        assertEquals(2, quantityButtons.size());
        quantityButtons.get(1).click();
        wait.until(d -> "2".equals(d.findElement(By.cssSelector(".qty-display")).getText().trim()));

        driver.findElement(By.cssSelector(".cart-item .btn-remove")).click();
        Alert confirmation = wait.until(ExpectedConditions.alertIsPresent());
        confirmation.accept();
        waitForBodyText("Your cart is empty");
    }

    @Test
    void checkoutDemoPaymentMarksOrderPaidAndClearsCart() {
        registerAndLoginNewUser();
        addShirtToCart();

        driver.findElement(By.cssSelector(".btn-checkout")).click();
        WebElement address = wait.until(ExpectedConditions.visibilityOfElementLocated(By.name("shippingAddress")));
        address.clear();
        address.sendKeys("123 E2E Test Street, Test City");
        address.submit();

        waitForBodyText("Demo payment. No real money is charged.");
        driver.findElement(By.id("upi")).click();
        driver.findElement(By.cssSelector("button[type='submit']")).click();
        wait.until(ExpectedConditions.urlContains("payment_success.jsp"));

        WebElement paymentStatus = driver.findElements(By.cssSelector(".detail-row")).stream()
                .filter(row -> row.findElement(By.cssSelector(".detail-label")).getText().contains("Payment Status"))
                .map(row -> row.findElement(By.cssSelector(".detail-value")))
                .findFirst()
                .orElseThrow(() -> new AssertionError("Payment status was not displayed"));
        assertEquals("Paid", paymentStatus.getText().trim());

        driver.get(url("ViewCartServlet"));
        waitForBodyText("Your cart is empty");
    }

    @Test
    void adminDashboardRedirectsToLoginWhenSignedOut() {
        driver.get(url("admin_dashboard.jsp"));

        wait.until(ExpectedConditions.urlContains("admin_login.jsp"));
        assertTrue(driver.getCurrentUrl().contains("admin_login.jsp"));
    }

    @Test
    void adminLoginUsesEnvironmentCredentialsAndRejectsWrongPassword() {
        String adminEmail = System.getenv("ADMIN_EMAIL");
        String adminPassword = System.getenv("ADMIN_PASSWORD");
        Assumptions.assumeTrue(adminEmail != null && !adminEmail.isBlank()
                        && adminPassword != null && !adminPassword.isBlank(),
                "Set ADMIN_EMAIL and ADMIN_PASSWORD to run admin login coverage");

        open("admin_login.jsp");
        submitAdminLogin(adminEmail, adminPassword);
        wait.until(ExpectedConditions.urlContains("admin_dashboard.jsp"));
        assertTrue(driver.getCurrentUrl().contains("admin_dashboard.jsp"));

        driver.get(url("AdminLogoutServlet"));
        wait.until(ExpectedConditions.urlContains("admin_login.jsp"));
        submitAdminLogin(adminEmail, adminPassword + "-wrong");
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(".alert-danger")));
        assertTrue(driver.findElement(By.cssSelector(".alert-danger")).getText().contains("Login Failed"));
    }

    @Test
    void normalUserCannotOpenAdminPages() {
        registerAndLoginNewUser();
        driver.get(url("admin_products.jsp"));

        wait.until(ExpectedConditions.urlContains("admin_login.jsp"));
        assertTrue(driver.getCurrentUrl().contains("admin_login.jsp"));
        assertFalse(driver.getPageSource().contains("Add New Product"));
    }

    private void addShirtToCart() {
        open("ProductListServlet");
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".product-card")));
        WebElement search = driver.findElement(By.name("q"));
        search.sendKeys("shirt");
        search.submit();

        WebElement addButton = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector(".product-card .btn-add-cart")));
        addButton.click();
        wait.until(ExpectedConditions.urlContains("ViewCartServlet"));
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".cart-item")));
    }

    private void registerAndLoginNewUser() {
        String email = uniqueEmail();
        registerUser(email);
        loginUser(email, TEST_USER_PASSWORD);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".product-card")));
    }

    private void registerUser(String email) {
        open("register.jsp");
        driver.findElement(By.name("name")).sendKeys("E2E Test User");
        driver.findElement(By.name("email")).sendKeys(email);
        driver.findElement(By.name("password")).sendKeys(TEST_USER_PASSWORD);
        driver.findElement(By.name("mobile")).sendKeys("9876543210");
        driver.findElement(By.name("address")).sendKeys("123 E2E Test Street, Test City");
        driver.findElement(By.cssSelector("button[type='submit']")).click();
        wait.until(ExpectedConditions.urlContains("login.jsp"));
        wait.until(ExpectedConditions.presenceOfElementLocated(By.name("email")));
    }

    private void loginUser(String email, String password) {
        open("login.jsp");
        driver.findElement(By.name("email")).sendKeys(email);
        driver.findElement(By.name("password")).sendKeys(password);
        driver.findElement(By.cssSelector("button[type='submit']")).click();
    }

    private void submitAdminLogin(String email, String password) {
        driver.findElement(By.name("email")).clear();
        driver.findElement(By.name("email")).sendKeys(email);
        driver.findElement(By.name("password")).clear();
        driver.findElement(By.name("password")).sendKeys(password);
        driver.findElement(By.cssSelector("button[type='submit']")).click();
    }

    private void waitForBodyText(String text) {
        wait.until(d -> d.findElement(By.tagName("body")).getText().contains(text));
    }

    private void open(String path) {
        driver.get(url(path));
    }

    private String url(String path) {
        String configured = System.getenv("BASE_URL");
        String base = configured == null || configured.isBlank()
                ? "http://localhost:8081/BlueberriesShop-1.0-SNAPSHOT/"
                : configured.trim();
        if (!base.endsWith("/")) {
            base += "/";
        }
        return base + path;
    }

    private String uniqueEmail() {
        return "e2e-" + UUID.randomUUID().toString().replace("-", "") + "@example.test";
    }
}
