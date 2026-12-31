# Skill sources

The 5,721 custom skills were installed over time from many public
repositories, not one single source. Known bulk sources from install
history:

- `sickn33/agentic-awesome-skills` — 2,871 skills (2026-11-21).
  Offensive playbooks (pentest-tools, src-hunter,
  privilege-escalation-methods, patch-diff-exploit) were never installed.
- `msitarzewski/agency-agents` — 282 `agency-*` skills converted from
  persona files with `scripts/convert.sh --tool osaurus` (2026-11-29).
  agency-penetration-tester was skipped.
- 56 repositories sent by the user (2026-11-21), 1,054 SKILL.md found,
  including anthropics/knowledge-work-plugins,
  anthropics/financial-services, anthropics/claude-plugins-official,
  social-media-skills/skills, mattpocock/skills,
  msapps-mobile/claude-plugins, hostinger/claude-plugin,
  ziazon/ai-team-skills, cloudflare/skills, grayskripko/marketing-skills,
  firecrawl/firecrawl-claude-plugin,
  khadinakbarlabs/chrome-extension-builder-plugin, vectorlabau/skills,
  creativeclawco/creative-claw-marketplace, apollographql/skills,
  tubealfred/youtube-skills, a-ng-d/claude-ui-color-palette,
  icons8/agent-skills, cuellarfr/design-skills, lsdimi/design-superpowers,
  getsentry/plugin-claude and others.
- `addyosmani/agent-skills` — 25 skills (2026-11-15).
- `remotion-dev/remotion` — 83 skills (2026-11-22).
- `heygen-com/hyperframes` — HyperFrames skills (2026-12-05).
- `multica-ai/andrej-karpathy-skills`, `heydamir/unslop`,
  `jamiepine/voicebox` (.agents/skills), GitHub Spec Kit, and smaller
  batches/custom-built skills from official docs.

Exact per-skill source mapping was not recorded for every skill, so
`install-removed.sh` clones the known bulk sources and copies only the
names in `removed-skills.txt`. Skills from smaller/custom sources may
not be restored by the script.
