#!/usr/bin/env bash
#
# chiedi-a-gemini.sh — interpella Gemini come parere indipendente.
#
# Uso:    ./scripts/chiedi-a-gemini.sh "la tua domanda"
#
# La chiave API NON e' in questo file e non va messa qui: viene aggiunta
# automaticamente dal proxy della sessione Claude Code (network secret
# salvato per generativelanguage.googleapis.com).
#
# ATTENZIONE PRIVACY: sul piano gratuito Google puo' usare il contenuto
# inviato per addestrare i propri modelli. Non passare dati riservati,
# credenziali, dati di clienti o codice proprietario sensibile.
#
set -uo pipefail

[ $# -ge 1 ] || { echo "Uso: $0 \"domanda\"" >&2; exit 2; }

ENDPOINT="https://generativelanguage.googleapis.com/v1beta/openai/chat/completions"

# Ordine di tentativo: dal piu' capace al piu' leggero.
# I modelli "pro" e quelli per le immagini hanno quota ZERO sul piano
# gratuito, quindi qui ci sono solo i "flash".
MODELLI=("gemini-3.5-flash" "gemini-3.1-flash-lite" "gemini-3.8-flash" "gemini-3.6-flash")

# Istruzione di sistema: serve a impedire l'accondiscendenza.
# A Gemini non viene detto cosa pensa chi lo interpella.
SISTEMA="Sei un consulente tecnico indipendente, interpellato per un controllo critico.
Non sai cosa pensi chi ti sta interrogando e non devi cercare di essere d'accordo con nessuno.
Se la domanda contiene un'ipotesi sbagliata o incompleta, dillo per primo.
Se non sai una cosa, dichiaralo invece di inventarla.
Rispondi in italiano, conciso e concreto, senza preamboli."

DOMANDA="$*"

for M in "${MODELLI[@]}"; do
  BODY=$(DOMANDA="$DOMANDA" SISTEMA="$SISTEMA" M="$M" python3 -I -c '
import json, os
print(json.dumps({
    "model": os.environ["M"],
    "messages": [
        {"role": "system", "content": os.environ["SISTEMA"]},
        {"role": "user",   "content": os.environ["DOMANDA"]},
    ],
}))')

  RISP=$(curl -s --max-time 120 -X POST "$ENDPOINT" \
              -H "Content-Type: application/json" -d "$BODY")

  TESTO=$(printf '%s' "$RISP" | python3 -I -c '
import sys, json
try:
    d = json.load(sys.stdin)
except Exception:
    sys.exit(1)
# L'API puo' rispondere con un oggetto o con una lista che lo contiene.
if isinstance(d, list):
    d = d[0] if d and isinstance(d[0], dict) else {}
if not isinstance(d, dict):
    sys.exit(1)
if "error" in d:
    sys.stderr.write("  motivo: %s\n" % d["error"].get("message", "")[:160])
    sys.exit(1)
c = (d.get("choices") or [{}])[0].get("message", {}).get("content") or ""
if not c.strip():
    sys.exit(1)
print(c)') || { echo "  (modello $M non disponibile, provo il successivo)" >&2; continue; }

  echo "### Risposta di Gemini — modello: $M"
  echo ""
  printf '%s\n' "$TESTO"
  exit 0
done

echo "ERRORE: nessun modello Gemini ha risposto." >&2
echo "Cause possibili: quota gratuita giornaliera esaurita, servizio sovraccarico," >&2
echo "oppure chiave API non piu' valida." >&2
exit 1
