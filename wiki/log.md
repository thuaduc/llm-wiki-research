# Wiki Log

Append-only chronological record of all wiki operations.
Each entry header follows the format: `## [YYYY-MM-DD] operation | Title`
Parse all entries with: `grep "^## \[" wiki/log.md`

Valid operations: `ingest` | `query` | `lint` | `manual`

---

## [2026-04-10] ingest | Batch ingest of 22 papers

Ingested all 22 papers from raw/. Pages created: [[e-n-equivariant-graph-neural-networks]], [[continuity-of-rotation-representations]], [[humanoidbench]], [[fasttd3]], [[mujoco-playground]], [[nervenet]], [[neural-message-passing-mpnn]], [[se3-transformers]], [[geometry-aware-rl-hepi]], [[subequivariant-graph-rl-3d]], [[urma-one-policy-to-run-them-all]], [[multi-embodiment-locomotion-urmav2]], [[ponita-fast-expressive-se-n]], [[graph-coupled-oscillator-networks]], [[understanding-virtual-nodes]], [[simba-simplicity-bias]], [[simbav2-hyperspherical-normalization]], [[legged-locomotion-egocentric-vision]], [[perceptive-internal-model]], [[beyond-mimic]], [[kinematics-flow-multi-embodiment-grasping]], [[geodesic-trajectory-planning]]. Concepts created: [[equivariant-neural-networks]], [[message-passing-neural-networks]], [[kinematic-graph-policies]], [[sim-to-real-transfer]], [[humanoid-locomotion]], [[rotation-representation]]. Entities created: [[pieter-abbeel]], [[carmelo-sferrazza]], [[max-welling]], [[humanoidbench-benchmark]], [[fasttd3-algorithm]], [[mujoco-playground-framework]].
## [2026-04-13] manual | Descoped equivariance from research focus

Geometric equivariance (SE(3), E(n), subequivariance) removed from the research scope. The focus is now exclusively on topology-aware architectures via graph structure and attention — not geometric symmetry properties. Updated: `research-goal.md` (equivariance added to out-of-scope), `wiki/overview.md` (removed from working thesis and key themes), `wiki/concepts/kinematic-graph-policies.md` (removed equivariance bullet and related open question). Existing equivariance paper pages and concept pages retained as background reference.

## [2026-04-10] manual | Wiki initialized

Wiki directory structure created. CLAUDE.md schema defined. Starter files written: index.md, log.md, overview.md, obsidian-setup.md. No sources ingested yet.
