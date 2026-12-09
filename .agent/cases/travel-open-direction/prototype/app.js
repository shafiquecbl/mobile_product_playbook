const paths = {
 right:'<path d="m9 5 7 7-7 7"/>', back:'<path d="m15 5-7 7 7 7"/>',
 rail:'<rect x="5" y="3" width="14" height="14" rx="3"/><path d="M5 10h14M12 4v6m-4 7-3 4m11-4 3 4M8 20h8M8 13h1m6 0h1"/>',
 clock:'<circle cx="12" cy="12" r="9"/><path d="M12 6v6l4 2"/>',check:'<path d="m4 12 5 5L20 6"/>'
};
const icon = name => '<svg class="symbol" viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">'+paths[name]+'</svg>';
const storageKey = 'wayfare.demo.lisbon.ic521.2026-06-12.0742.reviewed';
const view = document.querySelector('#view');
const announcement = document.querySelector('#announce');
let reviewed = false;
let origin = 'trip';
let previous = '';
const returnFocus = {};
function syncRead() { try { reviewed = localStorage.getItem(storageKey) === 'yes'; } catch { reviewed = false; } }
function changeLink(label, cls = 'linkrow') {
 return '<a id="open-change" class="'+cls+'" href="#change">'+label+icon('right')+'</a>';
}
function back(to,label) { return '<a class="back" href="#'+to+'" data-back>'+icon('back')+label+'</a>'; }
function details(rows) { return '<dl class="ref">'+rows.map(([label,value])=>'<div><dt>'+label+'</dt><dd>'+value+'</dd></div>').join('')+'</dl>'; }
function trip() {
 return `<section class="trip"><div><p class="label">Portugal</p><h1 tabindex="-1">Lisbon</h1><p>12–14 June 2026</p></div>
 <div class="stamp" aria-hidden="true"><img src="assets/lisbon.jpg" alt=""><span>Lisboa · PT</span></div></section>
 <section aria-labelledby="next"><div class="sectionhead"><h2 id="next">Up next</h2><span class="day">Friday, 12 June</span></div>
 <article class="ticket"><div class="ticketbar"><span class="kicker">${icon('rail')} Outbound train</span><span class="service">IC 521</span></div>
 <div class="ticketdata"><p class="journey">Porto <span class="arrow" aria-label="to">→</span> Lisbon</p><p class="stationline">Campanhã to Santa Apolónia</p>
 <div class="clocks"><time class="time" aria-label="New departure 09:45">09:45</time><p class="old">Previously <s>09:10</s></p></div>
 ${changeLink(reviewed?'Change reviewed':'Review time change','changeLink')}</div>
 <a id="open-rail" class="ticketfoot" href="#rail">View train booking ${icon('right')}</a></article></section>
 <section class="later" aria-labelledby="later"><div class="sectionhead"><h2 id="later">Later today</h2></div>
 <a class="record" id="open-stay" href="#stay"><span class="rtime">15:00</span><span><span class="rtitle">Casa do Miradouro</span><span class="sub">Hotel check-in · 2 nights</span></span>${icon('right')}</a></section>
 <p class="footer">All times local to Portugal.</p>`;
}
function rail() {
 return `${back('trip','Lisbon itinerary')}<div class="detailhead"><p class="label">Rail booking · IC 521</p><h1 tabindex="-1">Porto to Lisbon</h1><p>Friday, 12 June 2026</p></div>
 <div class="route" aria-label="Train journey"><div class="stop"><time>09:45</time><i class="dot first"></i><div><b>Porto Campanhã</b><small>Departure</small></div></div>
 <div class="stop"><time>12:55</time><i class="dot"></i><div><b>Lisboa Santa Apolónia</b><small>Arrival</small></div></div></div>
 ${details([['Booking reference','Q7L4KD'],['Passenger','Inês Martins'],['Coach / seat','3 / 42A'],['Class','Standard']])}
 ${changeLink(reviewed?'Departure change · reviewed':'Review departure change')}<p class="footer">All times local to Portugal.</p>`;
}
function stay() {
 return `${back('trip','Lisbon itinerary')}<div class="detailhead"><p class="label">Hotel reservation</p><h1 tabindex="-1">Casa do Miradouro</h1><p>Travessa da Amendoeira 18, Lisboa</p></div>
 <section class="stay"><span class="label">Check-in from</span><div class="large">15:00 · Fri, 12 June</div><p>Check out by 11:00 on Sunday, 14 June.</p></section>
 ${details([['Confirmation','CM-4827'],['Guest','Inês Martins'],['Room','Courtyard double'],['Stay','2 nights']])}<p class="footer">All times local to Portugal.</p>`;
}
function change() {
 return `${back(origin,origin==='rail'?'Train booking':'Lisbon itinerary')}<div class="detailhead"><p class="label">IC 521 · Friday, 12 June</p><h1 tabindex="-1">Departure change</h1><p>Porto Campanhã to Lisboa Santa Apolónia</p></div>
 <div class="swap"><div><small>Previous time</small><s>09:10</s></div><span aria-hidden="true" class="arrow">→</span><div><small>New departure</small><strong>09:45</strong></div></div>
 <div class="statusrow" id="review-status" tabindex="-1">${icon(reviewed?'check':'clock')}<div><strong>${reviewed?'Reviewed':'35 minutes later'}</strong><p class="sub">${reviewed?'You have seen the new departure time.':'The new time is already in your itinerary.'}</p>
 ${reviewed?'<button id="toggle-review" class="undo">Mark as unread</button>':''}</div></div>
 ${details([['Update received','12 June · 07:42'],['Booking reference','Q7L4KD']])}
 ${reviewed?'':'<button id="toggle-review" class="cta">Mark as reviewed</button>'}<p id="save-error" role="alert" class="error"></p>`;
}
const screens = {trip,rail,stay,change};
function current() { const name=location.hash.slice(1);return Object.hasOwn(screens,name)?name:'trip'; }
function render({focus=true}={}) {
 const route=current();
 origin=route==='change' && history.state?.origin==='rail'?'rail':'trip';
 view.innerHTML=screens[route]();
 document.title=view.querySelector('h1').textContent+' · Wayfare';
 const parentRoute=previous==='change'?(route==='rail'||route==='trip'):route==='trip';
 if(focus){
   const target=parentRoute && returnFocus[route] && document.getElementById(returnFocus[route]);
   (target||view.querySelector('h1')).focus({preventScroll:true});
 }
 window.scrollTo(0,0);
 if(focus && document.activeElement?.id && document.activeElement.getBoundingClientRect().bottom>innerHeight) document.activeElement.scrollIntoView({block:'center'});
 previous=route;
}
view.addEventListener('click', event=>{
 const a=event.target.closest('a');
 if(a && !event.metaKey && !event.ctrlKey && !event.shiftKey && !event.altKey){
   event.preventDefault();
   const route=current();
   if(a.hasAttribute('data-back') && history.state?.origin===a.hash.slice(1)){history.back();return;}
   if(a.id) returnFocus[route]=a.id;
   history.pushState({origin:route},'',a.hash);render();return;
 }
 if(event.target.id!=='toggle-review') return;
 try{
   if(reviewed) localStorage.removeItem(storageKey); else localStorage.setItem(storageKey,'yes');
 }catch{
   document.querySelector('#save-error').textContent='This browser could not save your review. Allow local storage, then try again.';return;
 }
 syncRead();view.innerHTML=change();document.getElementById('review-status').focus();
 announcement.textContent=reviewed?'Departure change marked as reviewed.':'Departure change marked as unread.';
});
window.addEventListener('popstate',()=>{syncRead();render()});
window.addEventListener('pageshow',()=>{syncRead();render({focus:false})});
window.addEventListener('storage',()=>{syncRead();render({focus:false})});
syncRead();render({focus:false});
