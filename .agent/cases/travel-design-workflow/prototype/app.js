const page = document.querySelector('#page');
const statusNode = document.querySelector('#status');
const flagKey = 'wayfare:AP124:2026-12-11:0945:seen';
const paths = {
  arrow:'<path d="M4 12h15m-6-6 6 6-6 6"/>',
  back:'<path d="M20 12H5m6-6-6 6 6 6"/>',
  next:'<path d="m9 5 7 7-7 7"/>',
  train:'<rect x="5" y="2" width="14" height="16" rx="4"/><path d="M5 10h14M12 3v7M8 15h1m6 0h1M8 18l-3 4m11-4 3 4M7 20h10"/>',
  hotel:'<path d="M3 20V8m0 7h18v5m0-5v-4a2 2 0 0 0-2-2h-7v6M4 10h5v4H4"/>',
  brand:'<path d="m12 1 10 7v8l-10 7L2 16V8z" fill="#215e59" stroke="none"/><path d="m6 14 5-6 1 6 6-6" stroke="#fff" stroke-width="2"/>'
};
function icon(name){return '<svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linejoin="round" stroke-linecap="round">'+paths[name]+'</svg>'}
function readSeen(){try{return localStorage.getItem(flagKey)==='1'}catch{return false}}
function changeText(){return readSeen()?'Time change seen':'New departure time'}
function pair(label,value){return '<div class="pair"><dt>'+label+'</dt><dd>'+value+'</dd></div>'}
function header(home){return '<header>'+(home?'<div class="brand">'+icon('brand')+'Wayfare</div><span class="topdate">Your itinerary</span>':'<a class="back" href="#trip">'+icon('back')+' Lisbon weekend</a>')+'</header>'}
function trip(){return header(true)+`<div class="gutter">
 <section class="trip-intro"><h1 tabindex="-1">Lisbon weekend</h1><p class="sub">11–13 December 2026 · 2 travellers</p>
 <figure><img class="skyline" src="assets/lisbon.jpg" alt=""></figure></section>
 <section><div class="section-heading"><h2>Up next</h2><span class="minor">Fri, 11 Dec</span></div>
 <div class="rail"><div class="eyeline">${icon('train')} Outbound train · AP 124</div><p class="route">Porto → Lisbon</p><p class="sub">Departs from Porto Campanhã</p>
 <div class="timing"><strong class="time">09:45</strong><span class="earlier">was <s>09:10</s></span></div><p class="change ${readSeen()?'seen':''}">${changeText()} · 35 min later</p>
 <a id="open-train" class="primary" href="#train">View train booking ${icon('arrow')}</a></div></section>
 <section><div class="section-heading"><h2>Later that day</h2></div>
 <a class="row" id="open-hotel" href="#hotel"><img class="thumb" src="assets/courtyard.jpg" alt=""><span><small>Check-in from 15:00</small><b>Casa do Pátio</b><small>Alfama, Lisbon · 2 nights</small></span>${icon('next')}</a></section>
 </div>`}
function train(){const seen=readSeen();return header(false)+`<div class="gutter"><section class="detail-hero">
 <span class="eyeline">${icon('train')} Outbound train · AP 124</span><h1 tabindex="-1">Porto → Lisbon</h1><p class="sub">Friday, 11 December 2026 · Local times</p></section>
 <section class="alert ${seen?'seen':''}"><h2>${seen?'Time change seen':'Departure time changed'}</h2><p>Your train now leaves at <b>09:45</b>, 35 minutes later than the original 09:10 departure.</p>
 <button id="toggle" data-seen="${seen?'0':'1'}" class="${seen?'link-button':'primary'}">${seen?'Mark as unseen':'Mark change as seen'}</button><p id="save-error" role="alert" hidden></p></section>
 <section class="schedule" aria-label="Train schedule"><div class="stop"><span class="minor">Departure</span><strong>09:45 · Porto Campanhã</strong></div>
 <div class="stop"><span class="minor">Arrival</span><strong>12:37 · Lisboa Oriente</strong></div></section>
 <section class="details"><h2>Booking details</h2><dl>${pair('Booking code','F7K29Q')}${pair('Carriage and seats','3 · 21, 22')}${pair('Travellers','Mara Ellis, Sam Ellis')}</dl></section></div>`}
function hotel(){return header(false)+`<figure class="hotel-photo"><img class="courtyard" src="assets/courtyard.jpg" alt="Illustrated blue-tiled façade of Casa do Pátio"></figure><div class="gutter">
 <section class="detail-hero"><span class="eyeline">${icon('hotel')} Hotel reservation</span><h1 tabindex="-1">Casa do Pátio</h1><p class="sub">14 Travessa do Pátio, Alfama, Lisbon</p></section>
 <section class="details"><h2>Your stay</h2><dl>${pair('Check-in','Fri, 11 Dec · From 15:00')}${pair('Check-out','Sun, 13 Dec · By 11:00')}${pair('Room','Courtyard double · 2 nights')}</dl></section>
 <section class="details"><h2>Reservation details</h2><dl>${pair('Confirmation','CP-83642')}${pair('Booked for','Mara Ellis · 2 guests')}</dl></section></div>`}
let last='';
const scrollPositions={};
function currentRoute(){return ['train','hotel'].includes(location.hash.slice(1))?location.hash.slice(1):'trip'}
function render(){
 const current=currentRoute(), before=last;
 if(before) scrollPositions[before]=window.scrollY;
 page.innerHTML=current==='trip'?trip():current==='train'?train():hotel();
 last=current;
 document.title=(current==='trip'?'Lisbon weekend':current==='train'?'Outbound train':'Casa do Pátio')+' · Wayfare';
 const backToRecord=current==='trip'&&['train','hotel'].includes(before);
 if(backToRecord){document.querySelector('#open-'+before).focus({preventScroll:true});window.scrollTo(0,scrollPositions.trip||0)}
 else {window.scrollTo(0,0);if(before)page.querySelector('h1').focus({preventScroll:true})}
}
page.addEventListener('click',event=>{
 const back=event.target.closest('.back');
 if(back && history.state?.fromTrip){event.preventDefault();history.back();return}
 const forward=event.target.closest('#open-train,#open-hotel');
 if(forward && !event.ctrlKey&&!event.metaKey&&!event.shiftKey&&!event.altKey){event.preventDefault();history.pushState({fromTrip:true},'',forward.hash);render();return}
 const toggle=event.target.closest('#toggle');
 if(!toggle || event.detail>1)return;
 const next=toggle.dataset.seen==='1';
 try{
  if(next)localStorage.setItem(flagKey,'1');else localStorage.removeItem(flagKey);
  if(readSeen()!==next)throw Error();
 }catch{
  const error=document.querySelector('#save-error');
  error.hidden=false;error.textContent='Couldn’t save this change on this device. Try again.';return
 }
 page.innerHTML=train();document.querySelector('#toggle').focus({preventScroll:true});
 statusNode.textContent=next?'Time change marked as seen.':'Time change marked as unseen.';
});
addEventListener('hashchange',render);
if('scrollRestoration' in history)history.scrollRestoration='manual';
render();
