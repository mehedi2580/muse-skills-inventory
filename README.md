# Agent Skills Collection

A categorized collection of 5,551 agent skills, organized by topic so
anyone can browse and install only the categories they need.

## Categories

See [INDEX.md](INDEX.md) for the full category index with every skill.

- agency-personas (282)
- agent-automation (159)
- agent-personas (401)
- android-mobile (217)
- backend-api-database (117)
- business-finance-legal (126)
- cloud-devops-infra (309)
- commands (344)
- crypto-web3 (167)
- data-ai-ml (471)
- image-design-ui (1,133)
- loops (18)
- marketing-seo-social (238)
- miscellaneous (526)
- mods (2)
- research-education (33)
- security (71)
- testing-review-quality (261)
- video-audio-media (393)
- web-frontend (49)
- writing-docs (234)

## Install

```bash
git clone https://github.com/mehedi2580/muse-skills-inventory.git
cd muse-skills-inventory

bash install.sh all                 # install every category
bash install.sh crypto-web3         # install one category
bash install.sh android-mobile web-frontend
bash install.sh --dest /path/to/custom-skills all
```

Skills install into `~/workspace/custom-skills` by default. A few binary
assets are stored base64-encoded as `*.b64`; the install script decodes
them. Six media files over 2 MB are listed in
`excluded-large-files.txt` and are not included.

## Sources

Skills come from public open-source repositories; see
[SOURCES.md](SOURCES.md). Each skill keeps its original license terms
where provided in its folder. 170 skill names whose original files
could not be located are listed in `not-included.txt`.
