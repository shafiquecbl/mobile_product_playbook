"""Run with uv run --with playwright --with pillow python verify.py."""
from pathlib import Path
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parent
URL = (ROOT / 'index.html').as_uri()

with sync_playwright() as p:
    browser = p.chromium.launch(channel='chrome')
    page = browser.new_page(viewport={'width': 1280, 'height': 1010},device_scale_factor=1.5)
    for query, filename in [('', 'board.png'), ('?view=type', 'typography.png')]:
        page.goto(URL + query)
        page.evaluate("document.fonts.ready")
        page.locator('main').screenshot(path=ROOT / filename)
    page.set_viewport_size({'width':320,'height':640})
    page.goto(URL+'?single=2')
    page.evaluate("document.fonts.ready")
    notes=page.get_by_label('Type a topic or paste notes')
    initial=notes.input_value()
    assert page.get_by_role('alert').inner_text()=='The request timed out. Your input is here to retry.'
    assert page.get_by_role('button',name='Generate flashcards').bounding_box()['y']<600
    assert page.evaluate('document.documentElement.scrollWidth===innerWidth')
    assert page.locator('.workspace').evaluate('w=>w.scrollWidth===w.clientWidth')
    page.get_by_role('button',name='Generate flashcards').focus()
    footer_start=page.locator('.footer').bounding_box()
    page.keyboard.press('Enter')
    assert page.locator('.footer').bounding_box()==footer_start
    assert page.get_by_role('button',name='Creating your flashcards…').is_disabled()
    assert page.get_by_role('status').last.inner_text()=='Creating your flashcards…'
    assert page.locator('.workspace').evaluate('w=>w.inert')
    page.keyboard.press('Enter')
    page.get_by_role('button',name='Saving to History…').wait_for()
    assert page.locator('.footer').bounding_box()==footer_start
    page.get_by_text('Card 1 of 5').wait_for()
    page.keyboard.press('Enter')
    assert page.locator('.deck').inner_text().startswith('A root')
    page.get_by_role('button',name='Back').click()
    assert notes.input_value()==initial
    page.get_by_role('button',name='Website',exact=True).click()
    page.get_by_label('Website address').fill('https://example.org/article')
    page.get_by_role('button',name='Generate flashcards').click()
    assert page.get_by_role('alert').inner_text()=='Paste the article text to make cards from it.'
    page.get_by_role('button',name='Paste notes').focus()
    page.keyboard.press('Enter')
    assert notes.evaluate('n=>n===document.activeElement') and notes.input_value()==initial
    page.set_viewport_size({'width':320,'height':340})
    assert notes.is_visible()
    page.get_by_role('button',name='Generate flashcards').focus()
    assert page.locator(':focus').inner_text()=='Generate flashcards'
    assert page.locator('.footer').bounding_box()['y']+page.locator('.footer').bounding_box()['height']<=341
    for size in [320,360,390]:
        page.set_viewport_size({'width':size,'height':740})
        page.goto(URL+'?single=0')
        assert page.locator('.workspace').evaluate('w=>w.scrollWidth===w.clientWidth')
        for button in page.get_by_role('button').all():
            bounds=button.bounding_box()
            assert bounds['width'] >= 47.9 and bounds['height']>=47.9, (button.inner_text(),bounds)
    page.get_by_role('button',name='Auto',exact=True).click()
    assert page.get_by_role('button',name='More cards').count()==0
    page.get_by_role('button',name='Custom',exact=True).click()
    for _ in range(3): page.get_by_role('button',name='More cards').click()
    assert page.get_by_role('button',name='More cards').is_disabled()
    for _ in range(7): page.get_by_role('button',name='Fewer cards').click()
    assert page.get_by_role('button',name='Fewer cards').is_disabled()
    print('PASS — theme boards, 320–390 px overflow, 48 px targets, 2× timeout/retry, retained notes, website fallback, 340 px viewport, Auto/Custom limits.')
    browser.close()
