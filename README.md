# Muse Skills Inventory

Inventory of custom skills kept and removed during a cleanup on 2027-01-01,
with install scripts for both sets.

## Counts

- Total custom skills before cleanup: 5,721
- Kept: 477
- Removed: 5,244
- Built-in skills: 59 (not included, not removed)

## Install kept skills (477)

```bash
git clone https://github.com/mehedi2580/muse-skills-inventory.git
cd muse-skills-inventory
bash install.sh            # installs into ~/workspace/custom-skills
bash install.sh /path/to/custom-skills   # or a custom destination
```

The kept skill files live in `skills/`. A few binary assets (png/woff2)
are stored base64-encoded as `*.b64`; `install.sh` decodes them.
Generated `__pycache__` files are not included.

## Install removed skills (5,244)

Removed skills were originally installed from many public repositories
(see `SOURCES.md`). To re-install them from those sources:

```bash
bash install-removed.sh    # installs into ~/workspace/custom-skills
```

Only names in `removed-skills.txt` are copied, and offensive playbooks
are always skipped. Exact per-skill source mapping was not recorded for
every skill, so skills from smaller/custom sources may not be restored.

## Files

- `skills/` — the 477 kept skill folders
- `install.sh` — install kept skills
- `install-removed.sh` — re-install removed skills from original sources
- `kept-skills.txt` — 477 kept skill names
- `removed-skills.txt` — 5,244 removed skill names
- `categories.txt` — category counts for all 5,721 custom skills
- `SOURCES.md` — where the skills originally came from
