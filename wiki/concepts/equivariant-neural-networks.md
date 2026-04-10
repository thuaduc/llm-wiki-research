---
type: concept
title: "Equivariant Neural Networks"
aliases: ["equivariance", "SE(3) equivariance", "E(n) equivariance", "geometric deep learning"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [equivariance, geometric-deep-learning, symmetry, graph-neural-networks]
source_count: 6
---

## Definition

A function f is **equivariant** to a transformation group G if applying a transformation T ∈ G to the input causes the output to transform consistently: f(T·x) = T·f(x). For neural networks, equivariance means rotating/translating the input produces a correspondingly rotated/translated output — rather than an arbitrary different output. **Invariance** is the special case where f(T·x) = f(x) (the output is unchanged).

## Background

Classical CNNs are translation-equivariant. Extending this to 3D rotations (SO(3)) and translations (SE(3)) is important for tasks involving 3D geometry: molecular property prediction, point cloud processing, and robot control. The Euclidean group E(n) additionally includes reflections.

Early approaches (Tensor Field Networks, SE(3)-Transformers) used spherical harmonics and Clebsch-Gordan coefficients to achieve equivariance, but were computationally expensive. More recent work (EGNNs, PONITA) shows that simpler architectures can achieve competitive performance.

## Key Ideas

- **Equivariance as inductive bias**: a network that is equivariant by construction never has to learn the equivariance from data — it is guaranteed. This improves sample efficiency and generalization.
- **Architecture families**:
  - **EGNNs** ([[e-n-equivariant-graph-neural-networks]]): message passing with coordinate updates; no spherical harmonics; scales to n dimensions
  - **SE(3)-Transformers** ([[se3-transformers]]): equivariant self-attention using spherical harmonic features; expressive but expensive
  - **PONITA** ([[ponita-fast-expressive-se-n]]): group convolutions on R^3 × S^2; achieves SE(n) equivariance efficiently
  - **Subequivariant** ([[subequivariant-graph-rl-3d]]): partial equivariance (horizontal plane only) for locomotion where gravity breaks full SO(3) symmetry
- **Application to RL**: [[geometry-aware-rl-hepi]] (manipulation), [[subequivariant-graph-rl-3d]] (locomotion) both apply equivariant networks to policy learning with strong improvements in sample efficiency and generalization to unseen poses/morphologies

## Variants and Related Concepts

- [[message-passing-neural-networks]] — equivariant networks are often built on the MPNN framework
- [[kinematic-graph-policies]] — equivariance and kinematic graph structure are complementary inductive biases
- [[rotation-representation]] — how to represent rotations in equivariant networks matters

## Key Papers

- [[e-n-equivariant-graph-neural-networks]] — EGNNs; foundational simple approach (ICML 2021)
- [[se3-transformers]] — SE(3)-equivariant attention (NeurIPS 2020)
- [[ponita-fast-expressive-se-n]] — efficient group convolutions on position-orientation space (ICLR 2024)
- [[geometry-aware-rl-hepi]] — equivariant policy for manipulation RL (ICLR 2025)
- [[subequivariant-graph-rl-3d]] — subequivariant policy for locomotion RL (ICML 2023)
- [[kinematics-flow-multi-embodiment-grasping]] — equivariant flow-based grasping

## Key Entities

- [[max-welling]] — senior author on EGNN and SE(3)-Transformers

## Open Questions

- Does full SE(3) equivariance help for humanoid locomotion, or does gravity make subequivariance the right choice?
- How to define equivariance for a kinematic graph where "position" and "rotation" per joint need careful treatment?
- Is the computational overhead of equivariant methods justified for real-time humanoid control?

## Contradictions

None identified yet across ingested sources.
