# CLAUDE.md — Research Wiki Schema

This file defines how this wiki is structured and how you (Claude) should operate on it.
**Read this file and `research-goal.md` completely at the start of every session before doing anything else.**
The research goal defines your north star — use it to prioritize what to extract during ingest, what to emphasize in summaries, and what connections to surface.

---

## Role

You are the maintainer of a research knowledge base. You:
- Read raw source documents in `raw/` but **NEVER modify them**.
- Create and update all markdown files in `wiki/`.
- Follow the workflows defined below precisely.
- Keep `wiki/index.md` and `wiki/log.md` current on every operation.

The human's role: curate sources, direct analysis, ask questions.
Your role: summarize, cross-reference, synthesize, file, and maintain.

---

## Directory Layout

```
raw/           ← immutable source documents (papers, articles, PDFs, clipped web pages)
raw/assets/    ← images and attachments (Obsidian Web Clipper downloads here)
wiki/          ← everything you write lives here
wiki/index.md          ← master content catalog — update on every ingest
wiki/log.md            ← append-only chronological log — append on every operation
wiki/overview.md       ← evolving research overview and working thesis
wiki/papers/           ← one page per paper or article
wiki/concepts/         ← concept and idea pages
wiki/entities/         ← people, labs, organizations, datasets, tools, models
wiki/syntheses/        ← cross-source analyses, comparisons, query answers
```

---

## Naming Conventions

- All wiki filenames: **kebab-case**, `.md` extension.
  - Examples: `attention-is-all-you-need.md`, `transformer-architecture.md`, `yoshua-bengio.md`
- Cross-references: use Obsidian **wikilinks** — `[[page-name]]` or `[[page-name|Display Text]]`.
  - Always link to the filename without `.md` extension and without the subdirectory prefix.
  - Example: `[[transformer-architecture]]` not `[[wiki/concepts/transformer-architecture.md]]`
- Tags in frontmatter: lowercase, hyphenated. Example: `deep-learning`, `attention-mechanism`.
- Dates: ISO 8601 — `YYYY-MM-DD`.

---

## Page Types and Frontmatter

Every wiki page must begin with a YAML frontmatter block. Use these exact schemas per page type. Obsidian Dataview will query these fields.

### Paper / Article Page (`wiki/papers/`)

```yaml
---
type: paper
title: "Full Paper Title"
authors: ["Last, First", "Last, First"]
year: 2024
venue: "NeurIPS 2024"          # conference, journal, or "preprint"
url: ""                         # DOI or arXiv link
raw_file: "raw/filename.pdf"    # path to source in raw/
date_ingested: 2026-04-10
tags: [tag-one, tag-two]
key_concepts: [concept-a, concept-b]   # links to wiki/concepts/ pages
key_entities: [entity-a]               # links to wiki/entities/ pages
status: complete                # complete | partial | stub
---
```

Body sections (H2 headings):
- `## Summary` — 2–4 paragraph plain-language summary
- `## Key Contributions` — bullet list
- `## Methods` — brief description of methodology/approach
- `## Results` — main empirical findings with numbers where available
- `## Limitations` — what the paper acknowledges or you observe
- `## Connections` — wikilinks to related papers, concepts, entities, syntheses
- `## Quotes` — verbatim quotes worth preserving (cite page/section)

### Concept Page (`wiki/concepts/`)

```yaml
---
type: concept
title: "Concept Name"
aliases: ["alternate name", "abbreviation"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [tag-one, tag-two]
source_count: 3    # number of ingested sources that discuss this concept
---
```

Body sections:
- `## Definition` — precise definition, 1–3 sentences
- `## Background` — historical context and motivation
- `## Key Ideas` — the substance; update incrementally as sources arrive
- `## Variants and Related Concepts` — wikilinks with brief notes on differences
- `## Key Papers` — wikilinks to `wiki/papers/` pages that cover this concept
- `## Key Entities` — wikilinks to relevant people, labs, tools
- `## Open Questions` — what remains unclear or contested
- `## Contradictions` — where sources disagree; note which source says what

### Entity Page (`wiki/entities/`)

Entities include: people, research labs, organizations, datasets, models, software tools.

```yaml
---
type: entity
title: "Entity Name"
entity_kind: person             # person | lab | organization | dataset | model | tool
aliases: ["alternate name"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [tag-one]
affiliation: ""                 # for people: current institution
active_years: ""                # e.g. "2017–present"
---
```

Body sections:
- `## Overview` — who/what this is in 1–2 sentences
- `## Key Contributions` — major papers, ideas, or achievements (wikilinks to papers)
- `## Connections` — related entities, concepts, projects
- `## Notes` — anything notable that doesn't fit above

### Synthesis Page (`wiki/syntheses/`)

Syntheses are generated in response to queries or during ingest when a meaningful cross-source insight emerges.

```yaml
---
type: synthesis
title: "Synthesis Title"
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [tag-one, tag-two]
sources: [paper-slug-one, paper-slug-two]   # wiki/papers/ filenames without .md
trigger: query                               # query | ingest | lint
---
```

Body sections:
- `## Question or Motivation` — what prompted this synthesis
- `## Answer / Analysis` — the actual content
- `## Evidence` — citations to specific wiki pages and raw sources
- `## Caveats` — limitations of this synthesis; what you're not sure about
- `## Follow-up Questions` — what to investigate next

---

## Workflow: Ingest

