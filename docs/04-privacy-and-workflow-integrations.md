# Privacy, Workflow Integrations, and Advanced Tips

Beyond the core templates and use cases, this section covers privacy best practices, integrating Ollama into existing workflows, and advanced tips for power users. All processing remains local — no patient data leaves your device.

## HIPAA-Compliant Privacy Checklist

Before using any AI-assisted tool in a healthcare setting, verify these privacy requirements:

- [ ] Local processing confirmed: Ollama is running on your device, not a cloud API. Check: `ollama serve` is running locally at `http://localhost:11434`.
- [ ] No PHI in prompts: Remove all protected health information (names, MRNs, exact dates, room numbers) from prompt text. Use initials, dates relative to shift, or generic descriptors.
- [ ] Output sanitization: Always review AI-generated text for any accidentally included PHI before embedding into electronic health records or sending to patients/families.
- [ ] Model persistence: Model files stored on your disk persist. Clean up models you no longer need: `ollama rm <model-name>`.
- [ ] Device security: Your device should have password-protected screensaver, full-disk encryption (FileVault/mBitLocker), and physical security in shared workspaces.
- [ ] Network isolation: If Ollama is accessed via an OpenAI-compatible proxy on a hospital network, verify the proxy does not transmit data externally. Prefer offline-first mode without any proxy.
- [ ] Audit trail: Keep a personal log of which models you use and for what purposes — this supports institutional accountability without exposing patient data.

## Integrating with Existing Workflow Tools

Ollama can be configured to work with OpenAI-compatible endpoints, meaning some existing tools in your workflow may already support local LLMs.

### Configuring an OpenAI-Compatible Local Endpoint

If your organization uses a local proxy (e.g., Open WebUI, LobeChat, or a custom gateway), you can point Ollama-compatible tools to your local instance.

Set this environment variable in your shell profile (e.g., `~/.bashrc`, `~/.zshrc`):

```bash
export OLLAMA_BASE_URL=http://localhost:11434
```

Many tools that support OpenAI API format will automatically detect your local Ollama instance when this variable is set.

### Using curl with Ollama

For quick API-style interactions, Ollama exposes a local API at `http://localhost:11434/api/chat`:

```bash
curl -s http://localhost:11434/api/chat \
  -d '{"model": "phi3", "messages": [{"role": "user", "content": "Hello, how are you?"}]}'
```

### Browser Extension Integration


## Advanced Prompt Techniques

### Structured Output with JSON Mode

Some Ollama models support structured output generation. You can prompt the model to return JSON-format documentation, which is useful for automating data entry or creating consistent templates.

#### Prompt Example

```text
Generate a JSON object with these fields: patient_initials, shift_date, chief_complaint, vitals (object with bp, hr, rr, o2 sat), assessment (short text), plan (array of action items). 

Keep the plan to 3-5 items maximum. Add a top-level field "hipaa_disclaimer" with the text: "Review all output for PHI before embedding in medical records."

Return ONLY the JSON object, no surrounding text or markdown formatting.
```

#### Example Output

```json
{
  "patient_initialals": "MJ",
  "shift_date": "2026-01-15",
  "chief_complaint": "Shortness of breath x 2 days",
  "vitals": {
    "bp": "142/84",
    "hr": 88,
    "rr": 24,
    "o2 sat": "95% RA"
  },
  "assessment": "Acute exacerbation of COPD, likely infectious trigger",
  "plan": [
    "Administer albuterol breathing treatment",
    "Obtain arterial blood gas (ABG) as ordered",
    "Notify physician of worsening O2 saturation"
  ],
  "hipaa_disclaimer": "Review all output for PHI before embedding in medical records."
}
```

### Few-Shot Prompting for Consistency

If you use the same template types repeatedly, include a few examples in your prompt to guide the model's output format. This is especially helpful for generating consistently structured SOAP notes or handoff summaries.

#### Example Few-Shot Prompt

