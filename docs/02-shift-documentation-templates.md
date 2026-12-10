# Shift Documentation Templates with Local LLMs

One of the most time-consuming tasks for healthcare workers is shift documentation. Between patient assessments, medication administration, and hand-offs, documentation often gets squeezed into the end of a long shift — sometimes taking 2+ hours after clock-out. In this section, you'll learn how to use your locally running Ollama model to streamline this process.

## Before You Begin

Ensure Ollama is installed and running. You should have a model like `phi3` or `llama3.2` pulled and ready to go.

## Template 1: Focused SOAP Note

The SOAP (Subjective, Objective, Assessment, Plan) format is standard in healthcare. Use this prompt with your Ollama model to generate a complete SOAP note from your raw observations.

### Prompt for Ollama

Copy and paste this into your Ollama chat interface:

```text
You are an AI assistant helping a healthcare worker document their shift. Generate a professional SOAP note using the following information. Keep language clear, concise, and appropriate for medical records. Include no protected health information (PHI) beyond what is provided. Add a HIPAA disclaimer at the end.

{{INPUT_SECTION}}

Instructions:
- **S**ubjective: Patient reports, feelings, complaints as described by the patient or shift hand-off. 
- **O**bjective: Vital signs, observable findings, measurable data from your shift.
- **A**ssessment: Clinical impression, what you think is going on, key observations.
- **P**lan: Interventions performed, follow-up actions, patient education given.

Raw input data:
{{RAW_DATA}}
```

### Example

```text
Raw input data:
- Patient: Mrs. Johnson, 68-year-old female admitted for congestive heart failure
- Vitals: BP 132/82, HR 76, RR 16, O2 sat 96% on room air
- Tasks completed: Morning assessments, administered furosemide 40mg IV, repositioned q2h
- Patient reported: "My breathing feels a bit better than this morning"
- Observations: Lung sounds clear at bases, pitting edema 2+ on bilateral ankles

Generate SOAP note.
```

---


## Customizing Templates for Your Specialty

Different healthcare roles can customize the templates to match their specific workflows:

### For ICU Nurses

Modify the SOAP template to include neurological assessments, ventilator settings, and vasopressor drips:

```text
Add to SOAP template:
- **N**eurological: GCS, pupillary response, sedation level
- **V**entilator: Mode, PEEP, FiO2, peak/mean pressures
- **V**asopressors: Norepinephrine dose, titrated to MAP >65
```

### For Medical Assistants

Simplify the handoff summary for same-day clinic visits:

```text
Create a 2-sentence summary instead of 3, focusing on:
1. Chief complaint and current status
2. Today's actions and follow-up plan
```

### For Administrative Staff

Use the education template for patient instruction on:
- Billing questions and insurance pre-authorization
- Appointment scheduling and rescheduling
- Medical record request processes
*Copyright 2026 Asdale Dynamics, LLC. Education only. Never medical advice.*