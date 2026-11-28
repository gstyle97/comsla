// ComSLA: funziona anche senza internet dopo il primo avvio
const VERSIONE = 'comsla-v14';
const BASE = ['./', './index.html', './manifest.webmanifest', './icona-192.png', './icona-512.png', './icona-maskable.png', './apple-touch-icon.png'];
const ESTERNI = ['cdn.jsdelivr.net', 'storage.googleapis.com'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(VERSIONE).then(c => c.addAll(BASE)).then(() => self.skipWaiting()));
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
