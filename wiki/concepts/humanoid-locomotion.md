---
type: concept
title: "Humanoid Locomotion"
aliases: ["whole-body control", "humanoid control", "bipedal locomotion", "humanoid RL"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [humanoid-robotics, locomotion, reinforcement-learning, simulation, whole-body-control]
source_count: 8
---

## Definition

Humanoid locomotion refers to the control of bipedal, human-shaped robots to perform locomotion tasks (walking, running, climbing stairs, etc.) and whole-body manipulation tasks. It is substantially harder than quadruped locomotion due to higher degrees of freedom (typically 30-60 DoF), inherent instability (narrow support polygon), and the need to coordinate legs and arms simultaneously.

## Background

Humanoid robots (Boston Dynamics Atlas, Tesla Optimus, Unitree H1/G1, Booster T1) have advanced rapidly in hardware. Learning controllers for these robots is now a major research direction, with simulation-based RL (using MuJoCo, IsaacGym) as the dominant training paradigm.

Key challenge: hardware is expensive and unsafe for RL, so simulation is essential. The sim-to-real gap is harder to bridge for humanoids (higher DOF, more complex contact) than for quadrupeds.

## Key Ideas

- **Flat RL challenges**: SOTA RL algorithms (SAC, PPO, TD-MPC2) fail on most HumanoidBench tasks after 48h training. FastTD3 solves locomotion tasks in <3h on A100, but manipulation remains hard.
- **Hierarchical approach**: pre-train low-level skills (walk, reach), then train high-level task policy that commands skills. Substantially better than flat RL on HumanoidBench manipulation.
- **Motion imitation**: learn tracking policies from motion-capture data, then compose via distillation (BeyondMimic). Achieves highly dynamic skills (cartwheels, jumps) with good sim-to-real quality.
- **Perceptive policies**: blind policies (proprioception only) can handle flat/mildly uneven terrain. Challenging terrain (stairs, gaps) requires elevation maps or depth cameras.
- **Architecture bottleneck**: current approaches use flat MLP policies. The hypothesis of this research is that **kinematic graph structure** could improve sample efficiency and generalization.

### Key Benchmarks

| Benchmark | Robot | Tasks | Notes |
|-----------|-------|-------|-------|
| **HumanoidBench** | Unitree H1 + dexterous hands | 27 (15 manipulation + 12 locomotion) | Standard benchmark for this research |
| MuJoCo Playground | Berkeley Humanoid, Unitree G1, etc. | Various | Designed for sim-to-real |
| IsaacLab | Various humanoids | 6+ tasks evaluated by FastTD3 | GPU-based |

## Variants and Related Concepts

- [[sim-to-real-transfer]] — essential for all humanoid RL research
- [[kinematic-graph-policies]] — the architecture research question central to this wiki
- Quadruped locomotion — simpler sibling problem; methods often transfer

## Key Papers

- [[humanoidbench]] — primary benchmark (ICRA 2024)
- [[fasttd3]] — fastest current solver for HumanoidBench locomotion
- [[mujoco-playground]] — sim-to-real framework for diverse humanoids
- [[perceptive-internal-model]] — perceptive humanoid locomotion on real hardware
- [[beyond-mimic]] — dynamic motion primitives from motion capture, real deployment
- [[legged-locomotion-egocentric-vision]] — quadruped with vision (methods applicable to humanoid)
- [[simba-simplicity-bias]] / [[simbav2-hyperspherical-normalization]] — RL architectures evaluated on HumanoidBench

## Key Entities

- [[humanoidbench-benchmark]] — the benchmark
- [[fasttd3-algorithm]] — the training algorithm used in this project
- [[pieter-abbeel]] — senior author on HumanoidBench, FastTD3, MuJoCo Playground
- [[carmelo-sferrazza]] — lead author on HumanoidBench and co-author on FastTD3

## Open Questions

- Can kinematic graph-based policies (GNN or Transformer over joints) learn faster than flat MLPs on HumanoidBench?
- Does graph structure help manipulation tasks (where coordination across body is more complex) more than locomotion tasks?
- What is the right graph topology for the Unitree H1: full kinematic tree, or augmented with cross-body edges?
- Does equivariance help for humanoid locomotion given gravity asymmetry?

## Contradictions

- FastTD3 claims to be the fastest solver and first off-policy sim-to-real for full-size humanoid. SimbaV2 claims SOTA on 57 continuous control tasks including HumanoidBench. Direct comparison at fixed wall-clock budget favors FastTD3 on HumanoidBench locomotion (per FastTD3 paper), but both make strong claims and are evaluated under different conditions.
