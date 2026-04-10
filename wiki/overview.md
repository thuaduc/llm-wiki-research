---
type: overview
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [humanoid-locomotion, graph-neural-networks, equivariance, reinforcement-learning]
---

# Research Overview

This page tracks the evolving research focus, working thesis, and open questions for this wiki.
Update this page during ingest when a source shifts or reinforces the thesis.

---

## Research Focus

<!-- Describe the domain and scope of this wiki. What are you studying? -->

Simulation-based reinforcement learning for humanoid whole-body control, with a focus on **topology-aware policy architectures** that exploit the robot's kinematic graph structure. The benchmark platform is HumanoidBench (27 tasks, Unitree H1, MuJoCo); the training algorithm is FastTD3.

---

## Working Thesis

Flat MLP policies that process robot observations as unstructured vectors impose an inductive bias mismatch for articulated robots, whose bodies have well-defined graph structure. **Kinematic graph-based policies** — which propagate information along the physical connectivity of the robot before predicting actions — should learn faster and generalize better. Whether adding **geometric equivariance** (SE(3)/subequivariance) on top of graph structure provides further benefit at humanoid scale is an open question.

---

## Key Themes

- Graph neural networks as policy networks for articulated robots (NerveNet, URMA, HEPi, Subequivariant RL)
- Equivariant networks for geometric structure in robot control (EGNN, SE(3)-Transformer, PONITA, HEPi)
- Simulation-based training and sim-to-real transfer for humanoid locomotion
- Sample efficiency and generalization as the primary evaluation axes
- Multi-embodiment generalization as a test of structural understanding (URMA, URMAv2, NerveNet)

---

## Open Questions

- Does kinematic graph structure improve sample efficiency on HumanoidBench compared to MLP?
- Does equivariance (SE(3) or subequivariant) add value beyond graph structure alone for locomotion?
- What graph topology is best for the Unitree H1: pure kinematic tree, augmented with virtual nodes, or attention-based?
- Do graph-based policies improve on manipulation tasks (harder coordination) more than locomotion?
- How does oversmoothing/oversquashing affect deep GNN policies on long kinematic chains?

---

## Reading Priority

- Papers on Transformer-over-joints architectures for robot control
- Papers directly comparing Transformer vs. GNN policies on MuJoCo locomotion tasks
- Papers on graph topology design for robot bodies (virtual nodes, rewiring)

---

## Milestones

<!-- Notable moments in the evolution of this wiki. -->

- **2026-04-10** — Wiki initialized.
