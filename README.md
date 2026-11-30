# temporaneo

## Ponte verso Gemini (secondo parere)

Questo repository contiene l'attrezzatura per far interpellare **Gemini** da
Claude Code, come parere tecnico indipendente.

| File | A cosa serve |
|---|---|
| `scripts/chiedi-a-gemini.sh` | Invia una domanda a Gemini e stampa la risposta |
| `.claude/skills/secondo-parere/SKILL.md` | Comando `/secondo-parere`: Claude interpella Gemini e confronta le due risposte |

### Uso

In una sessione Claude Code:

```
/secondo-parere questa scelta tecnica ha senso?
```

Oppure a mano, dal terminale della sessione:

```bash
./scripts/chiedi-a-gemini.sh "la tua domanda"
```

### La chiave API

**Non è in questo repository e non va messa qui.** È salvata come *network
secret* dell'ambiente Claude Code per l'host
`generativelanguage.googleapis.com` e viene iniettata automaticamente nelle
richieste. Vale per tutte le sessioni dello stesso ambiente.

### Limiti del piano gratuito (verificati a novembre 2026)

- Rispondono solo i modelli **"flash"** (leggeri). Lo script ne prova quattro
  in sequenza.
- Il modello **"pro"** e la **generazione di immagini** hanno quota **zero**:
  servirebbe collegare un metodo di pagamento.
- La **generazione di video** non ha alcun piano gratuito.
- Esiste un **limite giornaliero** di richieste.

### Privacy

Sul piano gratuito Google può usare i contenuti inviati per addestrare i
propri modelli. **Non inviare** dati di clienti, credenziali, codice
proprietario sensibile o documenti riservati.

### Regola d'oro

Nella domanda inviata a Gemini **non si rivela mai cosa pensa Claude**. Un
modello a cui si chiede "confermi questa idea?" tende ad accodarsi, e un
parere accodato non vale nulla. Questo comportamento è stato osservato
direttamente durante la messa a punto: a parità di modello, una domanda
schierata e una domanda neutra hanno prodotto conclusioni opposte.
