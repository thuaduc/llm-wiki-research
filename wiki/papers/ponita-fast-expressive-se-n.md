---
type: paper
title: "Fast, Expressive SE(n) Equivariant Networks through Weight-Sharing in Position-Orientation Space"
authors: ["Bekkers, Erik J.", "Vadgama, Sharvaree", "Hesselink, Rob D.", "van der Linden, Putri A.", "Romero, David W."]
year: 2024
venue: "ICLR 2024"
url: "https://github.com/ebekkers/ponita"
raw_file: "raw/3503_Fast_Expressive_mathrm_SE.pdf"
date_ingested: 2026-04-10
tags: [equivariance, se3, group-convolutions, point-clouds, geometric-deep-learning]
key_concepts: [equivariant-neural-networks]
key_entities: []
status: complete
---

## Summary

PONITA (Position-Orientation space Network with Invariant and Equivariant Attributes) introduces efficient SE(n)-equivariant networks based on **group convolutions on position-orientation space R^n × S^(n-1)**. The key theoretical contribution is formalizing weight sharing in message passing networks as the sharing of message functions over equivalence classes of point-pairs under group transformations.

The insight from homogeneous space theory: operating on R^3 × S^2 (positions + orientations) is the optimal trade-off — richer than pure R^3 (can represent directional information) but much cheaper than full SE(3) (avoids redundant parameterization). Achieves state-of-the-art accuracy *and* speed on equivariant benchmarks.

## Key Contributions

- Formal theory of weight sharing in MPNNs via equivalence classes on group transformations
- PONITA: efficient SE(n) equivariant network using R^n × S^(n-1) group convolutions
- State-of-the-art on: interatomic potential energy, N-body trajectory forecasting, equivariant diffusion for molecule generation
- Separable convolutions on position-orientation space for efficiency

## Methods

Group convolutions on homogeneous space R^3 × S^2. Message functions conditioned on attributes that identify equivalence classes of point-pairs under SE(3). Separable convolution: (1) spatial message passing, (2) orientation interactions via spherical convolution, (3) channel mixing. Fully convolutional (no attention).

## Results

- State-of-the-art on 3D molecular energy prediction, N-body systems, equivariant diffusion
- Faster than SE(3)-Transformer at similar or better accuracy
- Competitive with EGNN while being more expressive (captures directional information R^3 cannot)

## Limitations

- R^3 × S^2 adds overhead vs. plain R^3 methods like EGNN (though much cheaper than full SE(3))
- Primarily evaluated on physics/molecular benchmarks; robot policy applications not explored
- Code available but not as widely adopted as EGNN in RL contexts

## Connections

- [[equivariant-neural-networks]] — most efficient and theoretically grounded approach in this space
- [[e-n-equivariant-graph-neural-networks]] — EGNN is simpler but less expressive; PONITA improves
- [[se3-transformers]] — heavier attention-based equivariant approach; PONITA is faster
- [[message-passing-neural-networks]] — PONITA is a specialized equivariant MPNN

## Quotes

> "Among these, R^3 × S^2 is an optimal choice due to the ability to represent directional information, which R^3 methods cannot, and it significantly enhances computational efficiency compared to indexing features on the full SE(3) group." (Abstract)
