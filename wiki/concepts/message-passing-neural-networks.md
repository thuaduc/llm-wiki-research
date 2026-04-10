---
type: concept
title: "Message Passing Neural Networks"
aliases: ["MPNN", "GNN", "graph neural network", "message passing"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [graph-neural-networks, message-passing, foundational]
source_count: 7
---

## Definition

Message Passing Neural Networks (MPNNs) are a class of graph neural networks that compute node representations by iteratively aggregating messages from neighbors. Formalized by Gilmer et al. (2017), the framework has two phases: (1) **message passing**: each node aggregates messages from its neighborhood using a message function M and an update function U; (2) **readout**: a function R maps the final node representations to an output (invariant to permutation for graph-level tasks).

## Background

The MPNN framework unifies most prior GNN architectures (GG-NN, SchNet, Weave, DCNN, etc.) as special cases. It has become the dominant paradigm for learning on graph-structured data. Originally applied to molecular property prediction; now central to robot learning (kinematic graphs), 3D point cloud processing, and social network analysis.

## Key Ideas

- **Message passing phase**: m_v^{t+1} = Σ_{w ∈ N(v)} M_t(h_v^t, h_w^t, e_vw) — aggregate messages from neighbors
- **Update phase**: h_v^{t+1} = U_t(h_v^t, m_v^{t+1}) — update node state (often a GRU)
- **Readout phase**: ŷ = R({h_v^T | v ∈ G}) — invariant aggregation for graph-level output
- **T steps** of message passing allows information to propagate T hops across the graph
- **Expressiveness**: standard MPNNs are bounded by the Weisfeiler-Lehman isomorphism test (Xu et al., 2018)

### Known Limitations

- **Oversmoothing**: deeper MPNNs cause node representations to become indistinguishable. Addressed by [[graph-coupled-oscillator-networks]]
- **Oversquashing**: exponentially many nodes must pass information through bottleneck edges for long-range interactions. Addressed by [[understanding-virtual-nodes]] and rewiring approaches
- **Limited expressiveness**: cannot distinguish certain graph structures without additional positional encodings

## Variants and Related Concepts

- [[equivariant-neural-networks]] — equivariant MPNNs (EGNNs, SE(3)-Transformers) for geometric data
- [[kinematic-graph-policies]] — MPNNs applied to robot kinematic graphs as policy networks
- Graph-Transformer: replaces message passing with attention over all node pairs; avoids oversquashing but O(n²) complexity

## Key Papers

- [[neural-message-passing-mpnn]] — founding paper; unifying MPNN framework (ICML 2017)
- [[e-n-equivariant-graph-neural-networks]] — equivariant MPNN for 3D data
- [[nervenet]] — MPNN as robot policy network (ICLR 2018)
- [[graph-coupled-oscillator-networks]] — addresses oversmoothing (ICML 2022)
- [[understanding-virtual-nodes]] — addresses oversquashing (ICLR 2025)
- [[se3-transformers]] — equivariant attention as MPNN variant

## Key Entities

- [[max-welling]] — senior author on EGNN and SE(3)-Transformer

## Open Questions

- Does oversmoothing limit deep GNN policies on long humanoid kinematic chains?
- Does oversquashing limit information flow from distal joints (feet) to proximal joints (torso) in a humanoid graph?
- How many message-passing steps are needed to capture full-body coordination in a humanoid?

## Contradictions

None identified yet.
