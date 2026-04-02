#!/bin/bash
# Apply DESIGN.md to project
# Usage: ./apply-design.sh <site-name> [project-path]

set -e

SITE_NAME="${1:-voltagent}"
PROJECT_PATH="${2:-.}"
REPO_URL="https://raw.githubusercontent.com/VoltAgent/awesome-design-md/main/design-md"

echo "🎨 Applying DESIGN.md: $SITE_NAME → $PROJECT_PATH"

# Create design directory
mkdir -p "$PROJECT_PATH/.design"

# Download DESIGN.md
curl -sL "$REPO_URL/$SITE_NAME/DESIGN.md" -o "$PROJECT_PATH/.design/DESIGN.md"

if [ ! -s "$PROJECT_PATH/.design/DESIGN.md" ]; then
    echo "❌ Failed to download DESIGN.md for: $SITE_NAME"
    echo "Available styles: voltagent, vercel, linear, stripe, notion, cursor, supabase, replicate, ollama"
    exit 1
fi

echo "✅ DESIGN.md downloaded"

# Create AGENTS.md reference
cat > "$PROJECT_PATH/.design/AGENTS.md" << 'EOF'
# Agent Instructions

When building UI for this project:
1. Read `.design/DESIGN.md` for visual guidelines
2. Follow color palette exactly as specified
3. Use typography hierarchy from the design system
4. Maintain spacing and layout principles
5. Check Do's and Don'ts section before implementing

## Quick Reference

Colors: See DESIGN.md Section 2
Typography: See DESIGN.md Section 3  
Components: See DESIGN.md Section 4
Spacing: See DESIGN.md Section 5
EOF

echo "✅ AGENTS.md created"

# Create style summary for quick reference
head -100 "$PROJECT_PATH/.design/DESIGN.md" > "$PROJECT_PATH/.design/QUICKREF.md"

echo ""
echo "🚀 Design system applied!"
echo "📁 Files created:"
echo "   - .design/DESIGN.md (full design system)"
echo "   - .design/AGENTS.md (agent instructions)"
echo "   - .design/QUICKREF.md (quick reference)"
echo ""
echo "Next: Start your builder with context from DESIGN.md"
