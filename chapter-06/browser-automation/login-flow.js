// Browser Login Flow Example
// Demonstrates session persistence and authenticated scraping

async function loginAndScrape(username, password, targetUrl) {
    const browser = require('openclaw-tools').browser;
    
    // Navigate to login page
    await browser.navigate('https://example-portal.com/login');
    
    // Fill credentials
    await browser.type('input[name="username"]', username);
    await browser.type('input[name="password"]', password);
    
    // Submit and wait for navigation
    await browser.click('button[type="submit"]');
    await browser.waitFor('.dashboard'); // Wait for logged-in state
    
    // Navigate to target page
    await browser.navigate(targetUrl);
    await browser.waitFor('.data-table');
    
    // Extract data
    const data = await browser.evaluate(() => {
        const rows = document.querySelectorAll('.data-table tr');
        return Array.from(rows).map(row => ({
            date: row.querySelector('.date')?.textContent,
            amount: row.querySelector('.amount')?.textContent
        }));
    });
    
    // Save session cookies for next run
    const cookies = await browser.cookies.getAll();
    await saveCookies(username, cookies);
    
    return data;
}

// Restore session from saved cookies
async function restoreSession(username) {
    const cookies = await loadCookies(username);
    if (cookies) {
        await browser.cookies.setAll(cookies);
        return true;
    }
    return false;
}

// Cookie helpers (using filesystem)
const fs = require('fs');
const path = require('path');

function saveCookies(username, cookies) {
    const file = path.join(__dirname, 'cookies', `${username}.json`);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, JSON.stringify(cookies));
}

function loadCookies(username) {
    try {
        const file = path.join(__dirname, 'cookies', `${username}.json`);
        return JSON.parse(fs.readFileSync(file, 'utf8'));
    } catch {
        return null;
    }
}

module.exports = { loginAndScrape, restoreSession };