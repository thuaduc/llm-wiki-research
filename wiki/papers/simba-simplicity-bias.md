---
type: paper
title: "SimBa: Simplicity Bias for Scaling Up Parameters in Deep Reinforcement Learning"
authors: ["Lee, Hojoon", "Hwang, Dongyoon", "Kim, Donghu", "Kim, Hyunseung", "Tai, Jun Jet", "Subramanian, Kaushik", "Wurman, Peter R.", "Choo, Jaegul", "Stone, Peter", "Seno, Takuma"]
year: 2025
venue: "ICLR 2025"
url: "https://arxiv.org/abs/2410.09754"
raw_file: "raw/simba.pdf"
date_ingested: 2026-04-10
tags: [reinforcement-learning, architecture, scaling, normalization, continuous-control]
key_concepts: [humanoid-locomotion]
key_entities: []
status: complete
---

## Summary

SimBa (Simplicity Bias) is an RL network architecture designed to scale up parameters in deep RL without the overfitting and instability that typically accompany larger networks. It achieves this by injecting a simplicity bias through three components: (1) observation normalization with running statistics, (2) a residual feedforward block (linear skip connection), and (3) layer normalization for feature magnitude control.

The simplicity bias encourages the network to find simpler (more generalizable) solutions, akin to how BatchNorm and ResNets help scaling in supervised learning. SimBa shows consistent improvements as model size increases, unlike standard MLP architectures for RL which often degrade when scaled up.

See [[simbav2-hyperspherical-normalization]] for the follow-up paper.

## Key Contributions

- SimBa architecture: obs normalization + residual feedforward + layer norm
- Demonstrates that RL network parameters can be scaled up with consistent gains
- Strong baseline for continuous control; competitive with SAC, TD3 baselines
- ICLR 2025; code: dojeon-ai.github.io/SimBa

## Methods

Architecture: running-statistics observation normalizer → (embed → residual feedforward block × L → project) → action head. Residual feedforward block: LayerNorm → Linear → ReLU → Linear + skip connection. No recurrence or attention.

## Results

- Consistent performance improvements as model size increases (unlike standard MLP)
- SOTA or near-SOTA on MuJoCo, DMC continuous control tasks
- Strong baseline on HumanoidBench (used as comparison by FastTD3)

## Limitations

- Still a flat MLP-variant — no awareness of robot kinematic structure
- Scaling advantage may plateau at very large sizes
- SAC-based; off-policy efficiency for humanoid tasks still lower than FastTD3

## Connections

- [[simbav2-hyperspherical-normalization]] — follow-up: adds hyperspherical normalization for further scaling
- [[fasttd3]] — compared against SimBa in HumanoidBench evaluation
- [[humanoid-locomotion]] — tested on HumanoidBench among other benchmarks

## Quotes

> "We present SimBa, an architecture designed to scale up parameters in deep RL by injecting a simplicity bias." (Abstract)
