const player = new Audio();
let menuTrack;
function smaVolume(step){
    const percent=Math.min(100,Math.max(0,Math.round(Number(localStorage.getItem("sma-volume") ?? .65)*100)+step));
    player.volume=percent/100;
    localStorage.setItem("sma-volume",player.volume);
    return percent;
}
function playTrack(path,loop){
    if(player.getAttribute("src")!==path)player.src=path;
    player.loop=loop;
    player.play().catch(()=>{});
}
function smaMusic(page){
    menuTrack="mod/music/"+({Freeplay:"menuFreeplay",Credits:"menuCredits"}[page]||"freakyMenu")+".ogg";
    playTrack(menuTrack,true);
}
function smaPreview(id){playTrack("assets/songs/"+id.toLowerCase()+"/Inst.ogg",false);}
player.onended=()=>playTrack(menuTrack,true);
smaVolume(0);
for(const event of ["pointerdown","keydown"])document.addEventListener(event,()=>{if(window.smaState && player.src && player.paused)player.play().catch(()=>{});});
document.querySelector("#game").addEventListener("pointerup",e=>{
    const canvas=document.querySelector("#game canvas");
    if(!canvas || !window.smaTap)return;
    const box=canvas.getBoundingClientRect();
    window.smaTap((e.clientX-box.left)*1280/box.width,(e.clientY-box.top)*720/box.height);
});
document.addEventListener("keydown",e=>{
    const key=({ArrowUp:"UP",ArrowDown:"DOWN",ArrowLeft:"LEFT",ArrowRight:"RIGHT",Enter:"ENTER"," ":"SPACE",Escape:"BACK"})[e.key];
    if(key && window.smaState?.input && !e.repeat){
        window.smaState.input[key]=true;
        e.preventDefault();
    }
});
"use strict";

const status = document.querySelector("#loading");
try {
  window.goldenMobileHitbox = localStorage.getItem("goldenApple.mobileHitbox") === "true";
} catch (_) {}
const fullscreenButton = document.querySelector("#touch-fullscreen");
const gameShell = document.querySelector("#game-shell");
if (document.fullscreenEnabled && gameShell.requestFullscreen) {
  fullscreenButton.hidden = false;
  fullscreenButton.addEventListener("click", async () => {
    try {
      if (document.fullscreenElement) await document.exitFullscreen();
      else {
        await gameShell.requestFullscreen();
        if (document.body.classList.contains("touch-enabled") && screen.orientation?.lock) {
          await screen.orientation.lock("landscape");
        }
      }
    } catch (_) {}
  });
}
const tapFeedback = document.createElement('div');
tapFeedback.id = 'tap-feedback';
tapFeedback.setAttribute('aria-hidden', 'true');
tapFeedback.setAttribute('inert', '');
document.body.appendChild(tapFeedback);
function placeTapFeedback() {
    const parent = document.fullscreenElement || document.body;
    if (tapFeedback.parentElement !== parent) parent.appendChild(tapFeedback);
}
document.addEventListener('fullscreenchange', placeTapFeedback);
document.addEventListener('webkitfullscreenchange', placeTapFeedback);
const heldApples = new Map();
const visibleApples = new Set();
const appleReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
let appleFrame = 0;
let appleFrameTime = 0;
const tapAppleSource = new Image();
tapAppleSource.src = 'assets/images/apple/touch/red-apple-tap.png';
let potatoTapApple;
function tapAppleGraphic() {
    if (!document.body.classList.contains('potato-mode') || !tapAppleSource.naturalWidth) return tapAppleSource.src;
    if (potatoTapApple) return potatoTapApple;
    const canvas = document.createElement('canvas');
    canvas.width = canvas.height = 16;
    const context = canvas.getContext('2d');
    if (!context) return tapAppleSource.src;
    context.imageSmoothingEnabled = false;
    context.drawImage(tapAppleSource, 0, 0, 16, 16);
    potatoTapApple = canvas.toDataURL();
    return potatoTapApple;
}
function removeApple(point) {
    point.image.remove();
    visibleApples.delete(point);
    if (heldApples.get(point.id) === point) heldApples.delete(point.id);
}
function animateApples(now) {
    appleFrame = 0;
    const dt = Math.min(.05, Math.max(0, (now - appleFrameTime) / 1000));
    appleFrameTime = now;
    const follow = appleReducedMotion.matches ? 1 : 1 - Math.exp(-35 * dt);
    const soften = 1 - Math.exp(-18 * dt);
    const rect = tapFeedback.getBoundingClientRect();
    for (const point of visibleApples) {
        const age = point.released === null ? 0 : (now - point.released) / 450;
        if (age >= 1) { removeApple(point); continue; }
        point.x += (point.targetX - point.x) * follow;
        point.y += (point.targetY - point.y) * follow;
        const speed = Math.hypot(point.vx, point.vy) * Math.exp(-Math.max(0, now - point.moved) / 85);

        const amount = point.released !== null ? 0 : Math.min(1.25, speed / 1600);
        point.stretch += (amount - point.stretch) * soften;
        if (speed > 15) {
            const wanted = Math.atan2(point.vy, point.vx);
            point.angle += Math.atan2(Math.sin(wanted - point.angle), Math.cos(wanted - point.angle)) * soften;
        }
        const a = point.angle;
        const long = 1 + point.stretch;
        const short = 1 / Math.sqrt(long);

        const cos = Math.cos(a), sin = Math.sin(a);
        const xx = long * cos * cos + short * sin * sin;
        const yy = long * sin * sin + short * cos * cos;
        const xy = (long - short) * sin * cos;
        point.image.style.transform = `translate3d(${point.x - rect.left}px,${point.y - rect.top}px,0) translate(-50%,-50%) matrix(${xx},${xy},${xy},${yy},0,0)`;
        point.image.style.opacity = String(1 - age);
    }
    if (visibleApples.size) appleFrame = requestAnimationFrame(animateApples);
}
function wakeApples() {
    if (appleFrame) return;
    appleFrameTime = performance.now();
    appleFrame = requestAnimationFrame(animateApples);
}
document.addEventListener('pointerdown', event => {
    if (event.button !== 0 || !gameShell.contains(event.target)) return;
    placeTapFeedback();
    if (heldApples.has(event.pointerId)) removeApple(heldApples.get(event.pointerId));
    while (visibleApples.size >= 24) removeApple(visibleApples.values().next().value);
    const image = document.createElement('img');
    image.className = 'golden-apple-tap';
    image.src = tapAppleGraphic(); image.alt = ''; image.draggable = false;
    const point = {id:event.pointerId, image, x:event.clientX, y:event.clientY,
        targetX:event.clientX, targetY:event.clientY, vx:0, vy:0,
        moved:performance.now(), angle:0, stretch:0, released:null};
    image.addEventListener('error', () => removeApple(point), {once:true});
    heldApples.set(point.id, point); visibleApples.add(point);
    tapFeedback.appendChild(image); wakeApples();
}, {capture:true, passive:true});
document.addEventListener('pointermove', event => {
    const point = heldApples.get(event.pointerId); if (!point) return;
    const now = performance.now(), dt = Math.max(1, now - point.moved) / 1000;
    point.vx = point.vx * .35 + (event.clientX - point.targetX) / dt * .65;
    point.vy = point.vy * .35 + (event.clientY - point.targetY) / dt * .65;
    point.targetX = event.clientX; point.targetY = event.clientY; point.moved = now;
}, {capture:true, passive:true});
function releaseApple(event) {
    const point = heldApples.get(event.pointerId); if (!point) return;
    if (event.type === 'pointerup') { point.targetX = event.clientX; point.targetY = event.clientY; }
    point.released = performance.now(); heldApples.delete(event.pointerId);
}
document.addEventListener('pointerup', releaseApple, {capture:true, passive:true});
document.addEventListener('pointercancel', releaseApple, {capture:true, passive:true});
function clearApples() {
    for (const point of visibleApples) removeApple(point);
    heldApples.clear();
    if (appleFrame) cancelAnimationFrame(appleFrame);
    appleFrame = 0;
}
window.addEventListener('blur', clearApples);
document.addEventListener('visibilitychange', () => { if (document.hidden) clearApples(); });


