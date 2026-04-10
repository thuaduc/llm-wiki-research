---
type: paper
title: "Subequivariant Graph Reinforcement Learning in 3D Environments"
authors: ["Chen, Runfa", "Han, Jiaqi", "Sun, Fuchun", "Huang, Wenbing"]
year: 2023
venue: "ICML 2023"
url: "https://alpc91.github.io/SGRL/"
raw_file: "raw/subequivariant.pdf"
date_ingested: 2026-04-10
tags: [equivariance, graph-neural-networks, reinforcement-learning, locomotion, morphology-agnostic]
key_concepts: [equivariant-neural-networks, kinematic-graph-policies]
key_entities: []
status: complete
---

## Summary

This paper introduces **3D-SGRL (Subequivariant Graph RL in 3D)**, a framework for morphology-agnostic RL where agents have full 3D degrees of freedom (unlike prior work restricted to 2D planar locomotion). The key contribution is injecting **subequivariance** into the policy and Q-function — a weaker form of equivariance that accounts for the fact that a locomoting agent has a preferred vertical direction (gravity), breaking full SO(3) symmetry while retaining horizontal equivariance.

The technical core is the **SubEquivariant Transformer (SET)**, which performs equivariant message passing on the agent's morphological graph. Evaluated on new 3D locomotion benchmarks where agents start from arbitrary configurations and must navigate in any direction.

## Key Contributions

- **3D-SGRL**: new morphology-agnostic RL setup allowing full 3D DOF locomotion
- **Subequivariance**: weaker than full equivariance; respects the gravity-induced asymmetry of locomotion
- **SET (SubEquivariant Transformer)**: equivariant message passing network for policy and Q-function
- New challenging 3D benchmarks for multi-task and zero-shot transfer
- Consistently outperforms GNN and Transformer baselines across single-task, multi-task, zero-shot

## Methods

Agent modeled as a morphological graph (joints as nodes, physical connections as edges). SET performs subequivariant message passing: equivariant in the horizontal plane, invariant in the vertical direction. Q-function also uses SET for consistent geometric reasoning. Standard RL training (SAC-based).

## Results

- Significantly outperforms NerveNet, Transformer-based policies, and non-equivariant GNNs
- Strong on multi-task and zero-shot generalization to unseen morphologies
- 3D benchmarks are substantially harder than 2D predecessors

## Limitations

- Subequivariance is a hand-specified inductive bias; may not generalize to all environments
- Evaluated on simpler ant/cheetah morphologies, not full humanoid
- Not tested on HumanoidBench or similar high-DoF settings

## Connections

- [[equivariant-neural-networks]] — uses subequivariance, a constrained form of equivariance
- [[kinematic-graph-policies]] — extends morphology-aware RL with geometric structure
- [[nervenet]] — foundational morphology-aware RL paper that this builds on
- [[geometry-aware-rl-hepi]] — parallel work applying equivariance to manipulation RL
- [[urma-one-policy-to-run-them-all]] — parallel work on multi-embodiment locomotion without equivariance

## Quotes

> "We propose to inject geometric symmetry, i.e., subequivariance, into the modeling of the policy and Q-function such that the policy can generalize to all directions, improving exploration efficiency." (Abstract)
