/* Compare five camera retargets on an ordinary chart and a diagnostic blurred chart. */
const {chromium} = require('playwright');
const assert = require('node:assert/strict');
const path = require('node:path');
const {pathToFileURL} = require('node:url');
const fs = require('node:fs');
const zlib = require('node:zlib');

(async () => {
  const browser = await chromium.launch({executablePath:process.env.CHROME_PATH || undefined});
  try {
    const measurements = [];
    for (const treatment of ['plain','blur','blur','plain']) {
      const page = await browser.newPage({viewport:{width:390,height:844},deviceScaleFactor:2});
      await page.goto(pathToFileURL(path.join(__dirname,'index.html')).href);
      await page.waitForTimeout(1200);
      if (treatment==='blur') await page.addStyleTag({content:'#world{filter:blur(3px)}'});
      const cdp = await page.context().newCDPSession(page);
      const events = [];
      cdp.on('Tracing.dataCollected',data => events.push(...data.value));
      await cdp.send('Tracing.start',{categories:'devtools.timeline,blink.user_timing,cc',transferMode:'ReportEvents'});
      const gaps = await page.evaluate(async () => {
        const intervals = [];
        let previous=0;
        let animation;
        const tick = now => {
          if (previous) intervals.push(now-previous);
          previous=now;
          animation=requestAnimationFrame(tick);
        };
        performance.mark('harbor replay start');
        animation=requestAnimationFrame(tick);
        for (const station of [2,0,1,2,0]) {
          document.querySelector('[data-port="'+station+'"]').click();
          await new Promise(done=>setTimeout(done,290));
        }
        cancelAnimationFrame(animation);
        performance.mark('harbor replay end');
        return intervals.sort((a,b)=>a-b);
      });
      const complete = new Promise(done=>cdp.once('Tracing.tracingComplete',done));
      await cdp.send('Tracing.end');
      await complete;
      const start = events.find(e=>e.name==='harbor replay start');
      const end = events.find(e=>e.name==='harbor replay end');
      assert.ok(start && end && gaps.length>10);
      const inside = events.filter(e=>e.ts>=start.ts && e.ts<=end.ts);
      measurements.push({treatment,samples:gaps.length,medianMs:+gaps[Math.floor(gaps.length*.5)].toFixed(2),
        p95Ms:+gaps[Math.floor(gaps.length*.95)].toFixed(2),longestMs:+gaps.at(-1).toFixed(2),
        paints:inside.filter(e=>e.name==='Paint'&&e.ph==='X').length,
        rasterTasks:inside.filter(e=>e.name==='RasterTask'&&e.ph==='X').length});
      if (process.env.TRACE_DIR) {
        const filename=path.join(process.env.TRACE_DIR,measurements.length+'-'+treatment+'.json.gz');
        fs.writeFileSync(filename,zlib.gzipSync(JSON.stringify({traceEvents:events})));
      }
      await page.close();
    }
    console.log(JSON.stringify({browser:browser.version(),measurements},null,2));
  } finally {await browser.close();}
})().catch(error=>{console.error(error);process.exitCode=1;});
