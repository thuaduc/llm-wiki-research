---
type: paper
title: "Neural Message Passing for Quantum Chemistry"
authors: ["Gilmer, Justin", "Schoenholz, Samuel S.", "Riley, Patrick F.", "Vinyals, Oriol", "Dahl, George E."]
year: 2017
venue: "ICML 2017"
url: "https://arxiv.org/abs/1704.01212"
raw_file: "raw/neural_message_passing.pdf"
date_ingested: 2026-04-10
tags: [graph-neural-networks, message-passing, molecular, foundational]
key_concepts: [message-passing-neural-networks]
key_entities: []
status: complete
---

## Summary

This paper unifies several existing GNN architectures into a single framework called **Message Passing Neural Networks (MPNNs)**. The MPNN framework formalizes graph-based learning as two phases: (1) a message passing phase where nodes aggregate messages from neighbors, and (2) a readout phase where node representations are aggregated into a global output.

This is a **foundational paper** for the entire field of graph deep learning. The MPNN abstraction is used directly in NerveNet, EGNNs, SE(3)-Transformers, and virtually all subsequent work on learning with graph structure. The paper applies MPNNs to quantum chemistry (molecular property prediction on QM9), achieving state-of-the-art results.

## Key Contributions

- Unifying framework (MPNN) that subsumes GG-NN, SchNet, Weave, DCNN, and others
- Message passing phase: M_t(h_v, h_w, e_vw) → aggregated message; U_t update function
- Readout phase: R({h_T_v}) → output (invariant to node permutation)
- SOTA on QM9 molecular property prediction benchmark

## Methods

Message passing: each node aggregates messages from its neighbors using a message function M. Node states are updated with an update function U (often a GRU). After T steps of message passing, a readout function R maps node states to a global graph representation.

## Results

- State-of-the-art on QM9 quantum chemistry benchmarks at time of publication
- Framework successfully unifies most prior GNN models as special cases

## Limitations

- Primarily designed for chemical prediction tasks; graph connectivity is fixed (covalent bonds)
- Expressiveness bounded by Weisfeiler-Lehman graph isomorphism test (later shown by Xu et al., 2018)
- Standard MPNNs suffer from oversquashing on long-range interactions (addressed by [[understanding-virtual-nodes]])

## Connections

- [[message-passing-neural-networks]] — this paper defines the concept
- [[e-n-equivariant-graph-neural-networks]] — EGNNs are an equivariant extension of MPNNs
- [[nervenet]] — uses MPNN framework on robot kinematic graph
- [[graph-coupled-oscillator-networks]] — addresses MPNN limitations (oversmoothing)
- [[understanding-virtual-nodes]] — addresses MPNN limitation (oversquashing)
- [[se3-transformers]] — equivariant attention, also framed as message passing

## Quotes

> "We reformulate existing models into a single common framework we call Message Passing Neural Networks (MPNNs) and explore additional novel variations within this framework." (Abstract)
