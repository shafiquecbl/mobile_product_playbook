'use strict';

const editions = [
  ['Fold Study', 'Paper structure', 'A sequence of alternating folds turns one sheet into a staircase of light and shadow.', 'steps', '#d65e39', '#2a251e'],
  ['Quiet Orbit', 'Circular forms', 'Offset rings are cropped at the page edge. Their missing arcs continue beyond the binding.', 'orbits', '#c8d3a9', '#27493a'],
  ['Night Index', 'Print register', 'A study of narrow gaps between printed bands, composed for the deepest ink in the collection.', 'aperture', '#282d3c', '#f7cd77'],
  ['Room Tone', 'Positive space', 'An open circle crosses a field of squares. Four quarters of the same page reverse figure and ground.', 'blocks', '#d7bad2', '#483345'],
  ['Parallel Lines', 'Rhythmic form', 'An angled set of ruled lines shifts direction as the spread is opened and flattened.', 'steps', '#acc7db', '#27394e'],
  ['After Sun', 'Light and shade', 'Two arcs describe the remaining shape of the sun below a low printed horizon.', 'orbits', '#edc87d', '#6d351c'],
  ['Half Step', 'Offset printing', 'Successive strips are set a fraction apart, leaving the impression of a shifted registration plate.', 'aperture', '#b4c5a7', '#354a36'],
  ['Open Plan', 'Spatial rhythm', 'A circle and four rooms occupy a shared frame. The eye can choose which shape comes first.', 'blocks', '#c8583d', '#fce4b6']
];

const byId = id => document.getElementById(id);
const archive = byId('archive');
const detail = byId('detail');
const stage = byId('stage');
const overlay = byId('overlay');
const reduce = byId('reduce');
const systemMotion = matchMedia('(prefers-reduced-motion: reduce)');
const reduceMotion = () => systemMotion.matches || reduce.checked;
const issue = index => String(index + 1).padStart(2, '0');
const clamp = n => Math.max(0, Math.min(1, n));
const detailHint = 'Drag the page to the right to preview the archive. Move back before release to stay, or tap Archive.';

function cover(index) {
  const [name, , , pattern, paper, ink] = editions[index];
  const el = document.createElement('span');
  el.className = 'cover';
  el.setAttribute('aria-hidden', 'true');
  el.style.setProperty('--paper', paper);
  el.style.setProperty('--ink', ink);
  el.innerHTML = '<span class="design"></span><span class="cover-name"></span><span class="imprint"></span>';
  el.querySelector('.design').classList.add(pattern);
  el.querySelector('.cover-name').textContent = name;
  el.querySelector('.imprint').textContent = 'MP / ' + issue(index);
  return el;
}

const cards = editions.map(([name, category], index) => {
  const card = document.createElement('button');
  card.type = 'button';
  card.className = 'card';
  card.dataset.edition = issue(index);
  card.innerHTML = '<span class="card-meta"><span class="edition-title"></span><span class="catalog-line"><span></span><span></span></span></span>';
  card.querySelector('.edition-title').textContent = name;
  card.querySelector('.catalog-line').firstElementChild.textContent = category;
  card.querySelector('.catalog-line').lastElementChild.textContent = '№ ' + issue(index);
  card.prepend(cover(index));
  card.addEventListener('click', () => {
    history.pushState({ edition: index }, '', '#edition-' + issue(index));
    openEdition(index);
  });
  byId('grid').append(card);
  return card;
});

const intro = archive.querySelector('.intro');
const back = byId('back');
const notes = byId('description');
const title = byId('detailTitle');
const mix = (a, b, p) => a + (b - a) * p;
function phase(p, start, end) {
  const t = clamp((p - start) / (end - start));
  return t * t * (3 - 2 * t);
}

let selection = -1;
let progress = 0; // Archive = 0, detail = 1. Timed and pointer input share this playhead.
let destination = 0;
let frame = 0;
let flight;
let drag;
let backPending = false;

function endpoint(node, origin) {
  const rect = node.getBoundingClientRect();
  const style = getComputedStyle(node);
  return { x: rect.x - origin.x, y: rect.y - origin.y, w: rect.width, h: rect.height,
    size: parseFloat(style.fontSize), leading: parseFloat(style.lineHeight), tracking: parseFloat(style.letterSpacing) || 0 };
}

