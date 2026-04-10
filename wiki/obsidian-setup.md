---
type: reference
title: "Obsidian Setup Notes"
date_created: 2026-04-10
---

# Obsidian Setup Notes

## Opening as a Vault

Open Obsidian → "Open folder as vault" → select the project root:
`/Users/du.nguyen/Downloads/dev/research_llm_wiki`

The entire project root becomes the vault. `CLAUDE.md`, `llm_wiki.md`, `wiki/`, and `raw/` are all visible inside Obsidian.

---

## Recommended Plugins

Install these from **Settings → Community plugins → Browse**:

| Plugin | Purpose |
|---|---|
| **Dataview** | Query page frontmatter to generate dynamic tables (e.g., list all papers by year, all concepts with source_count > 3) |
| **Obsidian Git** | Auto-commit wiki changes to git. Set auto-commit interval (e.g., every 10 minutes). Gives you full version history. |
| **Marp for Obsidian** | Render Marp slide decks directly in Obsidian. Useful for presentations generated from wiki content. |
| **Obsidian Web Clipper** | Browser extension (Chrome/Firefox). Clips web articles to markdown and saves directly into your vault. Set default save folder to `raw/`. |

---

## Key Settings to Configure

### Files and Links (Settings → Files and links)
- **Default location for new notes**: `wiki/` — prevents notes from landing in the root
- **Attachment folder path**: `raw/assets/` — images downloaded by Web Clipper land here
- **Use [[Wikilinks]]**: enabled — matches the wiki's cross-reference convention
- **Detect all file extensions**: enabled — allows viewing PDFs in `raw/`

### Hotkeys (Settings → Hotkeys)
- Search for "Download attachments for current file" → bind to `Ctrl+Shift+D`
  After clipping an article, hit this to download all images locally into `raw/assets/`

---

## Graph View Tips

Open Graph View (`Ctrl+G` / `Cmd+G`) to see the shape of your wiki.

**Color groups** — configure in the Graph View panel → Groups:
- Filter `path:wiki/papers` → one color
- Filter `path:wiki/concepts` → another color
- Filter `path:wiki/entities` → another color
- Filter `path:wiki/syntheses` → another color

**What to look for:**
- Orphan nodes (floating away from the cluster) — pages with no links, a visual lint check
- Hub pages (concepts with many connections) — they dominate the graph as the wiki matures
- Clusters — topic areas forming organically

---

## Dataview Query Examples

Paste these into any wiki page in a ` ```dataview ``` ` code block.

List all papers sorted by year:
```dataview
TABLE title, year, venue, status FROM "wiki/papers" SORT year DESC
```

List concepts with the most sources:
```dataview
TABLE title, source_count FROM "wiki/concepts" SORT source_count DESC
```

List all entities by kind:
```dataview
TABLE title, entity_kind, affiliation FROM "wiki/entities" SORT entity_kind ASC
```

List all synthesis pages:
```dataview
LIST FROM "wiki/syntheses" SORT date_created DESC
```

---

## Workflow with Claude Code

Recommended side-by-side setup:
- **Left**: Claude Code terminal running in the project root
- **Right**: Obsidian vault open to the same directory

Claude writes pages; Obsidian renders them in real time. Follow links in Obsidian, check the graph view, then return to Claude to direct the next operation.

Common session pattern:
1. Drop a paper PDF into `raw/`
2. Tell Claude: `ingest raw/paper-filename.pdf`
3. Watch pages appear in Obsidian as Claude writes them
4. Browse the updated graph view and concept pages in Obsidian
5. Ask Claude follow-up questions or direct it to emphasize specific aspects

---

## CLI Helper

The `wiki.sh` script in the project root provides quick access to common operations:

```bash
./wiki.sh search <term>    # search wiki pages (ripgrep or grep)
./wiki.sh recent [N]       # show last N log entries (default: 5)
./wiki.sh new              # list raw/ files not yet ingested
./wiki.sh stats            # page counts by subdirectory
```
