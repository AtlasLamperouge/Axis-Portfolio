'use strict';
const formerRoles=[
['Site Aether','General Manager'],['Site-99','Senior Game Moderator'],['Site-92','Head of Moderators'],['Site-Noctum','Game Moderator'],['Site-749','Head Moderator'],['Site-416','Game Moderator'],['The Backrooms','Head Staff'],['Site-71','Discord Moderator'],['SCO Research Facility','Senior Game Moderator'],['Site-Overlord','General Manager'],['Site-29','O5-2 and General Rule Regulatory Board Manager'],['Site-35','Head Moderator and former Head Chairman of Ethics'],['Site-Polimer','Former Activity and Community General Manager'],['Site-457','Community Manager'],['Site-Phantom','Co-Owner'],['Site-Arcadia','Moderation Executive Member'],['Site-Nexus','Admin Manager']
];
const factions=[
{name:'Agents of Chaos',role:'Faction Owner',members:'700+',date:'2025–2026',icon:'A'},
{name:'Union of Order Legion',role:'Faction Founder',members:'200+',date:'2024–2026',icon:'U'},
{name:'World Peace Control Organization',role:'High Command',members:'500+',date:'2025–2026',icon:'W'},
{name:'Epsilon-11 “Nine-Tailed Fox”',role:'High Command',members:'300+',date:'2024–2025',icon:'E'}
];
const experiences={current:[
{name:'Nations Roleplay Community',role:'General Manager — NRR, NR3 and Make Your Nation',description:'I currently manage three games within Nations Roleplay Community, with responsibilities involving staff oversight, moderation and community operations.',link:'https://www.roblox.com/communities/8895838/Nations-Roleplay-Community#!/about',label:'View community'},
{name:'DYN-MIC STUDIOS',role:'Game Tester',description:'I test gameplay, report bugs and give feedback on features and changes.',link:'https://www.roblox.com/communities/7857550/DYN-MIC-STUDIOS',label:'View studio'}
],previous:[
{name:'Medieval RTS (now Medieval Strategy)',role:'Testing Manager',description:'I previously managed testing activities for Medieval RTS, now known as Medieval Strategy.',link:'https://www.roblox.com/games/10853515606/MEDIEVAL-STRATEGY',label:'View game'},
{name:'SCP: Roleplay',role:'Custom Servers Moderator',description:'I previously worked as a moderator for SCP: Roleplay custom servers.',link:'https://www.roblox.com/games/5041144419/SCP-Roleplay',label:'View game'},
{name:'United Customs Server Organization',role:'Senior Staff',description:'I previously helped manage and moderate the United Customs Server Organization.',link:'https://discord.gg/awQw9FfMS',label:'View Discord'}
]};
const escapeHTML=str=>String(str).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const chevron='<svg class="icon tiny chevron"><use href="#i-chevron"/></svg>';
const formerPreview=document.querySelector('#formerPreview');
formerPreview.innerHTML=formerRoles.slice(0,5).map(([name,role])=>`<div class="former-row"><span class="former-icon">✥</span><span>${escapeHTML(name)}</span><span class="former-role">${escapeHTML(role)}</span>${chevron}</div>`).join('');
document.querySelector('#factionPreview').innerHTML=factions.map(f=>`<div class="faction-row"><span class="faction-symbol">${f.icon}</span><span class="faction-title"><strong>${escapeHTML(f.name)}</strong><small>${escapeHTML(f.role)}</small></span><span class="faction-count">${f.members} Members</span><span class="faction-date">${f.date}</span>${chevron}</div>`).join('');
function renderRoles(term=''){
 const matches=formerRoles.filter(([n,r])=>(n+' '+r).toLowerCase().includes(term.trim().toLowerCase()));
 document.querySelector('#rolesFull').innerHTML=matches.map(([n,r])=>`<div class="all-role"><strong>${escapeHTML(n)}</strong><span>${escapeHTML(r)}</span></div>`).join('')||'<p class="modal-description">No matching positions found.</p>';
}
renderRoles();
document.querySelector('#roleSearch').addEventListener('input',e=>renderRoles(e.target.value));
const experienceContents=document.querySelector('#experienceContents');
function renderExperience(selected){
 if(selected==='administration') experienceContents.innerHTML='<p class="modal-description">All 17 positions below are former roles.</p><table class="experience-table"><tbody>'+formerRoles.map(([n,r])=>`<tr><td>${escapeHTML(n)}</td><td>${escapeHTML(r)}</td></tr>`).join('')+'</tbody></table>';
 else if(selected==='factions') experienceContents.innerHTML='<div class="exp-faction-grid">'+factions.map(f=>`<div class="exp-faction"><strong>${escapeHTML(f.name)}</strong><p>${escapeHTML(f.role)}</p><span>${f.members} members · ${f.date}</span></div>`).join('')+'</div>';
 else experienceContents.innerHTML='<div class="experience-card-grid">'+experiences[selected].map(e=>`<article class="experience-card"><span>${selected==='current'?'Current role':'Previous role'}</span><h3>${escapeHTML(e.name)}</h3><strong>${escapeHTML(e.role)}</strong><p>${escapeHTML(e.description)}</p><a href="${e.link}" target="_blank" rel="noopener noreferrer">${escapeHTML(e.label)} ↗</a></article>`).join('')+'</div>';
}
renderExperience('current');
document.querySelectorAll('[data-tab]').forEach(button=>button.addEventListener('click',()=>{
 document.querySelectorAll('[data-tab]').forEach(b=>{const active=b===button;b.classList.toggle('is-selected',active);b.setAttribute('aria-selected',String(active));});
 renderExperience(button.dataset.tab);
}));
document.querySelectorAll('[data-filter]').forEach(button=>button.addEventListener('click',()=>{
 const kind=button.dataset.filter;
 document.querySelectorAll('[data-filter]').forEach(b=>b.classList.toggle('selected',b===button));
 document.querySelectorAll('.media-card').forEach(card=>{const visible=kind==='all'||card.dataset.kind===kind;card.hidden=!visible;if(!visible)card.querySelector('video')?.pause();});
}));
document.querySelectorAll('[data-modal]').forEach(button=>button.addEventListener('click',()=>{
 const modal=document.getElementById(button.dataset.modal);
 if(modal && typeof modal.showModal==='function')modal.showModal();
}));
document.querySelectorAll('[data-close]').forEach(button=>button.addEventListener('click',()=>button.closest('dialog').close()));
document.querySelectorAll('dialog').forEach(modal=>modal.addEventListener('click',e=>{if(e.target===modal)modal.close()}));
const nav=document.querySelector('#nav');const menuButton=document.querySelector('.mobile-menu');
menuButton.addEventListener('click',()=>{const expanded=menuButton.getAttribute('aria-expanded')==='true';menuButton.setAttribute('aria-expanded',String(!expanded));nav.classList.toggle('nav-open',!expanded)});
document.querySelectorAll('.nav-link').forEach(link=>link.addEventListener('click',()=>{nav.classList.remove('nav-open');menuButton.setAttribute('aria-expanded','false')}));
const menuLinks=[...document.querySelectorAll('.nav-link')];
const sectionObserver=new IntersectionObserver(entries=>{
 for(const entry of entries){if(entry.isIntersecting){menuLinks.forEach(a=>a.classList.toggle('is-active',a.getAttribute('href')==='#'+entry.target.id));}}
},{rootMargin:'-15% 0px -72% 0px',threshold:0});
document.querySelectorAll('main > section[id]').forEach(section=>sectionObserver.observe(section));
const themeToggle=document.getElementById('themeToggle');
themeToggle.addEventListener('click',()=>{const isLight=document.body.classList.toggle('light-theme');themeToggle.innerHTML=`<svg class="icon"><use href="#i-${isLight?'moon':'sun'}"/></svg>`;themeToggle.setAttribute('aria-label',isLight?'Switch to dark theme':'Switch to light theme');});
