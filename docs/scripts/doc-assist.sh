#!/usr/bin/env bash
# doc-assist.sh - End-to-end documentation generation using local Ollama
# Usage: ./doc-assist.sh <template> "[patient data]"
#
# Templates: soap, handoff, patient-education
# Pipes output directly to `ollama run <model>` for local processing

set -euo pipefail

TEMPLATE="${1:-}"
shift || true

PATIENT_DATA="${1:-}"

if [[ -z "$TEMPLATE" ]]; then
  echo "Usage: ./doc-assist.sh <template> \"[patient data]\"" >&2
  echo "Templates: soap, handoff, patient-education" >&2
  exit 1
fi

if [[ -z "$PATIENT_DATA" ]]; then
  echo "Error: Patient/data required as second argument" >&2
  echo "Usage: ./doc-assist.sh <template> \"[patient data]\"" >&2
  exit 1
fi

MODEL="${OLLAMA_MODEL:-phi3}"
BASE_URL="${OLLAMA_BASE_URL:-http://localhost:11434}"

PROMPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

case "$TEMPLATE" in
  soap)
    # Extract the SOAP prompt template
    PROMPT=$(cat <<'SOAPEOF'
You are an AI assistant helping a healthcare worker document their shift. Generate a professional SOAP note using the following information. Keep language clear, concise, and appropriate for medical records. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

Subjective:
{{PATIENT_DATA}}

Instructions:
- **S**ubjective: Patient reports, feelings, complaints as described by the patient or shift hand-off.
- **O**bjective: Vital signs, observable findings, measurable data from your shift.
- **A**ssessment: Clinical impression, what you think is going on, key observations.
- **P**lan: Interventions performed, follow-up actions, patient education given.

Generate SOAP note.
SOAPEOF
)
    ;;

  handoff)
    # Extract the Handoff Summary prompt template
    PROMPT=$(cat <<'HANDOFFEOF'
You are an AI assistant helping a healthcare worker create a handoff summary. Generate a concise 3-sentence handoff summary for the oncoming shift. Keep language clear and appropriate for medical records. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

Sentence 1: Current patient condition and status
Sentence 2: Key interventions and changes during this shift
Sentence 3: Follow-up actions and patient education given

Patient data:
{{PATIENT_DATA}}

Generate handoff summary.
HANDOFFEOF
)
    ;;

  patient-education)
    # Extract the Patient Education Summary prompt template
    PROMPT=$(cat <<'PATIENTEDEOF'
You are an AI assistant helping a healthcare worker create a patient education summary. Generate 2-3 bullet point patient education summaries in plain English. Keep language simple, clear, and appropriate for patient understanding. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

- Use plain English, 5th-grade reading level
- 2-3 bullet points maximum
- Focus on key takeaways: medications, lifestyle advice, follow-up care
- No patient identifiers

Patient data:
{{PATIENT_DATA}}

Generate patient education summary.
PATIENTEDEOF
)
    ;;

  *)
    echo "Unknown template: $TEMPLATE" >&2
    echo "Available templates: soap, handoff, patient-education" >&2
    exit 1
    ;;
esac

# Execute the prompt through Ollama
RESPONSE=$(curl -s "$BASE_URL/api/chat" \
  -d "{\"model\": \"$MODEL\", \"messages\": [{\"role\": \"user\", \"content\": \"$PROMPT\"}]}" 2>/dev/null || \
  ollama run "$MODEL" "$PROMPT" 2>/dev/null)

if [[ -z "$RESPONSE" ]]; then
  echo "Error: No response from Ollama. Is the server running?" >&2
  exit 1
fi

# Extract the assistant's message from the response
echo "$RESPONSE" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    msg = data.get('message', {}).get('content', '')
    if msg:
        print(msg)
    else:
        print(json.dumps(data))
except:
    print(sys.stdin.read())
" 2>/dev/null || echo "$RESPONSE"