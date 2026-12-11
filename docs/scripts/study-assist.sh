#!/usr/bin/env bash
# study-assist.sh - Study aid and flashcard generator using local Ollama
# Usage: ./study-assist.sh <topic> <num_cards>
#
# Topic: The study topic (e.g., "fluid and electrolyte balance")
# Num_cards: Number of flashcards to generate (positive integer)
# Pipes output directly to `ollama run <model>` for local processing

set -euo pipefail

TOPIC="${1:-}"
NCARDS="${2:-}"

if [[ -z "$TOPIC" ]]; then
  echo "Usage: ./study-assist.sh <topic> <num_cards>" >&2
  exit 1
fi

if [[ -z "$NCARDS" ]] || ! [[ "$NCARDS" =~ ^[0-9]+$ ]] || [[ "$NCARDS" -lt 1 ]]; then
  echo "Error: num_cards must be a positive integer" >&2
  echo "Usage: ./study-assist.sh <topic> <num_cards>" >&2
  exit 1
fi

MODEL="${OLLAMA_MODEL:-phi3}"
BASE_URL="${OLLAMA_BASE_URL:-http://localhost:11434}"

PROMPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Create a few-shot prompt for consistent flashcard generation
PROMPT=$(cat <<STUDEOF
You are an AI assistant helping a healthcare worker study for certification. Generate $NCARDS flashcards on the topic: "$TOPIC". 

Guidelines:
- Use plain English, 5th-grade reading level
- Each flashcard should have a "Q:" (question) and "A:" (answer) pair
- Keep answers concise (1-2 sentences maximum)
- Focus on key concepts, definitions, and clinical pearls
- No patient identifiers or PHI
- Add a HIPAA disclaimer at the end ensuring no patient identifiers are included

Generate exactly $NCARDS flashcard Q&A pairs. Format each as:
Q: <question>
A: <answer>

Topic: "$TOPIC"
STUDEOF
)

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