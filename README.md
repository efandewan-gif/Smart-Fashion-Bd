# Smart-Fashion-
Choice Your Dress 
<!doctype html>
<html lang="bn">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>নকশা -- ছেলে ও মেয়েদের ফ্যাশন</title>
<meta name="claude:search" content="ছেলে ও মেয়েদের পোশাকের একটি বাংলা অনলাইন শপ। পণ্য খোঁজা, ক্যাটাগরি বাছাই, কার্ট, চেকআউট ফর্ম এবং WhatsApp-এ অর্ডার করা যায়। Fashion e-commerce store.">
<link href="https://fonts.googleapis.com/css2?family=Hind+Siliguri:wght@400;600&family=Tiro+Bangla&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#f5f6f8;--card:#fff;--ink:#17214a;--mute:#5d6584;--line:#d9dce7;--accent:#b5175c;--on:#fff;box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#10152b;--card:#1a2140;--ink:#eef0fa;--mute:#a7aecb;--line:#313a62;--accent:#ff6fa5;--on:#17071a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#10152b;--card:#1a2140;--ink:#eef0fa;--mute:#a7aecb;--line:#313a62;--accent:#ff6fa5;--on:#17071a}
*{box-sizing:border-box;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.6 'Hind Siliguri',sans-serif}
h1,h2,.logo{font-family:'Tiro Bangla',serif;font-weight:400;line-height:1.3}
header{position:sticky;top:env(safe-area-inset-top,0);z-index:5;background:var(--bg);border-bottom:1px solid var(--line);display:flex;justify-content:space-between;align-items:center;padding:10px 5vw}
.logo{font-size:1.7rem}
button,input,select,textarea{font:inherit;color:inherit;background:var(--card);border:1px solid var(--line);border-radius:4px;padding:8px 14px}
button{cursor:pointer}
.main{background:var(--accent);color:var(--on);border-color:var(--accent);font-weight:600}
.wa{background:#0b6e4f;color:#fff;border-color:#0b6e4f;font-weight:600}
.hero{background:#17214a;color:#fff;padding:12vw 5vw 9vw;border-bottom:14px solid transparent;border-image:repeating-linear-gradient(135deg,#b5175c 0 12px,#e9a820 12px 24px,#17214a 24px 36px) 14}
.hero h1{font-size:clamp(2.2rem,7vw,5rem);max-width:13em}
.hero p{margin:14px 0 24px;max-width:34em}
main{padding:32px 5vw}
.tools{display:flex;flex-wrap:wrap;gap:8px;margin:14px 0 22px}
.tools input{flex:1;min-width:200px}
.on{background:var(--ink);color:var(--bg)}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(210px,44%),1fr));gap:18px}
.pic{width:100%;aspect-ratio:4/5;border:0;border-radius:110px 110px 4px 4px;display:grid;place-items:center;padding:14%}
.pic svg{width:100%;height:100%;stroke:#fff;stroke-width:2;fill:rgba(255,255,255,.25)}
.item h3{font-size:1.05rem;margin-top:8px}
.row{display:flex;justify-content:space-between;align-items:center;gap:8px;flex-wrap:wrap}
dialog{background:var(--bg);color:var(--ink);border:1px solid var(--line);border-radius:8px;padding:20px;width:min(440px,94vw);max-height:90%;overflow:auto}
dialog::backdrop{background:rgba(5,8,20,.65)}
.stack{display:grid;gap:10px;margin-top:12px}
.line{border-bottom:1px solid var(--line);padding:8px 0}
footer{text-align:center;padding:30px;color:var(--mute);border-top:1px solid var(--line)}
</style>
</head>
<body>
<header><span class="logo">নকশা</span><button id="cartBtn">🛒 কার্ট (<span id="count">০</span>)</button></header>
<section class="hero">
<h1>উৎসব হোক বা প্রতিদিন, সাজুন নিজের মতো</h1>
<p>ছেলে ও মেয়েদের পাঞ্জাবি, শার্ট, শাড়ি, কুর্তি ও আরও অনেক কিছু।</p>
<button class="main" onclick="shop.scrollIntoView({behavior:'smooth'})">পোশাক দেখুন</button>
</section>
<main id="shop">
<h2>আমাদের কালেকশন</h2>
<div class="tools"><input id="q" type="search" placeholder="পোশাক খুঁজুন…" aria-label="পোশাক খুঁজুন"><span id="cats"></span></div>
<div class="grid" id="grid"></div>
</main>
<footer>নকশা ফ্যাশন। অর্ডার ও জিজ্ঞাসার জন্য WhatsApp করুন।</footer>
<dialog id="box"></dialog>
<script>
// আপনার WhatsApp নম্বর দিন (দেশের কোডসহ, + ছাড়া)
const PHONE='8801XXXXXXXXX';
const shapes={
top:'M35 8L10 22 4 48l14 5 7-14v53h50V39l7 14 14-5-6-26L65 8Q50 20 35 8Z',
long:'M36 6L14 20 8 62l12 2 8-30-6 62h56l-6-62 8 30 12-2-6-42L64 6Q50 18 36 6Z',
pant:'M28 6h44l6 90H57l-7-60-7 60H22Z',
saree:'M38 8h24l4 26 16 62H18l16-62ZM38 8l36 52-6 6-34-42Z'};
const P=[
['ক্লাসিক পাঞ্জাবি','m','পাঞ্জাবি',1850,'long','#1f4e79'],
['অক্সফোর্ড শার্ট','m','শার্ট',1250,'top','#3f6f5f'],
['কটন পোলো টি-শার্ট','m','শার্ট',750,'top','#8a3b2e'],
['স্লিম ফিট জিন্স','m','প্যান্ট',1550,'pant','#34476b'],
['তাঁতের শাড়ি','w','শাড়ি',2450,'saree','#b5175c'],
['জামদানি ধাঁচের শাড়ি','w','শাড়ি',3900,'saree','#5b2a78'],
['ব্লক প্রিন্ট কুর্তি','w','কুর্তি',1150,'long','#a86b08'],
['পালাজ্জো প্যান্ট','w','প্যান্ট',850,'pant','#0f6b73']];
const $=id=>document.getElementById(id),bn=n=>n.toLocaleString('bn-BD'),tk=n=>'৳'+bn(n);
let cat='all',cart=[];
try{cart=JSON.parse(localStorage.getItem('cart'))||[]}catch(e){}
const pic=(p,i)=>`<button class="pic" style="background:${p[5]}" data-view="${i}" aria-label="${p[0]} দেখুন"><svg viewBox="0 0 100 100"><path d="${shapes[p[4]]}"/></svg></button>`;
const cats=[['all','সব'],['m','ছেলেদের'],['w','মেয়েদের'],...[...new Set(P.map(p=>p[2]))].map(c=>[c,c])];
function render(){
$('cats').innerHTML=cats.map(c=>`<button data-cat="${c[0]}" class="${c[0]==cat?'on':''}">${c[1]}</button>`).join(' ');
const q=$('q').value.trim().toLowerCase();
$('grid').innerHTML=P.map((p,i)=>(cat=='all'||p[1]==cat||p[2]==cat)&&(p[0]+p[2]).toLowerCase().includes(q)?`<div class="item">${pic(p,i)}<h3>${p[0]}</h3><div class="row"><b>${tk(p[3])}</b><button data-view="${i}">কার্টে নিন</button></div></div>`:'').join('')||'<p>কিছু পাওয়া যায়নি। অন্য নাম লিখুন বা "সব" বেছে নিন।</p>';
}
function save(){try{localStorage.setItem('cart',JSON.stringify(cart))}catch(e){}$('count').textContent=bn(cart.reduce((s,c)=>s+c.n,0))}
const total=()=>cart.reduce((s,c)=>s+P[c.i][3]*c.n,0);
function open(html){$('box').innerHTML='<div class="row"><span></span><button data-close>বন্ধ করুন</button></div>'+html;if(!$('box').open)$('box').showModal()}
function view(i){const p=P[i];open(`<div style="max-width:220px;margin:auto">${pic(p,i)}</div><h2>${p[0]}</h2><b>${tk(p[3])}</b><div class="stack"><label>সাইজ <select id="size">${(p[4]=='saree'?['ফ্রি সাইজ']:['S','M','L','XL']).map(s=>`<option>${s}</option>`).join('')}</select></label><button class="main" data-add="${i}">কার্টে যোগ করুন</button></div>`)}
function showCart(){
if(!cart.length)return open('<h2>কার্ট খালি</h2><p>পছন্দের পোশাক কার্টে যোগ করুন।</p>');
open('<h2>আপনার কার্ট</h2>'+cart.map((c,k)=>`<div class="row line"><span>${P[c.i][0]} (${c.s})<br>${tk(P[c.i][3]*c.n)}</span><span><button data-q="${k}" data-d="-1" aria-label="কমান">−</button> ${bn(c.n)} <button data-q="${k}" data-d="1" aria-label="বাড়ান">+</button></span></div>`).join('')+`<p><b>মোট: ${tk(total())}</b> (ডেলিভারি চার্জ আলাদা)</p>
<form class="stack" id="form"><input name="name" placeholder="আপনার নাম" required><input name="phone" type="tel" placeholder="মোবাইল নম্বর (01XXXXXXXXX)" pattern="01[3-9][0-9]{8}" required><textarea name="addr" placeholder="পূর্ণ ঠিকানা" required></textarea><select name="pay"><option>ক্যাশ অন ডেলিভারি</option><option>বিকাশ</option></select><button class="wa">WhatsApp-এ অর্ডার পাঠান</button></form>`);
}
document.addEventListener('click',e=>{
const b=e.target.closest('button');if(!b)return;const d=b.dataset;
if(d.cat){cat=d.cat;render()}
if(d.view)view(+d.view);
if('close' in d)$('box').close();
if(d.add){const i=+d.add,s=$('size').value,c=cart.find(c=>c.i==i&&c.s==s);c?c.n++:cart.push({i,s,n:1});save();showCart()}
if(d.q){const c=cart[d.q];c.n+=+d.d;if(c.n<1)cart.splice(d.q,1);save();showCart()}
if(b.id=='cartBtn')showCart();
});
document.addEventListener('submit',e=>{
e.preventDefault();const f=new FormData(e.target);
const msg=`নতুন অর্ডার\n${cart.map(c=>`• ${P[c.i][0]} (${c.s}) × ${c.n}`).join('\n')}\nমোট: ${tk(total())}\n\nনাম: ${f.get('name')}\nমোবাইল: ${f.get('phone')}\nঠিকানা: ${f.get('addr')}\nপেমেন্ট: ${f.get('pay')}`;
const url='https://wa.me/'+PHONE+'?text='+encodeURIComponent(msg);
open(`<h2>অর্ডার তৈরি হয়েছে</h2><p>নিচের বোতাম চেপে WhatsApp-এ বার্তাটি পাঠালে অর্ডার সম্পন্ন হবে।</p><p><a href="${url}" target="_blank" rel="noopener" style="color:var(--accent);font-weight:600">WhatsApp খুলুন</a></p>`);
});
$('q').oninput=render;render();save();
</script>
</body>
</html>
