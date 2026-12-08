// ComSLA: funziona anche senza internet dopo il primo avvio
const VERSIONE = 'comsla-v26';
const BASE = ['./', './index.html', './manifest.webmanifest', './icona-192.png', './icona-512.png', './icona-maskable.png', './apple-touch-icon.png'];
const ESTERNI = ['cdn.jsdelivr.net', 'storage.googleapis.com'];

// versione installata dal computer: anche il riconoscimento del viso resta salvato (se c'è la cartella mp/)
const MP = ['./mp/ok.txt', './mp/vision_bundle.mjs', './mp/face_landmarker.task',
  './mp/wasm/vision_wasm_internal.js', './mp/wasm/vision_wasm_internal.wasm',
  './mp/wasm/vision_wasm_nosimd_internal.js', './mp/wasm/vision_wasm_nosimd_internal.wasm'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(VERSIONE).then(async c => {
    await c.addAll(BASE);
    for(const u of MP){ try{ const r = await fetch(u, {cache:'no-cache'}); if(r.ok) await c.put(u, r); }catch(err){} }
  }).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(k => Promise.all(k.filter(n => n !== VERSIONE).map(n => caches.delete(n))))
    .then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const req = e.request;
  if(req.method !== 'GET') return;
  const url = new URL(req.url);
  if(ESTERNI.includes(url.hostname)){
    // riconoscimento del viso: una volta scaricato resta in memoria
    e.respondWith(caches.match(req).then(r => r || fetch(req).then(res => {
      if(res.ok || res.type === 'opaque'){ const copia = res.clone(); caches.open(VERSIONE).then(c => c.put(req, copia)); }
      return res;
    })));
    return;
  }
  if(url.origin === self.location.origin){
    // l'app: prima la versione aggiornata, se non c'è rete quella salvata
    e.respondWith(fetch(req).then(res => {
      if(res.ok){ const copia = res.clone(); caches.open(VERSIONE).then(c => c.put(req, copia)); }
      return res;
    }).catch(() => caches.match(req).then(r => r || caches.match('./index.html'))));
  }
});
