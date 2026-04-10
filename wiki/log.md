# Wiki Log

Append-only chronological record of all wiki operations.
Each entry header follows the format: `## [YYYY-MM-DD] operation | Title`
Parse all entries with: `grep "^## \[" wiki/log.md`

Valid operations: `ingest` | `query` | `lint` | `manual`

---

## [2026-04-10] manual | Wiki initialized

Wiki directory structure created. CLAUDE.md schema defined. Starter files written: index.md, log.md, overview.md, obsidian-setup.md. No sources ingested yet.