function prepareFlight() {
  if (flight || reduceMotion() || selection < 0) return;
  const card = cards[selection];
  const bounds = stage.getBoundingClientRect();
  const mount = byId('mount');
  const line = card.querySelector('.catalog-line');
  const parts = [
    ['cover', card.querySelector('.cover'), mount.firstElementChild],
    ['title', card.querySelector('.edition-title'), title],
    ['category', line.firstElementChild, byId('category')],
    ['issue', line.lastElementChild, byId('editionNo')]
  ];
  const plate = document.createElement('span');
  plate.className = 'plate';
  const captionPaper = document.createElement('span');
  captionPaper.className = 'caption-paper';
  overlay.append(plate, captionPaper);
  const mountEnd = endpoint(mount, bounds);
  const tracks = parts.map(([role, source, target]) => {
    const proxy = role === 'cover' ? cover(selection) : document.createElement('span');
    if (role !== 'cover') {
      proxy.className = 'flying-label flying-' + role;
      proxy.textContent = target.textContent;
    }
    proxy.dataset.part = role;
    overlay.append(proxy);
    source.setAttribute('data-shared-hidden', '');
    target.setAttribute('data-shared-hidden', '');
    return { role, source, target, proxy, from: endpoint(source, bounds), to: endpoint(target, bounds) };
  });
  const neighbors = cards.filter(other => other !== card).map(node => ({
    node, caption: node.querySelector('.card-meta'), side: Number(node.dataset.edition) % 2 ? -1 : 1
  }));
  flight = { tracks, plate, captionPaper, mountEnd, neighbors };
  stage.classList.add('is-moving');
  draw(progress);
}

function clearFlight() {
  if (!flight) return;
  for (const { source, target } of flight.tracks) {
    source.removeAttribute('data-shared-hidden');
    target.removeAttribute('data-shared-hidden');
  }
  for (const node of [...flight.neighbors.flatMap(({node, caption}) => [node, caption]), intro, back, notes]) {
    node.style.removeProperty('opacity');
    node.style.removeProperty('transform');
  }
  stage.classList.remove('is-moving');
  overlay.replaceChildren();
  flight = null;
}

function place(node, x, y) {
  node.style.transform = 'translate(' + x + 'px, ' + y + 'px)';
}

function draw(value) {
  progress = clamp(value);
  if (!flight) return;
  const p = progress;
  // Keep the letterforms upright and optically spaced at every actual rendered size.
  for (const { role, proxy, from, to } of flight.tracks) {
    place(proxy, mix(from.x, to.x, p), mix(from.y, to.y, p));
    if (role === 'cover') {
      proxy.style.width = mix(from.w, to.w, p) + 'px';
    } else {
      proxy.style.fontSize = mix(from.size, to.size, p) + 'px';
      proxy.style.lineHeight = mix(from.leading, to.leading, p) + 'px';
      proxy.style.letterSpacing = mix(from.tracking, to.tracking, p) + 'px';
    }
  }
  const start = flight.tracks[0].from;
  const end = flight.mountEnd;
  place(flight.plate, mix(start.x, end.x, p), mix(start.y, end.y, p));
  flight.plate.style.width = mix(start.w, end.w, p) + 'px';
  flight.plate.style.height = mix(start.h, end.h, p) + 'px';
  flight.plate.style.opacity = phase(p, .10, .66);

  // Paper follows the caption across the adjoining column, keeping text clear of passing art.
  const [, heading, , number] = flight.tracks;
  const captionX = mix(heading.from.x, heading.to.x, p);
  const captionY = mix(heading.from.y, heading.to.y, p);
  const captionRight = mix(number.from.x + number.from.w, number.to.x + number.to.w, p);
  const captionBottom = mix(number.from.y + number.from.h, number.to.y + number.to.h, p);
  place(flight.captionPaper, captionX - 2, captionY - 1);
  flight.captionPaper.style.width = (captionRight - captionX + 4) + 'px';
  flight.captionPaper.style.height = (captionBottom - captionY + 2) + 'px';

  const retreat = phase(p, 0, .43);
  const captionRetreat = phase(p, 0, .22);
  for (const {node, caption, side} of flight.neighbors) {
    node.style.opacity = 1 - retreat;
    caption.style.opacity = 1 - captionRetreat;
    place(node, side * retreat * 10, 0);
  }
  intro.style.opacity = 1 - retreat;
  const controls = phase(p, .39, .85);
  back.style.opacity = controls;
  place(back, 0, -6 * (1 - controls));
  const reveal = phase(p, .60, 1);
  notes.style.opacity = reveal;
  place(notes, 0, 12 * (1 - reveal));
}

function land(target) {
  cancelAnimationFrame(frame);
  frame = 0;
  draw(target);
  clearFlight();
  detail.hidden = detail.inert = target === 0;
  archive.inert = target === 1;
  byId('hint').textContent = target ? detailHint : 'Scroll the archive and open a cover.';
  if (target) {
    if (document.activeElement === document.body || archive.contains(document.activeElement)) {
      title.focus({ preventScroll: true });
    }
  } else if (selection >= 0) {
    cards[selection].focus({ preventScroll: true });
    byId('status').textContent = 'Returned to ' + editions[selection][0] + ' in the archive.';
  }
}

