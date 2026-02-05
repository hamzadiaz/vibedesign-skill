# VibeDesign Skill for OpenClaw

Generate beautiful, animated React components using AI via [VibeDesign](https://vibedesign.vip).

## What is VibeDesign?

VibeDesign is a free AI-powered design tool that transforms text descriptions into production-ready React + Framer Motion + Tailwind components.

## Installation

```bash
git clone https://github.com/hamzadiaz/vibedesign-skill.git ~/clawd/skills/vibedesign
```

## Requirements

- **Gemini API Key**: Get one free at [Google AI Studio](https://aistudio.google.com/apikey)
- Set as environment variable: `export GEMINI_API_KEY="your-key"`

## Usage

### Via OpenClaw Agent

Just ask your agent:
> "Create a glassmorphic card with hover effects using vibedesign"

### Via CLI

```bash
# Basic usage
./skills/vibedesign/scripts/generate.sh "Create a neon button with glow effect"

# With animation level
./skills/vibedesign/scripts/generate.sh "Create a pricing card" --level extreme

# Save to file
./skills/vibedesign/scripts/generate.sh "Create a hero section" --output Hero.tsx
```

### Animation Levels

| Level | Description |
|-------|-------------|
| `subtle` | Gentle, elegant animations |
| `moderate` | Polished, noticeable effects |
| `extreme` | Awwwards-style spectacular |
| `3d` | Immersive 3D experiences |

## Links

- **Web App**: https://vibedesign.vip
- **Builder**: https://vibedesign.vip/builder
- **Gallery**: https://vibedesign.vip/explore

## License

MIT - Use freely, attribution appreciated.

---

Made by [Hamza Diaz](https://x.com/hamzadiazbtc)