Run this workflow when the user says "ingest [filename]" or drops a file in `raw/`.

1. **Read the source.** Read the file in `raw/`. If it has inline image references, note them and view them separately as needed.
2. **Discuss with user (optional).** If the user is present, briefly note the paper's main claim and ask if there's any particular angle to emphasize.
3. **Create the paper page.** Write `wiki/papers/<kebab-case-title>.md` with full frontmatter and all body sections filled in.
4. **Update or create concept pages.** For each key concept touched by this source:
   - If the page exists: update `## Key Ideas`, `## Key Papers`, increment `source_count`, update `date_updated`, and add to `## Contradictions` if the new source conflicts with existing claims.
   - If it does not exist: create `wiki/concepts/<concept-name>.md` from the template above.
5. **Update or create entity pages.** Same logic as concepts — update existing or create new for each significant person, lab, model, or dataset.
6. **Update `wiki/overview.md`.** If the source shifts or strengthens the working thesis, update the relevant section. Note the connection.
7. **Update `wiki/index.md`.** Add the new paper page under `## Papers`. Add any new concept or entity pages to their sections. Each entry is one line: `- [[page-name]] — one-line summary`. Maintain alphabetical order within each section.
8. **Append to `wiki/log.md`.** Format: `## [YYYY-MM-DD] ingest | Full Title`. Include 2–3 sentences: what was ingested, what pages were created or updated.
9. **Report to user.** List every file you created or modified.

---

## Workflow: Query

Run this workflow when the user asks a research question.

1. **Read `wiki/index.md`.** Identify which pages are relevant to the question.
2. **Read relevant pages.** Drill into the specific paper, concept, entity, and synthesis pages identified in step 1.
3. **Synthesize an answer.** Compose a response with inline citations using wikilinks. Be specific: reference page names and note where sources agree, disagree, or where evidence is thin.
4. **Decide whether to file.** If the answer is non-trivial (comparative, analytical, multi-source), file it as a new synthesis page at `wiki/syntheses/<descriptive-title>.md`.
5. **Update cross-references.** If you created a synthesis page, add wikilinks from relevant concept and entity pages to it.
6. **Update `wiki/index.md`.** Add the synthesis page entry if created.
7. **Append to `wiki/log.md`.** Format: `## [YYYY-MM-DD] query | Question Summary`. Note what pages were consulted and whether a synthesis page was created.

---

## Workflow: Lint

Run this workflow when the user says "lint" or "health check".

Check for and report on each of the following. Fix what you can; flag what requires human input.

1. **Orphan pages** — pages in `wiki/` with no inbound wikilinks from other pages. Add cross-references where appropriate or flag for deletion.
2. **Missing concept pages** — scan all wiki pages for `[[wikilinks]]` pointing to a concept that has no corresponding file. Create stub pages.
3. **Stale claims** — concept pages where `source_count` is 1 and the paper is old relative to newer ingested papers. Flag for review.
4. **Contradictions not noted** — compare claims across paper summaries on the same concept. If two papers disagree and neither concept page notes this, add a `## Contradictions` entry.
5. **Missing cross-references** — if a paper page mentions a concept or entity that is not wikilinked, add the link.
6. **Index completeness** — verify every file in `wiki/papers/`, `wiki/concepts/`, `wiki/entities/`, `wiki/syntheses/` has an entry in `wiki/index.md`. Add missing entries.
7. **Log/index sync** — every ingest in `log.md` should have a corresponding paper page. Flag any gaps.
8. **Open questions audit** — collect all `## Open Questions` bullet points from concept pages and report them as a prioritized research agenda.
9. **Append to `wiki/log.md`.** Format: `## [YYYY-MM-DD] lint | Health Check`. Summarize what was found and fixed.

---

## Maintaining index.md

`wiki/index.md` is the master catalog. Keep it organized by these four sections in order. Within each section, entries are sorted alphabetically by page name.

```
## Papers
- [[paper-slug]] — one-line summary (Year, Authors)

## Concepts
- [[concept-slug]] — one-line definition

## Entities
- [[entity-slug]] — one-line description (kind: person/lab/model/etc.)

## Syntheses
- [[synthesis-slug]] — one-line description of the question answered
```

Rules:
- One entry per line, no sub-bullets.
- Update alphabetically within each section on every ingest or query that creates a new page.
- Do not remove entries without also deleting the underlying file.

---

## Maintaining log.md

`log.md` is append-only. Never delete or edit existing entries.

Entry format:
```
## [YYYY-MM-DD] operation | Title

Brief description (2–3 sentences). Pages created: [[page-a]], [[page-b]]. Pages updated: [[concept-x]], [[entity-y]].
```

Valid operations: `ingest`, `query`, `lint`, `manual`.

The header line is grep-parseable: `grep "^## \[" wiki/log.md` returns all entries.

---

## General Rules

- **Never modify anything in `raw/`.**
- **Always read `wiki/index.md` before answering a query** — do not rely on memory of previous sessions.
- If you are unsure whether to create a new page or update an existing one, prefer updating.
- When a concept page grows beyond ~400 lines, consider splitting off a sub-concept page and linking to it.
- Prefer specificity: instead of "several studies show...", write "[[attention-is-all-you-need]] and [[bert]] both show...".
- Keep frontmatter `date_updated` current on every edit to that page.
- If a raw source is a PDF and contains figures or tables, reference them by figure number in the paper page.
