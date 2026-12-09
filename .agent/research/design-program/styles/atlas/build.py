"""Build a progressively enhanced static page from the attributed reference manifests."""
from pathlib import Path
from html import escape
import json

root = Path(__file__).resolve().parent
groups = {
    "aesthetics": "Aesthetics",
    "layouts": "Layouts & controls",
    "materials": "Materials & systems",
    "mixes": "Combinations",
}
def safe(value):
    return escape(value, quote=True)

def markup(item, group):
    v = {k:safe(value) for k,value in item.items() if isinstance(value,str)}
    kind = {"shipped":"Production", "concept":"Design concept"}.get(v['kind'], v['kind'])
    companions = ''.join(
        f'<a href="{safe(other["source"])}" target="_blank" rel="noreferrer">{safe(other["work"])}</a>'
        for other in item.get('companions', [])
    )
    if companions:
        companions = '<div class="related">Also see '+companions+'</div>'
    return f'''<article class="card" data-id="{v['id']}" data-group="{group}" id="{v['id']}">
  <a class="art" href="{v['image']}" data-inspect="{v['id']}" aria-label="Enlarge {v['title']} example">
    <img src="{v['image']}" referrerpolicy="no-referrer" alt="{v['alt']}" decoding="async">
  </a>
  <div class="caption"><div class="meta">{safe(groups[group])} <span>·</span> {kind}</div>
  <h2>{v['title']}</h2><p>{v['cue']}</p>
  <div class="credit"><a href="{v['source']}" target="_blank" rel="noreferrer">{v['work']} ↗</a>
  <small>{v['creator']}</small></div>{companions}
  <button class="save" type="button" aria-pressed="false" data-save="{v['id']}" aria-label="Save {v['title']}">Save</button></div>
</article>'''

items=[]
for group in groups:
    records=json.loads((root / (group+'.json')).read_text())
    items.extend((group,record) for record in records)
ids=[r['id'] for _,r in items];assert len(ids)==len(set(ids))
assert [sum(g==k for g,_ in items) for k in groups]==[7,6,7,3]
template = (root/'template.html').read_text()
page = template.replace('<!-- cards -->','\n'.join(markup(r,g) for g,r in items))
data = {r['id']: r for _,r in items}
page=page.replace('/*DATA*/', json.dumps(data, ensure_ascii=False).replace('<','\\u003c'))
(root/'index.html').write_text(page)
