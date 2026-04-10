---
type: paper
title: "NerveNet: Learning Structured Policy with Graph Neural Networks"
authors: ["Wang, Tingwu", "Liao, Renjie", "Ba, Jimmy", "Fidler, Sanja"]
year: 2018
venue: "ICLR 2018"
url: "https://openreview.net/forum?id=S1sqHMZCb"
raw_file: "raw/840_nervenet_learning_structured_p.pdf"
date_ingested: 2026-04-10
tags: [graph-neural-networks, reinforcement-learning, structured-policy, morphology, transfer-learning]
key_concepts: [kinematic-graph-policies, message-passing-neural-networks]
key_entities: []
status: complete
---

## Summary

NerveNet is the foundational paper demonstrating that a robot's body graph structure can be explicitly encoded into the policy network. Instead of feeding concatenated observations to an MLP, NerveNet builds a graph where nodes represent body parts/joints and edges represent physical dependencies. A GNN propagates information along this graph before predicting actions for each node.

The key motivation: MLP policies must discover the latent relationships between joints from scratch, requiring more data and leading to policies that don't transfer across morphologies. By encoding the physical graph explicitly, NerveNet learns the correct inductive bias directly.

This is the **foundational paper for the graph-based policy research direction** directly relevant to this project. It establishes that topology-aware policies can be both as capable as MLPs on standard tasks and significantly more transferable.

## Key Contributions

- First explicit use of a robot's body graph as the policy network's computation graph
- Custom RL environments for **structure transfer**: size transfer (larger/smaller body) and disability transfer (joints disabled)
- Multi-task learning across different morphologies
- Zero-shot transfer demonstrated across morphology variants
- NerveNet is competitive with MLP baselines on standard MuJoCo continuous control

## Methods

Graph defined over robot body: nodes = joints/links, edges = physical connections (parent-child in kinematic chain). GNN performs message passing along the graph, then a per-node MLP predicts joint actions. Observations are assigned to the corresponding node (local observations), not concatenated globally.

## Results

- Standard MuJoCo tasks: NerveNet ≈ MLP baseline in final performance
- **Size transfer**: NerveNet significantly outperforms MLP (transfers learned gait to different-sized body)
- **Disability transfer**: NerveNet outperforms MLP (adapts to joints being disabled)
- **Zero-shot transfer**: NerveNet can generalize without any fine-tuning in some settings

## Limitations

- Lower sample efficiency than MLP on standard (non-transfer) tasks in some settings
- Graph structure is fixed/hand-specified; not learned
- Standard MuJoCo environments may not stress the topology enough to show large benefits over MLP

## Connections

- [[kinematic-graph-policies]] — NerveNet is the founding paper for this concept
- [[message-passing-neural-networks]] — uses MPNN framework on robot body graph
- [[urma-one-policy-to-run-them-all]] — modern extension: multi-embodiment with morphology-agnostic encoders
- [[subequivariant-graph-rl-3d]] — extends topology-aware RL to 3D with equivariance
- [[humanoidbench]] — the benchmark where we test similar ideas at humanoid scale

## Quotes

> "We propose NerveNet to explicitly model the structure of an agent, which naturally takes the form of a graph... NerveNet propagates information between different parts of the body based on the underlying graph structure before outputting the action for each part." (Abstract)
> "Policies learned by NerveNet are significantly more transferable and generalizable than policies learned by other models and are able to transfer even in a zero-shot setting." (Abstract)
