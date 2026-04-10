---
type: paper
title: "Towards a Multi-Embodiment Grasping Agent"
authors: ["Freiberg, Roman", "Qualmann, Alexander", "Vien, Ngo Anh", "Neumann, Gerhard"]
year: 2024
venue: "preprint / Bosch Corporate Research & KIT"
url: ""
raw_file: "raw/KinematicsFlow.pdf"
date_ingested: 2026-04-10
tags: [grasping, multi-embodiment, equivariance, flow-based, dexterous-hands, robotics]
key_concepts: [equivariant-neural-networks, kinematic-graph-policies]
key_entities: []
status: complete
---

## Summary

This paper introduces an equivariant, flow-based grasp synthesis architecture that handles multiple gripper types with variable degrees of freedom using a single model. The method exploits the gripper's kinematic model (structure) and scene geometry to synthesize grasps — without requiring large-scale data.

Key contributions: all modules implemented in JAX for batching over scenes, grippers, and grasps simultaneously; equivariance enforced throughout; dataset of 25k scenes and 20M grasps across 5 gripper types (including Allegro and ShadowHand humanoid hands, and parallel jaw grippers). The kinematic structure of each gripper is used explicitly rather than learned implicitly.

Closely related to HEPi and KinematicsFlow-style approaches for exploiting kinematic graph structure.

## Key Contributions

- Equivariant flow-based grasp synthesis for diverse gripper types (humanoid hands + parallel jaw)
- Full JAX implementation: batching over scenes, grippers, grasps in single update step
- Dataset: 25k scenes, 20M grasps for 5 gripper types (open-source)
- Explicit use of kinematic models; deduces all info from gripper + scene geometry

## Methods

Continuous normalizing flows (CNFs) with equivariance. Kinematic models of grippers explicitly provided (not learned). Equivariance to SE(3) via equivariant network layers. JAX for parallelism. Dataset generated with single-object and full-scene grasp generation scripts.

## Results

- Performance on par with SOTA in single- and multi-gripper grasp generation
- Faster inference than prior approaches due to JAX batching
- Successfully handles grippers with different DoFs (rotary and prismatic joints)

## Limitations

- Offline grasp synthesis (not RL); doesn't close the loop with policy execution
- 25k scenes may not cover all real-world grasp diversity
- No real-robot deployment results reported

## Connections

- [[equivariant-neural-networks]] — uses SE(3) equivariance throughout
- [[kinematic-graph-policies]] — explicitly uses gripper kinematic graph as model structure
- [[geometry-aware-rl-hepi]] — related: HEPi uses equivariant GNNs for manipulation RL
- [[urma-one-policy-to-run-them-all]] — related: morphology-agnostic locomotion vs. grasping

## Quotes

> "Our data-efficient, flow-based, equivariant grasp synthesis architecture can handle different gripper types with variable degrees of freedom and successfully exploit the underlying kinematic model, deducing all necessary information solely from the gripper and scene geometry." (Abstract)
