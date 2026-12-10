# Local LLMs for Healthcare Workers

Substantive beginner manual for healthcare workers on using local LLMs (Ollama) for shift documentation, admin task support, and study aids — education only, never medical advice, plain English step by step, configurable OpenAI-compatible endpoints.

![Asdale Dynamics Logo](static/logo.svg 2026)

## Table of Contents

- [Getting Started with Ollama](#getting-started-with-ollama)
- [Shift Documentation Templates](#shift-documentation-templates)
- [Admin Tasks and Study Aids](#admin-tasks-and-study-aids)
- [Installation](#installation)
- [Usage](#usage)
- [Privacy & HIPAA Reminders]
- [License]

## Getting Started with Ollama

This guide is written for healthcare workers who want to use AI assistance while keeping patient data private and secure. All processing happens locally on your device — no data leaves your machine.

### Install Ollama

```bash
# macOS
brew install ollama

# Linux
curl -fsSL https://ollama.com/install.sh | sh

# Windows
# Download the installer from https://ollama.com/download and run it
```

### Pull a Model

```bash
# Start the Ollama server
ollama serve

# Pull a healthcare-friendly model
ollama pull phi3

# List available models
ollama list
```

### Test Your Installation

```bash
ollama run phi3 "Hello, how are you?"
```

## Shift Documentation Templates

Three practical templates designed for real clinical workflows:

### SOAP Note Template

Generate professional SOAP notes from your raw shift observations using your local Ollama model.

### Handoff Summary Template

Create concise 3-sentence handoff summaries for the oncoming shift.

### Patient Education Summary Template

Produce 2-3 bullet point patient education summaries in plain English.

Each template includes HIPAA-disclaimer framing and works with a simple bash script.

## Admin Tasks and Study Aids

Beyond documentation, use your local LLM for:

- Shift preparation outlines
- Administrative task automation (email drafts, memos)
- Study flashcards and quiz questions for certification prep
- Quick clinical reference lookups

All materials are designed for plain English, HIPAA-aware use.

## Installation

1. Install Ollama per your OS
2. Pull a model: `ollama pull phi3`
3. Start the server: `ollama serve`
4. Clone this guide: `git clone <repo>` or download the files
5. Make scripts executable: `chmod +x docs/scripts/*.sh`

## Usage

### Generate a SOAP Note Prompt

```bash
./doc-prompt.sh soap
```

### Generate Shift Preparation Outline

```bash
./doc-assist.sh soap "Patient assignment details here"
```

### Generate Flashcards

```bash
./study-assist.sh "fluid and electrolyte balance" 3
```

All scripts pipe output directly to `ollama run <model>` for local processing.

## Privacy & HIPAA Reminders

- **Never** send actual patient identifiers (full names, MRNs, exact dates of birth) to any AI system
- **Always** review AI-generated content before adding it to official medical records
- **Sanitize** output: remove or generalize any PHI before embedding into electronic health records
- **Local-only**: Ollama runs on your device; no data is transmitted unless you use an OpenAI-compatible proxy
- **Disk space**: Clean up models you no longer need: `ollama rm <model-name>`

## License

MIT License

Copyright (c) 2026 Asdale Dynamics, LLC

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.