"""Replay the timed-entry comparison using Playwright and installed Google Chrome."""
from argparse import ArgumentParser
from pathlib import Path
from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent
URL = (HERE / 'index.html').as_uri()


def css_pair(role, background):
    return f"""el => [getComputedStyle(el).{role}, {background}]"""


def rgb(value):
    return tuple(float(n) for n in value.removeprefix('rgb(').removesuffix(')').split(', '))


def luminance(color):
    values = [v / 255 for v in color]
    linear = [v / 12.92 if v <= .04045 else ((v + .055) / 1.055) ** 2.4 for v in values]
    return sum(v * w for v, w in zip(linear, [.2126, .7152, .0722]))


def contrast(a, b):
    low, high = sorted([luminance(a), luminance(b)])
    return (high + .05) / (low + .05)


def read_ratio(target, background):
    fg, bg = target.evaluate(css_pair('color', background))
    return contrast(rgb(fg), rgb(bg))


def test_size(page, width, height, dark, enlarged):
    page.set_viewport_size({'width': width, 'height': height})
    page.goto(URL)
    page.locator('#night').set_checked(dark)
    page.locator('#large').set_checked(enlarged)
    page.locator('#opaque').check()
    geometry = []
    ratios = []
    for study in page.locator('.study').all():
        radio = study.get_by_role('radio', name='14:00 Afternoon')
        first = study.get_by_role('radio', name='10:30 Morning')
        first.focus()
        first.press('ArrowDown')
        assert radio.is_checked() and radio.evaluate("el => el.matches(':focus-visible')")
        assert radio.locator('..').evaluate("el => getComputedStyle(el).outlineWidth === '3px'")
        review = study.locator('.review')
        radio.press('Tab')
        assert review.evaluate('el => el === document.activeElement')
        review.press('Enter')
        dialog = study.get_by_role('dialog', name='Review your visit')
        commit = dialog.get_by_role('button', name='Confirm time')
        back = dialog.get_by_role('button', name='Back to times')
        assert commit.evaluate('el => el === document.activeElement')
        commit.press('Shift+Tab')
        assert back.evaluate('el => el === document.activeElement')
        back.press('Tab')
        commit.press('Escape')
        assert not dialog.is_visible() and review.evaluate('el => el === document.activeElement')
        review.press('Enter')
        commit.press('Enter')
        assert dialog.get_by_role('alert').is_visible() and '14:00' in dialog.locator('.trip').inner_text()
        assert dialog.evaluate('el => el.scrollWidth <= el.clientWidth')
        retry = dialog.get_by_role('button', name='Try again')
        assert retry.evaluate('el => el === document.activeElement')
        ratios.extend([
            read_ratio(study.locator('.kind'), 'getComputedStyle(el.parentElement).backgroundColor'),
            read_ratio(study.locator('.cta').first, 'getComputedStyle(el).backgroundColor'),
            read_ratio(study.locator('.slot:has(:checked) small'), """getComputedStyle(el.closest('.slot')).backgroundColor""")
            if study.locator('.phone').get_attribute('data-finish') != 'ruled'
            else read_ratio(study.locator('.slot:has(:checked) small'), """getComputedStyle(el.closest('.details')).backgroundColor"""),
            read_ratio(study.locator('.date'), 'getComputedStyle(el).backgroundColor'),
            read_ratio(dialog.locator('.trip'), """getComputedStyle(el.closest('dialog')).backgroundColor"""),
            read_ratio(dialog.get_by_role('alert'), 'getComputedStyle(el).backgroundColor'),
        ])
        assert retry.bounding_box()['height'] >= 44
        retry.press('Enter')
        assert 'Reserved for 14:00' in study.get_by_role('status').inner_text()
        assert radio.is_checked() and review.evaluate('el => el === document.activeElement')
        first.check()
        review.click()
        back.click()
        assert 'Reserved for 14:00' in study.get_by_role('status').inner_text()
        assert study.locator('.phone').evaluate('el => el.scrollWidth <= el.clientWidth')
        assert study.locator('.slot').evaluate_all("""rows => rows.every(row => {
          const [radio, time, period] = Array.from(row.children, el => el.getBoundingClientRect());
          return (radio.right <= time.left || radio.bottom <= time.top)
            && (time.right <= period.left || time.bottom <= period.top);
        })""")
        ring, neighbor = first.locator('..').evaluate("""el => {
          const probe = document.createElement('span');
          probe.style.color = 'var(--focus)';
          el.append(probe);
          const ring = getComputedStyle(probe).color;
          probe.remove();
          return [ring, getComputedStyle(el.closest('.details')).backgroundColor];
        }""")
        assert contrast(rgb(ring), rgb(neighbor)) >= 3
        assert min(item.bounding_box()['height'] for item in study.locator('.slot,.review').all()) >= 44
        boxes = study.evaluate("""el => {
          const phone = el.querySelector('.phone').getBoundingClientRect();
          return ['.brand','.poster','.details','h3','.slot','.review'].flatMap(selector => {
            const box = el.querySelector(selector).getBoundingClientRect();
            return [box.x-phone.x, box.y-phone.y, box.width, box.height];
          });
        }""")
        geometry.append(boxes)
    assert all(max(values) - min(values) <= 2 for values in zip(*geometry))
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
    assert min(ratios) >= 4.5, ratios
    return min(ratios)


