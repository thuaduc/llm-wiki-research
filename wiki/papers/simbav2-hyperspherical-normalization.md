---
type: paper
title: "SimbaV2: Hyperspherical Normalization for Scalable Deep Reinforcement Learning"
authors: ["Lee, Hojoon", "Lee, Youngdo", "Seno, Takuma", "Kim, Donghu", "Stone, Peter", "Choo, Jaegul"]
year: 2025
venue: "preprint / arXiv:2502.15280"
url: "https://arxiv.org/abs/2502.15280"
raw_file: "raw/simbav2.pdf"
date_ingested: 2026-04-10
tags: [reinforcement-learning, architecture, scaling, normalization, continuous-control, humanoid]
key_concepts: [humanoid-locomotion]
key_entities: []
status: complete
---

## Summary

SimbaV2 extends SimBa by adding two mechanisms to further stabilize RL optimization at scale: (1) **hyperspherical normalization** — constraining weight and feature norms to lie on a hypersphere, preventing the unchecked norm growth that destabilizes RL training; and (2) **distributional value estimation with reward scaling** for stable gradient magnitudes across varying reward scales.

SimbaV2 achieves state-of-the-art on 57 continuous control tasks across 4 domains (MuJoCo, DMC, MyoSuite, HumanoidBench) and demonstrates that **RL performance scales with compute** when norm growth is controlled — a significant advance given that most RL architectures fail to benefit from scaling.

See [[simba-simplicity-bias]] for the original SimBa paper.

## Key Contributions

- Hyperspherical normalization: constrains weight and feature norms, preventing plasticity loss
- Distributional value estimation with reward scaling for gradient stability
- SimbaV2 achieves 0.848 normalized return on 57 tasks (SAC base, UTD=1) vs. 0.818 for SimBa (UTD=8)
- First clear demonstration of compute scaling in RL (larger models → better performance)

## Methods

SimBa architecture augmented with:
- Hyperspherical normalization on weights and features (constrains growth via projection onto hypersphere)
- Distributional critic (C51-style) with reward scaling
- SAC base algorithm

## Results

- SOTA on 57 tasks: MuJoCo, DMC, MyoSuite, HumanoidBench (normalized return 0.848)
- Outperforms TD-MPC2 (0.749), SimBa (0.818), BRO (0.807) at UTD=1
- Performance scales reliably with increased compute (model size and UTD ratio)

## Limitations

- Still a flat architecture (MLP-variant) — no kinematic graph awareness
- SAC base has lower data efficiency per step than TD3/FastTD3 for some humanoid tasks
- Hyperspherical normalization adds implementation complexity

## Connections

- [[simba-simplicity-bias]] — predecessor (SimBa v1); SimbaV2 adds hyperspherical normalization
- [[fasttd3]] — compared against; FastTD3 outperforms on HumanoidBench locomotion within same wall-clock budget
- [[humanoid-locomotion]] — evaluated on HumanoidBench as one of 4 domains

## Quotes

> "SimbaV2 scales up effectively with larger models and greater compute, achieving state-of-the-art performance on 57 continuous control tasks across 4 domains." (Abstract)
