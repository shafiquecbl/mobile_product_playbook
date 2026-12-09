"""Run with uv run --with playwright --with pillow python verify.py."""
from math import ceil
from pathlib import Path
from playwright.sync_api import sync_playwright, expect
from PIL import Image

folder = Path(__file__).resolve().parent
url = (folder / 'index.html').as_uri()
def luminance(rgb):
    linear = [v / 255 / 12.92 if v / 255 <= .04045 else ((v / 255 + .055) / 1.055) ** 2.4 for v in rgb]
    return sum(a * b for a, b in zip(linear, (.2126, .7152, .0722)))
def ratio(a, b):
    import re
    x, y = sorted(luminance(map(int, re.findall(r'\d+', c)[:3])) for c in (a,b))
    return (y+.05)/(x+.05)
with sync_playwright() as pw:
    browser = pw.chromium.launch(channel='chrome')
    page = browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    for mode in ('light','dark'):
        for size,width,height in [('normal',390,660),('normal',320,460),('large',320,460)]:
            page.set_viewport_size({'width':width,'height':height})
            page.goto(f'{url}?screen=list&mode={mode}&size={size}')
            at=page.locator
            expect(at('.row')).to_have_count(7)
            assert page.evaluate('document.documentElement.scrollWidth === innerWidth')
            assert page.evaluate("new Set([...document.querySelectorAll('.row .title')].map(e=>e.getBoundingClientRect().x)).size===1")
            assert page.evaluate("new Set([...document.querySelectorAll('.row')].map(e=>getComputedStyle(e).backgroundColor)).size===1")
            assert min(page.evaluate("[...document.querySelectorAll('.trailing')].flatMap(e=>[e.offsetWidth,e.offsetHeight])"))>=48
            function="""([f,b])=>[getComputedStyle(document.querySelector(f)).color,getComputedStyle(document.querySelector(b)).backgroundColor]"""
            pairs={f:ratio(*page.evaluate(function,[f,b])) for f,b in [('.title','.row'),('.meta','.row'),('.clear','html'),('#history','#history'),('.badge.quiz','.badge.quiz'),('.badge.math','.badge.math'),('.badge.summary','.badge.summary'),('.badge.mock','.badge.mock'),('.badge.writing','.badge.writing')]}
            at('#query').fill('  bEaD ');expect(at('.row')).to_have_count(1)
            at('#query').fill('calculus');expect(at('.empty h2')).to_have_text('No matching items')
            page.keyboard.press('Tab');expect(at('#erase')).to_be_focused()
            page.keyboard.press('Tab');expect(at('#recovery')).to_be_focused()
            page.keyboard.press('Enter');expect(at('#query')).to_be_focused();expect(at('.row')).to_have_count(7)
            at('#action-0').focus();page.keyboard.press('Enter');expect(at('#modal')).to_be_visible()
            expect(at('#cancel')).to_be_focused()
            pairs.update({f:ratio(*page.evaluate(function,[f,b])) for f,b in [('#dialogTitle','#modal'),('#dialogText','#modal'),('#cancel','#cancel'),('#accept','#accept')]})
            assert min(pairs.values())>=4.5, pairs
            bounds=[at(s).bounding_box() for s in ['#cancel','#accept']]
            assert abs(bounds[0]['width']-bounds[1]['width'])<1 and abs(bounds[0]['height']-bounds[1]['height'])<1
            if size=='large':assert bounds[0]['y']<bounds[1]['y']
            assert page.evaluate("document.querySelector('dialog').scrollWidth === document.querySelector('dialog').clientWidth")
            page.keyboard.press('Shift+Tab');expect(at('#accept')).to_be_focused()
            page.keyboard.press('Tab');expect(at('#cancel')).to_be_focused()
            page.keyboard.press('Escape');expect(at('#action-0')).to_be_focused()
            page.keyboard.press('Enter');at('#cancel').press('Enter');expect(at('#action-0')).to_be_focused()
            page.keyboard.press('Enter');at('#accept').press('Enter');expect(at('#undo')).to_be_focused();expect(at('.row')).to_have_count(6)
            at('#saved').click();expect(at('.empty h2')).to_have_text('No saved solutions yet')
            at('#undo').press('Enter');expect(at('#open-0')).to_be_focused();expect(at('.row')).to_have_count(1)
            at('#open-0').press('Enter');page.keyboard.press('Escape');expect(at('#open-0')).to_be_focused()
            at('#history').click();expect(at('.row')).to_have_count(7)
            at('#clearAll').press('Enter');at('#accept').press('Enter');expect(at('#query')).to_be_hidden()
            expect(at('.empty h2')).to_have_text('No activity yet');expect(at('#recovery')).to_be_focused()
            pair=ratio(*page.evaluate(function,['#recovery','#recovery']));assert pair>=4.5;pairs['empty CTA']=pair
            page.keyboard.press('Enter');expect(at('textarea')).to_be_focused();page.keyboard.press('Escape');expect(at('#recovery')).to_be_focused()
            print(mode,size,width,height,'dialog',round(bounds[0]['width'],1),round(bounds[0]['height'],1),'contrast', {k:round(v,2) for k,v in pairs.items()})
    page.set_viewport_size({'width':1280,'height':850})
    page.goto(url)
    page.locator('#start').select_option('filtered')
    page.locator('#mode').select_option('dark')
    page.locator('#scale').select_option('large')
    frame=page.frame_locator('#device');expect(frame.locator('.empty h2')).to_have_text('No matching items')
    frame.locator('#recovery').click();expect(frame.locator('.row')).to_have_count(7)
    page.locator('#reset').click();expect(frame.locator('.empty h2')).to_have_text('No matching items')
    page.goto(url+'?board');expect(page.locator('iframe')).to_have_count(6)
    page.set_viewport_size({'width':1280,'height':ceil(page.locator('body').bounding_box()['height'])})
    for f in page.frames:
        f.evaluate("document.fonts.ready")
        f.evaluate("Promise.all([...document.images].map(im=>im.decode()))")
    page.evaluate('new Promise(done=>requestAnimationFrame(()=>requestAnimationFrame(done)))')
    assert not errors,errors
    page.screenshot(path=str(folder/'board.png'),full_page=True)
    with Image.open(folder/'board.png') as im:
        for plate in page.locator('.plate iframe').all():
            rect = plate.bounding_box()
            left,top = int(rect['x'])+8,int(rect['y'])+8
            pixels = im.crop((left,top,left+int(rect['width'])-16,top+int(rect['height'])-16)).convert('L')
            assert len(pixels.getcolors(256)) > 80, 'Plate rendered blank'
        print('Board',im.size)
    print('Chrome',browser.version)
    browser.close()
