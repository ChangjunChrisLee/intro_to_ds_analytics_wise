const $=(s,d=document)=>d.querySelector(s),all=(s,d=document)=>[...d.querySelectorAll(s)];
const viewer=$('dialog');

function syncDecks(page){
 for(const frame of all('.lesson-deck iframe')){
  if(page.contains(frame)){
   if(!frame.hasAttribute('src'))frame.src=frame.dataset.src;
  }else if(frame.hasAttribute('src'))frame.removeAttribute('src');
 }
}
function route(){
 const [name,spot]=location.hash.slice(1).split('/');
 const page=document.getElementById('view-'+name)||$('#view-home');
 all('main>section').forEach(el=>el.hidden=el!==page);
 syncDecks(page);
 const kind=page.dataset.nav;
 all('header nav a').forEach(a=>a.classList.toggle('on',a.hash==='#'+kind));
 document.title=$('h1',page).innerText+' · WISE';
 if(viewer.open)viewer.close();
 const aim=spot?document.getElementById(spot):null;
 if(aim){if(aim.tagName==='DETAILS'){aim.hidden=false;aim.open=true}aim.scrollIntoView()}else window.scrollTo(0,0)
}
function dl(name,version){const a=document.createElement('a');a.href='downloads/'+name+(version?'?v='+version:'');const filename=name.split('/').pop();
 a.download=name.startsWith('recall/') && name!=='recall/day08.R' ? filename.replace(/\.R$/, '_recall.R') : filename;
 document.body.appendChild(a);a.click();a.remove()}
function show(idx){
 const menu=$('#slides'),count=menu.options.length;
 const current=Math.max(0,Math.min(count-1,idx));
 menu.selectedIndex=current;
 const option=menu.options[current],image=$('#slideview'),page=$('#slide-page');
 image.src=option.dataset.image;
 image.alt=option.textContent;
 const counter=(current+1)+' / '+count;
 $('#number').textContent=counter;
 // The original 42-slide snapshots have a printed counter in the top right.
 page.hidden=!option.dataset.tone;
 if(!page.hidden){
  const dark=option.dataset.tone==='dark';
  page.style.background=dark?'#103938':'#fafaf4';
  page.style.color=dark?'#fad488':'#006d60';
  page.textContent=counter.padStart(7,'0');
 }
 $('#survey-direct').hidden=!option.hasAttribute('data-survey');
 $('#prev').disabled=current===0;
 $('#next').disabled=current===count-1;
}
$('#slides').onchange=e=>show(e.target.selectedIndex);
document.addEventListener('keydown',e=>{if(!viewer.open||e.target.tagName==='SELECT')return;if(['ArrowLeft','ArrowRight'].includes(e.key)){e.preventDefault();show($('#slides').selectedIndex+(e.key==='ArrowLeft'?-1:1))}})
document.addEventListener('click',async e=>{
 let b=e.target.closest('button');if(!b)return;
 let d=b.dataset;
 if('reloadDeck' in d){
  const frame=$('iframe',b.closest('.lesson-deck'));
  if(!frame.hasAttribute('src'))return;
  const fresh=frame.cloneNode(false);
  fresh.src=frame.dataset.src;
  frame.replaceWith(fresh);
 }

 if(d.file)dl(d.file,d.version);
 if(d.show){show(+d.show-1);viewer.showModal()}
 if(b.id==='close')viewer.close();
 if(b.id==='prev'||b.id==='next')show($('#slides').selectedIndex+(b.id==='next'?1:-1));
 if(b.id==='live'){let f=$('#google');f.hidden=!f.hidden;f.src=f.hidden?'about:blank':f.dataset.src;b.textContent=f.hidden?'Load live slides':'Close live slides'}
 if(b.classList.contains('copy')){let el=$('code',b.closest('.source'));try{await navigator.clipboard.writeText(el.textContent);b.textContent='Copied'}catch{let r=document.createRange();r.selectNodeContents(el);let s=window.getSelection();s.removeAllRanges();s.addRange(r);b.textContent='Ctrl / Cmd + C'}setTimeout(()=>b.textContent='Copy code',2400)}
});
$('#search').oninput=e=>{let v=e.target.value.toLowerCase().trim();for(let a of all('.guide'))a.hidden=!a.textContent.toLowerCase().includes(v);$('#hits').textContent=all('.guide:not([hidden])').length+' chapters'};
addEventListener('hashchange',route);route();
