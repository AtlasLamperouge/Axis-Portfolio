
'use strict';
const exactStage=document.querySelector('#reference-stage');
const floatingNav=document.querySelector('.scroll-navigation');
function syncFloating(){const useExact=window.innerWidth>1100 && !document.body.classList.contains('light-theme');floatingNav.classList.toggle('is-visible',useExact && window.scrollY>exactStage.getBoundingClientRect().height-70)}
window.addEventListener('scroll',syncFloating,{passive:true});window.addEventListener('resize',syncFloating);syncFloating();
const exactTheme=document.querySelector('#referenceTheme');
exactTheme.addEventListener('click',()=>{document.querySelector('#themeToggle').click();syncFloating();window.scrollTo({top:0,behavior:'instant'});});
document.querySelector('#themeToggle').addEventListener('click',()=>{requestAnimationFrame(syncFloating)});
document.querySelectorAll('[data-select-tab]').forEach(a=>a.addEventListener('click',()=>{const select=a.dataset.selectTab;document.querySelector(`[data-tab="${select}"]`)?.click()}));

// When desktop pixel-match mode is active, Home must target the visible stage.
const exactMode=()=>matchMedia('(min-width:1101px)').matches&&!document.body.classList.contains('light-theme');
document.querySelectorAll('.site-header a[href="#home"],.site-footer a[href="#home"],.contact-section a[href="#home"]').forEach(a=>a.addEventListener('click',e=>{
 if(exactMode()){e.preventDefault();document.querySelector('#reference-stage').scrollIntoView({behavior:'smooth'});}
}));
// Keep modal/extended content keyboard-accessible and avoid dead links in desktop mode.
document.querySelectorAll('.scroll-navigation a[href="#reference-stage"]').forEach(a=>a.addEventListener('click',()=>window.scrollTo({top:0,behavior:'smooth'})));