```text
Generate a SOAP note in the exact format shown below. Follow the structure and wording conventions closely.

Example 1:
S: Patient reports increased shortness of breath over last 24 hours. No chest pain. Orthopnea of 3 pillows.
O: BP 138/78, HR 92, RR 24, O2 sat 90% on 2L NC. Wheezing audible at both bases. Accessory muscle use noted.
A: Acute on chronic COPD exacerbation. Possible pneumonia given new fever to 38.2°C.
P: Albuterol breathing treatment q4h via nebulizer. Order chest X-ray. Start prednisone 40mg PO daily. Consult pulmonary.

Example 2:
S: Patient feels "much better" after yesterday's treatment. Denies chest pain or palpitations.
O: BP 126/80, HR 74, RR 16, O2 sat 96% on room air. Lung sounds diminished bilateral bases, wheezing decreased from earlier.
A: COPD exacerbation responding to treatment. Stable vital signs.
P: Continue albuterol q4h as needed. Discharge home with home health oxygen follow-up. Prescribe inhaled corticosteroid.

Now generate a SOAP note for this shift's patient data:
{{RAW_DATA}}
```

## Backup and Version Management

- Keep a personal models directory: `~/ollama/models/` — keep a record of which models you've pulled and for what purposes
- Export model lists: `ollama list > models-log.txt` — periodic snapshot of your installed models
- Disk management: Models typically install to `~/.ollama/models/`. Monitor disk usage and clean up models you no longer need

## Key Takeaways

- Complete HIPAA privacy checklist for AI-assisted healthcare work
- Configurable OpenAI-compatible endpoints for integration with existing tools
- Advanced prompt techniques: JSON mode and few-shot prompting for consistent output
- Validation scripts to check for PHI before using AI-generated content
- Backup and version management for your local LLM setup

All privacy best practices are designed for local-first Ollama deployment — your data stays on your device.

---

*Copyright 2026 Asdale Dynamics, LLC. Education only. Never medical advice.*
If you use a browser-based note-taking tool or EHR portal, you can copy and paste Ollama-generated text directly. Since all processing is local, you don't need to worry about clipboard monitoring or data leaks from cloud AI services.

## Appendix: Quick Reference Cards

### HIPAA Privacy Quick Reference

| Scenario | Allowed | Not Allowed | Notes |
|----------|---------|-------------|-------|
| Local Ollama only | ✓ All processing on device | ✗ Any cloud API | Verify `ollama serve` localhost only |
| Shift documentation prompt | ✓ Use initials/PHI-free data | ✗ Full names, MRNs, exact dates | Sanitize before embedding |
| Output review | ✓ Always review AI output | ✓ Never embed without review | 2-person verification for high-risk notes |
| Family communication | ✓ Use generic descriptions | ✗ Patient-specific details | "A patient on my unit" vs "Mrs. Johnson" |
| Model sharing | ✓ Share model files with colleagues | ✗ Share model trained on PHI | Only share clean, general models |

### Common PHI Patterns to Remove

Before sending any prompt to Ollama, check for these patterns:

- **[Full name pattern]**: Two capitalized words (e.g., "John Smith", "Mary Johnson")
- **[MRN pattern]**: 8+ digit numbers (most medical record numbers)
- **[Date patterns]**: MM/DD/YYYY, Month DD, YYYY, or just the year with enough context
- **[Room number]**: "Room 402", "bed 3B", etc.
- **[Phone numbers]**: Any 10-digit or 7-digit number patterns
- **[Email addresses]**: Anything@domain format
- **[Exact vital sign combinations]**: Specific BP/HR/RR/O2 sat combos that could identify a patient

### Quick Sanitization Checklist

```bash
# Run this on any AI-generated text before use
echo "Paste your AI output here:" >&2
read -r text

# Check for common issues
echo "Sanity check results:"
echo "===================="

# Look for full names (2 capitalized words together)
if echo "$text" | grep -qiE '[A-Z][a-z]+ [A-Z][a-z]+'; then
    echo "⚠️  Possible full name(s) found - review carefully"
fi

# Look for 8+ digit numbers
if echo "$text" | grep -qiE '[0-9]{8,}'; then
    echo "⚠️  Possible MRN/ID number found - review carefully"
fi

# Look for dates
if echo "$text" | grep -qiE '[0-9]{2}/[0-9]{2}/[0-9]{4}'; then
    echo "⚠️  Possible date found - review carefully"
fi

echo "===================="
echo "If no warnings above, text passes basic PHI screen."
echo "Still verify content is accurate and appropriate."
```

---

*Copyright 2026 Asdale Dynamics, LLC. Education only. Never medical advice.*