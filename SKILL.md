# DESIGN.md Integration Skill

Automagically applies design systems from VoltAgent's DESIGN.md collection to your projects.

## Quick Start

```bash
./apply-design.sh <style> [project-path]
```

## Available Styles

- `voltagent` — terminal-native, void-black + emerald
- `vercel` — black/white precision
- `linear` — ultra-minimal purple accent
- `stripe` — purple gradients, elegant
- `notion` — warm minimalism
- `cursor` — dark + gradient accents
- `supabase` — dark emerald
- `replicate` — clean white canvas
- `ollama` — terminal monochrome
- `framer` — bold black/blue
- `raycast` — sleek dark chrome

## Team Workflow Integration

When starting a project, the orchestrator automatically:
1. Asks for preferred design style
2. Downloads DESIGN.md to `.design/`
3. Passes context to builder

## Files Created

- `.design/DESIGN.md` — full design system
- `.design/AGENTS.md` — instructions for agents
- `.design/QUICKREF.md` — quick reference

## Usage in Projects

```bash
# Apply to current project
./apply-design.sh voltagent

# Apply to specific project  
./apply-design.sh linear ./my-app

# List available styles
curl -s https://api.github.com/repos/VoltAgent/awesome-design-md/contents/design-md | grep '"name"'
```

## Auto-Integration

Add to your project bootstrap:
```bash
if [ -f .design/DESIGN.md ]; then
  echo "🎨 Design system detected"
  # Builder will automatically read this
fi
```
