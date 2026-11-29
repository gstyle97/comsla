#!/usr/bin/env python3
"""ComSLA - avviatore locale (Mac e Linux).

1) La prima volta scarica il riconoscimento del viso in app/mp (poi funziona senza internet).
2) Apre l'app su http://localhost:8765: indirizzo sicuro, quindi Chrome permette webcam e installazione come app.
Non installa nulla. Per chiudere: chiudi la finestra del terminale (o Ctrl+C).
"""
import http.server, os, socketserver, sys, threading, urllib.request, webbrowser

RADICE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
APP = os.path.join(RADICE, 'app')
PORTA = 8765
INDIRIZZO = f'http://localhost:{PORTA}/'
CDN = 'https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14'
FILE = {
    'vision_bundle.mjs': f'{CDN}/vision_bundle.mjs',
    'wasm/vision_wasm_internal.js': f'{CDN}/wasm/vision_wasm_internal.js',
    'wasm/vision_wasm_internal.wasm': f'{CDN}/wasm/vision_wasm_internal.wasm',
    'wasm/vision_wasm_nosimd_internal.js': f'{CDN}/wasm/vision_wasm_nosimd_internal.js',
    'wasm/vision_wasm_nosimd_internal.wasm': f'{CDN}/wasm/vision_wasm_nosimd_internal.wasm',
    'face_landmarker.task': 'https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task',
}
TIPI = {'.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8', '.mjs': 'text/javascript; charset=utf-8',
        '.css': 'text/css; charset=utf-8', '.json': 'application/json', '.webmanifest': 'application/manifest+json',
        '.png': 'image/png', '.svg': 'image/svg+xml', '.wasm': 'application/wasm', '.task': 'application/octet-stream',
        '.txt': 'text/plain; charset=utf-8', '.md': 'text/plain; charset=utf-8'}


def scarica_riconoscimento():
    mp = os.path.join(APP, 'mp')
    ok = os.path.join(mp, 'ok.txt')
    if os.path.exists(ok):
        return
    print('  Prima volta: scarico il riconoscimento del viso (circa 15 MB)...')
    try:
        os.makedirs(os.path.join(mp, 'wasm'), exist_ok=True)
        for nome, url in FILE.items():
            dest = os.path.join(mp, nome)
            if not os.path.exists(dest):
                print('    -', nome)
                with urllib.request.urlopen(url, timeout=120) as r, open(dest + '.parziale', 'wb') as f:
                    f.write(r.read())
                os.replace(dest + '.parziale', dest)
        with open(ok, 'w') as f:
            f.write('ok\n')
        print('  Fatto: da ora il riconoscimento del viso funziona anche senza internet.\n')
    except Exception as e:  # senza internet l'app userà la versione online
        print(f"  Non riesco a scaricarlo adesso ({e}).\n  Nessun problema: ComSLA lo prenderà da internet quando c'è la connessione.\n")


class Gestore(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *a, **k):
        super().__init__(*a, directory=APP, **k)

    def guess_type(self, path):
        return TIPI.get(os.path.splitext(path)[1].lower(), 'application/octet-stream')

    def end_headers(self):
        self.send_header('Cache-Control', 'no-cache')
        super().end_headers()

    def log_message(self, *a):
        pass


def main():
    print('\n  ComSLA - comunicatore con testa e occhi\n  -------------------------------------------\n')
    scarica_riconoscimento()
    socketserver.TCPServer.allow_reuse_address = True
    try:
        server = socketserver.ThreadingTCPServer(('127.0.0.1', PORTA), Gestore)
    except OSError:
        print("  ComSLA sembra già aperto: apro solo la finestra.")
        webbrowser.open(INDIRIZZO)
        return
    if '--senza-browser' not in sys.argv:
        threading.Timer(0.8, lambda: webbrowser.open(INDIRIZZO)).start()
    print(f"  ComSLA è aperto su {INDIRIZZO}\n")
    print('  - La prima volta premi «Installa come app» (o l\'icona di installazione di Chrome).')
    print("  - Dopo l'installazione ComSLA funziona anche senza questa finestra; riaprila solo per aggiornare.\n")
    print('  Per chiudere: chiudi questa finestra (o premi Ctrl+C).')
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == '__main__':
    main()
