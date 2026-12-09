const get = id => document.getElementById(id);
const phone = document.querySelector('.phone');
const action = get('action');
const bar = get('meter');
const systemMotion = matchMedia('(prefers-reduced-motion: reduce)');
const sampleRate = 24000;
const seconds = 8;
const waveFile = new Uint8Array(44 + seconds * sampleRate * 2);
const header = new DataView(waveFile.buffer);
function ascii(offset, value) {
  [...value].forEach((letter, i) => header.setUint8(offset + i, letter.charCodeAt(0)));
}
ascii(0,'RIFF'); header.setUint32(4,waveFile.length - 8,true); ascii(8,'WAVE');
ascii(12,'fmt '); header.setUint32(16,16,true); header.setUint16(20,1,true);
header.setUint16(22,1,true); header.setUint32(24,sampleRate,true);
header.setUint32(28,sampleRate*2,true); header.setUint16(32,2,true);
header.setUint16(34,16,true); ascii(36,'data'); header.setUint32(40,waveFile.length-44,true);
const frames = (waveFile.length - 44) / 2;
const peaks = new Float32Array(92);
for(let f=0; f<frames; f++) {
  const t=f/sampleRate;
  const envelope=.16+.67*Math.pow((1+Math.sin(t*3.5))/2,2)+.12*Math.sin(17*t);
  const amplitude=envelope*(.6*Math.sin(t*1380)+.3*Math.sin(t*2390));
  header.setInt16(44+f*2,Math.round(32766*amplitude),true);
  const i=Math.floor(f*peaks.length/frames);
  peaks[i]=Math.max(peaks[i],Math.abs(amplitude));
}
function drawWave(){
  const canvas=get('wave'), rect=canvas.getBoundingClientRect(), ratio=devicePixelRatio||1;
  canvas.width=Math.round(rect.width*ratio); canvas.height=Math.round(rect.height*ratio);
  const ctx=canvas.getContext('2d'); ctx.scale(ratio,ratio);
  ctx.lineCap='round'; ctx.lineWidth=Math.min(2,rect.width/peaks.length*.6);
  peaks.forEach((peak,i)=>{
    const x=(i+.5)*rect.width/peaks.length, h=Math.max(1,peak*rect.height*.49);
    ctx.beginPath();ctx.strokeStyle=i%5===0?'#e4f8bb':'#a7d5ab';
    ctx.moveTo(x,rect.height/2-h);ctx.lineTo(x,rect.height/2+h);ctx.stroke();
  });
}
new ResizeObserver(drawWave).observe(get('wave'));
let refined=true, timer=null, bytesCopied=0, destination=null, state='ready', feedback;
const labels={
  ready:['Ready to copy','Copy recording','↑'],
  copying:['Copying recording','Cancel transfer','×'],
  failed:['Transfer interrupted','Resume transfer','↻'],
  canceled:['Transfer canceled','Start again','↑'],
  done:['Copy complete','Copy again','↻']
};
function motion(){
  const smooth=refined && !systemMotion.matches && !get('reduced').checked;
  document.body.classList.toggle('smooth',smooth);
  if(!smooth)feedback?.cancel();
}
get('reduced').checked=systemMotion.matches;
systemMotion.addEventListener('change',motion);
get('reduced').onchange=motion;
function selectMode(value){
  refined=value;get('refined').setAttribute('aria-pressed',String(value));
  get('baseline').setAttribute('aria-pressed',String(!value));motion();
}
get('baseline').onclick=()=>selectMode(false);
get('refined').onclick=()=>selectMode(true);
selectMode(true);
function progress(){
  const percent=Math.floor(100*bytesCopied/waveFile.length);
  bar.setAttribute('aria-valuenow',String(percent));bar.firstElementChild.style.transform='scaleX('+bytesCopied/waveFile.length+')';
  get('percent').textContent=percent+'%';
  const amount=Math.floor(bytesCopied/1000)+' of '+Math.floor(waveFile.length/1000)+' KB';
  get('detail').textContent=state==='failed'?amount+' kept for resuming':state==='canceled'?'Partial copy discarded':amount+' copied';
}
function display(next){
  const previous=state;state=next;phone.dataset.state=next;
  const [status,button,symbol]=labels[next];
  get('status').textContent=status;action.firstChild.nodeValue=button+' ';action.lastElementChild.textContent=symbol;
  get('interrupt').disabled=next!=='copying';
  get('announce').textContent=status;progress();
  if(previous!==next && document.body.classList.contains('smooth')){
    feedback?.cancel();
    feedback=get('status').animate([{opacity:.65,transform:'translateY(2px)'},{opacity:1,transform:'none'}],{duration:145,easing:'ease-out'});
  }
}
function halt(){clearInterval(timer);timer=null;}
function start(){
  halt();
  if(state!=='failed'){destination=new Uint8Array(waveFile.length);bytesCopied=0;}
  display('copying');
  timer=setInterval(()=>{
    const end=Math.min(bytesCopied+8192,waveFile.length);
    destination.set(waveFile.subarray(bytesCopied,end),bytesCopied);
    bytesCopied=end;
    if(end===waveFile.length){halt();display('done');}
    else progress();
  },110);
}
action.onclick=()=>{
  if(state==='copying'){halt();destination=null;bytesCopied=0;display('canceled');}
  else start();
};
function interruptCopy() {
  if (state !== 'copying') return;
  halt();
  display('failed');
}
get('interrupt').onclick = () => {interruptCopy();action.focus();};
document.addEventListener('visibilitychange', () => {
  if (document.hidden) interruptCopy();
});
document.addEventListener('freeze', interruptCopy);
window.addEventListener('pagehide', interruptCopy);
display('ready');
