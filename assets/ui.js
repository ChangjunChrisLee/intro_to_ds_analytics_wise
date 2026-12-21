const $=(s,d=document)=>d.querySelector(s),all=(s,d=document)=>[...d.querySelectorAll(s)];
const scratch={}; function get(k){try{return localStorage.getItem('wise-skku-2026-'+k)||scratch[k]||''}catch{return scratch[k]||''}}
function set(k,v){scratch[k]=v;try{localStorage.setItem('wise-skku-2026-'+k,v)}catch{}}
const main=$('main'),viewer=$('dialog');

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
function saveBlob(name,blob){let a=document.createElement('a');a.href=URL.createObjectURL(blob);a.download=name;document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(a.href),5000)}
function dl(name,version){const a=document.createElement('a');a.href='downloads/'+name+(version?'?v='+version:'');a.download=name.split('/').pop();document.body.appendChild(a);a.click();a.remove()}
function progress(){for(let area of all('[data-progress]')){let page=area.closest('section'),boxes=all('input[type=checkbox]',page);area.textContent=boxes.filter(x=>x.checked).length+' of '+boxes.length+' activities reviewed'}}
for(let field of all('[data-key]')){let key=field.dataset.key,box=field.type==='checkbox';if(box)field.checked=get(key)==='1';else field.value=get(key);field.addEventListener('input',()=>{set(key,box?(field.checked?'1':'0'):field.value);if(box)progress()})}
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
 if(d.export){let notes=all('textarea',b.closest('section')).map(t=>'## '+t.dataset.label+'\n'+t.value).join('\n\n');saveBlob('WISE-Day'+d.export+'-notes.md',new Blob([notes],{type:'text/plain;charset=utf-8'}))}
 if(d.feedback){let out=$('output',b.closest('.quiz'));out.textContent=d.feedback}
 if('focus' in d){let s=b.closest('section');let enabled=b.getAttribute('aria-pressed')!=='true';b.setAttribute('aria-pressed',String(enabled));b.textContent=enabled?'Show examples again':'Hide examples for recall';all('.worked',s).forEach(el=>el.hidden=enabled)}
});
$('#search').oninput=e=>{let v=e.target.value.toLowerCase().trim();for(let a of all('.guide'))a.hidden=!a.textContent.toLowerCase().includes(v);$('#hits').textContent=all('.guide:not([hidden])').length+' chapters'};
addEventListener('hashchange',route);route();progress();
