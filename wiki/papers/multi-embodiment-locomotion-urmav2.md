---
type: paper
title: "Multi-Embodiment Locomotion at Scale with Extreme Embodiment Randomization"
authors: ["Bohlinger, Nico", "Peters, Jan"]
year: 2025
venue: "preprint / arXiv:2509.02815"
url: "https://arxiv.org/abs/2509.02815"
raw_file: "raw/2509.02815v1.pdf"
date_ingested: 2026-04-10
tags: [multi-embodiment, locomotion, embodiment-randomization, transfer-learning, curriculum-learning]
key_concepts: [kinematic-graph-policies, sim-to-real-transfer, humanoid-locomotion]
key_entities: []
status: complete
---

## Summary

URMAv2 extends the original URMA framework with (1) an improved embodiment-aware architecture and (2) a performance-based curriculum for **extreme Embodiment Randomization (ER)**. The curriculum exposes the policy to increasingly morphologically diverse embodiments during training — up to 10 million distinct morphological variations per run — resulting in a single policy that zero-shot transfers to unseen real-world humanoid and quadruped robots.

Trained on 50 diverse legged robots (15 quadrupeds, 23 humanoids, 8 bipeds, 4 hexapods) with 25,600 parallel environments.

## Key Contributions

- URMAv2: improved embodiment-aware architecture building on URMA
- Performance-based curriculum for extreme Embodiment Randomization (up to 10M morphological variants)
- Single policy trained on 50 legged robots; zero-shot to unseen real humanoid and quadruped
- Demonstrates the path toward locomotion foundation models through massive morphological diversity

## Methods

URMAv2 architecture (improved URMA encoders/decoders). Embodiment Randomization: random perturbations to robot dimensions, joint limits, mass properties. Performance-based curriculum: begin with easy morphologies, progressively introduce more challenging ones as policy improves. PPO training across 25,600 parallel environments.

## Results

- Zero-shot transfer to unseen real-world humanoid and quadruped robots
- Curriculum of 10M embodiment variants per training run
- Surpasses URMA on transfer tasks

## Limitations

- No equivariance — geometry-unaware; improvements from geometric structure not explored
- Morphological diversity comes from random perturbation, not true kinematic graph diversity
- September 2025 preprint — not yet peer-reviewed

## Connections

- [[urma-one-policy-to-run-them-all]] — predecessor; this is the v2
- [[kinematic-graph-policies]] — multi-embodiment is closely related to morphology-aware RL
- [[sim-to-real-transfer]] — zero-shot real-world deployment is the headline result
- [[humanoid-locomotion]] — humanoids are a key target platform

## Quotes

> "Our policy achieves zero-shot transfer to unseen real-world humanoid and quadruped robots." (Abstract)
