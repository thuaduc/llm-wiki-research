---
type: concept
title: "Kinematic Graph Policies"
aliases: ["topology-aware policy", "morphology-aware policy", "graph-based policy", "structured policy"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [graph-neural-networks, reinforcement-learning, robot-morphology, structured-policy, locomotion]
source_count: 6
---

## Definition

Kinematic graph policies are neural network policies that explicitly model the **kinematic graph structure** of a robot — where nodes represent joints/links and edges represent physical connections. Instead of concatenating all observations into a flat vector for an MLP, the policy uses a graph neural network that propagates information along the physical connectivity of the body before predicting actions.

## Background

The foundational observation (NerveNet, 2018) is that most robots and animals have a discrete graph structure. An MLP must learn the spatial dependencies between joints implicitly from data; a graph-based policy encodes them by construction. This is a case of matching the inductive bias of the network to the structure of the problem.

This is the **central research question** of this wiki: can exploiting kinematic graph structure improve humanoid locomotion policies over flat MLP baselines?

## Key Ideas

- **Standard MLP approach**: concatenate all observations → hidden layers → all joint actions. No structural prior.
- **Graph-based approach**: assign local observations to nodes; use GNN to propagate; predict per-joint actions from node representations.
- **What the graph encodes**: kinematic connectivity (parent-child joints in a tree), sometimes also mass/inertia, joint limits, limb lengths as node/edge features.
- **Transfer advantages** (NerveNet): policies trained on one morphology transfer more easily to variants (different body sizes, disabled joints) because the graph structure abstracts morphological details.
- **Multi-embodiment generalization** (URMA, URMAv2): graph-based encoders can share weights across different robots, enabling a single policy for many morphologies.
- **+ Equivariance** (HEPi, Subequivariant RL): combining graph structure with geometric equivariance (SE(3)/subequivariance) gives further sample efficiency and generalization benefits.

## Variants and Related Concepts

- [[equivariant-neural-networks]] — adding geometric equivariance to graph policies
- [[message-passing-neural-networks]] — the GNN framework underlying most kinematic graph policies
- [[urma-one-policy-to-run-them-all]] / [[multi-embodiment-locomotion-urmav2]] — morphology-agnostic (shared across many embodiments)
- Transformer over body parts — attention replaces graph connectivity; URMA, BeyondMimic use this pattern

## Key Papers

- [[nervenet]] — founding paper; GNN policy on robot kinematic graph; transfer learning (ICLR 2018)
- [[urma-one-policy-to-run-them-all]] — multi-embodiment locomotion with morphology-agnostic encoders
- [[multi-embodiment-locomotion-urmav2]] — URMAv2 with extreme embodiment randomization
- [[geometry-aware-rl-hepi]] — equivariant graph policy for manipulation RL (ICLR 2025)
- [[subequivariant-graph-rl-3d]] — subequivariant graph policy for 3D locomotion RL (ICML 2023)
- [[kinematics-flow-multi-embodiment-grasping]] — equivariant flow policy exploiting gripper kinematic graph

## Key Entities

- [[humanoidbench-benchmark]] — the benchmark for evaluating humanoid policies

## Open Questions

- Does graph structure help enough on high-DOF humanoid tasks (54 joints) to justify the added complexity vs. MLP?
- What is the optimal graph topology for a humanoid: tree (kinematic chain), fully connected, or augmented with virtual nodes?
- Does equivariance add value beyond graph structure alone for locomotion?
- How does performance compare between Transformer-over-joints and GNN-over-kinematic-graph?

## Contradictions

- NerveNet shows graph policies are competitive with MLPs on standard tasks but better on transfer tasks. URMA also shows competitive locomotion performance. However, HEPi explicitly shows that equivariant graph policies beat both Transformer and non-equivariant graph policies on manipulation. The comparison between these approaches at humanoid scale is an open question.
