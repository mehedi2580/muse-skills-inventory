#!/usr/bin/env bash
# Re-install removed skills from their original public sources.
# Only names listed in removed-skills.txt are copied.
# Offensive playbooks are always skipped.
set -uo pipefail
cd "$(dirname "$0")"
DEST="${1:-$HOME/workspace/custom-skills}"
mkdir -p "$DEST"
SKIP="pentest-tools src-hunter privilege-escalation-methods patch-diff-exploit agency-penetration-tester"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

install_from() {
  repo="$1"
  echo "== $repo"
  git clone --depth 1 -q "https://github.com/$repo.git" "$TMP/repo" 2>/dev/null || { echo "clone failed: $repo"; return; }
  while read -r name; do
    case " $SKIP " in *" $name "*) continue;; esac
    [ -d "$DEST/$name" ] && continue
    src="$(find "$TMP/repo" -type d -name "$name" -not -path '*/node_modules/*' | head -1)"
    if [ -n "$src" ] && [ -f "$src/SKILL.md" ]; then
      cp -r "$src" "$DEST/$name"
    fi
  done < removed-skills.txt
  rm -rf "$TMP/repo"
}

# Bulk sources (see SOURCES.md for the full history)
install_from sickn33/agentic-awesome-skills
install_from anthropics/knowledge-work-plugins
install_from anthropics/financial-services
install_from anthropics/claude-plugins-official
install_from social-media-skills/skills
install_from mattpocock/skills
install_from msapps-mobile/claude-plugins
install_from hostinger/claude-plugin
install_from ziazon/ai-team-skills
install_from cloudflare/skills
install_from grayskripko/marketing-skills
install_from firecrawl/firecrawl-claude-plugin
install_from khadinakbarlabs/chrome-extension-builder-plugin
install_from vectorlabau/skills
install_from creativeclawco/creative-claw-marketplace
install_from apollographql/skills
install_from tubealfred/youtube-skills
install_from a-ng-d/claude-ui-color-palette
install_from icons8/agent-skills
install_from cuellarfr/design-skills
install_from lsdimi/design-superpowers
install_from getsentry/plugin-claude
install_from addyosmani/agent-skills

echo "Done. Skills now in $DEST: $(ls -d "$DEST"/*/ | wc -l)"
echo "Note: agency-* skills came from msitarzewski/agency-agents persona files"
echo "converted with that repo's scripts/convert.sh --tool osaurus; see SOURCES.md."
