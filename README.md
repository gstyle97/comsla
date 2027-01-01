# ComSLA

**Comunicatore gratuito per persone con SLA** (e per chiunque faccia fatica a parlare e a usare le mani).
Si usa con una normale webcam: **la testa muove il puntatore**, **chiudere gli occhi fa clic**.

ComSLA è nato per una mamma con la SLA ed è un **progetto gratuito e senza scopo di lucro**.
Chiediamo l'aiuto della comunità per **farlo conoscere** a chi ne ha bisogno e per **migliorarlo**.

👉 **Usalo subito:** https://gstyle97.github.io/comsla

---

## Cosa fa

- **Puntatore con la testa** e **clic chiudendo gli occhi** (oppure fermando il puntatore su un pulsante).
- **Taratura a 5 punti**: si adatta a quanto la persona riesce a muovere la testa; sensibilità orizzontale e verticale regolabili.
- **Componi**: costruisce frasi corrette in tre tocchi, **chi → azione → completamento**, con frecce ◀ ▶ per scorrere e la prima pagina con le parole più usate. Tutto parte dal soggetto: io, tu, lui, lei, noi, voi, loro o una persona per nome. Verbi coniugati, pronomi, maschile/femminile e plurali concordano da soli (*Puoi aiutarmi?*, *Enza è arrivata*, *Ad Antonio fa male la testa*). Per la casa: *accendi / spegni* (TV, luce, fuoco, clima, riscaldamento, stufa…), *apri / chiudi* (finestra, porta, tapparelle, cancello…), *alza / abbassa*, *metti / togli*, *portami*, *dammi*, *chiama*, *cambia*.
- **Domande e frasi composte**: si può partire da *Come, Dove, Quando, A che ora, Cosa, Chi, Perché, Quanto* (*Come stai?*, *Dov'è Marta?*, *A che ora viene il dottore?*, *Dove ti fa male?*) e unire più frasi con *e, perché, ma, poi, quando, se…* (*Voglio dormire perché sono stanca*).
- **Frasi sempre sensate**: ogni scelta rende grigie (senza spostarle) le scelte successive che non avrebbero senso: con *Cosa* + *vuoi* restano *bere, mangiare, fare…*; con *Dove* + *è* si cerca una cosa (*Dov'è il telecomando?*, *Dove sono gli occhiali?*).
- **Previsione della parola dopo** in Tastiera, Parole e Persone (dopo *voglio* → *bere, mangiare, dormire…*; dopo *Marta* → *è arrivata, viene…*); frasi pronte al maschile o al femminile.
- **Una frase alla volta**: mentre la voce parla le altre scelte sono bloccate (AIUTO resta sempre attivo).
- **Componi impara**: le azioni, le parole e le persone dette più spesso con «Parla» salgono in prima pagina (l'ordine cambia solo all'inizio di una frase nuova). Da Impostazioni › Parole di Componi si aggiungono parole per ogni azione e nuove persone.
- **Tabella personale**, frasi rapide, bisogni, salute, sentimenti, persone, parole frequenti.
- **Tastiera** con suggerimento delle parole.
- **Voce**: legge ad alta voce frasi e messaggi con la sintesi vocale del computer.
- **Frasi personalizzate**, salvate sul computer, esportabili e importabili.
- **Pulsante AIUTO** con allarme sonoro e visivo.
- **Internet**: pulsanti grandi per aprire siti e social (YouTube, Facebook, WhatsApp…), con siti aggiungibili.
- **Telecomando TV Samsung** (Tizen, dal 2016): volume, canali, numeri, frecce, OK, spegnimento.
- **Italiano e portoghese**.
- **App installabile** e **funziona senza internet** dopo il primo avvio.
- **Ascoltami e Ascolto prolungato**: ComSLA registra per qualche ora solo i momenti con una voce; chi conosce la persona scrive cosa voleva dire e da quegli esempi ComSLA impara a proporre la frase giusta, in italiano o portoghese. Le registrazioni dell'ascolto prolungato restano sul dispositivo.
- **Privacy**: le immagini della webcam vengono elaborate solo sul computer e non vengono inviate da nessuna parte. Impostazioni e frasi restano nel browser.

## Come si usa

### Versione installabile dal computer (consigliata, funziona senza internet)

Scarica **ComSLA-installabile.zip** dalla pagina [Releases](https://github.com/gstyle97/comsla/releases) (oppure la cartella `avvio-locale` di questo progetto più i file dell'app in una sottocartella `app`), scompatta e:

- **Windows**: doppio clic su `Avvia ComSLA.bat` (nessuna installazione: usa PowerShell, già presente in Windows).
- **Mac / Linux**: doppio clic su `Avvia ComSLA (Mac o Linux).command` (usa Python 3).

La prima volta l'avviatore scarica il riconoscimento del viso (circa 15 MB) nella cartella `app/mp`; poi apre ComSLA su `http://localhost:8765`, un indirizzo sicuro da cui Chrome permette webcam e **Installa come app**. Dopo l'installazione l'icona ComSLA si apre anche senza internet e senza l'avviatore.

### Versione online

1. Apri https://gstyle97.github.io/comsla con **Google Chrome** o **Microsoft Edge** su un computer con webcam, oppure con **Chrome** su un tablet Android o con **Safari** su iPad (consigliato da 10 pollici in su).
2. Premi **Installa come app** (oppure l'icona di installazione nella barra degli indirizzi).
3. Premi **Avvia con la webcam**, consenti la fotocamera e fai la taratura: basta un **piccolo movimento** della testa verso ogni punto giallo.

### Usare tutto il computer con la testa

Per navigare liberamente su siti e social si può affiancare un programma gratuito che muove il mouse del computer con il viso, per esempio [Project Gameface](https://github.com/google/project-gameface) di Google.
La webcam può essere usata da un solo programma alla volta: nella sezione **Internet** c'è il pulsante **Libera la webcam**; oppure si avvia ComSLA con **Usa solo il mouse**.

### TV Samsung

In **TV › Collega la TV**: inserisci l'indirizzo IP della TV, apri una volta la pagina indicata per accettare il certificato della TV, poi premi **Collega** e accetta sulla TV.
TV e computer devono stare sulla stessa rete Wi‑Fi. La TV deve essere già accesa.

### Se la webcam non si avvia

L'app spiega il motivo sotto il pulsante **Avvia con la webcam**. I casi più comuni:

- **Permesso negato**: icona a sinistra dell'indirizzo › Fotocamera › Consenti, poi ricarica. Su Windows: Impostazioni › Privacy e sicurezza › Fotocamera, attiva l'accesso anche per le app desktop.
- **Webcam occupata**: chiudi Teams, Zoom, Skype, WhatsApp, Gameface o l'app Fotocamera.
- **Nessuna webcam trovata**: controlla il cavo, il tasto o lo sportellino della webcam del portatile; con più webcam scegli quella giusta in Impostazioni.
- **Aperto nel posto sbagliato**: va aperto dall'indirizzo web, non da un file sul computer né dall'anteprima di una chat.

## Come aiutare

- **Condividilo** con associazioni, centri SLA, logopedisti, terapisti occupazionali, famiglie.
- **Segnala problemi e idee** nella sezione [Issues](https://github.com/gstyle97/comsla/issues).
- **Traduci** in altre lingue: tutti i testi sono nell'oggetto `TESTI` e le parole in `VOCI`, dentro `index.html`.
- **Migliora il codice**: un solo file `index.html`, senza strumenti di compilazione. Le proposte di modifica (pull request) sono benvenute.
- **Prova con altri televisori** (LG, Sony, Android TV…) e raccontaci cosa funziona.

## Struttura

| File | Contenuto |
|---|---|
| `index.html` | Tutta l'app: interfaccia, testi, tracciamento della testa (MediaPipe Face Landmarker), voce, TV |
| `sw.js` | Funzionamento senza internet |
| `manifest.webmanifest` | Installazione come app |
| `icona-*.png` | Icone |

## Avvertenze

ComSLA **non è un dispositivo medico** e non sostituisce gli ausili prescritti. In caso di emergenza non affidarti solo al pulsante AIUTO.

Ispirato all'esperienza di [eSLA](https://www.esla.it), comunicatore gratuito per persone con SLA.

## Sorveglianza a letto

Da **Impostazioni › Sorveglianza a letto**: il dispositivo vicino al letto (tablet o PC con webcam) controlla
con webcam e microfono **tosse continua o a raffica**, **agitazione** e **chiamate** (voce, sopracciglia alzate
3 volte, bocca aperta a lungo, tasto AIUTO). L'allarme suona sul dispositivo e arriva ai telefoni tramite
l'app gratuita **ntfy** (si iscrive al codice mostrato nella finestra). Viaggia solo il testo dell'allarme,
mai audio o immagini. Con il buio il controllo visivo si sospende e resta il microfono.

Un server Home Assistant può iscriversi allo stesso codice ntfy e far suonare una sirena SmartLife/Tuya.

È un aiuto in più, non un dispositivo medico: può dare falsi allarmi o non accorgersi di qualcosa.

## Letto elettrico

Da **TV e letto › Letto elettrico**: Schienale su/giù, Gambe su/giù, Tutto piatto e STOP (con conferma a doppio
sguardo). ComSLA invia il comando con ntfy su un codice separato; un ponte RF (es. Broadlink RM4 Pro, 433/315 MHz)
comandato da Home Assistant lo trasmette al letto. Ogni movimento va limitato a pochi secondi sul lato Home Assistant.
