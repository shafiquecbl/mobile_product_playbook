'use strict';

const byId = id => document.getElementById(id);
const stations = [
  {name:'West basin', code:'W1', x:175, y:145, bulletin:'Berths 1–4 open · sheltered water'},
  {name:'Dry dock', code:'D2', x:508, y:176, bulletin:'Service gate open · channel 12'},
  {name:'East pier', code:'E3', x:855, y:127, bulletin:'Outer landing open · watch for swell'},
];
const initialReports = [
  'Outer buoy checked','Supply launch alongside','Channel markers counted','Mooring lines inspected',
  'Crew on station','Sounding logged','Approach clear','Berth lights checked','Radio check complete',
  'Pilot boat returned','Tide reading entered','Gangway secured','Inner gate cleared','Fenders moved',
  'Beacon sighted','Morning watch relieved','Launch boarding','Berth inspection complete',
];
const entries = byId('entries');
const note = byId('note');
const media = matchMedia('(prefers-reduced-motion: reduce)');
const reduced = () => media.matches || byId('reduce').checked;
const sessionKey = 'soundings.harbor.v1';
let restored = {};
try { restored = JSON.parse(sessionStorage.getItem(sessionKey) || '{}') || {}; } catch {}
let selected = stations[restored.selected] ? Number(restored.selected) : 0;
let serial = Number(restored.serial) || 0;
const drafts = restored.drafts || {};
const books = restored.books || {};
const anchors = restored.anchors || {};
let request = 0;
let visit = 0;
let camera = stations[selected].x;
let target = camera;
let velocity = 0;
let frame = 0;
let previousTime = 0;
let drag;
let audio;
const chart = byId('chart');
const world = byId('world');
const pins = byId('pins');
const runningEffects = new Set();

function animate(element, frames, duration) {
  if (reduced()) return;
  const effect = element.animate(frames, {duration, easing:'cubic-bezier(.2,.75,.25,1)'});
  runningEffects.add(effect);
  effect.finished.catch(() => {}).finally(() => runningEffects.delete(effect));
}

function currentRows() {
  return books[selected] ||= initialReports.map((title, i) => ({
    id:stations[selected].code + '-' + i, title, time:'08:' + String(58-i*2).padStart(2,'0')
  }));
}

function readingPosition() {
  const edge = entries.getBoundingClientRect().top;
  const row = Array.from(entries.children).find(item => item.getBoundingClientRect().bottom > edge + 1);
  return row && {id:row.dataset.id, offset:row.getBoundingClientRect().top - edge};
}

function restoreAnchor(anchor) {
  if (!anchor) { entries.scrollTop = 0; return; }
  const survivor = Array.from(entries.children).find(row => row.dataset.id === anchor.id);
  if (survivor) entries.scrollTop += survivor.getBoundingClientRect().top - entries.getBoundingClientRect().top - anchor.offset;
}

function store() {
  anchors[selected] = readingPosition();
  try { sessionStorage.setItem(sessionKey,JSON.stringify({selected,serial,drafts,books,anchors})); } catch {}
}

function renderRows(anchor, transition=false) {
  const edge = entries.getBoundingClientRect();
  const positions = new Map();
  if (transition && !reduced()) {
    for (const row of entries.children) {
      const box = row.getBoundingClientRect();
      if (box.bottom > edge.top && box.top < edge.bottom) positions.set(row.dataset.id,box.top);
    }
  }
  for (const row of entries.children) for (const effect of row.getAnimations()) effect.cancel();
  const existing = new Map(Array.from(entries.children,row => [row.dataset.id,row]));
  const fragment = document.createDocumentFragment();
  for (const item of currentRows()) {
    let row = existing.get(item.id);
    if (!row) {
      row = document.createElement('li');
      row.dataset.id = item.id;
      const stamp = document.createElement('time');
      stamp.textContent = item.time;
      const title = document.createElement('span');
      title.textContent = item.title;
      row.append(stamp,title);
    }
    fragment.append(row);
  }
  entries.replaceChildren(fragment);
  restoreAnchor(anchor);
  for (const row of entries.children) {
    const before = positions.get(row.dataset.id);
    if (before === undefined || row.dataset.id === anchor?.id) continue;
    const after = row.getBoundingClientRect();
    if (after.bottom < edge.top || after.top > edge.bottom) continue;
    const dy = before-after.top;
    if (Math.abs(dy)>1) animate(row,[{transform:'translateY('+dy+'px)'},{transform:'translateY(0)'}],340);
  }
}

