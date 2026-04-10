---
type: paper
title: "Geometry-Aware RL for Manipulation of Varying Shapes and Deformable Objects"
authors: ["Hoang, Tai", "Le, Huy", "Becker, Philipp", "Vien, Ngo Anh", "Neumann, Gerhard"]
year: 2025
venue: "ICLR 2025"
url: "https://arxiv.org/abs/2502.07005"
raw_file: "raw/geometry-aware-rl.pdf"
date_ingested: 2026-04-10
tags: [equivariance, reinforcement-learning, manipulation, deformable-objects, graph-neural-networks, se3]
key_concepts: [equivariant-neural-networks, kinematic-graph-policies]
key_entities: []
status: complete
---

## Summary

This paper applies SE(3)-equivariant graph neural networks to reinforcement learning for manipulation of objects with varying geometries and deformable objects (rope, cloth). It introduces **HEPi (Heterogeneous Equivariant Policy)**, which represents the scene as a heterogeneous graph with distinct node types for actuators and objects, connected by inter-edges capturing their interactions.

The key insight: by using SE(3)-equivariant message passing (via Equivariant Message Passing Networks, EMPNs) as the policy backbone, HEPi generalizes to unseen object poses and shapes without retraining. This is the first work to apply equivariant message passing to **RL** for manipulation (prior work used it for imitation learning only).

The benchmark includes challenging tasks: rigid insertion with diverse objects (sampled uniformly in 3D), rope manipulation with two end-effectors, and cloth hanging. Both initial and target configurations are randomized in 3D.

## Key Contributions

- **HEPi**: heterogeneous equivariant policy using SE(3)-equivariant message passing for RL
- Novel benchmark: rigid insertion with varying object shapes + rope/cloth manipulation in 3D
- Heterogeneous graph representation handles both rigid and deformable objects uniformly
- HEPi outperforms Transformer-based and non-heterogeneous equivariant policies in return, sample efficiency, and generalization to unseen objects

## Methods

Scene represented as heterogeneous graph: actuator nodes + object nodes + intra-edges (within each group) + inter-edges (between groups). Each node has a geometric 3D coordinate vector. Equivariant Message Passing Networks (EMPNs, SE(3)-equivariant) used as the policy backbone. Output: velocity vectors for actuators.

## Results

- HEPi outperforms Transformer policy and non-heterogeneous equivariant policy on average returns
- Better sample efficiency — reaches high returns with fewer environment steps
- Generalizes to unseen object shapes at test time (zero-shot)

## Limitations

- RL application only; requires significant environment interaction
- Focused on manipulation with end-effectors; not evaluated on locomotion
- Equivariant message passing is computationally heavier than flat MLP

## Connections

- [[equivariant-neural-networks]] — core technical foundation (SE(3)-equivariant message passing)
- [[e-n-equivariant-graph-neural-networks]] — related architecture family (EGNNs)
- [[kinematic-graph-policies]] — extends graph-structured policies to equivariant RL
- [[nervenet]] — earlier graph-based policy; HEPi adds equivariance and heterogeneity
- [[subequivariant-graph-rl-3d]] — parallel work applying equivariance to locomotion RL

## Quotes

> "By modeling explicit heterogeneity, HEPi can outperform Transformer-based and non-heterogeneous equivariant policies in terms of average returns, sample efficiency, and generalization to unseen objects." (Abstract)
