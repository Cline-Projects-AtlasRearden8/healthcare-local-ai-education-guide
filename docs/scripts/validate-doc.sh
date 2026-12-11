#!/usr/bin/env bash
# validate-doc.sh - Privacy validation script for PHI checking in AI-generated docs
# Usage: ./validate-doc.sh "AI-generated text to validate"
#
# Checks for common PHI patterns and reports potential issues

set -euo pipefail

DOC_TEXT="${1:-}"

if [[ -z "$DOC_TEXT" ]]; then
  echo "Usage: ./validate-doc.sh \"[text to validate]\"" >&2
  exit 1
fi

echo "=== PHI Validation Report ==="
echo ""
echo "Input text length: $(echo -n "$DOC_TEXT" | wc -c) characters"
echo ""

# Check for full names (two capitalized words together)
if echo "$DOC_TEXT" | grep -qiE '[A-Z][a-z]+ [A-Z][a-z]+'; then
  echo "⚠️  Possible full name(s) found - review carefully"
else
  echo "✓ No obvious full names detected"
fi

# Check for 8+ digit numbers (MRN patterns)
if echo "$DOC_TEXT" | grep -qiE '[0-9]{8,}'; then
  echo "⚠️  Possible MRN/ID number found - review carefully"
else
  echo "✓ No obvious 8+ digit numbers detected"
fi

# Check for date patterns MM/DD/YYYY
if echo "$DOC_TEXT" | grep -qiE '[0-9]{2}/[0-9]{2}/[0-9]{4}'; then
  echo "⚠️  Possible date (MM/DD/YYYY) found - review carefully"
else
  echo "✓ No obvious MM/DD/YYYY dates detected"
fi

# Check for date patterns Month DD
if echo "$DOC_TEXT" | grep -qiE '[A-Z][a-z]+ [0-9]{1,2},? [0-9]{4}'; then
  echo "⚠️  Possible date (Month DD, YYYY) found - review carefully"
else
  echo "✓ No obvious Month DD dates detected"
fi

# Check for phone number patterns (10-digit or 7-digit)
if echo "$DOC_TEXT" | grep -qiE '[0-9]{3}-[0-9]{3}-[0-9]{4}|[0-9]{7}'; then
  echo "⚠️  Possible phone number found - review carefully"
else
  echo "✓ No obvious phone numbers detected"
fi

# Check for email address patterns
if echo "$DOC_TEXT" | grep -qiE '[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}'; then
  echo "⚠️  Possible email address found - review carefully"
else
  echo "✓ No obvious email addresses detected"
fi

echo ""
echo "=== Validation Complete ==="
echo "Remember: Always review AI-generated content before adding it to official medical records."
echo "Sanitize output: remove or generalize any PHI before embedding into electronic health records."