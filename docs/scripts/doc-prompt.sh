#!/usr/bin/env bash
# doc-prompt.sh - Generate a prompt from a shift documentation template
# Usage: ./doc-prompt.sh <template> [--input "raw data"]
#
# Templates: soap, handoff, patient-education

set -euo pipefail

TEMPLATE="${1:-}"
shift || true

INPUT_DATA=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --input|-i)
      INPUT_DATA="$2"
      shift 2
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

if [[ -z "$TEMPLATE" ]]; then
  echo "Usage: ./doc-prompt.sh <template> [--input \"raw data\"]" >&2
  echo "Templates: soap, handoff, patient-education" >&2
  exit 1
fi

PROMPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE_FILE="$PROMPT_DIR/docs/02-shift-documentation-templates.md"

case "$TEMPLATE" in
  soap)
    # Extract the SOAP prompt template from the docs
    # Use a here-doc with the SOAP template prompt
    cat <<'SOAPPROMPT'
You are an AI assistant helping a healthcare worker document their shift. Generate a professional SOAP note using the following information. Keep language clear, concise, and appropriate for medical records. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

{{INPUT_SECTION}}

Instructions:
- **S**ubjective: Patient reports, feelings, complaints as described by the patient or shift hand-off.
- **O**bjective: Vital signs, observable findings, measurable data from your shift.
- **A**ssessment: Clinical impression, what you think is going on, key observations.
- **P**lan: Interventions performed, follow-up actions, patient education given.

Raw input data:
{{RAW_DATA}}
SOAPPROMPT
    ;;

  handoff)
    # Extract the Handoff Summary template from the docs
    cat <<'HANDOFFPROMPT'
You are an AI assistant helping a healthcare worker create a handoff summary. Generate a concise 3-sentence handoff summary for the oncoming shift. Keep language clear and appropriate for medical records. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

{{INPUT_SECTION}}

Instructions:
- Sentence 1: Current patient condition and status
- Sentence 2: Key interventions and changes during this shift
- Sentence 3: Follow-up actions and patient education given

Raw input data:
{{RAW_DATA}}
HANDOFFPROMPT
    ;;

  patient-education)
    # Extract the Patient Education Summary template from the docs
    cat <<'PATIENTPROMPT'
You are an AI assistant helping a healthcare worker create a patient education summary. Generate 2-3 bullet point patient education summaries in plain English. Keep language simple, clear, and appropriate for patient understanding. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

{{INPUT_SECTION}}

Instructions:
- Use plain English, 5th-grade reading level
- 2-3 bullet points maximum
- Focus on key takeaways: medications, lifestyle advice, follow-up care
- No patient identifiers

Raw input data:
{{RAW_DATA}}
PATIENTPROMPT
    ;;

  *)
    echo "Unknown template: $TEMPLATE" >&2
    echo "Available templates: soap, handoff, patient-education" >&2
    exit 1
    ;;
esac