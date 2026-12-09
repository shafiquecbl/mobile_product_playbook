const {chromium} = require('playwright');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');

(async () => {
  const assets = {'/index.html':'text/html','/transfer.css':'text/css','/transfer.js':'text/javascript'};
  const server = http.createServer((req,res) => {
    if (req.url === '/away') {
      res.writeHead(200,{'Content-Type':'text/html'}).end('<title>Away</title>');
      return;
    }
    if (!Object.hasOwn(assets,req.url)) {res.writeHead(404).end();return;}
    res.setHeader('Content-Type',assets[req.url]);
    fs.createReadStream(path.join(__dirname,req.url.slice(1))).pipe(res);
  });
  await new Promise(done => server.listen(0,'127.0.0.1',done));
  let browser;
  try {
    browser = await chromium.launch({
      executablePath:process.env.CHROME_PATH || undefined,
      ignoreDefaultArgs:['--disable-back-forward-cache']
    });
    const page = await browser.newPage({viewport:{width:390,height:844}});
    await page.addInitScript(() => {
      window.lifecycle = [];
      for (const kind of ['pageshow','pagehide','visibilitychange','freeze','resume']) {
        window.addEventListener(kind,event => {
          window.lifecycle.push({kind,trusted:event.isTrusted,persisted:event.persisted,visibility:document.visibilityState});
        },true);
      }
    });
    const origin = 'http://127.0.0.1:'+server.address().port;
    await page.goto(origin+'/index.html');
    await page.locator('#action').click();
    await page.waitForFunction(() => bytesCopied>=32768);
    await page.goto(origin+'/away');
    await page.waitForTimeout(300);
    await page.goBack({waitUntil:'commit'});
    await page.waitForFunction(() => window.lifecycle.some(e=>e.kind==='pageshow'&&e.trusted&&e.persisted));
    const snapshot = await page.evaluate(() => ({state,bytesCopied,events:window.lifecycle}));
    assert.equal(snapshot.state,'failed');
    assert.ok(snapshot.bytesCopied>0 && snapshot.bytesCopied<384044);
    await page.waitForTimeout(360);
    assert.equal(await page.evaluate(() => bytesCopied),snapshot.bytesCopied);
    await page.locator('#action').click();
    await page.waitForFunction(() => state==='done');
    assert.ok(await page.evaluate(() => destination.length===waveFile.length && destination.every((byte,i)=>byte===waveFile[i])));
    await page.reload();
    assert.equal(await page.evaluate(() => bytesCopied),0);
    console.log(JSON.stringify({browser:browser.version(),...snapshot,verifiedBytes:384044,reloadedBytes:0},null,2));
  } finally {
    if (browser) await browser.close();
    server.close();
  }
})().catch(error => {console.error(error);process.exitCode=1;});