function receiveReports(size) {
  const anchor = entries.scrollTop > 1 ? readingPosition() : null;
  const rows = currentRows();
  // Reconcile the updated report by identity before prepending the incoming group.
  const revised = rows.splice(6,1)[0];
  if (revised) rows.splice(2,0,revised);
  const group = Array.from({length:size},() => {
    const count = ++serial;
    return {id:'arrival-'+count,title:'Watch update '+count+' · '+stations[selected].name,time:'09:00'};
  });
  rows.unshift(...group);
  renderRows(anchor,true);
  animate(entries.firstElementChild,[{background:'#f3d496'},{background:'transparent'}],450);
  byId('status').textContent = size+' reports received for '+stations[selected].name+'.';
  store();
}

function removeReadingRow() {
  const anchor = readingPosition();
  if (!anchor) return;
  const rows = currentRows();
  const index = rows.findIndex(item => item.id === anchor.id);
  const survivor = rows[index+1] || rows[index-1];
  rows.splice(index,1);
  renderRows(survivor && {id:survivor.id,offset:anchor.offset});
  byId('status').textContent = survivor ? 'Reading '+survivor.title+'.' : 'Log is empty.';
  store();
}

function bounded(x) {
  const half = chart.clientWidth / 2;
  return Math.min(1040-half,Math.max(half,x));
}
function paintCamera() {
  const y = chart.clientHeight / 2 - 154;
  world.style.transform = 'translate('+(chart.clientWidth/2-camera)+'px,'+y+'px)';
}
function stopFrame() {
  cancelAnimationFrame(frame);
  frame = 0;
  previousTime = 0;
}
function step(now) {
  frame = 0;
  const dt = previousTime ? Math.min((now-previousTime)/1000,0.05) : 0;
  previousTime = now;
  const dx = camera-target;
  const k = 9;
  const t = (velocity+k*dx)*dt;
  const decay = Math.exp(-k*dt);
  camera = target+(dx+t)*decay;
  velocity = (velocity-k*t)*decay;
  if (Math.abs(camera-target)<0.08 && Math.abs(velocity)<0.7) {
    camera = target;
    velocity = 0;
    previousTime = 0;
  } else frame = requestAnimationFrame(step);
  paintCamera();
}
function travel(x) {
  target = bounded(x);
  if (reduced() || document.hidden) {
    stopFrame();
    camera = target;
    velocity = 0;
    paintCamera();
  } else if (!frame) frame = requestAnimationFrame(step);
}
function endDrag() {
  if (!drag) return;
  const id = drag.id;
  drag = null;
  if (chart.hasPointerCapture(id)) chart.releasePointerCapture(id);
}
chart.addEventListener('pointerdown',e => {
  if (e.target.closest('button') || drag || e.button !== 0) return;
  stopFrame();
  drag = {id:e.pointerId, x:e.clientX, camera, previousTarget:target};
  velocity = 0;
  chart.setPointerCapture(e.pointerId);
});
chart.addEventListener('pointermove',e => {
  if (drag?.id !== e.pointerId) return;
  camera = bounded(drag.camera + drag.x-e.clientX);
  paintCamera();
});
chart.addEventListener('pointerup',e => {
  if (drag?.id !== e.pointerId) return;
  endDrag();
  target = camera;
});
function cancelPan(e) {
  if (!drag || (e && drag.id !== e.pointerId)) return;
  const restore = drag.previousTarget;
  endDrag();
  travel(restore);
}
chart.addEventListener('pointercancel',cancelPan);
chart.addEventListener('lostpointercapture',cancelPan);
byId('west').onclick = () => travel(target-72);
byId('east').onclick = () => travel(target+72);
byId('center').onclick = () => travel(stations[selected].x);

for (const station of stations) {
  const pin = document.createElement('span');
  pin.className = 'pin';
  pin.textContent = station.name;
  pin.style.left = station.x+'px';
  pin.style.top = station.y+'px';
  pins.append(pin);
}

