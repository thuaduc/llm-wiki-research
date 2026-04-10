# Research LLM Wiki

A personal research knowledge base maintained by an LLM. Instead of re-deriving knowledge from raw sources on every query, the LLM incrementally builds and maintains a structured wiki of interlinked markdown pages that compounds over time.

Based on the pattern described in [`llm_wiki.md`](llm_wiki.md).

---

## How It Works

Three layers:

| Layer | Path | Who writes it |
|-------|------|---------------|
| Raw sources | `raw/` | You — drop papers and articles here |
| Wiki pages | `wiki/` | Claude — summaries, concepts, entities, syntheses |
| Schema | `CLAUDE.md` | You + Claude — defines structure and workflows |

Claude reads `CLAUDE.md` and `research-goal.md` at the start of every session and uses them to guide what to extract, emphasize, and connect.

---

## Directory Structure

```
raw/                    # Immutable source documents (papers, clipped articles)
  assets/               # Images downloaded by Obsidian Web Clipper
wiki/
  index.md              # Master content catalog — updated on every ingest
  log.md                # Append-only operation log
  overview.md           # Evolving research overview and working thesis
  obsidian-setup.md     # Obsidian plugin and settings guide
  papers/               # One page per ingested paper or article
  concepts/             # Concept and idea pages
  entities/             # People, labs, models, datasets, tools
  syntheses/            # Cross-source analyses and query answers
CLAUDE.md               # LLM schema: page formats, workflows, conventions
research-goal.md        # Research north star — read by Claude every session
wiki.sh                 # CLI helper script
```

---

## Core Operations

Tell Claude to run these in any session:

### Ingest a source
```
ingest raw/paper-title.pdf
```
Claude reads the source, writes a paper summary page, updates relevant concept and entity pages, updates the index, and appends to the log.

### Ask a question
```
What do the ingested papers say about sim-to-real transfer?
```
Claude reads the index, drills into relevant pages, and synthesizes an answer with citations. Non-trivial answers are filed as new synthesis pages.

### Health-check the wiki
```
lint
```
Claude checks for orphan pages, broken wikilinks, contradictions between sources, missing cross-references, and index gaps.

---

## CLI Helper (`wiki.sh`)

```bash
./wiki.sh search <term>     # Search wiki pages (ripgrep or grep)
./wiki.sh recent [N]        # Show last N log entries (default: 5)
./wiki.sh new               # List raw/ files not yet ingested
./wiki.sh stats             # Page counts by subdirectory
```

---

## Obsidian Setup

Open this folder as an Obsidian vault:
**Obsidian → Open folder as vault → select this directory**

Recommended plugins (install from Community Plugins):
- **Dataview** — query page frontmatter dynamically
- **Obsidian Git** — auto-commit wiki changes
- **Marp for Obsidian** — render slide decks from wiki content
- **Obsidian Web Clipper** — clip web articles to `raw/` as markdown

See [`wiki/obsidian-setup.md`](wiki/obsidian-setup.md) for full settings, hotkeys, graph view tips, and Dataview query examples.

---

## Workflow Tip

Run Claude Code on one side, Obsidian on the other. Claude writes pages; Obsidian renders them in real time. Follow links, check the graph view, then return to Claude to direct the next operation.
