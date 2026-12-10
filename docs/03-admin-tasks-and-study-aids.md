# Admin Tasks and Study Aids with Local LLMs

Beyond documentation, your locally running Ollama model can help with administrative burdens and professional development. In this section, we explore practical use cases for shift preparation, task automation, and study support — all while keeping data on your device.

## Before You Begin

Ensure Ollama is installed and running with a model available.

## Use Case 1: Shift Preparation Outline

Use this prompt to generate a quick shift preparation outline based on your patient assignment.

### Prompt for Ollama

```text
I'm starting a shift with the following patient assignment. Generate a concise shift preparation outline including:
1. Key tasks to complete during this shift
2. Vital signs or assessments to prioritize
3. Medications to administer or monitor
4. Patient-specific concerns based on the listed conditions

Keep it under 200 words. Use plain English. Add a HIPAA disclaimer at the end ensuring no patient identifiers are included.

Patient assignment:
{{PATIENT_ASSIGNMENT}}

Generate shift preparation outline.
```
---

## Customizing for Different Learning Styles

### Visual Learners

Generate visual study aids by prompting Ollama to create diagrams:

```text
Create a mermaid diagram illustrating the fluid compartments in the body:
{{DIAGRAM_PROMPT}}
```

Then render the output using a mermaid-capable viewer.

### Auditory Learners

Use Ollama to generate audio-friendly content:

```text
Rewrite these flashcards as a short podcast script about medication safety. Include natural phrasing and pauses indicated by [PAUSE] markers.
```

### Kinesthetic Learners

Create movement-based memory aids:

```text
Generate 3 physical mnemonics for remembering the steps of proper hand hygiene. Each should include a body movement or gesture description.
```
*Copyright 2026 Asdale Dynamics, LLC. Education only. Never medical advice.*

## Appendix: Prompt Templates Library

### Shift Preparation Outline (Expanded)

```
I'm starting a shift with the following patient assignment. Generate a concise shift preparation outline including:

1. Key tasks to complete during this shift, organized by priority (high, medium, low)
2. Vital signs or assessments to prioritize, with normal ranges and what to watch for
3. Medications to administer or monitor, including timing and purpose
4. Patient-specific concerns based on the listed conditions, including fall risk, isolation precautions, or special needs
5. Equipment or supplies needed for the shift report

Keep the outline under 300 words total. Use plain English suitable for a shift handover. Add a HIPAA disclaimer at the end ensuring no patient identifiers are included.

Patient assignment:
{{PATIENT_ASSIGNMENT}}

Generate shift preparation outline.
```

### Administrative Email Drafts (Expanded)

**Scenario 1: Requesting a Day Off**

```
Write a professional email requesting a day off. Include:
- The date(s) requested
- A brief reason (personal day, no need for specifics)
- Offer to coordinate coverage
- Gratitude for consideration

Keep under 150 words. Add a HIPAA disclaimer: "No patient information included in this request."

Request details:
- Date: {{DATE}}
- Reason: {{REASON}} (optional)

Generate email draft.
```

**Scenario 2: Following Up on a Non-Urgent Matter**

```
Send a follow-up message regarding [topic]. Keep it friendly and professional. Include:
- Reference to the original request
- Polite check-in on status
- Offer additional help if needed
- Closing with thanks

Keep under 200 words. Add HIPAA disclaimer if any patient data is referenced.

Topic: {{TOPIC}}
Original date: {{DATE}}

Generate email draft.
```