const wait = ms => new Promise(done => setTimeout(done,ms));
let displayedBulletin = null;
async function loadFields() {
  const revision = ++request;
  const station = stations[selected];
  const fail = byId('fail').checked;
  byId('fail').checked = false;
  const bulletin = byId('bulletin');
  if (displayedBulletin !== selected) bulletin.textContent = 'Reading station bulletin…';
  byId('chartState').textContent = 'Loading chart detail…';
  const image = new Image();
  image.src = fail ? 'data:image/png;base64,bm90LXBuZw==' : 'harbor-chart.png';
  const decoded = image.decode().then(() => true,() => false);
  await wait(260);
  if (revision !== request) return;
  bulletin.textContent = station.bulletin;
  displayedBulletin = selected;
  animate(bulletin,[{opacity:.45},{opacity:1}],280);
  await wait(440);
  const ready = await decoded;
  if (revision !== request) return;
  if (ready && !byId('plate').getAttribute('src')) {
    byId('plate').src = image.src;
    animate(byId('plate'),[{opacity:0},{opacity:1}],420);
  }
  byId('chartState').textContent = ready ? station.code+' · survey chart ready' :
    (byId('plate').getAttribute('src') ? 'Chart refresh failed · earlier chart shown' : 'Chart unavailable · station labels available');
}

function selectPort(next, initial=false) {
  if (!initial) store();
  endDrag();
  selected = next;
  visit++;
  const station = stations[next];
  for (const button of byId('ports').children) button.setAttribute('aria-pressed', String(Number(button.dataset.port) === next));
  Array.from(pins.children).forEach((pin,i) => pin.classList.toggle('current',i===next));
  byId('stationName').textContent = station.name;
  byId('callSign').textContent = 'STATION '+station.code;
  byId('status').textContent = 'Log open for '+station.name+'.';
  note.value = drafts[next]?.value || '';
  note.setSelectionRange(drafts[next]?.start || 0,drafts[next]?.end || 0);
  renderRows(anchors[next]);
  if (initial) {camera = target = bounded(station.x);paintCamera();} else travel(station.x);
  loadFields();
  store();
}
byId('ports').onclick = e => {
  const button = e.target.closest('[data-port]');
  if (button) selectPort(Number(button.dataset.port));
};

function rememberDraft() {
  drafts[selected] = {value:note.value,start:note.selectionStart,end:note.selectionEnd};
  store();
}
note.addEventListener('input',rememberDraft);
note.addEventListener('select',rememberDraft);
note.addEventListener('keydown',e => {if (e.key === 'Escape') {e.preventDefault();note.blur();}});
byId('update').onclick = async () => {
  const owningVisit = visit;
  const size = Number(byId('batch').value);
  byId('status').textContent = 'Checking watch reports…';
  await wait(480);
  if (visit === owningVisit) receiveReports(size);
};
byId('remove').onclick = () => { removeReadingRow();byId('options').open = false; };
byId('refresh').onclick = () => { loadFields();byId('options').open = false; };
byId('composer').onsubmit = e => {
  e.preventDefault();
  if (!note.value.trim()) {note.focus();return;}
  const count = ++serial;
  currentRows().unshift({id:'note-'+count,title:note.value.trim(),time:'Note'});
  note.value = '';
  renderRows(null);
  rememberDraft();
  byId('status').textContent = 'Note saved to '+stations[selected].name+'.';
  if (byId('cue').checked && window.AudioContext) {
    audio ||= new AudioContext();
    audio.resume().then(() => {
      const tone = audio.createOscillator();
      const gain = audio.createGain();
      const at = audio.currentTime;
      tone.connect(gain).connect(audio.destination);
      tone.frequency.value = 540;
      gain.gain.setValueAtTime(.055,at);
      gain.gain.exponentialRampToValueAtTime(.001,at+.07);
      tone.start(at);
      tone.stop(at+.075);
    }).catch(() => {});
  }
};
function motionPreference() {
  if (!reduced()) return;
  for (const effect of runningEffects) effect.cancel();
  if (!drag) travel(target);
}
media.addEventListener('change',motionPreference);
byId('reduce').onchange = motionPreference;
function onViewport() {
  const anchor = readingPosition();
  const viewport = window.visualViewport;
  document.documentElement.style.setProperty('--visible',(viewport?.height || innerHeight)+'px');
  if (frame) target = bounded(target);
  else if (!drag) camera = target = bounded(target);
  paintCamera();
  restoreAnchor(anchor);
}
window.visualViewport?.addEventListener('resize',onViewport);
window.addEventListener('resize',onViewport);
document.addEventListener('visibilitychange',() => {
  if (document.hidden) {cancelPan();stopFrame();store();}
  else if (!drag) travel(target);
});
window.addEventListener('pagehide',store);
selectPort(selected,true);
onViewport();
