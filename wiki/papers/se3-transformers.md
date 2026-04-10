---
type: paper
title: "SE(3)-Transformers: 3D Roto-Translation Equivariant Attention Networks"
authors: ["Fuchs, Fabian B.", "Worrall, Daniel E.", "Fischer, Volker", "Welling, Max"]
year: 2020
venue: "NeurIPS 2020"
url: "https://arxiv.org/abs/2006.10503"
raw_file: "raw/2006.10503v3.pdf"
date_ingested: 2026-04-10
tags: [equivariance, attention, se3, point-clouds, geometric-deep-learning]
key_concepts: [equivariant-neural-networks, message-passing-neural-networks]
key_entities: [max-welling]
status: complete
---

## Summary

The SE(3)-Transformer extends self-attention to 3D point cloud and graph data with SE(3)-equivariance (equivariant under 3D rotations and translations). Each layer maps a point cloud to a point cloud while guaranteeing equivariance. For graph-level tasks, an invariant pooling layer follows.

The key mechanism: attention weights are computed from relative distances and directions (invariant under rotation), while value features are transformed equivariantly. This ensures that rotating the input rotates the output consistently.

The SE(3)-Transformer was a major concurrent/competing approach to EGNN. It uses **higher-order (type-1+) representations** built on spherical harmonics, making it more expressive but computationally heavier than EGNN. Later work (EGNN, PONITA) showed that similar or better performance could be achieved at lower cost.

## Key Contributions

- SE(3)-equivariant self-attention for point clouds and graphs
- Attention weights are invariant to rotation; value transformations are equivariant
- More expressive than prior equivariant methods via multi-type (type-0, type-1) features
- Evaluated on N-body simulation, ScanObjectNN (3D object classification), QM9

## Methods

Equivariant attention layers using tensor-product-based transformations. Edge features include relative distances (invariant) and spherical harmonics of relative directions (equivariant). Computationally expensive due to Clebsch-Gordan coefficients for feature type mixing.

## Results

- Outperforms non-equivariant attention baseline on all tasks
- Competitive with EGNN on QM9 at higher computational cost
- Strong on N-body particle simulation (rotation robustness)

## Limitations

- Computationally expensive: spherical harmonics and type-mixing are costly
- EGNN achieves similar results at a fraction of the compute
- Primarily evaluated on molecular/particle data; robot applications require adaptation

## Connections

- [[equivariant-neural-networks]] — key paper in this landscape
- [[e-n-equivariant-graph-neural-networks]] — cheaper alternative; EGNN explicitly contrasts with SE(3)-Transformer
- [[ponita-fast-expressive-se-n]] — later work further improving efficiency of equivariant networks
- [[message-passing-neural-networks]] — SE(3)-Transformer is an equivariant MPNN variant
- [[max-welling]] — senior author on both this and EGNN

## Quotes

> "We introduce the SE(3)-Transformer, a variant of the self-attention module for 3D point clouds and graphs, which is equivariant under continuous 3D roto-translations." (Abstract)