function settle(target) {
  destination = target;
  cancelAnimationFrame(frame);
  if (reduceMotion() || document.hidden || Math.abs(target - progress) < .0001) {
    land(target);
    return;
  }
  prepareFlight();
  const start = progress;
  const begin = performance.now();
  const duration = Math.max(100, 525 * Math.sqrt(Math.abs(target - start)));
  function tick(now) {
    const t = clamp((now - begin) / duration);
    draw(mix(start, target, phase(t, 0, 1)));
    if (t < 1) frame = requestAnimationFrame(tick);
    else land(target);
  }
  frame = requestAnimationFrame(tick);
}

function openEdition(index, direct = false) {
  if (!detail.hidden && selection === index) {
    settle(1);
    return;
  }
  cancelAnimationFrame(frame);
  clearFlight();
  selection = index;
  progress = direct ? 1 : 0;
  const [name, category, description] = editions[index];
  byId('mount').replaceChildren(cover(index));
  title.textContent = name;
  byId('category').textContent = category;
  notes.textContent = description;
  byId('editionNo').textContent = '№ ' + issue(index);
  detail.inert = detail.hidden = false;
  archive.inert = true;
  detail.scrollTop = 0;
  if (direct) {
    const card = cards[index].getBoundingClientRect();
    const shelf = archive.getBoundingClientRect();
    archive.scrollTop += card.y - shelf.y - Math.max(0, (shelf.height - card.height) / 2);
  }
  title.focus({ preventScroll: true });
  byId('status').textContent = '';
  byId('hint').textContent = detailHint;
  settle(1);
}

function returnToArchive() {
  if (backPending || detail.hidden) return;
  drag = null;
  if (history.state?.edition === selection) {
    backPending = true;
    history.back();
  } else {
    history.replaceState(null, '', location.pathname + location.search);
    settle(0);
  }
}

function routeIndex() {
  const match = /^#edition-(\d{2})$/.exec(location.hash);
  return match ? editions.findIndex((_, index) => issue(index) === match[1]) : -1;
}
addEventListener('popstate', () => {
  drag = null;
  backPending = false;
  const index = routeIndex();
  if (index < 0) settle(0);
  else openEdition(index);
});
back.addEventListener('click', returnToArchive);
document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && !detail.hidden && destination === 1) {
    if (drag?.active) { drag = null; settle(1); }
    else returnToArchive();
  }
});

detail.addEventListener('pointerdown', event => {
  if (!event.isPrimary || event.button !== 0 || event.target.closest('button') || backPending || destination !== 1) return;
  drag = { id: event.pointerId, x: event.clientX, y: event.clientY, active: false, distance: 0 };
});

detail.addEventListener('pointermove', event => {
  if (!drag || drag.id !== event.pointerId) return;
  const dx = event.clientX - drag.x;
  const dy = event.clientY - drag.y;
  if (!drag.active) {
    if (Math.abs(dy) > 8 && Math.abs(dy) > Math.abs(dx)) { drag = null; return; }
    if (dx < 8 || dx < Math.abs(dy)) return;
    drag.active = true;
    drag.origin = progress;
    detail.setPointerCapture(event.pointerId);
    cancelAnimationFrame(frame);
    frame = 0;
    prepareFlight();
  }
  drag.distance = clamp((dx - 8) / (stage.clientWidth * .68));
  if (!reduceMotion()) draw(Math.max(0, drag.origin - drag.distance));
  byId('hint').textContent = drag.distance >= .5 ? 'Release to return to the archive.' : 'Release to stay on this edition.';
});

function endDrag(event) {
  if (event.type === 'lostpointercapture' && event.target !== detail) return;
  if (!drag || drag.id !== event.pointerId) return;
  const { active, distance } = drag;
  drag = null;
  if (!active) return;
  if (event.type === 'pointerup' && distance >= .5) returnToArchive();
  else settle(1);
}
for (const type of ['pointerup', 'pointercancel', 'lostpointercapture']) detail.addEventListener(type, endDrag);

function settleOnChange() {
  drag = null;
  if (!detail.hidden) land(destination);
}
systemMotion.addEventListener('change', () => {
  reduce.checked = systemMotion.matches;
  reduce.disabled = systemMotion.matches;
  settleOnChange();
});
reduce.checked = reduce.disabled = systemMotion.matches;
reduce.addEventListener('change', settleOnChange);
document.addEventListener('visibilitychange', () => { if (document.hidden) settleOnChange(); });
window.addEventListener('resize', settleOnChange);
if (routeIndex() >= 0) openEdition(routeIndex(), true);
