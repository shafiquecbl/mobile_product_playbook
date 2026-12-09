const data=JSON.parse(document.getElementById('records').textContent);
const dialog=document.querySelector('dialog'), grid=document.querySelector('.grid'), count=document.getElementById('count');
const storageKey='mobile-ui-atlas-shortlist-v1';let saved=new Set();
try{saved=new Set(JSON.parse(localStorage.getItem(storageKey)||'[]').filter(id=>Object.hasOwn(data,id)))}catch{}
let group=new URLSearchParams(location.search).get('group')||'all';
if(!Array.from(document.querySelectorAll('nav button'),el=>el.dataset.group).includes(group))group='all';
function draw(){
 count.textContent=saved.size;let visible=0;
 for(const card of grid.children){let id=card.dataset.id;card.hidden=!(group==='all'||group===card.dataset.group||(group==='saved'&&saved.has(id)));if(!card.hidden)visible++;
  const b=card.querySelector('.save');b.setAttribute('aria-pressed',String(saved.has(id)));b.textContent=saved.has(id)?'Saved':'Save';
  b.setAttribute('aria-label',(saved.has(id)?'Remove from saved: ':'Save ')+data[id].title);
 }
 document.getElementById('empty').hidden=visible!==0;
 for(const b of document.querySelectorAll('nav button'))b.setAttribute('aria-pressed',String(group===b.dataset.group));
}
document.querySelector('nav').onclick=e=>{const b=e.target.closest('button');if(!b)return;group=b.dataset.group;draw();const u=new URL(location.href);u.searchParams.set('group',group);try{history.replaceState(null,'',u)}catch{}};
function inspect(r){
 document.getElementById('name').textContent=r.title;
 const img=document.getElementById('large');img.src=r.image;img.alt=r.alt;
 document.getElementById('insight').textContent=r.cue;
 const link=document.getElementById('link');link.href=r.source;link.textContent=r.creator+' · '+r.work+' ↗';
 const others=document.getElementById('companions');others.replaceChildren();
 for(const o of r.companions||[]){const a=document.createElement('a'),pic=new Image();pic.src=o.image;pic.alt=o.alt;pic.referrerPolicy='no-referrer';a.href=o.source;a.target='_blank';a.rel='noreferrer';a.append(pic,document.createTextNode(o.creator+' · '+o.work+' ↗'));others.append(a)}
 dialog.showModal();document.getElementById('close').focus()
}
grid.onclick=e=>{const b=e.target.closest('[data-save]');if(b){const id=b.dataset.save;if(saved.has(id))saved.delete(id);else saved.add(id);try{localStorage.setItem(storageKey,JSON.stringify([...saved]))}catch{}draw();return}
 const a=e.target.closest('[data-inspect]');if(a){e.preventDefault();inspect(data[a.dataset.inspect])}};
document.getElementById('close').onclick=()=>dialog.close();
dialog.addEventListener('click',e=>{if(e.target===dialog){const r=dialog.getBoundingClientRect();if(e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom)dialog.close()}});
function fallback(pic){const a=pic.closest('.art');if(!a||a.querySelector('.unavailable'))return;const r=data[a.dataset.inspect];a.removeAttribute('data-inspect');a.href=r.source;const s=document.createElement('span');s.className='unavailable';s.textContent='Image unavailable · Open original ↗';pic.hidden=true;a.append(s)}
for(const pic of grid.querySelectorAll('.art img')){pic.addEventListener('error',()=>fallback(pic));if(pic.complete&&!pic.naturalWidth)fallback(pic)}draw();