def test_glass(page, capture):
    page.set_viewport_size({'width': 390, 'height': 760})
    page.goto(URL)
    glass = page.locator('[data-finish=glass]')
    for dark in [False, True]:
        page.locator('#night').set_checked(dark)
        date = glass.locator('.date')
        for role in ['date', 'dialog']:
            glass.locator('.review').click()
            surface = date if role == 'date' else glass.locator('dialog')
            assert 'blur' in surface.evaluate('el => getComputedStyle(el).backdropFilter')
            foreground = rgb(surface.evaluate('el => getComputedStyle(el).color'))
            if role == 'dialog':
                foreground = rgb(glass.locator('.trip').evaluate('el => getComputedStyle(el).color'))
            # An all-white or all-black sRGB underlay bounds
            # any channel after compositing, including the average of a blurred image.
            solid = rgb(surface.evaluate("""el => {
                const probe = document.createElement('span');
                probe.style.color = 'var(--surface)';
                el.append(probe);
                const color = getComputedStyle(probe).color;
                probe.remove();
                return color;
            }"""))
            alpha = .74 if role == 'date' else .83
            assert str(alpha) in surface.evaluate('el => getComputedStyle(el).backgroundColor')
            for backdrop in [0, 255]:
                assert contrast(foreground, tuple(alpha * v + (1 - alpha) * backdrop for v in solid)) >= 4.5
            glass.locator('.back').click()
        page.locator('#opaque').check()
        assert date.evaluate("el => getComputedStyle(el).backdropFilter === 'none'")
        page.locator('#opaque').uncheck()
    session = page.context.new_cdp_session(page)
    glass.locator('.slot').last.click()
    glass.locator('.review').click()
    glass.locator('.commit').click()
    session.send('Emulation.setEmulatedMedia', {'features': [{'name': 'prefers-reduced-transparency', 'value': 'reduce'}]})
    assert glass.locator('.date').evaluate("el => getComputedStyle(el).backdropFilter === 'none'")
    assert glass.locator('.commit').evaluate('el => el === document.activeElement')
    assert glass.locator('.slot input:checked').input_value() == '14:00'
    assert glass.locator('dialog').evaluate("el => getComputedStyle(el).backdropFilter === 'none'")
    if capture:
        page.screenshot(path=str(HERE / 'recovery.png'))
        session.send('Emulation.setEmulatedMedia', {'features': []})
        page.goto(URL)
        page.set_viewport_size({'width': 1480, 'height': 810})
        page.locator('main').screenshot(path=str(HERE / 'comparison.png'))


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--capture', action='store_true', help='Refresh the comparison and recovery images')
    args = parser.parse_args()
    with sync_playwright() as runtime:
        browser = runtime.chromium.launch(channel='chrome')
        page = browser.new_page()
        print('Chrome', browser.version)
        for dimensions in [(320, 568), (390, 760), (820, 900), (1480, 810)]:
            for dark, large in [(False, False), (True, False), (False, True), (True, True)]:
                minimum = test_size(page, *dimensions, dark, large)
                print(dimensions, 'dark', dark, 'large', large, 'lowest opaque text ratio', round(minimum, 2), flush=True)
        test_glass(page, args.capture)
        print('Glass bounds, fallback and recovery passed.')
        browser.close()
