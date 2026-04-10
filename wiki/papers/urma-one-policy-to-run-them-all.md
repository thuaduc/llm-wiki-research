---
type: paper
title: "One Policy to Run Them All: an End-to-End Learning Approach to Multi-Embodiment Locomotion"
authors: ["Bohlinger, Nico", "Czechmanowski, Grzegorz", "Krupka, Maciej", "Kicki, Piotr", "Walas, Krzysztof", "Peters, Jan", "Tateo, Davide"]
year: 2024
venue: "preprint / arXiv:2409.06366"
url: "https://arxiv.org/abs/2409.06366"
raw_file: "raw/2409.06366v4.pdf"
date_ingested: 2026-04-10
tags: [multi-embodiment, locomotion, reinforcement-learning, morphology-agnostic, transfer-learning]
key_concepts: [kinematic-graph-policies, sim-to-real-transfer, humanoid-locomotion]
key_entities: []
status: complete
---

## Summary

URMA (Unified Robot Morphology Architecture) trains a single locomotion policy for multiple robot embodiments simultaneously. The key idea is morphology-agnostic encoders and decoders: instead of zero-padding observations/actions or using per-robot heads, URMA learns a shared abstract locomotion controller that maps any robot's observations (regardless of joint count) into a shared latent representation and back to actions.

URMA supports quadrupeds, bipeds, humanoids, and hexapods in one policy. The policy can be transferred (zero-shot or few-shot) to unseen robot embodiments in simulation and the real world. This represents a step toward **foundation models for robot locomotion**.

## Key Contributions

- URMA: morphology-agnostic encoder/decoder enabling a single policy across diverse robot morphologies
- Multi-task RL across radically different embodiments (quadrupeds, humanoids, hexapods)
- Zero-shot and few-shot transfer to unseen platforms in sim and real world
- Addresses the correspondence problem: different observation/action space sizes handled gracefully

## Methods

Per-limb/per-joint encoders map local observations to a shared latent space. A shared locomotion controller operates in that space. Per-joint decoders map from latent space to actions. All encoders/decoders share weights across joints of the same type (weight sharing by function, not position). Trained with PPO.

## Results

- Single policy successfully controls quadrupeds (Anymal, Go1), bipeds, and humanoids
- Zero-shot transfer to unseen platforms in simulation
- Real-world deployment demonstrated on multiple platforms

## Limitations

- Does not use equivariance — geometrically unaware; subequivariant approaches might further improve
- Weight sharing by joint type is a hand-specified grouping; ideally it would be learned
- More complex architectures (equivariant GNNs) not compared in ablations

## Connections

- [[kinematic-graph-policies]] — URMA is a modern multi-embodiment extension
- [[nervenet]] — foundational topology-aware RL; URMA adds multi-embodiment generalization
- [[multi-embodiment-locomotion-urmav2]] — URMA v2 extends with extreme embodiment randomization
- [[sim-to-real-transfer]] — real-world transfer is a central goal
- [[humanoid-locomotion]] — humanoid robots included in URMA's multi-embodiment setup
- [[subequivariant-graph-rl-3d]] — parallel approach using geometric equivariance instead

## Quotes

> "Our framework brings the end-to-end Multi-Task Reinforcement Learning approach to the realm of legged robots, enabling the learned policy to control any type of robot morphology." (Abstract)
