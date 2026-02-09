const puppeteer = require('puppeteer');

async function sendFacebookMessage() {
    const browser = await puppeteer.connect({
        browserURL: 'http://localhost:9222',
        defaultViewport: null, // Use the existing viewport settings
    });
    const page = await browser.newPage();

    await page.goto('https://www.facebook.com/messages/t/100069555803299', { waitUntil: 'networkidle0', timeout: 60000 });

    const messages = [
        "T9l9ag fellam wlh a hube grave",
        "T9l9ag grave fellam a hube wlh nchlh atshlod",
        "wlh a babu ch7al vgig amksag l hala agi karitha",
        "nchlh ya rebi adkred azeka bien wlh",
        "nchlh atislid bien ya rebi",
        "ya rebi atsilid bien a hube wlh vraiment t9l9ag fellam grave",
        "wlh ya rebi l3nayak aksas l ham agi wlh karitha"
        
    ];

    for (const message of messages) {
        await page.waitForSelector('[contenteditable="true"]'); // Adjust the selector as needed
        await page.click('[contenteditable="true"]');
        await page.keyboard.type(message);
        await page.keyboard.press('Enter');

        // Wait for one hour before sending the next message
        await new Promise(resolve => setTimeout(resolve, 360)); // 3600000 milliseconds = 1 hour
    }
}

sendFacebookMessage();

