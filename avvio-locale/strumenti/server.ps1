# ComSLA - avviatore locale per Windows
# 1) la prima volta scarica il riconoscimento del viso nella cartella app\mp (poi funziona senza internet)
# 2) apre l'app su http://localhost:8765 (indirizzo sicuro: Chrome permette webcam e installazione come app)
# Non installa nulla e non modifica il sistema. Per chiudere: chiudi questa finestra.

$ErrorActionPreference = 'Stop'
$Host.UI.RawUI.WindowTitle = 'ComSLA - lascia aperta questa finestra'
$radice = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$app = [IO.Path]::GetFullPath((Join-Path $radice 'app'))
$porta = 8765
$indirizzo = "http://localhost:$porta/"

Write-Host ''
Write-Host '  ComSLA - comunicatore con testa e occhi' -ForegroundColor Green
Write-Host '  -------------------------------------------'
Write-Host ''

# ---------- 1) riconoscimento del viso (solo la prima volta) ----------
$mp = Join-Path $app 'mp'
$ok = Join-Path $mp 'ok.txt'
if (-not (Test-Path $ok)) {
  Write-Host '  Prima volta: scarico il riconoscimento del viso (circa 15 MB)...'
  $cdn = 'https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14'
  $file = [ordered]@{
    'vision_bundle.mjs'                    = "$cdn/vision_bundle.mjs"
    'wasm\vision_wasm_internal.js'         = "$cdn/wasm/vision_wasm_internal.js"
    'wasm\vision_wasm_internal.wasm'       = "$cdn/wasm/vision_wasm_internal.wasm"
    'wasm\vision_wasm_nosimd_internal.js'  = "$cdn/wasm/vision_wasm_nosimd_internal.js"
    'wasm\vision_wasm_nosimd_internal.wasm'= "$cdn/wasm/vision_wasm_nosimd_internal.wasm"
    'face_landmarker.task'                 = 'https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task'
  }
  try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $ProgressPreference = 'SilentlyContinue'
    New-Item -ItemType Directory -Force -Path (Join-Path $mp 'wasm') | Out-Null
    foreach ($nome in $file.Keys) {
      $dest = Join-Path $mp $nome
      if (-not (Test-Path $dest)) {
        Write-Host "    - $nome"
        Invoke-WebRequest -Uri $file[$nome] -OutFile $dest -UseBasicParsing
      }
    }
    Set-Content -Path $ok -Value 'ok' -Encoding ASCII
    Write-Host '  Fatto: da ora il riconoscimento del viso funziona anche senza internet.' -ForegroundColor Green
  } catch {
    Write-Host '  Non riesco a scaricarlo adesso (internet assente?).' -ForegroundColor Yellow
    Write-Host '  Nessun problema: ComSLA lo prendera'' da internet quando c''e'' la connessione.' -ForegroundColor Yellow
  }
  Write-Host ''
}

# ---------- 2) piccolo server solo per questo computer ----------
$server = New-Object System.Net.HttpListener
$server.Prefixes.Add($indirizzo)
try {
  $server.Start()
} catch {
  Write-Host '  ComSLA sembra gia'' aperto: apro solo la finestra.' -ForegroundColor Yellow
  Start-Process $indirizzo
  Start-Sleep -Seconds 3
  exit
}

# apre Chrome (o Edge, o il browser predefinito)
$browser = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
if ($browser) { Start-Process $browser $indirizzo } else { Start-Process $indirizzo }

Write-Host "  ComSLA e' aperto su $indirizzo" -ForegroundColor Green
Write-Host ''
Write-Host '  - La prima volta premi "Installa come app" (o l''icona di installazione nella barra'
Write-Host '    degli indirizzi di Chrome): comparira'' l''icona ComSLA sul desktop.'
Write-Host '  - Dopo l''installazione ComSLA funziona anche senza questa finestra.'
Write-Host '    Riaprila solo per aggiornare l''app.'
Write-Host ''
Write-Host '  Per chiudere: chiudi questa finestra.'

$tipi = @{
  '.html' = 'text/html; charset=utf-8'; '.js' = 'text/javascript; charset=utf-8'; '.mjs' = 'text/javascript; charset=utf-8'
  '.css' = 'text/css; charset=utf-8'; '.json' = 'application/json'; '.webmanifest' = 'application/manifest+json'
  '.png' = 'image/png'; '.svg' = 'image/svg+xml'; '.wasm' = 'application/wasm'; '.task' = 'application/octet-stream'
  '.txt' = 'text/plain; charset=utf-8'; '.md' = 'text/plain; charset=utf-8'; '.ico' = 'image/x-icon'
}

while ($server.IsListening) {
  try {
    $ctx = $server.GetContext()
    $req = $ctx.Request; $res = $ctx.Response
    $percorso = [Uri]::UnescapeDataString($req.Url.AbsolutePath).TrimStart('/')
    if ($percorso -eq '') { $percorso = 'index.html' }
    $pieno = [IO.Path]::GetFullPath((Join-Path $app $percorso))
    $dentro = $pieno.StartsWith($app + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)
    if ($dentro -and (Test-Path -LiteralPath $pieno -PathType Leaf)) {
      $byte = [IO.File]::ReadAllBytes($pieno)
      $est = [IO.Path]::GetExtension($pieno).ToLower()
      $res.ContentType = if ($tipi.ContainsKey($est)) { $tipi[$est] } else { 'application/octet-stream' }
      $res.Headers.Add('Cache-Control', 'no-cache')
      $res.ContentLength64 = $byte.Length
      if ($req.HttpMethod -ne 'HEAD') { $res.OutputStream.Write($byte, 0, $byte.Length) }
    } else {
      $res.StatusCode = 404
    }
    $res.OutputStream.Close()
  } catch {
    # una richiesta interrotta non deve fermare il server
  }
}