const mograReady = document.fonts.load('24px "Mogra"').catch(() => {});
void document.fonts.load('20px "Apple VCR"').catch(() => {});
window.appleWebReady = () => { status.hidden = true; };

const gameView = document.getElementById("game");
const focusOpacity = document.getElementById("focus-filter-opacity");
const reduceFocusMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
let focusFade = 0;
let focusAnimation = 0;
function updateFocusEffect() {
  const target = document.hidden || !document.hasFocus() ? 1 : 0;
  cancelAnimationFrame(focusAnimation);
  if (document.hidden) {
    focusFade = 1;
    focusOpacity.setAttribute("slope", "1");
    gameView.classList.add("focus-paused");
    return;
  }
  const from = focusFade;
  const started = performance.now();
  const duration = reduceFocusMotion.matches ? 0 : 230;
  if (target || from > 0) gameView.classList.add("focus-paused");
  function fade(now) {
    const progress = duration ? Math.min(1, (now - started) / duration) : 1;
    focusFade = from + (target - from) * progress;
    focusOpacity.setAttribute("slope", focusFade);
    if (progress < 1) focusAnimation = requestAnimationFrame(fade);
    else if (!target) gameView.classList.remove("focus-paused");
  }
  focusAnimation = requestAnimationFrame(fade);
}
window.addEventListener("blur", updateFocusEffect);
window.addEventListener("focus", updateFocusEffect);
document.addEventListener("visibilitychange", updateFocusEffect);

function unlockAudio(event) {
  if (!event.isTrusted) return;
  // On iOS, opt into media playback so game audio honors media volume.
  if (navigator.audioSession && navigator.audioSession.type !== "playback") {
    navigator.audioSession.type = "playback";
  }
  const context = window.Howler?.ctx;
  if (context?.state === "suspended" || context?.state === "interrupted") {
    void context.resume().catch(() => {});
  }
}
// A touch starts browser user activation on release. Keep listening so a tap
// during loading or after switching apps can still resume the audio context.
for (const eventName of ["touchend", "pointerup", "click", "keydown"]) {
  window.addEventListener(eventName, unlockAudio, {capture:true, passive:true});
}

function showStartupError(message) {
  if (status.hidden) return;
  status.textContent = message || "The engine could not start. Reload the page to retry.";
}
window.addEventListener("error", event => showStartupError(event.message));
mograReady.then(() => {
  try {
    lime.embed("Funkin", "game", 1280, 720);
  } catch (error) {
    showStartupError(error.message);
  }
});
