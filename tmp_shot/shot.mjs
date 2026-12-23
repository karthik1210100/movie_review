import { chromium } from 'playwright'
const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 1280, height: 900 } })
const u = 'http://localhost:3000'
await p.goto(u + '/users/sign_in'); await p.fill('input[type=email]', 'demo@example.com'); await p.fill('input[type=password]', 'password123')
await Promise.all([p.waitForURL(x => !x.href.includes('sign_in')), p.locator('form input[type=submit], form button[type=submit]').first().click()])
await p.goto(u + '/movies', { waitUntil: 'networkidle' }); await p.waitForTimeout(1500)
await p.screenshot({ path: process.env.OUT + '/catalogue.png' }); await p.screenshot({ path: process.env.OUT + '/catalogue_full.png', fullPage: true })
await p.click('text=Show Movie'); await p.waitForLoadState('networkidle'); await p.waitForTimeout(1500)
await p.screenshot({ path: process.env.OUT + '/movie_full.png', fullPage: true }); await b.close()
