const p=new URLSearchParams(location.search),root=document.querySelector('#root'),by=id=>document.getElementById(id);
const url=(state,mode,size)=>`?screen=${state}&mode=${mode}&size=${size}`;
const mast='<div class="mast"><span>Mobile design system</span><span>Math Solver AI</span></div><h1 class="editorial">Activity history</h1>';
const plates=[
['History in light','Light · default','list','light','normal','Each title starts on the same edge. Color and symbol identify the tool within each row.'],
['History in dark','Dark · default','list','dark','normal','The seven entries use one card surface. Secondary ink separates metadata from the title.'],
['Delete one item','Light · confirmation','delete','light','normal','Name the item and both collections. Cancel and Delete item receive equal space.'],
['A search with no matches','Light · filtered','filtered','light','normal','Keep the query visible. Clear search restores the entries and returns focus to the search field.'],
['An empty history','Dark · first use','empty','dark','normal','With no records to search, offer the first task. Type a question opens the editor handoff.'],
['Enlarged confirmation','Dark · 200% text','delete','dark','large','Stack the two actions at equal height. The dialog scrolls when content exceeds the available height.']
];
function board(){
 root.className='board';
 root.innerHTML=mast+'<p class="lead">Find a previous activity, recover from an empty search, or remove one item.</p><div class="boardgrid">'+plates.map(([title,tag,state,mode,size,note])=>`<figure class="plate"><div class="platehead"><strong>${title}</strong><span>${tag}</span></div><iframe title="${title}" src="${url(state,mode,size)}"></iframe><figcaption>${note}</figcaption></figure>`).join('')+'</div>';
}
function studio(){
 root.className='studio';
 const select=(id,label,options)=>`<label>${label}<select id="${id}">${options.map(([v,l])=>`<option value="${v}">${l}</option>`).join('')}</select></label>`;
 root.innerHTML=mast+'<p class="lead">Search the source fixture, switch collections, or review a deletion.</p><div class="workbench"><div class="tools">'+
 select('start','Starting state',[['list','History list'],['filtered','No matching items'],['empty','No activity yet'],['delete','Delete confirmation'],['saved','Saved items']])+select('mode','Appearance',[['light','Light'],['dark','Dark']])+select('scale','Text size',[['normal','100%'],['large','200%']])+
 '<button class="reset" id="reset">Reset example</button><p class="note">Changes apply only to this example. Changing a review setting reloads the chosen fixture.</p><a href="?board">View all six states</a></div><iframe id="device" title="Interactive activity history specimen"></iframe></div>';
 const refresh=()=>by('device').src=url(by('start').value,by('mode').value,by('scale').value);
 root.querySelectorAll('select').forEach(el=>el.onchange=refresh);by('reset').onclick=refresh;refresh();
}
const paths={
 back:'M20 12H4m7-7-7 7 7 7',history:'M3.5 10a8.5 8.5 0 1 1 .8 6M3 4v6h6m3-4v6l4 2',
 saved:'M6 4a1.5 1.5 0 0 1 1.5-1.5h9A1.5 1.5 0 0 1 18 4v17l-6-3.5L6 21z',
 search:'M16.5 10a6.5 6.5 0 1 1-13 0 6.5 6.5 0 0 1 13 0Zm-1.5 5 6 6',close:'m6 6 12 12M18 6 6 18',
 math:'m2 14 3-2 3 7L20 3',writing:'M13 4H6a3 3 0 0 0-3 3v11a3 3 0 0 0 3 3h11a3 3 0 0 0 3-3v-6m-11 3 1-4 9-9 3 3-9 9-4 1Z',
 summary:'M5 3h13a2 2 0 0 1 2 2v10l-6 6H6a2 2 0 0 1-2-2V5a2 2 0 0 1 1-2Zm9 18v-4a2 2 0 0 1 2-2h4M8 8h8m-8 4h5',
 mock:'M9 4H6a1 1 0 0 0-1 1v15h14V5a1 1 0 0 0-1-1h-3M9 2h6v4H9zM9 11h6m-6 4h4',quiz:'m2 6 2 2 3-4m3 3h11M2 16l2 2 3-4m3 3h11',
 trash:'M3 6h18M9 6V4a1.5 1.5 0 0 1 1.5-1.5h3A1.5 1.5 0 0 1 15 4v2m-10 0 1 14a1.5 1.5 0 0 0 1.5 1.5h9A1.5 1.5 0 0 0 18 20l1-14M10 10v7m4-7v7'
};
const icon=n=>`<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="${paths[n]}"/></svg>`;
const fixture=[
 ['math','2x + 3 = 11','Math · x = 4'],['writing','Review of Bead Counting Draft','Draft review'],
 ['summary','Factoring Quadratic Equations','Detailed summary'],['summary','Class Observation Summary','Detailed summary'],
 ['summary','Block Counting Trials','Short summary'],['mock','Tray Study Assessment','Mock Test · Questions: 1'],['quiz','Algebra Practice','Quiz · Questions: 1']
].map(([kind,title,meta],id)=>({id,kind,title,meta,saved:id===0}));
function phone(){
 const html=document.documentElement;html.className='phone';html.dataset.mode=p.get('mode')==='dark'?'dark':'light';html.dataset.size=p.get('size')==='large'?'large':'normal';
 const start=p.get('screen');let entries=start==='empty'?[]:fixture.map(i=>({...i}));
 let saved=start==='saved',query=start==='filtered'?'calculus':'',removed=null,dialogAction,returnTo,routeFocus;
 root.className='app';const announce=message=>by('status').textContent=message;
 function render(){
  routeFocus=null;
  root.innerHTML=`<div class="top"><button class="iconbtn back" aria-label="Back">${icon('back')}</button><h1>Activity history</h1><button class="clear" id="clearAll">Clear all</button></div>
  <div class="segments" role="group" aria-label="Activity collection"><button id="history" aria-pressed="${!saved}">${icon('history')}<span class="segname">History</span></button><button id="saved" aria-pressed="${saved}">${icon('saved')}<span class="segname">Saved</span></button></div>
  <div class="field" id="field">${icon('search')}<input id="query" aria-label="Search history" placeholder="Search history" autocomplete="off"><button id="erase" class="iconbtn" aria-label="Clear search field">${icon('close')}</button></div>
  <div id="notice"></div><div id="result"></div><span class="visually-hidden" id="status" role="status"></span>
  <dialog id="modal" aria-labelledby="dialogTitle" aria-describedby="dialogText"><img src="assets/clear_history.webp" alt=""><h2 id="dialogTitle"></h2><p id="dialogText"></p><div class="decisions"><button id="cancel" class="cancel" autofocus>Cancel</button><button id="accept" class="danger"></button></div></dialog>`;
  by('query').value=query;
  root.querySelector('.back').onclick=()=>destination('Profile',null,'.back');
  by('query').oninput=e=>{query=e.target.value;list()};
  by('query').onkeydown=e=>{if(e.key==='Escape'&&query){e.preventDefault();clearSearch()}};
  by('erase').onclick=clearSearch;by('clearAll').onclick=()=>ask(null);
  for(const key of ['history','saved'])by(key).onclick=()=>{saved=key==='saved';render();by(key).focus()};
  by('cancel').onclick=()=>by('modal').close('cancel');by('accept').onclick=()=>by('modal').close('accept');
  by('modal').onclose=()=>{if(by('modal').returnValue==='accept')dialogAction();else document.querySelector(returnTo)?.focus()};
  by('modal').onkeydown=e=>{
   if(e.key!=='Tab')return;
   if(e.shiftKey&&document.activeElement===by('cancel')){e.preventDefault();by('accept').focus()}
   else if(!e.shiftKey&&document.activeElement===by('accept')){e.preventDefault();by('cancel').focus()}
  };
  list();notice();
 }
 function clearSearch(){query='';by('query').value='';list();by('query').focus()}
 function list(){
  const segment=entries.filter(i=>!saved||i.saved),term=query.trim().toLowerCase(),matches=segment.filter(i=>i.title.toLowerCase().includes(term));
  by('field').hidden=!segment.length;by('erase').hidden=!query;by('clearAll').hidden=!entries.length;
  if(matches.length){
   by('result').innerHTML=`<h2 class="day">Today</h2><div class="rows">${matches.map(i=>`<div class="row"><button class="openrow" id="open-${i.id}"><span class="badge ${i.kind}">${icon(i.kind)}</span><span><span class="title">${i.title}</span><span class="meta">${i.meta}</span></span></button><button class="iconbtn trailing" id="action-${i.id}" aria-label="${saved?'Remove saved solution':'Delete'} ${i.title}">${icon(saved?'saved':'trash')}</button></div>`).join('')}</div>`;
   for(const i of matches){by('open-'+i.id).onclick=()=>destination(i.title,i,'#open-'+i.id);
    by('action-'+i.id).onclick=()=>{if(saved){i.saved=false;list();(root.querySelector('.trailing')||by('recovery')).focus();announce('Removed saved solution')}else ask(i)}
   }announce(matches.length+' matching '+(matches.length===1?'item':'items'));return;
  }
  const filtered=Boolean(term&&segment.length),art=filtered?'search':saved?'saved':'history';
  const heading=filtered?'No matching items':saved?'No saved solutions yet':'No activity yet';
  const hint=filtered?'Try another question or deck title.':saved?'Bookmark a solution to keep it here.':'Solve a question or create a flashcard deck to find it here.';
  const canView=saved&&entries.length>0,action=filtered?'Clear search':canView?'View history':'Type a question';
  by('result').innerHTML=`<section class="empty ${filtered?'filtered':''}"><img src="assets/${art}.webp" alt=""><h2>${heading}</h2><p>${hint}</p><button id="recovery" class="${filtered?'clearsearch':canView?'secondary':'primary'}">${action}</button></section>`;
  by('recovery').onclick=()=>{if(filtered)clearSearch();else if(canView){query='';saved=false;render();by('history').focus()}else destination(action,null,'#recovery')};announce(heading);
 }
 function ask(item){
  returnTo=item?'#action-'+item.id:'#clearAll';
  by('dialogTitle').textContent=item?'Delete this item?':'Clear activity history?';
  by('dialogText').textContent=item?`“${item.title}” will be removed from History and Saved on this device.`:'All activity, including saved items, will be deleted from this device. This can’t be undone.';
  by('accept').textContent=item?'Delete item':'Clear all';
  dialogAction=()=>{
   if(item){removed={item,index:entries.indexOf(item)};entries=entries.filter(i=>i!==item)}else{entries=[];removed=null;query=''}
   render();if(item){by('undo').focus();announce('Deleted '+item.title)}else{by('recovery').focus();announce('No activity yet')}
  };
  by('modal').returnValue='';by('modal').showModal();by('cancel').focus({preventScroll:true});
 }
 function notice(){
  if(!removed)return;
  by('notice').innerHTML='<div class="snack"><span></span><button id="undo" class="undo">Undo</button></div>';
  by('notice').querySelector('span').textContent='Deleted '+removed.item.title;
  by('undo').onclick=()=>{const {item,index}=removed;entries.splice(index,0,item);removed=null;render();(by('open-'+item.id)||by('history')).focus();announce('Restored '+item.title)};
 }
 function destination(title,item,selector){
  routeFocus=selector;root.innerHTML=`<div class="top"><button class="iconbtn back" aria-label="Back to activity history">${icon('back')}</button><h1 tabindex="-1">${title}</h1></div><div class="destination"></div>`;
  const panel=root.querySelector('.destination');
  if(title==='Type a question'){panel.innerHTML='<textarea aria-label="Type a question" placeholder="Type or paste your question"></textarea>';panel.querySelector('textarea').focus()}
  else if(item){panel.textContent=item.meta;root.querySelector('h1').focus()}
  else{panel.innerHTML='<button class="clear" id="return">Activity history</button>';by('return').onclick=returnHistory;root.querySelector('h1').focus()}
  root.querySelector('.back').onclick=returnHistory;window.scrollTo(0,0);
 }
 function returnHistory(){const selector=routeFocus;render();document.querySelector(selector)?.focus()}
 document.addEventListener('keydown',e=>{if(e.key==='Escape'&&routeFocus)returnHistory()});
 render();if(start==='delete')ask(entries[0]);
}
if(p.has('screen'))phone();else if(p.has('board'))board();else studio();
