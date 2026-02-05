#!/bin/bash
# VibeDesign Component Generator
# Generates React components via the VibeDesign API
# Usage: ./generate.sh "prompt" [--level subtle|moderate|extreme|3d] [--output file.tsx]

set -e

PROMPT=""
LEVEL="moderate"
OUTPUT=""
API_KEY="${GEMINI_API_KEY:-}"
VIBEDESIGN_API="https://www.vibedesign.vip/api/generate"

# Parse arguments
while [[ $# -gt 0 ]]; do
  case $1 in
    --level)
      LEVEL="$2"
      shift 2
      ;;
    --output)
      OUTPUT="$2"
      shift 2
      ;;
    --api-key)
      API_KEY="$2"
      shift 2
      ;;
    *)
      if [[ -z "$PROMPT" ]]; then
        PROMPT="$1"
      fi
      shift
      ;;
  esac
done

if [[ -z "$PROMPT" ]]; then
  echo "🎨 VibeDesign Component Generator"
  echo ""
  echo "Usage: $0 \"prompt\" [options]"
  echo ""
  echo "Options:"
  echo "  --level <level>    Animation level: subtle, moderate, extreme, 3d (default: moderate)"
  echo "  --output <file>    Save to file instead of stdout"
  echo "  --api-key <key>    Gemini API key (or set GEMINI_API_KEY env var)"
  echo ""
  echo "Examples:"
  echo "  $0 \"Create a glassmorphic card with hover effects\""
  echo "  $0 \"Create a neon button\" --level extreme"
  echo "  $0 \"Create a hero section\" --output Hero.tsx"
  exit 1
fi

if [[ -z "$API_KEY" ]]; then
  echo "❌ Error: Gemini API key required."
  echo "   Set GEMINI_API_KEY environment variable or use --api-key flag."
  echo "   Get a free key at: https://aistudio.google.com/apikey"
  exit 1
fi

echo "🎨 VibeDesign Generator"
echo "   Prompt: $PROMPT"
echo "   Level: $LEVEL"
echo ""
echo "⏳ Generating component..."

# Call the VibeDesign API
RESPONSE=$(curl -s -X POST "$VIBEDESIGN_API" \
  -H "Content-Type: application/json" \
  -d "$(cat <<EOF
{
  "apiKey": "$API_KEY",
  "prompt": "$PROMPT",
  "animationLevel": "$LEVEL"
}
EOF
)")

# Check for errors using jq if available, otherwise grep
if command -v jq &> /dev/null; then
  ERROR=$(echo "$RESPONSE" | jq -r '.error // empty' 2>/dev/null)
  USER_MSG=$(echo "$RESPONSE" | jq -r '.userMessage // empty' 2>/dev/null)
  CODE=$(echo "$RESPONSE" | jq -r '.code // empty' 2>/dev/null)
else
  # Fallback to grep/sed
  ERROR=$(echo "$RESPONSE" | grep -o '"error"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/"error"[[:space:]]*:[[:space:]]*"//' | sed 's/"$//' || true)
  USER_MSG=$(echo "$RESPONSE" | grep -o '"userMessage"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/"userMessage"[[:space:]]*:[[:space:]]*"//' | sed 's/"$//' || true)
  # For code, we need special handling due to newlines
  CODE=$(echo "$RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('code',''))" 2>/dev/null || echo "")
fi

if [[ -n "$ERROR" ]]; then
  echo "❌ Error: $ERROR"
  if [[ -n "$USER_MSG" ]]; then
    echo "   $USER_MSG"
  fi
  exit 1
fi

if [[ -z "$CODE" ]] || [[ "$CODE" == "null" ]]; then
  echo "❌ Error: Empty response from API"
  exit 1
fi

echo "✅ Component generated!"

if [[ -n "$OUTPUT" ]]; then
  echo "$CODE" > "$OUTPUT"
  echo "📁 Saved to: $OUTPUT"
else
  echo ""
  echo "--- Generated Component ---"
  echo "$CODE"
fi
