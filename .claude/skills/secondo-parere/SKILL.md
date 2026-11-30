---
name: secondo-parere
description: Interpella Gemini come parere indipendente su una domanda tecnica o una decisione, poi confronta la sua risposta con la propria e riporta soprattutto i disaccordi. Usare quando l'utente scrive /secondo-parere, oppure chiede esplicitamente di confrontarsi con un'altra AI, di verificare una conclusione con Gemini, o di avere un controllo incrociato su una scelta.
---

# Secondo parere da Gemini

Obiettivo: ottenere un parere **davvero indipendente**, non una conferma di cortesia.

## Procedura

### 1. Formula prima la tua risposta, ma non dirla a Gemini

Decidi internamente cosa pensi **prima** di interpellarlo. Serve per poter
confrontare dopo. Ma nella domanda che gli invii:

- **NON dire mai cosa pensi tu.**
- **NON dire che sei Claude** o che lui è un "secondo parere".
- **NON suggerire la risposta** nella formulazione della domanda.

Motivo: un modello a cui si dice "confermi questa idea?" tende ad accodarsi.
Un parere accodato non ha alcun valore e tradisce lo scopo di questa skill.

### 2. Chiedi

```bash
./scripts/chiedi-a-gemini.sh "domanda neutra e autosufficiente"
```

La domanda deve stare in piedi da sola: Gemini non vede questa conversazione.
Includi il contesto necessario, ma riformulato in modo neutro.

Se è utile, chiedi anche esplicitamente la posizione contraria:
*"Quali sono gli argomenti più forti CONTRO la scelta X?"*

### 3. Riporta all'utente in questo formato

- **Accordo** — una riga sola, non di più. Se siamo d'accordo non è notizia.
- **Disaccordi** — questa è la parte che conta. Per ciascuno: cosa dice lui,
  cosa dico io, e **chi ha ragione secondo me, con il motivo**.
- **Cosa cambio** — se il suo parere modifica la mia conclusione, dillo
  chiaramente. Se non la modifica, dillo altrettanto chiaramente.
- Se Gemini ha dato una risposta generica o inutile, **dillo** invece di
  gonfiarla per giustificare la consultazione.

Mostra all'utente, su richiesta, la domanda esatta che hai inviato.

## Vincoli

- **Privacy**: sul piano gratuito Google può usare i contenuti inviati per
  addestrare i propri modelli. Non inviare dati di clienti, credenziali,
  codice proprietario sensibile o documenti riservati. In caso di dubbio,
  astrai la domanda oppure chiedi prima all'utente.
- **Quota**: il piano gratuito ha un limite giornaliero di richieste. Non
  interpellare Gemini per cose che sai già o per domande banali.
- **Limite noto**: rispondono solo i modelli "flash" (leggeri). Il modello
  "pro" e la generazione di immagini hanno quota zero sul piano gratuito.
  Se il parere su un tema complesso risulta debole, dillo: può essere un
  limite del modello, non della domanda.
- Se lo script esce in errore, riporta l'errore all'utente senza girarci
  intorno e prosegui col tuo solo parere, dichiarandolo.
