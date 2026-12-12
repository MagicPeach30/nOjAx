#!/bin/bash
# nO jAx Home Theatre OS: builds a bootable ISO (Debian 13 base).
# Used by the GitHub build file. Everything the OS contains is written out below.
set -euo pipefail
OUTDIR="${OUTDIR:-/work}"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso mtools dosfstools cpio \
  isolinux syslinux-common syslinux-utils grub-pc-bin grub-efi-amd64-bin
mkdir -p /build && cd /build
lb clean || true
rm -rf config auto
lb config \
  --distribution trixie --architectures amd64 --linux-flavours amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --binary-images iso-hybrid --debian-installer none \
  --iso-application "nO jAx" --iso-volume "NOJAX" \
  --bootappend-live "boot=live components quiet hostname=nojax username=user"

mkdir -p "config/includes.chroot/etc/lightdm/lightdm.conf.d"
cat > 'config/includes.chroot/etc/lightdm/lightdm.conf.d/50-nojax.conf' <<'NOJAX_EOF_1'
[Seat:*]
autologin-user=user
autologin-user-timeout=0
user-session=openbox
autologin-session=openbox
NOJAX_EOF_1
mkdir -p "config/includes.chroot/usr/share/nojax/launcher"
base64 -d > 'config/includes.chroot/usr/share/nojax/launcher/icon.jpg' <<'NOJAX_EOF_2'
/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAUDBAQEAwUEBAQFBQUGBwwIBwcHBw8LCwkMEQ8SEhEP
ERETFhwXExQaFRERGCEYGh0dHx8fExciJCIeJBweHx7/2wBDAQUFBQcGBw4ICA4eFBEUHh4eHh4e
Hh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh7/wAARCACAAIADASIA
AhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQA
AAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3
ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWm
p6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEA
AwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSEx
BhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElK
U1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3
uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD5UooX
BYAnaCeTjOK9y8I/sz+LfFehwa1oPiTwzfWNwgaOWOaXn2I2ZBHQg9CK1IueG4p6IWNeqfFT4B+P
Ph5oi63qcdpf2AbbNJZMzmD0ZwVHy+46d8Vwnh+xtLh3e9vI7W3iAMhPLt7KO5q4R5nYzqVFCNyp
Y2MtxMsUMTyyMcKqKST9AK7fTfh/dJCtxrt/YaHCRkfa5P3hHsg5/lVCTxQumxG38OW62EZGGuCA
08n/AAL+H6Cus8B/B74lePGW+g0yW0tpeftupM0YYeoBBdvrjHvXVH2VPfX8jy6n1qv8L5V97/yX
4le3sfhtprbbnUNa1hx1+zwrBGfxbmtCHWvhxBxH4Lu5x6zaowJ/75FevaD+ypptvAsvinxdcO2P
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
ZIZrZHRgRggg150Tkk4Ayeg6CkNFSaJJH//Z
NOJAX_EOF_2
mkdir -p "config/includes.chroot/usr/share/nojax/launcher"
cat > 'config/includes.chroot/usr/share/nojax/launcher/index.html' <<'NOJAX_EOF_3'
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"></head><body>
<title>nO jAx</title>
<style>
/* one committed dark look taken from the logo: charcoal, cyan, amber */
:root{color-scheme:dark;--bg:#0b0d11;--fg:#eef2f6;--mute:#9aa6b4;--cyan:#43c8e8;--amber:#f0a93c;--panel:#171b22}
body{background:var(--bg);color:var(--fg);font:15px/1.5 "Exo 2",system-ui,sans-serif}
main{max-width:1200px;margin:auto;padding-block:16px;padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px))}
#tv{touch-action:none;position:relative;container-type:size;aspect-ratio:16/9;width:100%;overflow:hidden;border:6px solid #000;border-radius:8px;background:#13151a;outline:none;user-select:none}
#tv:focus-visible{border-color:var(--cyan)}
#wall,#shade{position:absolute;inset:0;background-repeat:no-repeat}
#shade{background:linear-gradient(transparent 38%,#000c)}
#ui{position:absolute;inset:0;font-size:1.55cqw}
[hidden]{display:none!important}
button{font:inherit;color:inherit;background:none;border:0;cursor:pointer;padding:0}
header{position:absolute;top:2cqh;left:2cqw;right:2cqw;display:flex;gap:1.5cqw;align-items:center;z-index:2}
header button{padding:.3em .8em;border-radius:2em;background:#0008}
header button.on{background:var(--fg);color:#111}
#home{padding:.2em;line-height:0} #home img{width:4cqw;height:4cqw;border-radius:50%}
#clock{margin-left:auto;text-shadow:0 1px 4px #000}
#view{position:absolute;left:0;right:0;top:50%;bottom:0;overflow:hidden}
#rows{transition:transform .25s}
h3{margin:0 0 .3em 3cqw;font-weight:600;font-size:1em;text-shadow:0 1px 4px #000}
.row{display:flex;gap:1.2cqw;padding:.6cqw 3cqw 1.6cqw;transition:transform .25s}
.card{position:relative;flex:0 0 15cqw;height:8.4cqw;border-radius:.5cqw;display:flex;align-items:flex-end;padding:.5em .7em;text-align:left;line-height:1.2;overflow:hidden;box-shadow:0 2px 8px #0007;transition:transform .15s}
.card b{position:absolute;top:.2em;right:.5em;font-size:2.4em;opacity:.35}
.card.sel{transform:scale(1.09);outline:.28cqw solid #fff;z-index:1}
.card .star{position:absolute;top:.2em;left:.4em;font-size:1.4em;font-style:normal;color:#ffd257}
#drawer{position:absolute;top:0;bottom:0;left:0;width:62%;background:#171b22f5;display:grid;grid-template-columns:42% 1fr;z-index:3}
#x{position:absolute;top:1.2cqh;right:1cqw;width:3.6cqw;height:3.6cqw;border-radius:50%;background:#ffffff22;font-size:1.6em;line-height:1;z-index:5}#x:hover{background:var(--amber);color:#111}
#tabs{display:flex;flex-direction:column;padding:2cqh 1cqw;border-right:1px solid #ffffff22;overflow:auto}
#tabs button{text-align:left;padding:.45em .7em;border-radius:.4em}
#tabs button.on{background:var(--cyan);color:#061318}
#pane{padding:2cqh 1.5cqw;overflow:auto;display:flex;flex-direction:column;gap:.8em;align-items:flex-start}
#pane h4{margin:0;font-size:1.3em}
.btn{border:1px solid #ffffff55;border-radius:.4em;padding:.35em .8em;text-align:left}
.btn.on,.btn:hover{border-color:var(--amber);color:var(--amber)}
.wrap{display:flex;flex-wrap:wrap;gap:.5em}
input[type=color]{width:5cqw;height:3cqw;border:0;background:none}
input[type=file]{font-size:.9em;max-width:100%}
#over{position:absolute;inset:0;background:#0b0d11f2;z-index:4;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:1em;text-align:center;padding:4cqw}
#over .btn{min-width:55%;text-align:center}
#pad{display:flex;flex-wrap:wrap;gap:8px;justify-content:center;margin-top:12px}
#pad button{background:var(--panel);border-radius:6px;padding:8px 16px;min-width:48px}
p{color:var(--mute);margin:10px 0 0;text-align:center}
:focus-visible{outline:2px solid var(--cyan)}
@media(prefers-reduced-motion:reduce){*{transition:none!important}}
html,body{margin:0;height:100%;overflow:hidden}main{max-width:none;padding:0}#tv{aspect-ratio:auto;width:100vw;height:100vh;border:0;border-radius:0}
</style>
<main>
<div id="tv" tabindex="0" aria-label="nO jAx TV screen">
 <div id="wall"></div><div id="shade"></div>
 <div id="ui">
  <header><button id="gear" aria-label="Settings">⚙ Settings</button><button id="home" aria-label="Home"><img alt="" src="icon.jpg"></button><button id="all">All apps</button><span id="clock">19:25</span></header>
  <div id="view"><div id="rows"></div></div>
 </div>
 <div id="drawer" hidden><button id="x" aria-label="Close settings">✕</button><div id="tabs"></div><div id="pane"></div></div>
 <div id="over" hidden></div>
</div>
</main>
<script>
const $=id=>document.getElementById(id), tv=$('tv');
let APPS={},favs=[],last=[],web=[],loading=true;
let page='home',r=0,col=[0,0,0];
const rows=()=>page==='all'?[['All apps',Object.keys(APPS).map(n=>[n,APPS[n]])]]:
 [['Favourites',favs.map(n=>[n,APPS[n]])],['Recently on the web',[['Open a website…','#2b3a4a'],...web]],['Last opened',last.map(n=>[n,APPS[n]||(web.find(w=>w[0]===n)||[0,'#444'])[1]])]];
function draw(){
 const R=rows(); r=Math.min(r,R.length-1);
 $('rows').innerHTML='';
 R.forEach(([title,items],i)=>{
  col[i]=Math.max(0,Math.min(col[i],items.length-1));
  const h=document.createElement('h3');h.textContent=title;
  const row=document.createElement('div');row.className='row';row.dataset.i=i;
  items.forEach(([n,c],j)=>{const b=document.createElement('button');b.className='card'+(i===r&&j===col[i]?' sel':'');b.style.background=c;
   b.innerHTML=`<b>${n[0]}</b>${page==='all'&&favs.includes(n)?'<i class="star">★</i>':''}<span>${n}</span>`;
   b.onclick=()=>{r=i;col[i]=j;open(n)};row.append(b)});
  if(!items.length)row.textContent='No favourites yet. Open All apps and press ★.';
  $('rows').append(h,row);
  row.style.transform=`translateX(${-Math.max(0,col[i]-4)*16.2}cqw)`;
 });
 const h=$('rows').children[r*2];$('rows').style.transform=`translateY(${-h.offsetTop}px)`;
 $('all').classList.toggle('on',page==='all');
}
const current=()=>(rows()[r][1][col[r]]||[])[0];
function over(title,sub,choices=[]){
 const o=$('over');o.hidden=false;o.innerHTML=`<h2 style="margin:0">${title}</h2><div>${sub}</div>`;
 [...choices,['Back',()=>o.hidden=true]].forEach(([t,f])=>{const b=document.createElement('button');b.className='btn';b.textContent=t;b.onclick=f;o.append(b)});
}
function api(p,b){return fetch('/api/'+p,{method:b?'POST':'GET',headers:{'X-NoJax':'1','Content-Type':'application/json'},body:b?JSON.stringify(b):undefined}).then(r=>r.json()).catch(()=>null)}
function apply(s){if(!s)return;if(s.error){over('Could not open',s.error);return}APPS=s.apps;favs=s.favs;last=s.last;web=s.web;draw()}
function askUrl(){const o=$('over');o.hidden=false;o.innerHTML='<h2 style="margin:0">Open a website</h2>';const i=document.createElement('input');i.type='text';i.placeholder='example.com';i.style.cssText='font:inherit;width:55%;padding:.5em;border-radius:.4em;border:1px solid #fff5;background:#0008;color:#fff';o.append(i);const go=document.createElement('button');go.className='btn';go.textContent='Open';go.onclick=()=>{const v=i.value.trim();o.hidden=true;if(v)api('web',{url:v}).then(apply)};i.onkeydown=e=>{e.stopPropagation();if(e.key==='Enter')go.click();if(e.key==='Escape')o.hidden=true};o.append(go);const b=document.createElement('button');b.className='btn';b.textContent='Back';b.onclick=()=>o.hidden=true;o.append(b);i.focus()}
function open(n){if(!n)return;if(n==='Open a website…')return askUrl();api(APPS[n]?'launch':'web',{name:n}).then(apply)}
function fav(){const n=current();if(!APPS[n])return;api('favs',{name:n}).then(apply)}
const move=d=>{col[r]+=d;draw()};
function key(k){
 if(k==='Escape'){if(!$('over').hidden)$('over').hidden=true;else if(!$('drawer').hidden)$('drawer').hidden=true;else{page='home';r=0;draw()}return}
 if(!$('over').hidden||!$('drawer').hidden)return;
 if(k==='ArrowLeft')move(-1);if(k==='ArrowRight')move(1);
 if(k==='ArrowUp'){r=Math.max(0,r-1);draw()}if(k==='ArrowDown'){r=Math.min(rows().length-1,r+1);draw()}
 if(k==='Enter')open(current());if(k==='f')fav();
}
tv.addEventListener('keydown',e=>{if(e.target!==tv)return;if(/^(Arrow|Enter|Escape)/.test(e.key)||e.key==='f'){e.preventDefault();key(e.key)}});
let acc=0;
const idle=()=>$('drawer').hidden&&$('over').hidden;
function step(d,ri){ if(ri>=0){r=ri;col[r]+=d;draw()} else {r=Math.max(0,Math.min(rows().length-1,r+d));draw()} }
const rowAt=t=>{const x=t.closest&&t.closest('.row');return x?+x.dataset.i:-1};
tv.addEventListener('wheel',e=>{if(!idle())return;e.preventDefault();
 const ri=rowAt(e.target);acc+=(ri>=0&&!e.deltaX)?e.deltaY:(ri>=0?e.deltaX:(e.deltaY||e.deltaX));
 if(Math.abs(acc)>=40){step(Math.sign(acc),ri);acc=0}},{passive:false});
let t0=null;
tv.addEventListener('touchstart',e=>{if(!idle())return;const t=e.touches[0];t0={x:t.clientX,y:t.clientY,ri:rowAt(e.target),axis:'',ax:t.clientX,ay:t.clientY}},{passive:true});
tv.addEventListener('touchmove',e=>{if(!t0||!idle())return;e.preventDefault();const t=e.touches[0],dx=t.clientX-t0.x,dy=t.clientY-t0.y;
 if(!t0.axis&&Math.max(Math.abs(dx),Math.abs(dy))>10)t0.axis=(Math.abs(dx)>Math.abs(dy)&&t0.ri>=0)?'x':'y';
 if(t0.axis==='x'&&Math.abs(t.clientX-t0.ax)>=60){step(t.clientX<t0.ax?1:-1,t0.ri);t0.ax=t.clientX}
 if(t0.axis==='y'&&Math.abs(t.clientY-t0.ay)>=50){step(t.clientY<t0.ay?1:-1,-1);t0.ay=t.clientY}},{passive:false});
tv.addEventListener('touchend',()=>{t0=null});
document.querySelectorAll('#pad button').forEach(b=>b.onclick=()=>key(b.dataset.k));
$('home').onclick=()=>{page='home';r=0;$('drawer').hidden=true;draw()};
$('all').onclick=()=>{page='all';r=0;col=[0,0,0];draw()};
/* wallpaper */
let mode='logo',c1='#e9e6e1',c2='#4b5560',pic='',seed=7;
function marble(){
 const c=document.createElement('canvas');c.width=480;c.height=270;const x=c.getContext('2d'),d=x.createImageData(480,270);
 const h=(i,j)=>{const s=Math.sin(i*127.1+j*311.7+seed)*43758.5;return s-Math.floor(s)};
 const noise=(a,b)=>{const i=Math.floor(a),j=Math.floor(b),u=a-i,v=b-j,s=u*u*(3-2*u),t=v*v*(3-2*v);return (h(i,j)*(1-s)+h(i+1,j)*s)*(1-t)+(h(i,j+1)*(1-s)+h(i+1,j+1)*s)*t};
 const A=c1.match(/\w\w/g).map(v=>parseInt(v,16)),B=c2.match(/\w\w/g).map(v=>parseInt(v,16));
 for(let y=0;y<270;y++)for(let i=0;i<480;i++){let n=0,f=1/90,a=1;for(let o=0;o<5;o++){n+=noise(i*f,y*f)*a;f*=2;a/=2}
  const v=Math.pow(1-Math.abs(Math.sin(i/70+y/110+n*4)),4),p=(y*480+i)*4;for(let k=0;k<3;k++)d.data[p+k]=A[k]+(B[k]-A[k])*v;d.data[p+3]=255}
 x.putImageData(d,0,0);return c.toDataURL();
}
function wall(){
 const s=$('wall').style;s.backgroundSize='cover';s.backgroundPosition='center';s.backgroundColor='#13151a';s.backgroundImage='none';
 if(mode==='logo'){s.backgroundImage='url("logo.jpg")';s.backgroundSize='auto 68%';s.backgroundPosition='50% -12%';s.backgroundColor='#13161b'}
 if(mode==='solid')s.backgroundColor=c1;
 if(mode==='gradient')s.backgroundImage=`linear-gradient(135deg,${c1},${c2})`;
 if(mode==='marble')s.backgroundImage=`url(${marble()})`;
 if(mode==='picture'&&pic)s.backgroundImage=`url(${pic})`;
 if(!loading)api('wall',{mode,c1,c2,pic,seed});
}
/* settings */
const ACT={'Screen resolution':'display','TV overscan':'display','Graphics drivers':'gpu','Output: HDMI or speakers':'sound','Volume':'sound','Surround sound':'sound','Wi-Fi':'network','Wired network':'network','Pair a device':'bluetooth','Install nO jAx to a drive':'install','Free space':'space','Check for updates':'update','nO jAx Home Theatre OS':'about','Shut down':'poweroff','Restart':'reboot'};
const TABS={'Wallpaper':null,'Display and graphics':['Screen resolution','TV overscan','Graphics drivers'],'Sound':['Output: HDMI or speakers','Volume','Surround sound'],'Network':['Wi-Fi','Wired network'],'Bluetooth':['Pair a device'],'Apps and favourites':['Choose favourites'],'Storage and install':['Install nO jAx to a drive','Free space'],'Updates':['Check for updates'],'Power':['Shut down','Restart'],'About':['nO jAx Home Theatre OS']};
let tab='Wallpaper';
function installer(){over('Install nO jAx','Which operating system do you want to use on this drive?',[
 ['Only nO jAx (erases the drive)',()=>over('Erase this drive?','Every file on it would be deleted. This is only a preview, so nothing happens.',[['Choose again',installer]])],
 ['Keep my current system and add nO jAx',()=>over('Choose operating system','This menu would appear each time the computer starts.',[['nO jAx',()=>$('over').hidden=true],['My current system',()=>$('over').hidden=true]])]])}
function settings(){
 $('drawer').hidden=false;
 $('tabs').innerHTML='';Object.keys(TABS).forEach(t=>{const b=document.createElement('button');b.textContent=t;b.className=t===tab?'on':'';b.onclick=()=>{tab=t;settings()};$('tabs').append(b)});
 const p=$('pane');p.innerHTML=`<h4>${tab}</h4>`;
 const btn=(t,f,on,to=p)=>{const b=document.createElement('button');b.className='btn'+(on?' on':'');b.textContent=t;b.onclick=f;to.append(b)};
 if(tab==='Wallpaper'){
  const w=document.createElement('div');w.className='wrap';p.append(w);
  [['logo','Logo'],['solid','Solid colour'],['gradient','Blend'],['marble','Marble'],['picture','My picture']].forEach(([m,t])=>btn(t,()=>{mode=m;wall();settings()},mode===m,w));
  if(['solid','gradient','marble'].includes(mode)){const d=document.createElement('div');d.innerHTML=`Colours <input type="color" id="k1" aria-label="First colour" value="${c1}">`+(mode==='solid'?'':`<input type="color" id="k2" aria-label="Second colour" value="${c2}">`);p.append(d);
   $('k1').onchange=e=>{c1=e.target.value;wall()};if($('k2'))$('k2').onchange=e=>{c2=e.target.value;wall()}}
  if(mode==='marble')btn('New marble pattern',()=>{seed+=13;wall()});
  if(mode==='picture'){const f=document.createElement('input');f.type='file';f.accept='image/*';f.id='file';p.append(f);f.onchange=()=>{const rd=new FileReader();rd.onload=()=>{pic=rd.result;wall()};if(f.files[0])rd.readAsDataURL(f.files[0])}}
 }else TABS[tab].forEach(t=>btn(t,()=>{if(t==='Choose favourites'){$('drawer').hidden=true;$('all').click()}else if(ACT[t])api('action',{id:ACT[t]}).then(r=>{if(r&&r.msg)over(t,r.msg)})}));
 btn('Close',()=>$('drawer').hidden=true);
}
$('x').onclick=()=>$('drawer').hidden=true;
$('gear').onclick=()=>$('drawer').hidden?settings():$('drawer').hidden=true;
draw();addEventListener('resize',draw);
api('state').then(s=>{apply(s);const w=s&&s.wall;if(w&&w.mode){mode=w.mode;c1=w.c1||c1;c2=w.c2||c2;pic=w.pic||'';seed=w.seed||seed}wall();loading=false});
setInterval(()=>{$('clock').textContent=new Date().toLocaleTimeString([],{hour:'2-digit',minute:'2-digit'});if(document.activeElement===document.body)tv.focus()},1000);tv.focus();
</script>

</body></html>
NOJAX_EOF_3
mkdir -p "config/includes.chroot/usr/share/nojax/launcher"
base64 -d > 'config/includes.chroot/usr/share/nojax/launcher/logo.jpg' <<'NOJAX_EOF_4'
/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAYEBAUEBAYFBQUGBgYHCQ4JCQgICRINDQoOFRIWFhUS
FBQXGiEcFxgfGRQUHScdHyIjJSUlFhwpLCgkKyEkJST/2wBDAQYGBgkICREJCREkGBQYJCQkJCQk
JCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCT/wAARCALQAtADASIA
AhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQA
AAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3
ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWm
p6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEA
AwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSEx
BhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElK
U1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3
uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD5xooF
FaEiUdqWigBKKKKADFGKKKACiiigAooooEGKKKKADFGKKKBhRRRQIKKKKADFGKKKADFFFFABRRRQ
AuKMUlLmgYlLikFFAC0UlFABiiiigQUUUUAFFFFAC4pKKKAClxSUUDCiiigQtFJRQAUUUUDDFGKK
KBBiiiigAxRRRQAUUUUAFFFFABRiiigAxRiiigAooooAKTFLRQAYooooAKMUUUAGKKKKACjFFFAB
RRRQMKKKKACiiigQUUUUAGKOtFFABS0lFAxaKSloELRSUtACCjvQKKBhRSUUABooooEFFFFAwooo
oEFFFFABRRRQAUUUUDCiiigAooooEFFFFAwooooAKKKKACiiigAooooAKKKKACiiigAooooEFFFF
ABRRRQMKKKKACiiigQUUUUDCijFFABRSUtABRRRQIKKM0UDCiiigAooooEFFFFAwoopKAFopOtLQ
IKKKKBhRRRQAUUUUCCiiigYUUUUAFFFFAgooooGFFFFAgooooGFFFFABS0lLmgAooooEFL2pKWgB
KKKKBhSUUUAFFFFABRRRQAUUUUAFFFFAgooooGFFFFABRRRQIKKKKBhRRRQAUUUUCCiiigYUGjrR
QAUUUUAFFFFAgooooGFFFFAgooooGFFFFABRRRQIKKKKBhRRRQAUUUUCCiiigYUUUUAJS0UUAFGa
KKACiiigApKWigAooooEFFFFAwoooxQAUUUUCCiiigYUUUUAFFFFAgooooAKKKKBhRRRQAUUUUCC
iiigYUUUtABRRRQIKWkpaBiCikFLQIDSUtJQMKKKKBBRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABR
RRQMKKKKBBRRRQAUUUUDCijvRQIKKKKBhRRRQIKKKKACiiigAooooGFFFFAgooooAKKKKBhRRRQI
KKKKACiiigYUUUUAFJS0UCEpc0UUAFFFFAwooooEFFFFABRRRQAUUUUAFFBHNFABRRRQMKKKKBBR
RRQAUUUUDCiiigQUYoooAKKKKACiiigYUopKKBC0UUooGFFFFACCigCigApKWkoAKKKKACiiigAo
oooAKKKKBBRRRmgYUUUUAFFFFAgooozigAoopKBi0UUUAFFFFAgoozSUDFopKWgAooooEFFFJxQM
WiiigAooooEGaKM0UDCiiigAooooEFFFFABRRR+dAwooooEFFFFABRRSZoGLRRRQAUUUUCDFFGaS
gYtFJS0AFFFFAgooooAKKKKBhRRRQIKKKKBh3oopKAFooooEFFFFABRRRQMKKKKACiiigQUopKWg
YUUUtAAKWkpaAGDpRRRQAUUUUAFFFFABRRRQAUUUUAFFFFAgpKWkoGFLRRQAUUUUCDNJmlpOaBhS
iiigAooooEFFFHNAxKKXFFABRRRQAUUUUAJn2opeaBQACjFFFABRS4pKACiiigAooooAWkoooAKK
KKAEpaKKACiiigQUhpaOaBiZpaKKADvRRRQAUUUUAJRS0UAJS0UUAFFFFABSUc0tACUooooAKKKK
BBSUtGKBhRiiigAooooEGaTNFHNAwpaKKACiiigAooooAKKKKAFpaQUtABRRRQA2iiigAooooAKK
KKBBRRRQAUUUUAFFGKMUDCiiigQUUUUAFFFFABRiiigAooooAKKKKAD2ooooGFFFFAgooooGFFFF
ABiiiigQUUUUAFFFFAwooooEFFFLQAlFKaKBiUUtJQAUUUUCCiiigYUUUGgQUUUUAFFFFABRRRQM
KKMUUCCiiigAo60UdKBhiiiigQUUUUAFJS0UDCiiigQUUUUAFFFFAxPypaKKBBRRRQAUUUUDCiii
gAoopaBAKUdKSigYtLSUtADKOlFFAgooooGFFFFAgooooAKKKKBhRRRQIKMUUUAFFFFAwooooEFF
FFABRRRQMKBSUtABRRRQIKKKKACiiigYUUUUCCiiigAooooGFLRRQAUciig0CE/GlpKWgYlLRRQA
UUUUAJRS0lABRRRQAUUUUCFpKKKBhRRRQAUtJRmgQtJRRQAUUUUDCiiigQUUGigAooNFAwooooEF
FFFABRRRQMKKKKBBRRRQAUUUlAxaKKKBBRRRQAfjRRmigYUopKUUALS0lLQAyiiigAooooAKKKKB
BRSUooGFFFFABRRRQIKOKKSgYtFJS0AFFFFAgoopKBhRR1paACiiigQUUUUDCikpaACiiigQUUUU
DEo4paKAEpRRS0AJS0UlABRS0YzQAlFO204Rn0p2FdDKOtSiI+lOEJNFiedEGKMVZEH1o8n60+UO
dFWirPkmmmL2osHOiDpS5p5j56U3bSsVdDaKUjFJSGFFFFABiiiigAooooAKTFL+dFABRRiigAoo
oNABSUUtACUtFFABRRRQAUlLSZoAKWjFFABRRRQAUlLmkoAKWkpaACiiigAoozRQAUUUUAFKKSlF
AC0UUUANooooAKKKKBBRRRQMSloooEFFFFABRRRQMKMUUUAFFFFAgooooGFFFFABRRRQIKKKKACk
96WigYUUUUAFFFFAgooooGFFGaXrQIKMUYoAzQAGjFOC+lSLHTsJysRhCegqRYietTpFmrEcGccV
aiYzq2Kqwe1Trbk102keBdd1gBrbTpRGf+Wkv7tfzPX8K67T/gzcKol1PVra2TuI1LY/E4FdVPCz
lqkeZXzWhS0lLX7zzBbQntUyWZPavXovCfw70ri/1w3DjqonB/RAasLffCux/wBXpz3JHcxSNn/v
oitlhLbtHC855vghJ/I8fGnk87aT+zz6V7TH4y+HEXCeGtw/69U/q1Ofxh8NpRiTw0FHtap/Rqf1
eP8AMR/alX/n0zxCSyK9qge1PpXtr3/wov8Ah9Pe2J7iORMf98k1BL4N+HOqjGn681s56K04/k4B
qfql9mi45zy/xISXyPE3t8dqheH1Feuan8GLrYZdL1a1u07CRSh/MZFcZq3gjXNHDNd6dMIx/wAt
IxvT8xWU8LOO6O6hmtCrpGWv3HImM9qYV9RWjJBiq7xYrlcbHpxq3KZWkxU7R4qMr2NRY2UrjKWg
gj6UUihM0UtFACUUtFABRRRQAlFLRQAlFFFAgooooAKKKKBhRRRQAUUUUCCiiigYUUUUAFFFFAgo
oooGFFFFABRRRQIKUUlKKBi0tJRigQ2ij8aKACiiigAooooAKKKKACiiigYUUUUCCjiiigANFBo6
0DCiiigAo796KWgQDFJRRQMKKKKACiiigQUUUUAFFFFABRQTgV1Nt8LPHN5DHPbeF9SmhlUPHJGo
ZXU8ggg8igLnL0V2I+D3xAx/yKOrf9+h/jSN8IfH6/8AMo6v/wB+v/r0WC6OPHXmnqM067s7nTry
azvbeW2uYGKSwyqVZGHYg9KdEoNNITY5I6swWzzOscaM7scBVGSa1NC8N3OrMGH7qDoZWHX6DvXT
Nq2jeE4zDp8Qubvoz5zg+7f0FdVOjdc0tEedXxVnyQV2V9E+HlzcgT6nMtlCOSvBfHv2X8a3k1vw
f4SG3T7UX92v/LQAMc/754H/AAEVwWq+I9R1hj9ruD5faJOEH4d/xrP87tmtVXjD+GvmzjlgqlbW
vLTstjvb/wCKut3eVtTFYof+eY3P/wB9H+gFc3faze6k++8vLi4b1lkLfzqHRPDeueJpvK0XS7y/
boTBEWVfq3Qfia9M8O/s1+LtTCvqV1Y6Wh6pkzyD8F4/8eqJYiUviZvSwFKn8ETy4XIWpFvCfWvo
7Sv2VvD8Kq2p6nql6/cIyQKfyBP611Nj8AvANgAP7AinI73E8khP5tisvbHT9VufJX2s+tN+2N71
9mR/CfwNCML4V0fHvBn+dRz/AAn8BSjEnhLST/uxbf5Gl7cPqh8bNdnvTDd7uCa+tL34E/Dm9BB8
PtbE97a6kQj/AMexXMan+y94UugTpmt6rYP2EwSdf5A/rT9sH1Y+e7HWb3TnD2d7cW7f9MpCv8q6
nTfiprVrhbvyb6PofMG1/wDvof1FdNrv7Mfi2wVpNIvdN1mMchUcwyn/AIC3H/j1eXeIPDmueFZ/
I1vSr3TpOg+0RFVb6N0P4GtYYiUfhZzVsBTqfHE7efV/Bvivi9thp9238ZGzn/fHB/GsDWvh7dWy
mfTZlvYSMheA+PbsfwrkDLnrWjpXiPUdHYfZZz5WeYn+ZD+Hb8K0deM/jXzMI4OpR1oy07MzJ7d4
naORGR1OCrDBB+lVnT2r0Eapo3iyNYr+IW13jCtnBz7N/Q1zeueG7nSWL/6637SqOn1HasZ0bK8d
UdtHE3fLNWZzhGOtN71NKtLY2F3qt9b2Fhby3V3cOI4oYl3M7HoAK5WehFkNJXb/APCk/iQpwfBm
rceiKf60H4KfEcdfBur/APfsf40hnEUV1tz8IviBZwyT3PhLVIYYlLySSIqqijkkknAFcjnNAC0U
maWgYUUUc0AFHFGSKM0CEooNFAwooooEFFFFABRRRQMKKOKKACiiloEJRRRQAUUUUAFFFFAB+FFF
FAwpRSUooAUUtHaigBlFFFABRRRQIKKKKBiUUtJQAUtFFABRRRQIKKKKBhRRRQAUopKKBC0lFFAw
zRRRQAUUUUAFFFFABmiiigAooooAMV6t8GfjJP4FuY9I1eR59Ckf5SfmazYn7yjunqv4j38p6U7P
pTQmrn6OaJf6XrdpHPbC3kDoHDRkFXU9GU9wa0Dp9qR/x7x/lXxL8GfjNd+AryLTNTmkk0V3+Rx8
zWbE8kDuh7r+I9/tDQNcttdsYrq3ljcOgcFGyrqejKe4NTJW1QJ9GeS/G34E23jiA6lpojttahXE
U54WcDpHIf5N278V8kX2m3ej301hf20ttdW7mOWGQYZGHY1+kbIrqVYAqRgg1458bvgna+OLI6jp
6xwa1AmIZjws6jpFIf8A0Fu30pxkKUex8mzeI7+SwjsxLsRRtLJwzDsCazhJnApdQsrnTL2exvYJ
La6t3McsUgwyMOoIr1H4EfDLQPHt7LcarqCzSWrjOmAlMr2dz1KnphfxPatXNvc540ox2RyPhD4d
+JPHk+zRrFngVsSXcvyQx/Vu59hk19CeBP2X9E0oR3WvsdXuRg7ZQUgU+yA5b/gR/CvZtK0nTPD9
hHFBFBbW9umFAUJHGPYdBXIeNvjNofha2ZlniJ5CyS5AY/7Kj5m/QVm5N7GyiludhYaHpuk2qwwQ
RRQxjhFUJGo9lGAKp3/i/RNODL9qWQr1WAbsfiOB+dfLHi/9ojWdckaPT428vPElz0H0jU4H4k15
7f8AiPW9cbOo6nczqf8AlmX2oPoowP0qlC+5Mqttj601r47eHNLZkNxaKw7POGb/AL5TJrkL/wDa
a09SRbhpP+uVsf5sRXznDbA8AAZrWs/DOp3oBttOu5ge6QsR+eK3jQvsjjqYxR3dj2CX9pmRj8lp
eEf9c4h/Wmp+0u2fns7wD/cjP9a84h+HPiSQArot1+KgfzNOl+G/iWMZOi3J+gB/ka0+qvscv9p0
7/GvvPV7L9o7Spm/0nzIv+ulsf5qTXWaR8Y/DWrFUjvrQuf4RMFb/vl8GvmW+8L6pYgm50y8hA7v
CwH54rGuLfGQQOO1Zyo23R008Yp7O59twa/YXIXy7kIx6B/lz+PSp7p4762a1vYILy2cfNFOgdGH
0PFfEmmeJtd0BgdN1S6gUf8ALPfuQ/VTkfpXonhX9oS+sHSHWrTdHnBmtf5mMnH5EVi4WOpVLnoP
jD9nXwr4i33Hh6VvD98eREAXtnP+7nK/8BP4V4L4z+HHibwBc+VrmnvHCxxHdxHfBL9H7H2OD7V9
TeGPHOj+KrQXFheQzD+LYeV/3lPK/jW7cyRXdnLZXsEN5ZzLtkhmUOjr9DxS1Rdkz4X83FaUXia/
jsJLIyb0cbQzcso7gGu8+OPw88M+DJ7a90LUfIkvGJ/siTLtGvd0bsmeMN+BPbzCxtLnUb2Cys4J
Lm6uHEcUMS7mkY9ABVKbWxDpRluiSy0+61W9gsbG3lubq4cRwwxLlpGPQAV9afCf4P2Xwo00alqK
xXfim7jw7j5ks0P8CH+bd+nSpfg/8IrL4W6cuq6osN14puo+T95bJD/Ah9fVu/QcdezndpnLuxZm
OSTWd7m2xG19eDJ+0yfnU9tczvFNdXd+bWyt1LzXEjhVRQMkknpUaWiGGW7u5ktrK3UyTTyMFVFA
ySSelfL/AMcPjdJ46lbw94dZ7bwzbtgkZVr9gfvN6J3Cnr1PYBtiimS/HP43yePJ30HQJJYPDkLY
ZzkPfsP4m7hPRT16nsB47+FGT3pak0EFFFLQAdKKKSgBc0maKKACgUUUAFFFFABRRSUALRRRQAUU
UUCCiiigYUUUGgAooooEFFFFAwNFFFABSikpaAHUUlLQIZRRRQAUUUUDCiiigAooooAKKKKBBRRR
QMSloxRQAUUfhRQIKKKKBhR+NFFABRRRQIKKKKACiiigYUCiigAoooFAhcZNKB6UAZ4qaOOmkJsY
I+9erfBj4yXXgK8i0zUpZH0V3yrDlrNj1ZR3Q91/Ee/DaLoTamJJJGMcEYxvA6t6f1NZU6rHK6o4
cKSAw6N7itHFpXZjGqpNxXQ/RjQ9dtdcs47i3ljk3oHBRsq6noynuDV6UCRSrAFW4INfEXwf+M15
4DvotO1GeR9Gd/lblms2PVlHdD3X8R7/AGPoPiG112zjuLeWN96BwUbKup6Mp7g1i49TZSvozyr4
4fBCDxranU9MVINahXEcp4W4Uf8ALOT/ANlbt0PFfK2m3ut+C/EC3Nu0+m6pYSFWVxhlI6ow7g9x
3r9EHVXUq4BU8EGvGPjb8FLfxnbNqmlqkOtQriOQ8LcqOkch9f7rfgeOlRYpRtqeS+KP2itY1vTL
eG1hMF1sAlaQho42/wBhf4vq3T0NeUXl/dardPdXtzLczvy0krZJ/wA+lR3tncafdzWd3BJBcwOY
5IpBhkYdQRWnoUuj2sbXN8GknQ/LGRkH0wOh/GtYK7sc9SfLG9rj9I8LalqxVreDbET/AK2T5V/+
v+Fdbb+ENB0VRJrepCRxz5SnaD+A+Y/pWFd+NL+6XyrY/ZIemEPzEfXt+FZiM8r5JZmbqTyTXXB0
4/Crs8urGvU+KXKvLf7z0S08c+HtF+XSdCV2HSRlVP1OWqxJ8WNamGLe3s4B2yrOf1Nclpfg/W9R
2mKzaND/ABzEIP15/Sux0z4U3JQPfata26/7KFv1JArrhKtLZWR5FengoP33d/eVh8SvE7Hi8iX2
WBP8KU/EvxOnW8hb/egT/Cujh+HPhyNcT+KIw3s0Y/qaSb4ceHpRi28TIW9zG38iK0tU7nG6mE/k
/AwU+Lmtw8XFtZTjvhWQ/oahuvHvhzWxs1nQFRj/AMtFVX/UYarOpfCa9Cl7LVLW4XtuUrn8RkVx
ureD9c0zc09i7IP44jvX9KznKtHdXOyhTwVR+47PydjUuvB3h3XVMmg6oIpOvkud2PwPzD9a4/Wf
C2paMWNzBuiH/LWP5l/+t+NQvI0TZUlWU9RwRWpZ+NtQtE8q5b7ZD0Ik+8B7Hv8AjXJKVOW6sz2K
VOvS+GXMvPf7zn7LU7zSLtLzT7qa1uY+VkibaR/9b2r1jw/+0TfWejXEOqaeLrUUTFvLHhY5G9ZF
7Y6/L16YHWvNNem0a6jW5sQ0U7nmJVwB65Hb8KzLK2uNQuorS0hkuLidxHFFGu5pGPAAA6muSas7
HqU5cyu1Yuahd6z4x183E5uNS1S/lCqqLlpGPAVVHQdgB0FfVHwd+Dtt8MLJdX1dIrrxRcpjj5ks
UP8AAp/verd+g462vgz8GrT4Z2CazrMcVz4nuU4HDLYqR9xT/e9W/Acde9nzI5djljyTWV7m+xVk
ZnZndizHkk1JDFCIpbu8njtbO3UyTTyMFVFHJJJ6UyV4IIZbm7njtrWBDJLNI21UUdSSa+W/jZ8c
J/HczaBoDSWvhqBuTyrXzA/fb0T0X8T2AGC1LHxw+N8nj2ZvD/h9ntvDNu2OBta+YfxN/sZ6L36n
sB4+Y6ltlWWREdwiswBZui+5ra13w+dK8qSNjLBIMByOjen9RWUqii1F9TaMG02c+UFMxg1ZaPHa
omWqTuQ0RiiiiqADSUUUAFFLSUAFFFFAgooooGFFFFABRS0lAgooooGFJS0fhQAlLRRQAUUUUCCi
iigYUUUuKACgUlLQIUUtIOlLQAzNHajtRQMKKKKACiiigQUUUUAFFFFAwooooAKKKM0CCiiigAoo
ooAKKKOKACilpKACiiigYUUUUCCilooASlXrSVIi5OKAY+NK0NOsJdQuorWBcySttHt71WiTJrvf
A+nRabp114hvBiNFZY8+g6kfU8V00afNKxwYvEezhdb9Ct4qkh0LTYdGtDh2XMjDrt9/cn9K4eQY
rS1O/k1K8mu5jl5W3EenoPoBXUfCX4fP4/8AFMVvNGzada4muyP4xn5Y/qx/QGlVlzPTYMLTcI2e
/U5fUvCWtaTomn63e2UkdhqAJhlP6bh2yORnqK7n4O/F278C3kWnahNI+js+UcctaMepA7oe6/iP
f6o8T+ENFvPC89hqdvCbZYiHyvykY6Y/LGOnGK+KPGOiWfh3xFd6dYXf2mCJhgn7yZGdjHuR61kt
TrfZn3pofiC116yjnt5Y3LIH+RsqynoynuDV2Xa6FWAYHgg18WfCj4u3fge7isL2aRtKL5Vhy1ox
7gd0PdfxHv8AXOgeIbXX7NJ4ZY2ZlD/I2VYHoynuDUuPVDU+jPLvjX8GYvF8LarpipDrES4Rzwty
o6RufX0b8Dx0+WLiyuLG5ltbuGSC4hcpJFIuGRh1BFfoS6JKpV13KeCD3rx340fByHxRAdV0xUi1
WJcK54W4UdEc+vo34H2qL7kTj2PnHQNGj1SRvMuUhSPlh/ER6+mPeumh1/QfDq7NOtRdXA4Mn/2R
/pXD3EFxZXEtrcRSQTxMUkicYZSOoIojBrrp1eVe6tTzq2G9o/fenY6m88e63dkhLkWqH+GAYP59
ay31Oe4cvPPLK3q7lj+tUNjU1gwHeh1ZPdkxwtKPwqxqLqG30psmobuuKx2kIphlNL2rLWGjubMW
sXVq++2up4WHeOQr/Kte0+JGt2mFlnW7Qdpl5/76HNca0p96YZDSVeUdmEsFTn8UTvJ9d8PeJvlv
7YWd03Ak6ZP+8P6iuX8Q6MNIlULcJMkgyo/iA9SPT3rGZ81JaxXOoXUNpbRS3NxKwiiijBZ3Y9FU
d6U63OtVqaUcL7J+49OwyC0uL25itrWCS4uJnEccUalmdicAADqTX1t8Ffgxb/DWzTW9ajiuPE1w
nC8Mtih6qp/vH+JvwHGSZvgt8F7X4c2cet65HFc+JZ0+VfvJYqR91fVvVvwHGSfSJCWYscknvXI3
c9BKwjyNKxZySx65qlqN9b6fbvPcSpGkal2Z22qijksT2AqLWdZttHtZJ55Y4wqlyXbCqo6sx7AV
8pfFn4w3PjaaTS9Mlkj0ZW+dzw14w7n0Qdl/E+zSFe+iJPjN8YrnxzO2i6TK8OgQvyRlWvWB4Zv9
gdl/E+3Caf4O1zU9AvvEFrYvJp1iQJZfX12j+IL1OOlXvAGgaf4o8U2el6leG1t5ck4+9KQM+Wp7
E+v9cV9g6T4f0+y0SGwsreGO0WIIkar8gXH3cdx1z65OaY720PhyIZrvvCskOvaXLot23zquY2PX
b2x7qf0qH4qeAz4F8TyQQRsum3eZrQ/3Rn5o/qp4+hFc5pWoS6ZeQ3cJw8Tbh7+o/EcVx4qm5xst
+h04epyyu9huo6fLYXUttOu2SJirCs50xXo/jnT4tU0y08RWQyjqqy49D90n6HiuAmj9Kyw1f2kb
9S69LklZbFFhg5ptSutRc13JnMJRRRTEFLSUUAFFFFABRRRQMKMUUUCCiiigAooooAKKKO9ABiii
igAooooGFFFFAgozmiigAoopRQMUUtJ2paAGUUZ4ooAKKKKACiiigQUUUUDCiiigAooooEFFFHFA
wooooAKKKKACiikoAXNFJS96AClpKWgAo/KkooAWkoooAUdanhWoUFXIE5FVFGdR2L+mWEuoXkFp
CuZZnEaj3Jru/iPLFpGm2Hh20OERFeTHcDhc/U5NJ8JNEF5rE2oSD93Zx/KT0Dtx+gzXN+LNU/tj
XL28ydjyFY/ZBwv6CvQjHko36s8GU/bYtQ6R1+bOdlbHTJ9hX2V8CPAq+D/CNv58YW+uALi5PfzG
H3f+ArgfXNfNXwj8Kf8ACV+PLGGSPzLWzP2ycY4IQjap+rFR+dfZlxdR6DpEk74IgQsf9pv/AK5N
cEux7dNdTzv47eP18OaPLDCwMiYVVz9+Zh8o+ij5jXyBK0k0jyyOzyOxZmPJYk8k13nxd8UyeI/F
MluJN8NkSpOfvSnlz/IfhWR4Q0T+0LxrmZf3Ft8xJ6Fuw/rWlOm5PlRlWrKCcmc/e6XdaeIvtEe0
SruU5/T616D8I/inc+DL2Kwv5nOls3yP1NqxPUeqHuPxFcbr17/aeovKpPlKdsY9vX8etVDbSJEs
xRhGxIDEcEjqKbjroKM24py3PvbRdct9ZtElhdCxUMQpyGB6Mp7g1Yvp4IrZ2uSPKxyDzn2r5D+F
nxVuvCF3Dp9/M50wt+7k6m1J/mh7jt1Fen/E74sNa20Vrp0sT31xGGjMZ3JAhH+s92Pb86z9nd6G
rqpLU5T44J4burxWt1Ya4GAPlYOI+wlPrjp3/CvMIrE46V0OgaBqHiTU47Szhlu7y4fgdWYnqSf1
JNfSfw9+CWk+FUiv9USLUNTA3bmGYoD/ALAPU/7R/DFby5YLU4481WXunhfhD4IeKvFiJPHZrYWb
ci5vCUDD1VfvN+WPevUtH/ZY0KJFbWdYv7yTHKWyrCn5nc38q9G8RePtL8PROwkSRk+87PtjX6t3
+gryXxB+0NPudLISyjoPKHlJ+ZyxrN+0ltobL2NPRu7O0h/Z4+HVqPm0GS495rqVv5EVFc/s+fDe
cEf8I9JB/tQ3cqkfmTXiep/G7xBNISttbj/rpJI5/mKqW3x48R2b5a3tWA/uSSIf5mpcJLdmkakH
sj0nXv2VvDl0jNomvahp8v8ACl2izx/mNrD9a8c8c/BHxn4IR7m4sBqOnpyb2wJlRR6sv3l/EY96
9E0P9paNpFj1WK4tx03NiZPzGGH5GvXfDXjnTvEFulxYXcTB+AUcMje2fX2ODU6o091nw3u3DIOc
9xXtv7N2o+EdH1Ce5u4Wn8TNlbfzsBYosc+T6uR16HHA4zXoXxK+Aei+NEm1Lw+kOj66QWMajbb3
Z/2gPuMf7w/EHrXzFqemal4b1aWxv4J7HULOTDo2VeNh0IP6gj60h6o+9YbpLuNZ45A6vyGqnrGs
22j2kk9xKiBFLku2AoHViewFeIfCP4yHULOay1W4hjv7aIyO8pCpPGB/rPZh3/P6ecfFT4sXPjS8
k07T5pBpKtl36G7Ydz6IOw/E+xZLUabegvxc+Kt142vJNP0+WSPR0b5m5DXbD+I+ijsv4n24LTtI
utSMn2ZA3lruJJ/ID3NItrK8BnEbGNW2l8cA+ma0fDt7/ZWpxzNnyWOyUf7J7/h1rGrUai3Hc2pw
V0mZUBlt5kmido5Y2DIynBVgeD9c19e/CDxsni/w9DJKVFyPkmUfwygfN+DD5hXzX400P+ztQW5h
X/R7sb1I6bu4/r+NbnwX8VP4d8WJZtJtg1DEfJ4WUcofx5X/AIFSo1lUimuoq1Nwdn0Pd/jT4KHi
zwlcLDGGvbfM9scc+Yo+7/wIZH1xXyNE2Tzn6elfe8YTVNPDp0lTI9j/APrr46+K/hb/AIRbx1fQ
xx7La7P2uEdgHJ3AfRgw/KrqLQmD1Nv4ayR6xpl/4duiCjIXjz/dPDY+hwfxrhNUsJbC7ntZlxJC
5jYe4OK1/Buq/wBja7ZXhOI1kCye6Nw36H9K6T4uaGLLXI76MDyr6PdkdC64B/Taa8SM/ZYpx6S1
+Z67j7TDqXWP5Hl0qYNVnGDWhcx47VRkH6V7NN3PLmrMjopaStCAzRRSUDClpKWgAooooAPyooNJ
QAtJRxS0AFFFFAgoopOKBi0UUlAC0UUUCCiiigYUUUUAFLSUooAUUUDpRmgQ2iiigYUUUUCCiiig
YlLRRQAUUUUCCiiigYUUUCgAooooEFFFFAwo/CiigApaSigBaDSdqKACiiigAoooFAE0S5NaFtH0
qlAvNa1rGSvAye1bU0cleVkes+GUHh34U3upfcnvA5Q9/mPlr/U15Pc8ZAr134lJ/YvgjQtHTgts
3D/cQZ/Vq8hnIyT6V3YnS0eyPDyr3+es/tNn0R+y/wCG1g0i91yWMb7yfy0Y/wDPOP8Axdj+Vd18
ZPEI0Hw3I+fuI07D1xwo/FiPyq98LdGGgeCNIstoDJaxl/8AeYb2/Vq8t/aW1k/ZUsVbmeZY8f7K
Dcf/AB4ivOWsj6BvlifPCl5ZGllJZ3JZmPcnkmvRNRgHhnwRBbAbbu++/wCo3DLfkuBXL+FdH/tf
XrGzK5R5QX/3Ryf0FdH8Sbs3HiH7Iv8Aq7SMLj/ab5j/AErvox5abn8jxcVV568aXbVnHWlhJfXU
VvEMySsEX8a6Hxg0WnWdvo9sAAqhnPfHb8ScmtL4e6Us97cX8g+S2jwCezN3/IGuV1u8OoalcXR6
SOSvsvQfpQ48lO/cqFX2tbl6RMpEycYra0m1luJ4oIY3llkYRoijJYngAVmRrlq94/Zt8DjUdSn8
U3kYMFg3k2oYcNORkt/wFT+be1c6fKrne05vlR698K/h3aeBNFEt0sbapOmbqbtGOvlqf7o7nufw
ql8QPiNFYQm1tjvZx8kYOC4/vMey/wA6f8TfG8Xh3T3hVgTgApn77n7qfTufavH9ChuPE+ovcXcp
O475pT29h/T0qsPR9pLnmc2OxPsYezpmdqVvq3ie7MkzNKR0HSOMew7fzrNudG0rTCftkr3Mo6xx
9B/n616PeRfaVSw0mFvLPyqIx80hrPuvh7Fap5mpSFn6+TEcBfq3f8K7qkYxWp42Gryqy0PNrnVr
CEEQaTAAO74z/KsS91qxlys+jwFfVCM/yr0HU9LsLdWWGzhUD/ZBP615Jds29ue5rhm7nvUk1uWG
sNI1I4tJ2tJj0jl6H6f/AK6XTNQ13wNqK3VlO9vITyB80Uw9GHQ/zrGlYZrR0zXEK/YdS/fWr8Bm
6x/j6fyrnZ2R1Pp/4X/FSx8dWPkMRb6nAoM1szZIH95T3X9R3pfi98Nrb4kaM09rGkfiOyjJtpun
2lRz5Ln+R7H2Jr5gM+oeDdct9Q064aOaJhJBMOjDuD6gjgjuDX1Z4G8YweNfDNprdriOT7k0YOTD
KOq/4eoIpF7HxvNFJDK8UsbxyoxR0cYZSDggj1ojXJFezftGeB0sdVtvF9hEEtdVPlXaqOEuQPvf
8CAz9VPrXj0a81EmXE7nwZ5Os6bcaJcgZ2lozjnHr9QcGuauLGWyupbeZdskTFGHuKs+Hb5tM1W2
uxnEbjePVTwR+Wa7D4j6MtrqNvfxj93dx8kd2XHP4givIlV9lX5ekvzPTjT9pS5uqHWMA8T+Ap7c
jfd6dynqQBkfmuR+FedsZIZUnhYpIjB0YdQQcg/nXoXwwufI8QtZv9y8iK4PQsvI/TNc14p0U6Lr
l9ZYwsUp2f7h5X9CKjDVeStKl80VXp81OM/kz61+Fuur4i8N212D/rolnA9CeGH4MDXnX7T/AIXE
mmWeuRp81rNscj/nnJ/g6j/vqpv2Zda83SJNPdsm1uWjA/2JBuH/AI8Gr0f4t6Guv+BtVtAu52tZ
NvH8Sjev6rXst3R5aVmfGNp1xXrfitP+Ei+FOm6rjdNZlA578Hy2/wDZTXkVqwJBHevZPhzF/bvw
98QaO3zMgcoPTcmR/wCPLXzuZ+5yVf5Wj2sDqpQ7o8Vuo+tZkq4JrevIvlzisW4XDGvYoyuebWjZ
lM0UrDBpK6zAKKKKACiiigAooooAQ0vaiigAooooAKKKKACkpaKAEpaKKACiiigAooooAPwooooA
KKKO9AhwooxQelAxtFFFAgooooAKKKKACiiigAooooAKKKKBhRRRQIKKOtFABRRRQMKKWkoEH4Uv
FJRQAUUUUDCiiigQUq9aSlUc0Ay7bLkiuk8O2n2vVLG3xnzriNPzYCucteorufh7CJvFujIR1u4z
+Rz/AErqoK7R5mOlanJ+R2Xx0l/4m2m2y/djt3fH+82P5LXldnaG+1azsxybi4jix/vMB/WvTPjU
xbxYq9ktIx+eT/WuM8DWwufHvh+I8g6hCfybP9K3xT95nn5QrUIo+zrHbHCqKAFU4H06f0r5i+P1
8brxRaQE5CQvKfq7n+iivpMTeXCSOymvlX4v3Bm8eXCn/lnBCv8A47n+tccFqezWdkXfg5pq3PiC
edlyILY49ixA/lmue15zfa1f3XXzZ3YfTPH6V3XwaiEdnrl0OscSYP0DGuISPeMnqeTXqW/dRR8x
GpfFVJdrI6fToTo3w2vL0fLJdMwB+pCD9M15rNXrvjS2Fl8NtGgXjzfKJ9/lZv5mvIrkYJxUYrSy
8joyqXOpzfVsji4PSvtnwNo8XgvwHpenFQr29oJ7j3lcb3/U4/CvjbwnajUvFGj2LDK3F7DGR6gu
M/pX2j4lvFFjcKpxucJ+Gf8AAV509bI9+krXZ85fFDxDLqvil7YuWW2PI9ZG5b8uB+FWrfUho2nw
6ejYkkG+Yj+X+fSuPguP7X8TSXDnPm3Lyn6bif8ACri3X2zxKI3b5PN2n/dXr/Ku2nLlPKxFL2lz
3fwe8GmaUJ5gDeTrnJ/gU9F/qa5/x14stdJj+f8AfXLjKQqe3qT2FZD+Jlt4ZJpH+WNSx/AV5Tq+
uzaldTXVw5aSU5PPT2/ClKfM22TSw3s0oxJNa8V6neOx+0CFT/DEoGPx61yNxJkmrF1c7ieazpZN
xrmlI9OlBkUhzUOCTUmCxqRYc1zykdkYaGpp+dY0qbTpPmmtx5kDHrj0/p+Negfs3+I207xbP4fn
ci21aI7FPRZ0BI/EruH4CvPdCzb6rbsOAzbD9Dx/hWlpEzeG/H1hexHb9m1CKUY/ulxkfkTUqZbj
ofTnjvQV8TeBtd0Rk3TCA3EHqJY/mGPrjH418fxjJB7GvuCaVYdd2fwu2D9CK+LtatBp+v6lZAYF
vdyxAewcgU6mxNPcfajnpXrGq2x1v4W6fqBG6W0ZQx78Eof6V5ZYJuIr23wVZ/bvhXrcDDPleaw9
vlVv5ivnM1ly8k10aPbwCupRfVHnPhpvsHiDTrnoI7hCfpnB/Q1v/GnTFtvEkU6rxcWyk/VSV/kB
WC8flOHXgqc/lXd/G6EPBol1/wA9InH57T/WsXUtiYS73Ru4fupIz/2db82vinULXOBJBHMB7pJ/
g5r6Z1NlmtXjblSRke3T+Rr5P+CE/lfEaCMf8tbWdT/3yD/SvqKSfzF2nvX01J3ijwKukmfEt1aG
w1e8siMG3uJIf++WI/pXr3wFcNqup2jfdlt1fH+62P5NXnnju1Fp8QfEEQGAL+Uj8Tn+td78DDt8
Xbf79rIP5H+leHmyvRkj08E7STPN/ENp9kv7u3xjypnjx9GI/pXK3S4Neg/EWAW/izWUAwBeSn82
J/rXA3nU12YKV4JmOKVmzOfrTcU9+tNr1EcIlFLRQISiiigAooooAKKKOaACiiigAooooAKKKKAC
iiigAooooGFFFFAgooooAKWkpaBiig0dqDQA2iiigQUUUUAFFFFAwooooAKKKKACiiigQUUUUDCi
kpaACiiigAooozQIOKKKKBhRRS0AJRiiigApydabSr1piZetuorvvhmwHjPRien2pf61wFr1Fdp4
FuBb+J9Il6bbuLP4sB/WurD/ABI8rMF+6l6M674z/wDI3yf9e0X8jXL/AA3IHxF8PE/8/wBH/Wus
+NcezxNDJ2ktE/RmFcJ4RvBZeNNDnzgJfwE/QuB/WtsT8TOLKnejBn13PP8AK6+xFfL3xZUp8QtQ
B/uQn/yGK+mLglZnB9a+dvjlZm18fvJjie0hcfgCv9K5YaM9erqjoPg+/wDxI/EKDqYx/wCgPXFw
kY/Cun+DNwDNqtqTxLCjY/Ej+tce8ht5XjbqjFT+BxXpv+HFny8YP6zVXoejfEVg3gbQSOgEf/oq
vGrz7xr1bxNdf2h8MNMnU5MBjB9sZT/CvJbpsk1ni3qvQ6Mmg1Brs2a/w6lWL4heG3c/KNSgz/32
K+tPEAaSOWMdfMP9a+MdKvzpmr2V+OtrcRzf98sG/pX2tqEkc83mxkNHKFlQjuCARXnvc+iitD5I
8Nz+Vq6huD8y/jVabUJbXUZZY32Osj4P4mrHii3bwt461GzkGBb3jEe6Mcg/98sKydfzBqUh/hl/
eKfr1/Wr5jF09S9deJb6eB4ZJ9yOMEbRWNJdk96qvMTULSVLkXGmSyTZPWo+WNNXLGrMMWTWE52O
unTCOHPar1vZtICQOOlS2lm0rKqqWZjgADkmux/4R1tL03zJhhwuT/vHtXBUrWO6FE5PT7Um/twB
z5q/zqz4ggL+ItqfeMkYH14rZ0LTS+oo5HyxDzGP8v1qz4P0g+KfiTpNsilkmvlkb2jQ7z+i0qVX
mYVKVkfR+pqy69GvcFM18heMXD+Ndedeh1C4I/7+Gvr6/uYxrF3eyECK33yMT0CovP8AKvi65uGv
b64vG+9cSvKf+BMT/Wu6b0OKC1NPTfvCvePhwVX4d+ICehWX/wBFV4Jp74YV7X4buxpvwk1OdiAb
hpFX3yVT/Gvms3Xupd2j3cD1ODuMc/Su4+NTY0Xw6n8XlHP/AHwlefrL9onSNersFA+pxXafHGcC
fSbUH/VQO2PxA/8AZa53F/WKa9TeT/dyZzvwRQv8T7ADn9zOT/37NfSUFwWukTPBbFfPn7PNobn4
kGbB229jPIT6Z2r/AFr3nTyZNQiA7sT/ADr6ygvcPna3xHzR8TMf8LK8Q4/5/W/kK7D4If8AI4xe
1vL/ACFcF41u/tvj7xBODkNqEwB+jkf0r0D4Fpv8TzSf887R/wBWUV4eau1KR6mCV2kcl8T2DeM9
aP8A09v/ADrzu7+8a7fx7cC58UaxKDkNeSkf99muHuzzXVgFanH0McW/eZRk602nN1pteqjgCkpa
T8qACiigUAFFFFAgooooGFFFFABRRRQAUUUlAC9KKKSgBRRRRQAUUUdqACiiigApaSloAWigUUAN
ooPSigAooooEFFFFAwooooASloooAKKKKACiiigAooooAKKDRQAUUGjAoAKKO1FABS0UhoAKKDRx
QAc0L1FFKOCKALducEVv6RdG1uYJwcGKRXH4EH+lc7C2PzrTt5cDHrW9OVjhxEOZWPYPjcgmfR79
eVkjkTI+oYfzNeRNO1rcx3CnDROsg+oOf6V6x4ql/t/4W6VqA+Z7Xy9x/ONv1xXklyvPNdmLXvX7
nj5M7UuR7xbX4n2VNcLcxwXUZBS4iWVT6gjI/nXjX7RlhtvPD+qqPlmt5Ldj7qwYf+hGu9+Herf2
38N9Cu926SCM2kv+9Gdv8gD+NZfxn0v+1/hpNcou6bSblLj38s/K3/oWfwrhTsz3JK6seU/CzU/s
XieOMtgXETxfj94f+g1R8WxfYfEuow8hfOLr9G+YfzrndK1J9O1C2vIzzBKsg98H/Cux+JcSyXVl
q0B3RXMWwsPUcr+h/Su+MuajbseJUpcmLUv5l+RpeG5/7Y8DanpOd0kRYoPr8y/qDXmkzd/Wup8B
6uLDWfJdsR3S+Xz/AHhyv+H41j+LrAaZrNxEoxE58yP/AHTz+nIqaz56al20NcJD2VecO+phsecH
pX1R8L/FI8S/DzS5y+6605f7PuOecp9wn6rivlJm5ru/g746Twf4ka2v5Nuk6mBBcEniJs/JJ+B4
PsfauFs9hLQ7L9ofwqziy8X2iZjcC0vcD7rD/Vsfryv4LXlsYOvaUEXm8tRwO7r/AJ/Wvq6a0s7+
2u9G1aJZ9PvYzFKvYqejA/kQexANfM3jrwPqvwv8SfZ3LSWzkvZXYHyXEfof9odCPx6EUAtTjGJB
wQQaQZJroLi3tPECm4tGWG8xmSFjw3uP8fzrDlgltZfLniaNv9odfp61MmaxQ+JM1r2GnzTuAqge
5OKzrZcnOK3LCdoSCBz71x1ZHVSiegeDdAsrHF1cMryqM724WP6f41e1111aVYrZT5CH5eOZG9cf
yrm9Glu9SkWJFeU/3VHArv7QWXhyATXTLPfEfJEp4T3P+P5V4WLrNOyPZw9NWuzmNXsh4e0k2/H2
y6HzY/gX/PH511nwL8OHTINQ8YXKYO02liCPvE/fYfoP++qoeH/B+o/EfXmBZo7ZCGu7rHyxJ/dH
uR0H416zc29rFFb6Zp6JbabYx7IxnCqoHLE/1+tdmBT5eaRyYxq/KjhPit4gHh74f3xD4u9VP2GH
nnaeZG/75yPxFfMY+9XcfFrxsvjHxKTaMf7LsFNvaD+8M/NJ/wACP6AVwgYZr1E7nnNWNG1bac16
v4uuv7F8A6PoucSSlWkH0G4/+PMK878FaaNU122idcwxt5sv+6vOPxOBWz8QdcGqa+0aNmK0XyRj
pu6sfz4/CvHxVP2uIhDtq/0PTw8+SjKXfQd4Og/tDxTpkB5Xzw7f7q/Mf5VofF3VhfeK5Y1bItok
i/H7x/VqPhdGkN5e6xcYWK1iKBj6nlv/AB0frXEatqsmp6hc3sp+a4laQ57ZPSpp0ufFOXSKt82V
Opy0Eu7PaP2adP2r4p1thxFbx2qN/tMSx/kter6VKttNJdSHEdtE0rE9gBz+ma5P4RaX/YHwgspH
XbPrVy92fXywdq/ooP8AwKrXjzVBoPwy8QX+7bLPELOH1LOdv8mJ/CvfirRPGk7yPmBbpr69nu3+
9PK8p+rMT/WvZfgUogk1nUX4SKKNM/izH/0EV4tZrtx7V7D4Vm/sD4S6vqJ+WS78wIfXOI1/XNfP
5s70+VbtpHsYBe9d9EeXaxdm6uJ5yeZXZz+JJ/rXO3LZNaV1JxjPasmZstXq4eHKkjhryuysx5pK
CeaSu05Qo/Gj8aKACiiigBcUlFFABRzRRQAUUUUAFFFFAgpKXjNJxQMPxpaKKACiiigAooooAKKK
KACl9qPpR6UALRRRQA3pRRRQIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKK
KAA0UUUDCiiigQCilxSUASxtg/Wr1u9Zyn9KtwPgjmrizGpE9i+HEq654M1fQHOXXdsB9HGR/wCP
LXmF2hVmVhhgcEehro/htrf9k+JIFZ9sV0DA/PGT90/mB+dM+IemjTPEVxsXEVwfPT/gXUfnmvRq
PnoqXbQ8GhH2OLnDpLVfqeh/s766J7DWvDcj/Ou29twfwV8fiEP416jawwaql1pN4M22oQPbyA/7
QIr5Y8D+KW8HeL9O1jJ8mKTZcAfxRNw/6c/UCvqK7/c3SzQODHJiWJ1PBB5BFcB7Z8matplz4f1i
90i8BW4sp3gf3KnGfxGD+NdrpEv/AAk3gyXTmIa6s8eXnrxyv6ZWuo/aN8Ijz7DxxYx/uL9Vtr3a
PuTqPlY/UDH/AAEeteUeHNdbRdRSYk+U3ySgf3fX8OtbUKnK7PZnNi6DnG8d1qisJ3hkDKSjKcg9
wRW/4n1Wz1nR7S5aQC9B2lB1/wBrPoO4rM8XQJb6mZ4GUxXQ8wKD0Pf8D1rHjEk8ixxqzu7BVVRl
mJ4AA7mk5uN4lRpKpy1OoxQ8kixorO7kKqqMliegA7mtHxF4Z1jwpqP9m65YS2N0YkmEUo6owyDk
cH0PoQR2r6U+DvwVt/AVpD4o8UQJL4glXdaWTYIsgf4m/wCmnv8Aw9Bzk10/jzwRpfxT0X+zdSZb
XVICzWF+F5jY/wALeqHuPxHNc+52WtoeP/CT4oRz20HhjX7gLJGAljeSHqO0Tn/0E/h6V6xqMGk+
INKl0DxPZi5sX+6x4eBuzKeoI9R+o4r5S8V+FtX8FazNpGt2jW11FyO6Sr2dD/Ep9a6/wX8ZrrSY
o9N8QLLf2CALHcLzPCPTn74/X60xWfQl8efAjxH4Yd9R0HzNd0gfOk9qMzxD/bQcnHqufoK4ez8Q
XI/cXkMd0qnBWQYYfX/64r6Z8NeJUv4RfeHNVS5hPLCJslfZkPIP1FX9Vi8LeJ8jxR4T0+9m6G5i
Xy5v++hg/rSlEpTtufNkF9oD4MmnSxn/AGG4/nWlb6joUXMenSSMP+ejcfzr1y4+Evwoun3Rr4hs
c/wxz7gPzDVasPhV8K7NtzR+IL7H8MtxtU/98ha5qlFs3hWSPKovFt2ALezjitFY4CxLlj9P/rCv
SPBHwt1vXQuoa8ZNI00/Mzz/AOulH+yp5GfVvyNd3o8Xhzw+VHhrwvY2cvQTunmS/wDfR5/WmeIf
FdposP23xJqsdqnVUc5kf2RBya45YSF7yOyOKla0TqbdLKw0+PR9CthbWSdcfekPdmP9TXh/xk+J
9u9vN4Z8P3Akjb5b28jPD+saH09T36DvXPeOvjhe69BLpeiJJpumOCsjk/v7gejEfdX/AGR+Jrif
C/hnWPHOsx6TotsZ525ZjxHCndnbsv8APtVqLeiIcktSho3hrWPFmoPp+h2Et7cpE8zRpjhFHJye
PYepIFYTB45GjdWR1JVlYYKkdQR2NfZXhTwjpXwy0caVpLLc6jKQ99fMvMrD+EeijsO31Ncj8W/g
3B47tpvE/hmBYtfiXdeWS8C9A/iX/pp/6F0POM9sadkckql2eK+F9Zs9D0G7uY5Ab9m27D1/2ceo
6mud85pHySWdjknuTVSVXhdo3VkdCVZWGCpHBBHY1r+EoI59RNzO6CK1HmFSep7ceg61yypKnzVO
5vGo52gdZrU48M+CodLQ7bu9yZcdRnBb+i1x+gaNc+KNf0/RLMEz39wkCkfw5PLfQDJ/CjxBrra3
qL3GT5Y+SIHso/x617J+zT4RFuNT8fXsX7u0RrOw3D78zD52H0BC5/2m9KMLQcI3lu9R4irzPTZH
rOtC3spbbSbJcWemwJaxKOwUAf0FeU/tG6+ttYaF4Wif58G/uQD0JyqA/m5/AV6ZalWuWuLmQCOM
NNNI3QAckmvlfxr4ok8Z+MNS1ti3lTylYFP8MS8IPyGfqTXZU0RyU9Xcr2aMzBVGSeAPU16j8SZh
oPgrRvDqHDNtaQeyDJ/8eb9K4/4c6WNU8R2wZcxW58+T6KeB+JxS/EvXv7Y8S3Gxt0VqPs6e+PvH
8814FaPtcTGHSOv+R7NJ+zoSl30OOupOvNZ8jdasXD5NU3Ne1TjY8ubuxlFFFbEBRS0UCEooooAK
KKKBhRRRigQUUUUAFFFFABRRRQMKKKKBBRRRQAUUUUDCiiigQtFFFAxRRQOlFADaKKKBBRRRQAUU
UUAFFFFABRRRQMKKKKBBRRRn6UDCiiigAooooEFFFFABRRSUDFooFFABRRS5oEHakoyKKAQA4NTx
PjioKepxzTQpI0recoQythgcgjsa9A8SyDxX4SttVjGbm2GZAOvo4/ka81jfFdb4H1kW12+nzkGC
64APQP8A/XHH5V2Yee8HszycbRelWO8TlZV3dq+iPgt4pXxP4POjXD7tS0UBUyeZLc/dP4fd/BfW
vDfEejnR9QkgGfJb54j6qe34dKPCPiq78F+IbXWbPLNC2JIs4EsZ+8h+o/UA1hKLi7M7aU1OKaPq
37JYeI9Gv/DGr82WpRlA3eKT+Fh7ggH6ivkfxP4e1Dwnr15oupxlLm0kKE44kX+F19iMEV9FeJfi
F4f0TQYPEaTi5hvU8yztkOHmbuD/AHQD1Pbp1r578SeJdW8b65JqmpytcXdwQiIgOFXosaD054HU
/U1LNY+Zj/vZnRQHkdsIqgEsewAH9K+pPgv8H4Ph5aw+KvFVuk3iGVd1lYvyLIH+Jv8App/6D0HO
aX4O/Bi2+H9nB4r8V26S6/Ku6xsHwRZgj77f9NP/AEHoOenc3FzNdzvPO5d2PJ/pU7jfulq4vJb2
ZppnLO3JNPtrU3BZmZY4oxukkY4VAOck1DY2zXTkbgkaDdJI3AQe5rwT42/GpNf8zwr4VnKaJGdt
zdIcG+YdQD/zz/8AQvpim9Air6lH4+/Fey8b3UOhaNDDPp2nSZ/tB0BkmfGD5bHlU/8AQuvTFeQq
pNaOnaNd6sJDbR7hGOSTgZ9B70x7GW3kMU0TxuOqsMEVi6kb2vqbKm7XG2F5dabcLc2dxNbTr0ki
cqw/EV2+m/GnxZYosVzNa6lGOP8ASoQW/wC+lwfzzXFeSfSnLbH0qXVsP2Vz06D46EjNz4XtHbuY
7llH8jT3+PUif8evheyQ9jLcM/8AQV5mLYntQbRvSpda5Soncal8bvF+oRmKC6g02M8bbOIKf++j
k/liuIvdQub+dri6nluJn+9JK5Zj+JqMwEdqTyuOlTdMrlaIWlPNesfAn4s2vg+eXw9rKxwaVfyb
hfRqFkt5CMfOw5Ke/wDD9M15WlnLPKsUMTyO3RUGTVjUNGvNKEZuodgkGQQcj6fWrjOKdr6kSi2r
2Ps6705rNlYMJYZBujlU5Dg89aS3uJbWVZYW2uvQivCvgx8bF0BIvCviuZpdEkOy3unOWsmPQE/8
8/8A0H6V7zdWZtZFwwlikG6ORTkOD0INdKdznkrbHm/xj+D8Pjy2m8TeGYFh1+MbruzXgXoH8Q/6
ae/8XQ8818xMJYJHRg8Ui5R1IKkdiCP6V9zWzPBKJIm2sO9eefGb4LweOLabxN4Yt1i16Nd11Zpg
C9AH3l/6af8AoXQ81MkVFnzn4R8Mal4y8Q2WhaZGXuLp9u7HyxL/ABO3oAMn/wDXX2DJaafoGkaf
4X0j5bDS4xGD3kk/ic+5JJ+pNfH/AIa8Uaz4G1xNU0md7S9g3RurDAZejRuPT1HYj1FfRPhr4laD
rnhu48RSzC2jsU33tuxy8TdlH94Meh79OuaIpBJszfjj4rHhzwmNEtpNuoayCJMHmO3H3v8Avr7v
4mvniAba1PFviu88a+IbrWbzKtM2I4s5EUY+6g+g/Uk0/wAM6Kda1KK3IPkr88rDso/x6VhXmopy
fQ2owbaSO08MzDwj4PutXkAF1dL+6B6+iD+bV53cTsxLMSzE5JPc103jzWlu71NOgIFvacEDoXx/
QcfnXHSyZPWuHCUXrUlvI7MTUWlNbIjlbJqBjzT2PfNR16cVY4WFFFFMkWkoozQAUUUUDCiiigAo
oooAKKSigBaKKKBBRRRmgAooooGFFFFAhaKKKBhSUv40UAJS0lLQAtBo7UUCG0UUUDCiiigAoooo
EFFJRQMWiiigAooooAKKKKAD86O1FFABRRRQIKSlooGJRS0UAFFFFAgpKKUmgYn4UUUtABSikooA
lRsGrUMpVgQSCOhHaqQNSo+KuLMpxud3LOnizQ8MR9ut/wBT/gf51w04ZWZXBBBwQeoNWrHUp7CQ
ywSbHKlTxnIqBjLdzdHllkbAAG5nYnt6k1rUqKaT6nNQouk2lsVsSTMkSh5GJ2ogySST0A9yegr6
i+DXwgtvhzaQeK/Fluk3iGZd9jp78iyH95v+mn/oPQc9G/CP4P2vw3tIfFniu3SbxFKu6x09+RZg
/wAbf9NP/Qeg56dfc3s9/cvc3MheRzyew9h7Vilc6m7Ghc6hNf3DTzuXdup9PYe1TWVm94x+YJGg
3SSMcBAOpJqhYxNcSbdwVFGXc8BR614n8ZvjSusxS+FPCs5TSFOy7u0PN4e6qf8Ann7/AMX0609C
UrjPjX8bBrazeE/CczR6MhKXV4hw18R1VT/zz/8AQvp18cijkaNpRG5jQgFgOAe3NMK/59K3fD+v
HTV+zT26TWrHkAAMM9fr+NYVZSSvFXN6cU3Z6FbTL2506YTWsrRt3x0P1Heu2sPFmlanELfXtPUj
p5qLuA/DqPwqODwto3iKMy6NeJBNjJhPT/vnqPwyKydQ8LavpJJuLKQxD/lrEN6fmOn415dWpRrO
z0l9zPQpwqU9VqvvR1sPgHQtd+fQ9ajDH/lk7Bsfhww/Wkf4Q+IYj+6htrkdjHLgn8GxXFWq/MGH
BHcdRXVaV4r13TQBbareRqOimQsPyORXFVjiIfBO/qdcHSl8UbehY/4Vl4ki4OjXB/3cH+Rpy/DL
xHJwNGuR/vAD+ZrUi+J/ihAB/aEb4/vwIf6UT/FDxU4/5CKJ/uQIP6Vy+1xl/s/ibclHzM4fB/xD
Kf3sVtbL6ySZP5LmmT+BNC0D5tc1hWYc+UhCZ/Dlj+lVtU8W69qSlbnVryRT1USFR+QxXK3SfMWP
JPc9TXVSjiJ/xJ2XkY1HSj8Mb+p0F94r0vT42t9C09VH/PV1wD746n8TXHalqF3qEvmXUzSN2z0X
6DtWzY+FNZ1XDQWMiRH/AJayjYv5nr+Fa8nhfRvD6CXWbxJ5sZEI6fgvU/jgV2U6lGk7LWX3s5Jw
q1NXovwOAkikEYlKMI2OA5HBPpmvYfgn8af7B8nwp4pmL6M5CWt05ybJj0Un/nnn/vn6V514g8QH
Uk+yW8CQ2ikYBA3HHT6fhWDt+nNepSlJq8lY4KkYp2Tufdr2/lY2sHRhlXByGHY0+GR4XV0OGHQ1
85/B341NoKw+GvElwW0zIW1u3OTansjH/nn7/wAP06fRMEsdwm5GB78HP0P0rYx2PLPjX8Go/GcU
3ibw3AsWuIN11aLwL4D+Iekn/oXfmvmErJE0kLeZG2dskbZU5B6MPY9j3r75RSrAqSCK8n+NPwUi
8VQy+I/D0Kx62g3XFuowt6B3HpJ7/wAXQ880mikz5hhViwVVLMTgAdSa76KZPB/h/gr/AGhc+nY/
4L/OuE/e2sxBDxSxtgggqyMD+hFT3+q3OpSiW5k3sqhR2wBXJXouo0nsdNKooJtbkc0pYkkkk8km
qzGhpM0xmraMbGTY1jk0lFFaEhRRRQAUUgpaACiiigAooooACaTNFFABS0UUAFFFFABSUtJQAUUt
AoAKKKKBBRRRQMM0CigUALRRRQAoooooAbRRRQIKKKKACiiigYlLRRQIKKKKACiiigYUUUUCCiii
gAooooAKKKKBhRRRQIKMUUUAFFFFAwoo5ooEFFFFAB0pc0nWpI4nldY40Z3chVVRksT0AHc0DEj3
vIsaKzu5CqqjJYngADua+ofhD8JrT4c2MHivxVAk/iGVd1lYNgizBH3m/wCmnv8Aw9Bz0pfCf4T2
/wAObWHxT4ot1m8QSrusrFuRZj+83+3/AOg9Bz06y6v7i+uHuLmQvI/U9h7D0FUlcylK2xbvdQn1
G5e4uHLyOeT2HsPai3gedsAhVHLMeij1qG0hNy+AQoHLMeij1rxv4tfFtdTSbwz4amK6aMpdXaHm
6PdVP9z1P8X061sQlcj+L/xg/tVJvC/hmcppikpd3iHBuz3VT/c9T/F9OvJfDX4c3vjrUC8jNaaP
bEfarvH/AI4merH9Op7CuQ8vPSux8AfEvWvAchhh23umSNulsZj8pJ6lD/C36HuKk02Wh7vqfw28
A+KNKg0hrA6M9onl2t/bgBwP9v8Av5PJ3evUV4/43+CPirwQr3f2carpQ5W+sQXAX1dOqfqPevZP
C/izw146hDaLeC2vsZfT7khZF+n94e4z+FbttqmqaFLsjd4lzyjDKN/n2ocbiU2tz5EguWjdZIpG
VlPDIcEfQiuy0L4j61ppVZnjvYh2nHzY/wB4c/nmvctd8E+A/HLNLq+jNpV+/W+007CT6svQ/iD9
a4jVv2adVUNN4W1/TtYh6iKY+RMPbup/SuOvhI1FaaudVDEyg7xZXtPGfgrWwP7Z0PyJT1kSMN/4
8uG/Sr8eh/DfU+bXW3tCf4TNt/R1/rXnesfDzxp4cZv7Q8NapGi9ZI4TKn/fSZFYYuXhbZKrRsOo
cbSPwNeRUyq38ObXzPThj7/Ekz2qH4Z+GZxuh8WJt93iP9RT5Phl4YhGZ/FqY9niH9TXjcd+AOCp
ofUBjqtc/wDZ9f8A5+v7ka/W6X8p6vJonwz0o5utakvCP4RMWz+CLVO58d+CdEUjRNC86UdJGjC/
+PNlq8pe6aVtsYLseyDJ/StvRvh7408Ruo03w1qkyN/y0eExx/8AfT4FdFPKr/xJt/Mynj7fAkif
X/iPreqsywvHYxHtB97H+8efyxXGz3DM5eSRmZjksxyT+Ne46D+y/rtzsl8Sa1YaRCeTFAfPm+nZ
R+Zr07wv8JvA/gl0msNJ/tK+Xpe6j+8YH1Vfur+Az7161DCwpK0VY86riJTd5O58+eBPgh4s8dbL
pbX+ytKPLX96Cikf7Cfef8MD3r3K1+CfgvSPDk+jQ2Bv5rhds+o3P+uc/wCxj/VgHkY/HNdze6nh
fMurgKvYE4H4CvPvG/xk0TwtG8PnGS6x8sEWGlb69kHua60jllM+cviF4C1HwFrDWl0GmtJSTb3O
OJF9G9GHcfiOK7P4PfGGbQJYNB124JsMhLW6kOfs+f4H9Y/f+H6dOO8bePtX8b3GbtxDaK26O1jO
VB/vMerN7muW2EVQr3Wp99afcw38AkjIzgblznH+I96ueUGXaRxXyt8H/jDP4dmg0bWLki0B2W1z
Ic+R/sP6oex/h+nT6k0rVbbVrcSwkBxw6ZyVP9R6Ghgux4r8c/g0NbEniHQoFXVQN00KjC3gHcek
g/8AHvrXzIxdHZHVlZSVZWGCpHUEV+iM9rHdRNFKu5GHIr58+NvwRfUJpNb0aEDUPvOijC3gH8pB
/wCPfWluO9j5x3UhNPeN4mZHVlZSVKsMEEdjTDSKCkpaSgYUYoooAKKKWgQlFFFABRRRQMKKKKBB
RRRQAUUUUDE5paKKACiiigQUUUUAFFFFAwpaSigQUoxSUo60ALS0UGgYyiiigQUUUUAFFFFAwooo
oEFFFFAwooooEHaiiigAooooGFFFFABRRRQIKKKKACiiigYUUUUCAUppKKACiiigYV778GvD/hTw
ekfiDXdX0e41xl3W1u13GUssjgnnmT3/AIe3PNeBUm1euB+VNCaufXV54k0e/ne4n8S6VJI3U/ak
/Ic9KqnWtCB58Q6T/wCBSf418pcY6D8qaQp7D8qrmM/ZnrXxU+K/25ZfDXhy4xYD5bu7jPNye6Kf
7nqe/wBOvlifNUAGCMVKhxSvcq1lodNZeHbbUtPV7S6DXKj51bgZ9MdvrWReWE9jKYriJo3HY9/p
60y1u5bWRZYZGjcdGU11Vh4msNShFprluhU8CULx9SOo+oroioTVtmcFSVSm77r8TkFaWKRZIpGj
kQ7ldCQyn1BHSvSfCfx38RaOiWmtRJrtmOMzHbOo9nx83/AgfrWVefD9rmP7TolzHcxNyEZhn8G6
H8cVzl1pN1p8piu7eSCQdnXH5etKVCUd0Oni6dTRPU+jNC+JPgbxIFWHUzpN03/LC+GwZ9m+6fzr
pmsZ1UTW7LMh5WSF8g/QivkVoj0q7pWt6zoUm/StUvbI+kMrKp+q9D+VRZm/MmfWltrerWjAC6nG
O0nP86vnXDdjF9YadeZ/57QBs/nXzjpfxw8aWKhZ7mzv1H/PzbjP5rit+D9oO9IH2vw3ZOe5hmZM
/gQalxuNTt1PZpbXw1cHM3g7QHPr9kT/AOJp0Gn+GYyDF4P0BD6/ZE/+JryBP2g7Qff8N3AP+zdL
/wDE0r/tBQH/AFXh64H+9cr/AEWlyLsV7R9z3a1vo7ZcWWnafaenk26rj8hS3Gq3TjM10yj/AHtt
fPN38ftScEW2jQR+8twzfoAK53Uvi/4svwVSe1tAf+eMPP5tk01AXtD6Yn8Q2ForSSXAYDqw6D6k
8Vw3iX46eH9IV4ra4FzMONlsPMOfdvuj9a+ctS1TVNXfdqGoXV0fSWQkD8OlVFi7U+Ul1Ds/Fnxh
8ReIGeO0c6dA3BMbbpWHu/b8MVwJVnYu5LMxyWY5JPua1LPSrnUJRDa28k8h/hRc/wD6q6W0+Hxt
o/tWt3SW0K8mNWGfxboPwzWsaEpbI56mMp09G9Tj7LT7i/mENtE0rnsvb3J7Vuah4ctNJ0xmvLof
a2GUC9AfQDv9av3/AIp0/S4TaaFbIAP+WpXj6+rfU1yN3dzXcrTTytLI3VmOabUIK27FCVSq09l+
JUl4r1P4R/GC58OXUGl6pdEQL8lvcyHIjH/PN/VPQ9vp08rkOahxk1zXPQUbo+2ovjP4fwN9zp4P
fF/HS3Pxh8K3UDwzz6c8bDkG/jr4mAAHQUHB7CldByvuex/FfRPDXiNpta0LVdMj1FctLB9qj/0p
R3648z+f1rxsGm7F64FO6UN3HFWCilpKRQUUUUAFFFHagQUUUUDCiiigQUYoooAKKKKBhRRRQIKK
KKACiiigAooooAKKKKACiiigYtFJS0AKKWkFLQAyiiigAooooEFFFFAwpKDR+NABS0CigAooooEF
JS0n40DCloooAKKKDQIKKKPxoGFJR+NFAC0UYooAKKKKACikpaADFFFFABRRRQAfhRzRRigApymm
0UCJlfFTI9Vd3rTlbHOapMiUbm7pOtXuky+bZXLwt3A5VvqOhrt7H4k2t5CLbXtNjnjPBeNQw+u0
/wBDXmCze9TJNjvXVSxM4aJnnYjAU62slr36nqaeFvBviX5tK1P7HM3/ACz3/wDsj8/kaq3fwh1m
H5rWe1u17DJjY/geP1rz2OfBHNbul+LdZ0vAs9TuolH8IkJX8jxW6rUp/HH7jglhMVS/hVLrs/8A
MvXXgTxBZZM2j3e0fxIm8fmuay5dMngOJbeaM+joR/OutsfjF4htcCU2lyB/z0iwfzUit+0+N8pA
F3olvJ7pMR/MGq5KL2Zi6+Oh8VNP0Z5ktgG9KcbALXrsfxo0Uj994aBP+8h/mtD/ABo0VR+68NKD
/vIP5LR7Kn/MR9dxX/Pp/eeSx6XNMcRQSyH/AGEJ/lWlbeBPEN7zBo14VP8AE8ewfm2K7q6+OUig
i00O3j9N0xP6ACsDUPjL4husiI2lqPWOLcR+LE0clFbspV8dP4YJerGWnwg1qcbruW1s175bew/A
cfrVh/Cvgzw182raoLyZf+WW7v8A7ic/ma4/VfF2s6rkXmqXUqn+DzCF/IYFYMk+al1qUfgj95vD
CYqr/FqWXZf5noOofEm1s4Ta6DpscEY4DyKFH12j+pridW1u91aXzL25eY9gTwv0HQVmvL71C0tc
9TETno2ehhsBSpaxWvfqSO/vUDvmkZsnk0wtXM2ehGIpNNooqSwooooGHeikpaACiiigAooooAKK
SlxQAnNLRRQAUUUUCCikooGFFGKXFABRRRQIKKKT8aBhS0mKKAFooooEFFFFAwooooAKUUlKKAFH
NB6UUUCG0UUUAFFFFABRRRQAUCiigYUUUUCCiiigYUlLRQAUUUUCCg0UUDCkpaKACijiigQUUUUA
FFFFAwFFFFAgooooAKKKKBiUtFFAgooooAKM4oooGO3ZpVfHQ0yii4rE6ykdalWfHeqgOO5pd1Up
EOCZeW496lW7I71m7/rSiQ571SmQ6KNUXp9aDen1rL80+tHm+9P2hPsEaLXZPeomuM96p+Z7mml6
XONUkWWn96iaQnvUW4+lJmpcjRQSHls96buptFSXYWkoooAKKKKACiij1oGFFFFAgooooAKKKMUD
CiiigAooooEFHWiigYUnWlFFABRRRQIKKKSgYucUnFLRQAYooooEFFFBoAKKKKBhRRRQIKUUlKKB
i0dqKWgBlFFFAgooooAKKKM0AFFFFABRRRQMKKKKACiiloEJRRRQAUUUUDClxR9KKBBQaKSgYUUU
YoAKKKKAFpKX8aSgQUUGigAooooAKKXBpKACiiigYUUUUAFLRjiigQUlFFAwooooAKM0UqguwVRk
k4H1oEJzRXoKfAH4nOAR4RvcEZH7yL/4uiX4BfEyGNpG8JXgVQWJ8yLgD/gVAzz6igHNKKACkpaK
BBRRRQAlFGKUCgYlFLRQITFFLn3ooASilpMUDCiiigApaKKBCUUUUDCiiigQUUUdKACiiigAoooo
AKKKKACiiigYUUUUAFFFFAgooooAKUUlKKBi0UUUANooooEFFFFABRRRQAZoopM0DFoooxQAUUUZ
oEFGaDRQMKKKKAClpKKAF6UmaM0UAGaDRRQAUtJS5oASiiigAooooAKKKcBQAzOK9K+GPwH8V/E1
EvbaNNN0gnH2+6B2v/1zUcv9eB71qfs9fBxPiTr8mpaxEzaBpjDzk6fapeoi+mOW9sDvX2tbwRWs
McEESRQxKESNFCqijgAAdAKTY0jxfw7+yX4E0qNTq02o61OPvGWXyYz9FTB/Mmutj+APwwiUKvg3
TTju+9j+Zau/qveanY6fg3l7bW2ennSqmfzNTcZxf/Ch/hl/0Jek/wDfs/40f8KH+GX/AEJek/8A
fs/411B8WeHv+g9pX/gXH/jSDxZ4e/6Dulf+Bcf+NLUDlm+Anwxbr4M0rn0Vh/WsrVP2ZfhhqSER
6FJYOf47S5kUj8CSP0r0SDxDo104jg1bT5nPRY7hGJ/I1oZHWndgfKfjv9kPUtPgkvPB2q/2mqgn
7FeBUlPsrj5WPsQPrXz1qFheaTfT2GoWs1pdwMUlgmQq6N6EGv0wPIryT49/Bi1+JGhS6lp0CR+J
LGMtbyqMG5UcmF/XP8J7H2JppisfEQpaUxtGxR1ZWU4ZSMEHuD70lUIKKO9FAgqS1GbqEf8ATRf5
io6dDIIpo3OcKwY49jQM/TG34t4v9wfyqPUsnT7of9Mn/wDQTXi8H7XXw8WJENvr+VUA/wCiL6f7
9JeftbfD6W0mjW217c6MozaJjJH+/UWZR8cquAM0tGdwoqyQooooAK9l/Z/+BcfxLkm1zXXmh0G1
k8pY4jte7kHVQ3ZR3I5JOBjmvI9M0261jULXTrGMy3V3KsEKD+J2OB+pr9EPA/hS18EeFNM8PWYH
l2MAjLY/1j9Xb8WJP40mxpHPwfAb4ZQRqi+DNLYAYzIhcn6liTVfVf2efhnqlo9v/wAItaWbMMCa
zLRSIfUEH+YIr0XODilqBnwL8YfhXefCrxMNOkma60+5Uy2V0wwZEBwVbHG5TjPrkHvXBV9wftJe
BT40+HF3PbRb9Q0fN9b4HLKo/eKPquT9VFfDoO4DFWncmw7NJmjpRTAKKKKACjpRiigBc+9JRRQA
UUUUAFFFFABmiikzQAv50UZooAKKKKBBRmijNAwpKM0ooAKKKKACig0UAFFFFABS0lFADqKKKAG0
UUUAFFFFAgooooGJ3paKKAEpaKKBBRRRQMKSjFLQAUUUUCCiiigYYzRRRQAVp6H4a1rxNc/ZdF0q
+1KbulrC0m3644H416F8BvgrJ8UtVlvtTaWDw9YOFndDh7mTGfKU9uMFj2BHc19paD4f0rwzp0Wm
6Np1tp9pEMLFAgUfU+p9zzSchpHxRZfs1fFC/QOPDyWwIzi5u4kP5Amro/ZV+JxHNjpY+t8v+Ffb
dIanmYWPib/hlX4m/wDPnpX/AIHL/hUVx+y98ULZC40iynx/DFexk/rivt4Clo5gsfnV4m+H3izw
cpbXvD+o2EYOPNkiJiP/AAMZX9a5vOa/TW4giuoXgniSWKQbXSRQysPQg9a+Xv2g/wBnez0rT7nx
h4NtPs8UAMl/psY+RU7yxDtjqV6Y5GMYqlILHzYKC2zJNC81c0q1F5qljbMOJrmKM/8AAnA/rTEf
e3wY8Jx+DfhpoemiMLO9utzcnu0sg3Nn6ZA+gFdqabFGsMaxoAFUBQPQCnk4GfSsyj54/aM+Pd/4
SvD4Q8K3Ag1LYHvb1cFrYMMiNPRyOSewIxyePlW/vrrVbl7q/uZ7ydzlpbhzIzH6nNafjTVZdf8A
F2tarMxaS7vppST6bzgfgAB+FYoq0rE3E2J/cX8qNif3F/IUtFMBQFU5CqD6gV6B8OPjl4s+HWoQ
mK+n1LSQwE2nXMhdWXvsJyUb0I49RXnxpMUAfpJ4Z8RWHizQrHXNLl82yvohNEx6gHsR2IOQR6it
UV4P+x9q8t58P9R02Ryy6fqDCPP8KuobH57vzr3is2UfDn7SfhCPwn8UL5raPy7TVUW/jUDgMxIk
A/4GCf8AgVeVV9MftoWKrP4V1AD5mW5gJ9h5bD+Zr5nq1sSwooopgFIQTgDqaWnR/wCsX6j+dAHo
cX7O3xRkjWRPCshVgGB+0w8g/wDA6dN+zv8AE+KF5ZPC8iogLMftMPAH/A6+6NOAOn2v/XFP/QRT
dV40u8/64Sf+gmp5h2PzTAwKKUHKj6CkJqhCUopKAGZgqqWZjgKOpPYCgD3j9kzwL/bvjC48UXUW
600ZNsJI4a4cYH/fK5P1YV9gYrh/gx4GHw++HumaQ6AXjp9pvCO87jLD8OF/4DXcVDZR5H+0h8Sb
j4f+Co49LuTBrGpziK2dTzGikM7/AJYX/gVd74F8WW3jfwlpfiG1wEvYFkZQf9W/R1/BgR+FfG37
Rnjf/hNviVeC3l36fpObC3weCVP7xh9XyPoor0r9j7xxtOp+CruXrm/sgx+glQf+Otj/AHqdtBXP
px41kUq6hlYYII4I9K+AfjL4Fb4e/EHU9IjQrZSP9qsz2MLkkAf7pyv/AAGv0Arwj9rLwJ/bvg+3
8UWsW670V8TFRy1u5Ab/AL5bafpmlEGfHxpRSkYpBViCuw8JfCHxp45006n4e0pL+0DmJnW5iUow
7MpYEdjyK4+u6+EfxU1D4WeJUv4d8+m3BEd/aA8Sx5+8P9teoP1HegDRb9m/4pDp4YJ/7e4f/iqx
/E3wZ8e+DtKfV9c8Py21hGyq8yypIEJ4BIUkgZ4z05Ffemha1YeJNItdX0u5S6sruMSwyp0YH+RH
QjsasX+n2mq2M9hfW8dxa3CNFLFIMq6kYIIqeYdj80MGk6V6R8bPhLdfCzxIY4hJLot6zPY3B5wO
piY/3l/Uc+tebk81QhcZrc8JeCPEPjrUJLDw7pkuoXEUfmyBWChFzjJZiAOenPNZ+iaRf+INWtNJ
0y2e5vbyQRQxL1Zj/IdyewBr70+EvwwsPhf4Wi0yDZNfzYlvrsDBmkx0H+yOgH9SaTdgSPkkfs4f
FE/8yu3/AIFw/wDxVV739n34l6fbTXd34c8i3gRpJZXvIAqKBkknf0xX3n06V8l/tKfG3/hI7qbw
X4eus6VbPtv7iM8XUgP+rB7op6+pHoOUm2Ox8+/jSUtKaoQlFFFAgooooGFFGPeigAooooEFFFFA
wooooAKKKKAClpKWgBaKKKAG0UUUCCiiigAooooAKKKKACiiigAooooGFFFHFAgooooAKKKKBhSj
6ZPp60lWNNQSajZoeQ08YP0LCgR+gfwp8Jw+DPh7omjxoFkS2WWcgctM43OT+JI+gFdYTikjUJGq
gYAAAqtq93/Z+lXl4OtvBJL/AN8qT/SsyzxP4tftQ2fgfWZ/D/h/To9W1G2Oy5mmkKwQP/c45Zh3
6AdK8yf9r/x4x+XTfD6j08iU/wDtSvDri5lv7iW8ncvNcO00jHqzMck/maZntV2RNz3L/hr3x9/z
4eH/APwHk/8Ajlb/AIU/bHv1v44fFeg2psnYB7nTiweIeuxidw9gQa+b800iiyC5+l+naja6tYW9
/Yzx3FrcxrLDKhyrowyCPwqeWFJ42jlRXRwVZWGQwPUGvHf2UNWm1P4TxW87lzp17NapnsnyuB+G
8ivZago/PL4n+FU8FeP9c0KJSLe2umMAP/PJvmT8lYD8KyPDPPibR/8Ar/t//Rq16d+1dCsHxdnd
QAZrC3dvr8y/yUV5j4X/AORo0b/r/t//AEataLYk/SSmyf6tvoadTZP9W30NZlH5oXZzdzn/AKaP
/wChGoTUt1/x9T/9dG/9CNRcVoQJRRSUDFooooA+qv2Lz/xIvFA7C8gP/kM19HV84/sX/wDID8Uf
9fcH/os19HVD3Gj5t/bRH/Ep8KH/AKebn/0BK+Wa+qP20P8AkD+Fv+vq4/8AQFr5XNUthMKKKKYg
p0f31/3h/Om06P76/wC8KAP0u07/AJB9r/1xT/0EUzV+NKvf+uEn/oJp+nf8g+1/65J/6CKj1j/k
E3v/AF7yf+gmsyz801+6PoKXFIv3V+gpRWhIuK9S/Zw8Bf8ACafEi1ubiLfp2jYvp8j5WcH90n4t
z9FNeXDGOT0r7g/Zv8B/8IX8Oba4uYtmo6wRe3GRgqpH7tT9FwfqxpNgj1QVw3xo8dj4ffDzVNWj
cLeSJ9lsx6zPkKfwGW/4DXcnivj/APa18cDXPGFt4XtJd1poq75gDwbhxk/98rgfVjUpFHhZcuSz
MWYnJJ6k+tbPgzxXc+CPFWl+ILQkyWM6yMoP+sTo6/ipI/GsPJFJ1qyT9LtL1G21jTrXUbOQS211
Es0Tj+JGGQfyNO1PTrbVtOutPvYxLbXUTQyof4lYYI/I14l+yZ45/tzwXP4Yupd13oj/ALoE8tbu
SV/75bcPpivdTzWbKPzj8beF7rwV4s1Tw9d5MljOY1Yj/WR9Ub8VINYtfTv7XvgEFNO8b2kfK4sb
0gdjkxOfxyv4rXzHWiJEoxk0GigD2X9nv41H4eaqND1qdj4dvpOWY5+xyn/loP8AZPG4fj65+0I5
EljWSN1dGAZWU5BB6EGvzKIzX0v+zL8bRCbfwJ4kuvkJ2aVdSN0/6YMf/QT+HpUtDTPfvHngnS/i
D4Zu9A1aPMM65jlUfPBIPuyL7g/mMjvXwT4z8E6t4E8S3fh/VoiLmBvkdQds6E/K6eoP8+OtfowK
wdd8DeHvEusaVrGq6bFc32kyGS1lb+En1/vAHBAPQgGknYGeYfs6fBQeBNLHiPXLcDxBfx4WNxzZ
Qn+D2c/xenT1r2zpS15X8ePjJB8MdC+yWDxy+Ib9CLWI8iBehmceg7DufYGluM5H9pT43/8ACO2s
vgzw5c41W4TF9cxtzaRkfcB7Ow/IH1Ir5KAx2qW6up765mu7qaSeeZzJLLIcs7E5JJ7kmo6tKxLE
o/Cij8aYhKKKKACiiigAooooAKKKKACiiigAooooAWkoxRQMKKKUUALRRRQA2iiigQUUUUDCiiig
QUUUlAxaSilxQAUUUUAFFFFABRRRQAUUUUALVnSv+QrY/wDXzF/6GKq1a0r/AJCtl/18xf8AoYoA
/S0dB9Ky/Fn/ACK2sf8AXjP/AOi2rUHQfSsvxZ/yK2sf9eM//otqzKPzbj/1a/7o/lS02P8A1af7
o/lTq0ICiiigZ9hfsef8k41L/sLSf+ioq92rwj9jz/knGp/9haT/ANFRV7vUPco+Lv2tP+SsD/sG
2/8AN68p8NsE8SaQx6LfW5P/AH8WvVv2tP8AkrH/AHDbf+b14/ZzfZbqG57wyLJ/3yQf6VS2JZ+m
IpsnKN9DUVjdx39jb3cRBjniWVSO4YAj+dT1BR+Z96pS8uFPBErjn/eNVya6X4m6DN4X+IGv6RKh
TyL2QpkYzGx3oR7FWFcyBWhItFGKBQAUUUhOKBH1b+xghHh/xO56G9hH5Rn/ABr6Mrxf9lDw5No3
wwF/cRmN9XunukBGCYwAin8dpP0Ne0VD3LR83ftoN/xKPCq9/tVwf/HF/wAa+WDX0j+2bqiSar4Z
0oMN0MM9yw9NzKo/9ANfN1UthMKKKKYhcUqD51/3h/Om0sf+sT/eH86AP0v07/kH2v8A1yT/ANBF
R6x/yCL3/r3k/wDQTUmn/wDHhbf9ck/kKj1f/kFXv/XCT/0E1mUfmoo+VfoKKVfuj6UjCtCTtPg3
4Ib4g/ELTNHZC1mj/ar09hAhBI/4EcL/AMCr9AkVUUKihVUYAAwAK8H/AGTPAf8AYXg6fxRdxbbz
W3/dEjlbZDhf++m3H6Yr3gVDY0R3PnfZ5TbhDOEPliQ4UtjjOO2a+T9R/ZO8f6xqN1qV9r2hS3V3
M88zl5fmdjk/w+9fWtFCdhnx8/7HfjbPGs6B/wB9y/8AxFOT9jvxr31nQf8AvuX/AOIr6/FFHMxW
PnL4Tfs++OPhp44s9dOsaNLZ7WgvIY3k3SRMOcZXGQQpH0r6NFFBPvSeozF8Z+GbXxl4W1PQL0Dy
b6Bot39xsfKw9w2D+Ffnbq2lXeiapd6XfRmK7s5ngmQ9nU4P8q/Ss18h/tbeBTo/im08WWkWLXV1
8q5KjhbhBwT/ALyY/FTVRYmeC0UCiqEFKpKsGDFSpBBBwQR3zSCva/2d/gk3jzUl8R67Af8AhH7K
T5ImGPtso/h/3B39Tx60PQD6O+BuueJfEPw40y/8U25jvGUiKVj89zCPuSsOxI/Pr3rvqYqBFCqA
qqMAAYAFMku7eCeGCW4ijlnJEUbOA0hAyQo74HPFZlDdRkuobC5ksYEuLtInaGJ32LI4B2qT2BOB
mvzr8cazr2u+LNTvfExlGrtOyXEcgwYWXjywOwXoB6V+jZNeC/tH/A//AIS2zk8X+H7bOt2sf+lQ
IOb2IDqB/wA9FHT1HHYU4sTPkOilIwcUlWIKSlpKACiiigAooooEFFFFAwooo6UAFFFFABS0lFAB
RRRQAUtJS0AKDRRRQA2iiigQUUUUDCiiigAooooAKKKKACjNFFABSUvWjvQAYoxRRQIKKKKBhVrS
v+QrY/8AXzF/6GKq1a0r/kK2P/XzF/6GKAP0tHQfSsvxZ/yK2sf9eM//AKLatUdBWV4t/wCRV1n/
AK8Z/wD0W1ZlH5tR/wCrT/dH8qdSR/6tP90fypa0ICiikoGfYP7Hf/JOdT/7C0n/AKKjr3ivB/2O
v+Sdap/2FpP/AEVHXvFQ9ykfF/7WX/JWP+4db/zevGhXsv7WZ/4ux/3Dbf8Am9eMZxVoln3N+zj4
0j8XfDOwgeUNfaQBYXCk84Ufu2/FMfiDXqB5r8//AIS/FG/+FnipNUhR7iwnAhvrUH/Wx56j/aXq
PxHevunwr4q0fxno0Gs6HfR3lnMMhkPKHurDqrDuDUNDR5z8cPgLa/FGOPVdNnisfEFsnlrK4/d3
KDoj45BHZu2cdK+X9a+B3xF0GdobnwnqUwU48y0Tz0b3BTP64r7+ooTCx+dZ+Gnjcf8AMoa9/wCA
Mn+FH/CtfG//AEKGvf8AgDJ/hX6KUU+YLH5423wr8eXUgji8Ha8zH1s3H6kV6p8Nv2UNd1a+gvvG
oXS9NRg7WSSB7i4H90lSQgPfkn6da+uqKOYLFezs4NPtYbS1hSC3gRY4okGFRQMAAegFTsyqpZiA
AMknoKD0NfNP7RP7QFqljdeDPCV4J7iYGLUL+FspEnRokYdWPQkcAZHXpKQzxr43eNY/HvxH1TVb
Z99lERaWhHQxR8bh/vHc341wdKOlFaEiUUtJQAZpyY3p9R/OmZp6f6xf94fzoA/S7Tv+Qfbf9ck/
kKj1cf8AEpvf+uEn/oJqTTv+Qfbf9ck/9BFR6x/yCL3/AK95P/QTWZR+aiH5V+grf8DeE7jxz4t0
vw7a7g19OEdwP9XGOXb8FBNc6v3F+gr6h/Y98ClIdS8a3kXMhNjZEj+EcyOPqdq/gatsk+kNO062
0mwtrCziWK2tYlhijUcKijAH5Ck1DULfS7G4vruQRW9tE00rt0VFGSfyFWq8M/ax8cf2B4Ii8OWs
u281xykgB5W3TBf/AL6O1fpmoWpR4tqv7UXxFu9VvJ9O1aG0spJna3t/skbeXHn5VyRknGKrf8NM
/FE/8zBD/wCAUX/xNeWAUuauxNz1L/hpn4o/9DBD/wCAUX/xNH/DTPxR/wChgh/8Aov/AImvLaKL
ILnqX/DTPxRH/MwQ/wDgFF/8TXbfBn9ozxVrHxAsNH8W6nFc6fqObZD5CR+VMeUOVA4JG3/gQr52
NOikkglSaF2jljYOjqcFWByCPocUWQ7n6aDmuQ+LHgWL4heA9T0Mqv2l4/OtGP8ABOnKH8TwfYmp
fhZ4zj8f+BNK19SPPmi2XKD+CZflcfmCfoRXWVAz8zJ4nt5XilQxyRsUdG6qwOCD7g1ETXr/AO0/
4EPhL4hvqttFt0/XVN0mBws4OJV/E4b/AIEa8/8AAvgnVfiB4jtdB0iLdPOcvIw+SCMfekY+g/U4
HetLknQfBr4U3vxU8Si1HmQaRaFXv7ofwr2Rf9tu3oMmvu3SdJsdC0y20zTbaO1s7WMRQwxjCoo6
CsjwD4F0n4d+GbXQdIjxHEN0szD555D96Rj6n9Bgdq6B3ESs7MFVRksTgAetQ3copa/rmn+G9Hu9
Y1W5S2srSMyyyt2A9PUnoB3Jr4X+Ifxm8QeNPHcPie1uZtPXTpM6XCrf8eyg9T6s38Xr06Cum/aG
+NTfELVzoOizn/hHbCTh1OBeyjjzD/sjkL+fpXjXfpVJCbPvr4OfFKx+KfhdNQTZBqdtiK/tQf8A
VSY+8P8AYbqD9R2rva/PD4d/EDVPhr4mt9c0xi235Li3JwtzETyh/mD2OK+9fCHi3S/HHh+z17R5
/OtLpNwz96Nh95GHZgeCKlqwJnzT+0x8Ejo9xP448OWv+gTNu1K2jXiByf8AXKB/CT94djz0Jx88
Zr9M57eK6gkgniSWKVSjo4yrqRggjuCK+Ivj58HJvhprov8ATInfw7fufs79fs0nUwsf/QT3HHUU
0wZ5RRS4xSdqoQUUUUCCiiigYUUUUAFFFFABRRRQAUUUUAFFFLQAUUUUCFooooAbRRRQAUUUUAFF
FFAwooooEFFFFABRRRQAdaKKWgBKKKKACiiigAqaznW2vbedgSsUqSEDqQGB/pUNHWgD69H7Yvgz
H/ID8Qf9+4v/AI5VLW/2ufB+p6Lf2MWi68slzbSQqzRxYBZSAT8/TmvlCkpWQ7go2qqnsAKKKKYg
ooooA92+BPx58P8Awt8K3mkarp2p3M0961yr2qoVClEXB3MOcqa9Gb9sfwYOP7D1/wD74i/+Lr5D
owaVkO533xr+IGnfEzxv/b2l211bW/2SKDZchQ+5S2T8pIxyK4I0UUwExXQeD/HPiLwHf/bvDuqT
2MrY8xVw0co9HQ8N+Nc/Sk0AfSPh39sq+giWLxH4YiumAwZ7CfyyffY4I/8AHq62H9sXwS6gy6Pr
8TenlRt+oevkCjFKyC59iD9sHwGf+Ybr/wD4Dp/8XR/w2B4E/wCgdr//AH4T/wCLr47oo5UFz7Cb
9sLwKBkaXr5/7YR//F1kar+2bo0aMNJ8K6jcSY+VrudIl/8AHdxr5Uoosguem+Pf2hPG/j2GSymv
E0vTZOGtLDKBx6O5+Zh7ZA9q8yOB0GBRml/CmAnSlpKOlAgoopQCTgcn+dAxKWPmRB/tD+dXzoGr
jg6TqIPvayf4V3Pwq+Cnibxx4lsTcaVeWOjQzJLdXdzEY1KKQSqbsFmOMcdM5NAH3Pp4xYWwPURJ
/IUzV/8AkE3v/XCT/wBBNWUGFAAwBwBWJ481WPRPBOu6lKwVbewnfJ9dhx+uKzKPzlWP5VGccCvq
Hwj+0/4B8GeGNM8P2Og+IPIsIFhDbIhvYfeY/P1JJP418wAYUD0GKaRmtGiT65H7ZHg3/oA+IP8A
viL/AOLr59+L3xFb4neNLnXFjlgswiwWkEpG6OJR3xxksWJx61w+KM0krBcU4oopKYgooooGFKKS
igD2T4DfHW1+FVtqmnaxa3t5p10yzwpa7S0UuMNwxAwQB+K16t/w2R4NP/MC8Qf98Rf/ABdfIpzS
YxSsgufQXxm+O/gr4p+DX0mLR9Zt9RglW4s55kj2o44IYhycFSR09PSofg58avAHwo8Pm2Gia1d6
vd4e9vFjiAYjoiZfIRf1OTXguaM0WC59c/8ADY/hD/oAa/8A98xf/F1wfxf/AGnR438NHQfDFlf6
XFdZW9nuCod4/wDnmm0nAPc+nHc14DRRZBcMY6ClpKXFMQlemfBH4zXPwn1adbmKe80O85ubWMjc
jgfLImeM9iOMj6CvM6KBn1yf2yPB54/sHX/++Yv/AIus/wASftP/AA68X6Fd6JrPhrXZ7K7QpIpS
LI9GU7+GB5B9RXysKXNKyC5Pei1F5Otk80lqJG8l5lCuUzxuAJAOOuDVeiimIKKKKACiiigYUUUC
gQUd6WkoAKKKKBhRRRQIKKKKAFzRSUooGOpOtKKSgQ2iiigYUUUUCCiiigAooooGFFFFABRRRQIK
KKPwoGFFJS0AFFFFAgooooGFFFFABRRRQAUUUYoEL+VJRmigYUUUUAFFFFAgoozRQMKKKKACilpK
ACiij8KACigUUAFTWWftttj/AJ7J/wChCoqfbyiC4ilIzsdXx64OaAP0wt/9TH/uj+VSV83J+2dp
CIqnwfqXAA4uo/8AClk/bP0vy8w+Dr9n7CS8RR+YB/lUWY7n0eTivm79qv4sWsOmHwFpNwst3cMs
mpMhyIYwciI/7TEAkdgPeuH8aftW+MfEdrJZ6Nb23h+GQEGWBjLPj2cgBfqBn3rxKWR5pXlld5JJ
GLO7tlmY9SSepppA2Gc0tNFLmqEBpPxpTSUAH40UUUAFFFLQAlFFFABRRRQAUUfhRQAUUooxQISi
lNIaBhRRRQAtJS0UCEooooGFFFFABRRRQAUtJRmgBTSUUUABooFFABRRRQAUUUUAFKKSloAXtR0p
aQ0CG0UUUDCiiigQUUUUDCiiigAooooAKKKKACiijnNACCloooAKKKKBBRRRQMKMUUUAFFFFAgpa
6z4W+BP+Fk+MrXw2b82H2iOWTz/L8zbsXdjbkdfrWH4l0r/hH/EeqaOJvP8AsF3La+bt2+Zscrux
2zjpQMzqSvQ/AvwqXxn4F8UeKDqrWh0GMuLcQ7hPiMv97Ix0x0NeelT0AJJ7CgA60uK9k8Pfs5vB
ocOvfEHxRY+ELOcAxQT4M7A8jIYgA4/h5Prirl1+zppuv6bcXvw58c6d4mltl3SWTbUlI9iCcH03
AA+tK4WPDqKlvLWeyuZba5hkgnhcxyRyKVZGBwQR2INek2PwLvtV+D3/AAsPTtRa4ljEkkmnCHkR
I5VmVs8kAbsY6ZpgeZCjFNBr1T4ZfA29+IHhHWPE8+onTbKxV/I/c7zcsilnxyMAcDPPOfSgDywg
igU4L5gX3xXvOt/s2+E/DBtU174pWely3MQmjjubZULL6jL8jNFwPBRzRivUvFPwv8B6D4evtR0z
4qaZrF7bx74bGKJQ05yBtB3n+XavLQaAExSVp+HdOtNX12wsL/UY9NtLmZY5ryQZWBD1c8jgfWvZ
dE/Z38GeJtRXTdF+LOn6heMpcQW9sruVHU4D9qLgeD0o5r2HW/gv4D0e3vx/wt3Spb2zST/RPJUO
0iA/u/v8EkYrkPhN8Ph8TPF0Xh5r86f5lvJP5wi8wjYBxjI9fWi4HHYpDWp4m0geHvEeqaP53n/Y
LuW283bt37GK5x2ziuw8B/CqPxr4H8VeJm1VrRtAiMggEIcT4jL43ZGOmO9AHnXTtTvpU1na/bb+
1tN2z7RMkW7Gdu5gM/rXueu/s5+DvCt+thrvxXsNOumQSiG4tlRihJAbBfpwfyoA8H60hFeneN/h
p4K8N+HLjUtG+JWna9exsgSxhjUNICwBPDnoCT07V5gDzQAHijNevfDP9njUfiT4Ou/ESaqunkPJ
HZQNDuF0yDnnIwN3y5APQ15FNDLbTSQTxtHNExR0YYKMDgg/QigBM0tejeA/ht4O8T+H49S1v4k6
b4fvGkdDZTxqzKoOA2S46jnpXcar+zb4S0LT7HUdT+KdlZ2d+u61nmtlVJxgHKnfzwQfxouFjwCi
un+IPhfRPCusRWeg+JrbxJbNbiVrqBQqq5ZgU4J5AAP416Tafs8+HLfwnoviHxB8RbXRE1e3SaNL
m3UDcVDFQS4zjNFwPEKWvaJ/2crbW9PubnwF490bxRc2q75LJMJIR7EMcE9sgD3rxiRHt3kimjaO
WIlXRxgqwOCCOxBFADDRXusv7O/hnTNA0fVvEHxJtNGGq2yXEMdxbAZyqsQCX5xuFYet/CX4fabp
N7eWfxc0u+uYIXkitUhUNM4BIQHf1J4pXCx5NRTQcgE08DNMBKUV6H8MvgnrnxKgn1Fbm20fQ7Yk
Tald/cyOoQcbsdzkAetdnbfADwHrE39m6F8XNLu9WPypC6RlZG9Bh8n8M0rgeE0E10PjvwLrnw71
19G161EMwG+KVDujnTPDo3cfqO9afwu+FGr/ABS1G5itLmDT9OsVD3moXAykIPQAd2wCeoAAyTTA
4rNFe4w/Az4canL/AGfpHxh06bVM7VSaNBFI3oDuGfwJryDxFocvhzXdQ0aee3uJbGd7d5bdt0bs
pwSp9KLjM3FFLSUCFozRSUAFFFFABRRRQAUUUUAFFFHNABRRRQAUUUUCCiiigYUUYooAKUUUUAOp
DRQaBDaKKKACiiigYUUUUAFFFFAgooooAKKKKADAooooAKKKKACiiigYUUUUAFFFFAgooooA9Y/Z
dP8AxeTSx/07XP8A6LNdb4w+AOj6r4r1rUZPif4as3ur6edreUrvhLOSUb94ORnFcl+y+yJ8Y9MZ
mCgW1zyTj/lma4n4khT8RfFBAUj+1rrn/tq1LqM+jPC3gOz8A/Bn4h29n4o0zxCtzZySNJYkbYSI
SNrYY8nrXiHwD0m1134teHLS9RZIVnacowyGMaM6gj/eUH8K734HGJPgh8T1LIpaBsAkDP7hq8a8
KeI7vwd4j03X7DBuLCdZlU9HA6qfYgkfjQgO0/aK8Q3+v/FfWo7yVzDpsv2O1iJ+WJFAJIH+0SSf
XIrlvh54l1Hwp430bVdMldJ47uJGVT/rY2YKyH1BBNe3+MPh/oP7Qcy+M/AWu6fa6vPGo1DSr59j
hwAM8AkHGBnBU4BzVbwd8C9P+F2pQeMPiZ4g0m1ttNcXFvYwSmRppV5XOQC2DghVByQKL6Ac9+1b
otppfxTNxaoiNqFlFczKoxmTLIW+pCivS/hx45g+H3wC8J6pexJJp0+qNZXgYZ2wySShm/AgH3AI
r57+KnxAl+JHja+8QPE0Fu+IrWFuscK8KD7nkn3Neka9cRn9knw+m9S/9r8rnkDfN2oewznfiB8E
77TfizaeF9ATzNP16QT6ZMOUSFuXyfSMZP02+tfQGg+IdLtl8VfDvw6qf2V4U0EwvIBzLcsr7+fb
HP8AtFvSvJPA/wC0ND4f+GE2lXsH2jxNpcb22i3TxbtkUgAyW/h2en8QCj1p37M8he1+Ic08xaSX
SSWd25diJSSSepJpMDwWB+I8+1fXXx2+Gdl46v8AQLu68ZaL4fa3sPLWK/YBpQSDuHzDjtXyEi7V
TPtX1t8dfhDr/wAUL3w9e6FdaQkVnp/kyC7uSjbiQRgBTximxI8Q8f8Awn0/wZoP9qW3jvQNck85
IvslkwMmGz833jwMV5yBXrHiD9m3xh4a0K+1q9utBa2sYWnlEN2zOVHJwNgya8pOB0pgJ0r2H9lN
c/F+2J7WFz/Ja8f616/+ytIkXxcti7KoNjc8k47LSewI888bYHjPxB/2Ern/ANGtXoX7Kz4+MNoP
+nG5/ktec+NJN3jLXzwf+Jlc/wDo1q9F/ZYZE+L9mzsFH2K5GScfwih7AjovFvwI0TWPFms6jJ8U
vDNo91fTTNbykb4SzklG+ccjOK6/wh4EsvAfwf8AiLb2XinTPEQurGWRpLEjEJEDDDYY8nrXzf8A
EML/AMLB8TYCkHVbrkf9dWr174DtGnwZ+KIZkUtaNgZwT/o70dBniPh4b9d0vP8Az+Qf+jFr6g/a
A+FFl418bQapceONA0F0sY4fs1++JGAdzuHzDg5x+Br5h8P4TXdL/wCvyD/0YtfUHx6+Cev/ABN8
Zwaxot9oiW0dklsRdXJV9wdyeAp4+YUMR4V4/wDhtZeB9Otbq28aaH4gaebyjDp75aMbSdx5PHGP
xrkdF0W88RazY6Rp6F7u+nS3iH+0xxk+w6n6V3/i79nXxZ4J8O3viDUL3QpLSyVWkW2uWaQgsF4B
QZ5Yd66L9mnSLDSZNd+JGt7VsPD1s6wbiPnmK5OPUhcAe7ii4G78T/iRD8KPGngvwpoE3/Ev8IJG
16itjz2kXDhvfYWP1euQ/aU8G2+jeNYvEumbX0jxNCL6GRPu+YQN+PrlX/4Ea0Lj9qbxBczvPL4S
8JSO5yWktXZj9Tu5NdbP4mH7Q3wb1y1nsbCy8ReHpBd21va/KjIFyAoJJ5UOuPUCkM+ZXbapx6V7
58e1J+D/AMLD/wBOg/8AREdeAFsrn2r6A+O8qP8AB34XBXUkWgyAc4/cR02I8EJ4PPavpH4teGtb
8TfBn4ax6LpN9qTw2ytItrCZCgMKgE46V82OpINfTHxI8d+IPBPwc+G8nhzWJdOluLVUnMO0llEK
kA5B70MDD/Z1+GnjLQviHD4i1XSr3RdJsbeb7TNer5IkDIQFweSAcMT0G2vIPiNqtlrfjrxHqeml
TZXV/PLCyjAZSx+b8ev417t8OfH1x8cPBut/DfxXq8iazNE01hfbvLMwHOx9uA204yMcqT6V86at
pF5ot/d6ZqEJgu7SRoZoz/Cw4P4e9CA+qviT8Prfx54A+H63HirR9A+yacpB1B9vnboovu8jpt5+
orxvxp8HLLwp4dudXi8feHNXeAoBZ2cmZZNzBePmPTOT7CvY/iZ8LdY+J/gTwDHod1pUbafp6+cL
y4KffiixjCn+6a8wvv2XvGmm2FzfTX3h4x20TzOEu2LFVBJx8nXAoQ2eOYxTskKSOwzS9cHsaOOh
pkn0P+0NcSeEfhx4G8F6Uxt9MmtPOuBGcCdkVPveuWdmI7nFfPHmFCCpKlTkEcEH2r6J0HWPDXx9
+HWmeDNc1iHRfFuiqEsbm4wEuVC7RjJG7KgBl65AIzWHa/smeK4rzdrevaBp2lRndLercMxCdyFK
gZx6kCktBmt8S7qTxt+zP4U8U6sTLq1ncrbi4b78q7njbJ75CKT7iub+BXxD8L6LoniPwT4wmlsd
L19cC+iB/dEpsIYgEgYwQcEcHPWpPjh8Q/D95o+jfDzwXJ53h/QgN9yDlbmUAgYPcDLEt3LcdKwf
hn8LNK+JOl38cfiux0rxBFKBa2N3wtxHjk565ycfLnGORRbQZ1d3+zDdanayXngbxhoniW2A3JEJ
AkhHYZBZc/XH4V43q+l32ialc6dqdtLa3ts5jmhlGGRh6/496908D/s8eNPBviyw17VNa0jRNP0+
dbie8jveXjU5ZQMAYYcHcQMGvPfjv4u0vxt8TtU1bRWEliFjt0mAwJyi4Lj2J4B9AKEI4CikpetM
AzxSd6KKACiiigQUUUUAFFBooGFFFFAgooooAKKKKBhRRS0AJilopKBC0CiigYopRRSUCG0UtFAx
KKWkoAKKKKBBRRRmgAooooGFFFFAgo4oo/GgAooooGFFFFAgooooAKKKKBhRRRQAoJB4JH0NIRS0
fjQAoYqMAnB96aRk0UUAPR2jcOjFHHRlOCPxpZppJ33yyPK/952LH8zUdFABik2+5paKBCrxTxIy
jgkZ9DTKSgAPNAZ/+ej/APfRoooGO8x8YMj492NNzRRQIM0ufTIPsaSloATHejJHQkfSiigYYqQO
VGASAfeo6KAFbmlVnU53v/30abRQA53Zhy7Ee5poLAYyQPTPFFFADs0Fj2Yj6HFNpaAGhe1OyeBk
8e9JRQIdmkZi2MkkDsT0pKKBiqSpyOCO4pxdmOWYk+pOaZRQAuW/vsPxNPEr4xvf/vo0yigQE5oN
JRQMQqD1FTyXVzNGIpbiaSMdEeQso/AmoaM0ALS5HfnFNpaBD5rie4UJNPNIg6K8hYD8DUYpaKBi
Gg0UUAFFFFAgo49KKPxoAKKKKBhRRRQIKKKKBhRRRQAUUUUCCl/lSUUDF4opKWgAooooAWlpB0pa
BDaKSigYuKSlpMUAFFFFABRRRQAUUUUAFFFFABRRSUAKaKSlxQAUUUUCCiikoGLRScUtAAKKKKAC
iiigAopKWgAooooAKKKTpQAuaKTvRQAUoo6UUAFFFFACUtJRQAtFFFABRRRQAUZpKXpQAlLRRQAU
UUUCCiikoGFHailoAKKKKACg0UUAJS0UUAJS0UUAFFFFABRR+FFABRRRQAUUUUAFFFFABRRRQACi
ijtQAUd6KKACkpeKMUAFFFFABRRRQAcUUfgaKAFooooAdRR2ooAbnikpaKAEpaKM0AJRRRQAUUUU
CCiiigAooooGFFFFAgooooAKKKKACiiigYUUUUCCiiigA70UUUDCiiigQUUUUAFFFFAwooooEFFF
FABSUtFABRRRQAUUUUAFFFFAwooooEFFFFABRRRQAdaSlooGFFFFAgooooGFFFFABRRRQIKKKKAC
iiigYUUUUCCiiigAoooxQMKMUUUALRRRQIMUhpetJQMKKKKACgUUUCCiiigYUUUUALRRRQIKWkpe
tAC5ooopANooopgFFFFACUtFFAxKKWkoAKKKKACilpKBBR+FFFABRRRQMKKKKACiiloEJRS0lAwo
oooAKKKKBBijmiigAooooGFFFFAgxRRRQAUUUUDCiiigQUUUUAFFFFABRRRQAUUUUAFFFFABRRRQ
MKKKKBBRRRQAUUUUDCiiigQUUUUAFFFFAwooooEGM0UUUAFFFHWgYUUUUCFpKKKACiij6UDCiilo
AKTFHSigQtJS0lAwooooAKWkpaBBRRRQMWikpR1oAWg0tIaBDaKUUmKBhSYpaOlABRRRQAUlKaSg
AooooAKKKKACiiigAooooAKKKKBBRmiigYUUUUAFFFFABRRRQAUlFFAC0CiigAooooAMmikooAM0
tJSigAooooAKM0Uc0AFFFFABRRRQAUc0UUAhKWiigAooooEFGaKKBhRSUtABRRRQIKKKKBhSZpaK
AEpaKKACiiigAzRRRQAUUUUAFFFFABRzRRQAUUUUALRSUtABRRSUAFFFFABRRRQAUtJRQAtFFFAB
SjrRilFAC0Gig0hDR0pDS0dKYCUUUnegBfxoo7UZoGJRRRQAUUUUCCiiigYUfhRRQAUUUUCCiiig
YUUUYoAKKKKBBRRRQMKSl70UAIBSgUUUCCiiigAooooGGKKKKACiiigQUUUUDCjtRRQAUUUUCCii
igYUYoxRQAUUUUCCiiigYUmKWjtQAAUUUUCCiiigAooooGGKKKKBBRRRQAUUUUDCjFFGKAClpKKB
C0mKKKBhRRRQAUYopaAEooooAKKKKACilpKACiiigQUAUtFAwpaSloAKUUlKKBC4ooooGMzS9qKK
ACkNLSUCDpRmlpKACiiigA7UlLikoGFFFLQAlGKWigBKKWigBKKWkoAKKKKACiiigAopaSgAoope
lAhKKKKACiiigYUUUUAFFFFAgooooGFHWigUAFFFFAgooooGLiiiigAxRRRQAlFLRQISiiigYUUU
tAhKWkooGFFKaSgAooooEGaKKKACilpKBhRRS0AJS0UUCEopaSgYUUUtAgooooAKKKDQAUlLRQMK
SlooASilooASilooAKKKKACnUlAoAKWigUALRRSmgQztR+dHFFACUooooAWkNFFACUUtGKBjaXFF
FABRRijFABRRilxQAlJTsUlABRS4o4oASilpKACiiigBKXOaKMUAFJS0UAJRS4ooASilxRQAUUYo
xQAlFLijFACUUuKKAEopaMUAFFGKXigBtLRRigAooooADRRiigA6UUUUAFFFFACUUtFAhKKXFFAx
KWiigAooxRQAlFLRQAlLRRQAUUUtACUUUUAFFFFABRRRQAUUUYoASloxRigAooooAKBRiigANFLS
YoAKKKXvQAlKKO9LQAlLRRQIBS0CigYUtApaAI/woFGCPWgUALSUtFAhKMUtFAxKKKWgBKMUUUAA
oxRSmgBOlLR2ooAPwooooAKSlooATFH4UtGKAExzRS/hRQAlFFGKAEop2KKAEopaKAExRS0UAJii
loxQAlGKWigBMUYpaTvQIAKKWigYgFGKWigBMUYpaKBCUYpaKBiYoxS0lABRilooEJijFLRigYmK
MUvSjigBMZoxS0fhQAmKMUtAoATFGKWg0AJijFLRQAlFLRQISil70UDExRilooATFGKWigBKKUUU
CExRilooGJQKU0UAJiilooATFLRRQAYpMc0tFACYopaKACiloxQAYpMUtAoAKWiigBaKKBzQB//Z
NOJAX_EOF_4
mkdir -p "config/includes.chroot/usr/local/bin"
cat > 'config/includes.chroot/usr/local/bin/nojax-gpuinfo' <<'NOJAX_EOF_5'
#!/bin/sh
{
echo "GRAPHICS CARD"; lspci -k | grep -A3 -E "VGA|3D|Display"
echo; echo "VIDEO ACCELERATION"; vainfo 2>&1 | head -12
echo; echo "NVIDIA DRIVER ADVICE"; (nvidia-detect 2>&1 || echo "Not available.") | head -8
echo; echo "Intel and AMD graphics work out of the box. For NVIDIA, install the package named above."
} | zenity --text-info --title="Graphics drivers" --width=800 --height=560
NOJAX_EOF_5
chmod +x 'config/includes.chroot/usr/local/bin/nojax-gpuinfo'
mkdir -p "config/includes.chroot/usr/local/bin"
cat > 'config/includes.chroot/usr/local/bin/nojax-home' <<'NOJAX_EOF_6'
#!/bin/sh
exec wmctrl -x -a nojax
NOJAX_EOF_6
chmod +x 'config/includes.chroot/usr/local/bin/nojax-home'
mkdir -p "config/includes.chroot/usr/local/bin"
cat > 'config/includes.chroot/usr/local/bin/nojax-opera' <<'NOJAX_EOF_7'
#!/bin/sh
# Opera GX is installed from Flathub the first time you open it (needs internet).
APP=com.opera.opera-gx
if ! flatpak info --user "$APP" >/dev/null 2>&1; then
  xterm -T "Installing Opera GX" -e sh -c 'flatpak --user remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo && flatpak --user install -y --noninteractive flathub com.opera.opera-gx || { echo; echo "Install failed. Check your internet connection. Press Enter."; read x; }'
fi
exec flatpak run --user "$APP"
NOJAX_EOF_7
chmod +x 'config/includes.chroot/usr/local/bin/nojax-opera'
mkdir -p "config/includes.chroot/usr/local/bin"
cat > 'config/includes.chroot/usr/local/bin/nojax-server' <<'NOJAX_EOF_8'
#!/usr/bin/env python3
"""nO jAx helper: serves the launcher and opens apps. Listens on this computer only."""
import colorsys, hashlib, json, os, shutil, subprocess
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlparse

WEB = os.environ.get("NOJAX_WEB", "/usr/share/nojax/launcher")
DATA = os.environ.get("NOJAX_DATA", os.path.expanduser("~/.config/nojax"))
PORT = 8765
os.makedirs(DATA, exist_ok=True)
STATE = os.path.join(DATA, "state.json")

APPS = {
    "Kodi": (["kodi"], "#17657d"),
    "VLC": (["vlc"], "#a8590f"),
    "Music": (["rhythmbox"], "#6a3d9a"),
    "Opera GX": (["nojax-opera"], "#8f1d3f"),
    "Firefox": (["firefox-esr"], "#8a4310"),
    "Brave": (["brave-browser"], "#9c3316"),
    "Files": (["pcmanfm"], "#3d5a73"),
    "Photos": (["ristretto"], "#2f6b4a"),
    "Terminal": (["xterm"], "#333a44"),
}
UPDATE = "sudo apt-get update && sudo apt-get -y full-upgrade; echo; echo Finished. Press Enter to close.; read x"
ACTIONS = {
    "display": ["arandr"], "gpu": ["nojax-gpuinfo"], "sound": ["pavucontrol"],
    "network": ["nm-connection-editor"], "bluetooth": ["blueman-manager"],
    "install": ["sudo", "-E", "calamares"],
    "update": ["xterm", "-T", "Updates", "-e", "sh", "-c", UPDATE],
    "poweroff": ["sudo", "systemctl", "poweroff"], "reboot": ["sudo", "systemctl", "reboot"],
}
DEFAULT_WEB = [["YouTube", "https://www.youtube.com"], ["Netflix", "https://www.netflix.com"],
               ["Showmax", "https://www.showmax.com"], ["Spotify", "https://open.spotify.com"]]
DEFAULT_FAVS = ["Kodi", "Music", "VLC", "Opera GX", "Firefox", "Brave"]


def load():
    try:
        with open(STATE) as f:
            s = json.load(f)
    except Exception:
        s = {}
    s.setdefault("favs", list(DEFAULT_FAVS))
    s.setdefault("last", [])
    s.setdefault("web", [list(w) for w in DEFAULT_WEB])
    s.setdefault("wall", {"mode": "logo"})
    return s


def save(s):
    tmp = STATE + ".tmp"
    with open(tmp, "w") as f:
        json.dump(s, f)
    os.replace(tmp, STATE)


def colour(name):
    h = int(hashlib.md5(name.encode()).hexdigest()[:4], 16) / 65535
    r, g, b = colorsys.hls_to_rgb(h, 0.28, 0.45)
    return "#%02x%02x%02x" % (int(r * 255), int(g * 255), int(b * 255))


def view(s, **extra):
    out = {"apps": {n: c for n, (_, c) in APPS.items()},
           "favs": [n for n in s["favs"] if n in APPS],
           "last": s["last"], "web": [[n, colour(n)] for n, _ in s["web"]], "wall": s["wall"]}
    out.update(extra)
    return out


def run(argv):
    try:
        subprocess.Popen(argv, start_new_session=True, stdin=subprocess.DEVNULL,
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return None
    except FileNotFoundError:
        return "%s is not installed on this system." % argv[0]
    except Exception as e:
        return str(e)


def touch_last(s, name):
    s["last"] = [name] + [x for x in s["last"] if x != name]
    s["last"] = s["last"][:6]


def about():
    return "nO jAx Home Theatre OS 1.0. Built on Debian."


def space():
    t, u, f = shutil.disk_usage("/")
    return "%.1f GB free of %.1f GB." % (f / 1e9, t / 1e9)


def normalise(url):
    url = url.strip()
    if "://" not in url:
        url = "https://" + url
    p = urlparse(url)
    if p.scheme not in ("http", "https") or not p.hostname or " " in url:
        return None, None
    return url, p.hostname.removeprefix("www.")


class H(BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass

    def send(self, obj, code=200):
        b = json.dumps(obj).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_GET(self):
        path = urlparse(self.path).path
        if path == "/api/state":
            return self.send(view(load()))
        if path == "/":
            path = "/index.html"
        full = os.path.normpath(os.path.join(WEB, path.lstrip("/")))
        if not full.startswith(os.path.normpath(WEB) + os.sep) or not os.path.isfile(full):
            self.send_response(404)
            self.end_headers()
            return
        ctype = {".html": "text/html; charset=utf-8", ".jpg": "image/jpeg", ".png": "image/png"}.get(
            os.path.splitext(full)[1], "application/octet-stream")
        with open(full, "rb") as f:
            b = f.read()
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_POST(self):
        if self.headers.get("X-NoJax") != "1":
            return self.send({"error": "Not allowed"}, 403)
        n = int(self.headers.get("Content-Length", 0))
        if n > 40_000_000:
            return self.send({"error": "Too large"}, 413)
        try:
            body = json.loads(self.rfile.read(n) or b"{}")
        except Exception:
            return self.send({"error": "Bad request"}, 400)
        s = load()
        op = urlparse(self.path).path
        name = body.get("name", "")
        if op == "/api/launch":
            if name not in APPS:
                return self.send(view(s, error="Unknown app."))
            err = run(APPS[name][0])
            if err:
                return self.send(view(s, error=err))
            touch_last(s, name)
        elif op == "/api/web":
            url = None
            if body.get("url"):
                url, name = normalise(body["url"])
                if not url:
                    return self.send(view(s, error="That does not look like a web address."))
                s["web"] = [w for w in s["web"] if w[0] != name]
                s["web"].insert(0, [name, url])
                s["web"] = s["web"][:8]
            else:
                url = next((u for n_, u in s["web"] if n_ == name), None)
            if not url:
                return self.send(view(s, error="Unknown website."))
            err = run(["firefox-esr", url])
            if err:
                return self.send(view(s, error=err))
            touch_last(s, name)
        elif op == "/api/favs":
            if name in APPS:
                s["favs"] = [x for x in s["favs"] if x != name] if name in s["favs"] else s["favs"] + [name]
        elif op == "/api/wall":
            w = {k: body.get(k) for k in ("mode", "c1", "c2", "pic", "seed")}
            if w["mode"] in ("logo", "solid", "gradient", "marble", "picture"):
                s["wall"] = w
        elif op == "/api/action":
            a = body.get("id")
            if a == "about":
                return self.send(view(s, msg=about()))
            if a == "space":
                return self.send(view(s, msg=space()))
            if a in ACTIONS:
                err = run(ACTIONS[a])
                if err:
                    return self.send(view(s, msg=err))
        save(s)
        self.send(view(s))


if __name__ == "__main__":
    ThreadingHTTPServer(("127.0.0.1", PORT), H).serve_forever()
NOJAX_EOF_8
chmod +x 'config/includes.chroot/usr/local/bin/nojax-server'
mkdir -p "config/includes.chroot/usr/local/bin"
cat > 'config/includes.chroot/usr/local/bin/nojax-session' <<'NOJAX_EOF_9'
#!/bin/sh
# Runs when the desktop session starts.
xset s off; xset -dpms; xset s noblank
unclutter-xfixes --timeout 3 >/dev/null 2>&1 &
python3 /usr/local/bin/nojax-server &
sleep 1
chromium --class=nojax --app=http://127.0.0.1:8765/ --user-data-dir="$HOME/.cache/nojax-ui" \
  --no-first-run --noerrdialogs --disable-infobars --disable-session-crashed-bubble \
  --disable-extensions --disable-translate --password-store=basic >/dev/null 2>&1 &
NOJAX_EOF_9
chmod +x 'config/includes.chroot/usr/local/bin/nojax-session'
mkdir -p "config/hooks/normal"
cat > 'config/hooks/normal/9000-nojax.hook.chroot' <<'NOJAX_EOF_10'
#!/bin/sh
set -e
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="nO jAx Home Theatre OS"/' /usr/lib/os-release
# Openbox: launcher window fills the screen, Home key brings it back
mkdir -p /etc/skel/.config/openbox
cp /etc/xdg/openbox/rc.xml /etc/skel/.config/openbox/rc.xml
sed -i 's#</keyboard>#<keybind key="W-h"><action name="Execute"><command>nojax-home</command></action></keybind><keybind key="XF86HomePage"><action name="Execute"><command>nojax-home</command></action></keybind><keybind key="A-Home"><action name="Execute"><command>nojax-home</command></action></keybind></keyboard>#' /etc/skel/.config/openbox/rc.xml
sed -i 's#</applications>#<application class="nojax"><decor>no</decor><maximized>yes</maximized></application></applications>#' /etc/skel/.config/openbox/rc.xml
printf '#!/bin/sh\nnojax-session\n' > /etc/skel/.config/openbox/autostart
# Brave browser from its own repository (skipped if the download fails)
(
  curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
  echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" > /etc/apt/sources.list.d/brave-browser-release.list
  apt-get update
  apt-get install -y brave-browser
) || echo "Brave could not be installed."
# keep the system light: no background services we do not need
systemctl disable cups.service cups-browsed.service avahi-daemon.service ModemManager.service 2>/dev/null || true
NOJAX_EOF_10
chmod +x 'config/hooks/normal/9000-nojax.hook.chroot'
mkdir -p "config/package-lists"
cat > 'config/package-lists/nojax.list.chroot' <<'NOJAX_EOF_11'
xserver-xorg xserver-xorg-input-libinput x11-xserver-utils xdotool wmctrl unclutter-xfixes
openbox lightdm lightdm-gtk-greeter dbus-x11 sudo
chromium python3 xterm zenity
kodi vlc rhythmbox pcmanfm ristretto firefox-esr flatpak
network-manager network-manager-gnome wpasupplicant
pipewire-audio pavucontrol blueman arandr
pciutils vainfo mesa-va-drivers i965-va-driver nvidia-detect
curl ca-certificates gnupg
calamares calamares-settings-debian os-prober
firmware-linux firmware-misc-nonfree firmware-iwlwifi firmware-realtek firmware-atheros intel-microcode
fonts-dejavu
NOJAX_EOF_11

lb build 2>&1 | tee build.log
ISO=$(ls -- *.iso | head -n 1)
cp "$ISO" "$OUTDIR/nojax.iso"
echo "Done: $OUTDIR/nojax.iso"
