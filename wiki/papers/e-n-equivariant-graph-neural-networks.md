---
type: paper
title: "E(n) Equivariant Graph Neural Networks"
authors: ["Satorras, Victor Garcia", "Hoogeboom, Emiel", "Welling, Max"]
year: 2021
venue: "ICML 2021"
url: "https://arxiv.org/abs/2102.09844"
raw_file: "raw/EGNN.pdf"
date_ingested: 2026-04-10
tags: [equivariance, graph-neural-networks, geometric-deep-learning, molecular]
key_concepts: [equivariant-neural-networks, message-passing-neural-networks]
key_entities: [max-welling]
status: complete
---

## Summary

EGNNs are graph neural networks equivariant to rotations, translations, reflections, and permutations from the Euclidean group E(n). The key insight is that equivariance can be achieved without the computationally expensive spherical harmonic representations used by prior work (e.g., SE(3)-Transformers, TFN). Instead, EGNNs pass messages that include both node features and relative positions (coordinates), updating both during message passing.

The architecture defines an equivariant graph convolutional layer with two update functions: one for node features (φ_h) and one for coordinate updates (φ_x). Coordinates are updated as a weighted sum of relative position vectors from neighbors, ensuring the translation equivariance of the update while maintaining rotation equivariance through the use of relative distances as edge features.

Unlike prior methods limited to 3D, EGNNs scale naturally to higher-dimensional spaces by replacing 3D coordinates with n-dimensional coordinates. This makes the approach broadly applicable beyond molecular modelling.

## Key Contributions

- E(n)-equivariant GNN without spherical harmonics or higher-order representations
- Simultaneous update of node features and coordinates in a single message-passing step
- Scales to arbitrary n-dimensional Euclidean spaces
- Competitive or superior performance at lower computational cost vs. SE(3)-Transformers and TFN

## Methods

Message passing with edge features computed from relative distances (||x_i - x_j||²) and optional edge attributes. Coordinate update is a weighted sum of relative position vectors. The equivariance of the whole network follows from the equivariance of individual layers.

## Results

- **Dynamical systems** (N-body): best performance among equivariant models
- **Graph autoencoder** (molecular generation): competitive with SE(3)-Transformer
- **Molecular property prediction** (QM9): competitive with steerable CNNs at lower compute

## Limitations

- Coordinates are assumed to be Euclidean — not straightforward for arbitrary non-Euclidean structure (e.g., torsion angles in robot joints)
- Primarily designed for molecular/particle systems; adaptation to robot kinematic graphs requires care about what constitutes "position" and "feature"
- No velocity equivariance in the basic formulation (though extensions exist)

## Connections

- [[message-passing-neural-networks]] — builds directly on MPNN framework
- [[equivariant-neural-networks]] — foundational EGNN paper
- [[se3-transformers]] — concurrent heavier approach; EGNNs are cheaper alternative
- [[ponita-fast-expressive-se-n]] — later work taking a different (group convolution) approach to equivariance
- [[geometry-aware-rl-hepi]] — applies EGNN-like equivariant message passing to manipulation RL
- [[subequivariant-graph-rl-3d]] — extends equivariance ideas to locomotion RL

## Quotes

> "In contrast with existing methods, our work does not require computationally expensive higher-order representations in intermediate layers while it still achieves competitive or better performance." (Abstract)
