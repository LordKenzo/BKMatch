# 🏀 BKMatch - Basketball Match Analysis

Un'applicazione iOS in Swift per tracciare e analizzare gli eventi di una partita di basket attraverso gesture intuitive.

## 📱 Funzionalità MVP

### ✅ Implementate
- ✨ **Creazione Match**: Configura rapidamente un nuovo match con i nomi delle due squadre
- 🏀 **Campo da Basket Vettoriale**: Disegno accurato del campo con linee dei 3 punti, area paint e canestri
- 👆 **Gesture Recognition**: Registra i tiri con gesture swipe verso il canestro o oltre il campo
- 🎯 **Toggle 2PT/3PT**: Interruttore per selezionare il tipo di tiro
- ⏱️ **Timer di Gioco**: Cronometro con play/pause per tracciare il tempo di gioco
- 📊 **Scoreboard Live**: Punteggio in tempo reale per entrambe le squadre
- ↩️ **Undo**: Annulla l'ultimo tiro registrato
- 📈 **Statistiche Base**: Conteggio tiri, canestri realizzati, percentuali

### 🔜 Prossime Feature
- 👥 **Gestione Giocatori**: Creazione e salvataggio dei team con nome, cognome e numero
- 💾 **Persistenza Dati**: Salvataggio delle squadre e storico partite
- 🎯 **Selezione Giocatore**: 15 pallini con numeri per assegnare l'azione al giocatore
- 📊 **Statistiche Avanzate**: Dettaglio per giocatore, heatmap tiri, grafici

## 🎮 Come Funziona

### Creare un Match
1. Apri l'app e tocca "New Match"
2. Inserisci il nome della tua squadra e della squadra avversaria
3. Tocca "Start Match"

### Durante il Match
1. **Iniziare il Timer**: Tocca il pulsante play per avviare il cronometro
2. **Selezionare Tipo Tiro**: Usa il toggle "2PT/3PT" per impostare il tipo di tiro
3. **Registrare un Tiro**:
   - Fai uno swipe sul campo partendo dalla posizione del tiro
   - Swipe verso il canestro = CANESTRO ✓
   - Swipe oltre il campo = FUORI ✗
4. **Vedere le Statistiche**: Tocca "Stats" per visualizzare i dettagli
5. **Annullare**: Tocca "Undo" per rimuovere l'ultimo tiro

## 🏗️ Architettura

```
BKMatch/
├── Models/
│   ├── Match.swift          # Modello della partita
│   ├── Team.swift           # Modello della squadra
│   ├── Shot.swift           # Modello del tiro
├── Views/
│   ├── ContentView.swift    # Vista principale
│   ├── MatchSetup/
│   │   └── CreateMatchView.swift     # Setup nuovo match
│   ├── GameView/
│   │   ├── GameView.swift            # Vista di gioco principale
│   │   └── BasketballCourtView.swift # Campo da basket vettoriale
├── ViewModels/
│   └── MatchViewModel.swift # Business logic
```

## 🛠️ Setup del Progetto

### Prerequisiti
- macOS con Xcode 15.0+
- iOS 17.0+ (target deployment)
- Swift 5.9+

### Istruzioni per Xcode

1. **Aprire Xcode** e seleziona "Create a new Xcode project"

2. **Seleziona il Template**:
   - iOS → App
   - Product Name: `BKMatch`
   - Interface: SwiftUI
   - Language: Swift

3. **Importare i File**:
   - Trascina l'intera cartella `BKMatch/` (quella con i file .swift) nel navigator di Xcode
   - Assicurati che "Copy items if needed" sia selezionato
   - Target: BKMatch

4. **Configurare Info.plist**:
   - Sostituisci l'Info.plist generato con quello fornito
   - Verifica che l'orientamento sia impostato solo su Portrait

5. **Build & Run**:
   - Seleziona un simulatore iOS o dispositivo fisico
   - Cmd+R per compilare ed eseguire

### Alternativa: Creare il Progetto Manualmente

```bash
# 1. Creare il progetto Xcode via terminale (richiede xcodeproj)
xcodegen generate

# 2. Aprire il progetto
open BKMatch.xcodeproj
```

## 📐 Layout e Design

- **Orientamento**: Solo Portrait (verticale)
- **Struttura Schermo**:
  - Top (15%): Scoreboard e timer
  - Centro (70%): Campo da basket con gesture
  - Bottom (15%): Controlli (toggle 2PT/3PT, stats, undo)

- **Colori**:
  - Campo: Arancione/marrone (#D9A66C)
  - Linee campo: Bianco
  - Canestri: Arancione
  - My Team: Blu
  - Opponent: Rosso

## 🎯 Gesture System

### Logica di Rilevamento
- **Swipe verso il canestro**: Il tiro va nella direzione corretta → CANESTRO ✓
- **Swipe oltre il campo**: Il tiro va fuori → FUORI ✗
- **Toggle 2PT/3PT**: Determina i punti assegnati

### Future Enhancement
- Rilevamento automatico della zona 3PT in base alla posizione di partenza
- Gesture differenziate per tipo di tiro
- Multi-touch per eventi simultanei

## 🔧 Tecnologie Utilizzate

- **SwiftUI**: Framework UI dichiarativo
- **Combine**: Reactive programming per il ViewModel
- **CoreGraphics**: Disegno vettoriale del campo
- **Foundation**: Gestione dati e timer

## 🚀 Roadmap

### v1.0 (MVP) ✅
- [x] Creazione match
- [x] Campo da basket
- [x] Gesture per tiri
- [x] Scoreboard e timer
- [x] Toggle 2PT/3PT

### v1.1 (Player Management)
- [ ] Persistenza con CoreData/SwiftData
- [ ] Gestione giocatori (nome, cognome, numero)
- [ ] Selezione giocatore per ogni evento
- [ ] Lista team salvati

### v1.2 (Advanced Stats)
- [ ] Statistiche per giocatore
- [ ] Heatmap dei tiri
- [ ] Export dati (CSV/PDF)
- [ ] Grafici performance

### v1.3 (Enhanced UX)
- [ ] Rilevamento automatico zona 3PT
- [ ] Gesture personalizzate
- [ ] Temi custom
- [ ] Modalità dark

## 📝 Note

- L'app è ottimizzata per iPhone in modalità Portrait
- Il timer ha precisione al decimo di secondo
- Le gesture richiedono uno swipe minimo di 20 punti

## 👨‍💻 Sviluppo

Creato con ❤️ per allenatori, scout e appassionati di basket.

## 📄 Licenza

MIT License - Sentiti libero di usare e modificare per i tuoi progetti!
