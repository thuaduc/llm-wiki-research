---
type: concept
title: "Sim-to-Real Transfer"
aliases: ["sim-to-real", "simulation to reality", "domain randomization", "zero-shot transfer"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [sim-to-real, domain-randomization, reinforcement-learning, robotics, transfer-learning]
source_count: 7
---

## Definition

Sim-to-real transfer is the process of training a policy in simulation and deploying it on a real robot without (or with minimal) additional training on hardware. The challenge is the **reality gap**: simulation physics, sensor models, actuator dynamics, and contact models differ from the real world in ways that cause policies to fail when transferred.

## Background

Physical training of robot policies is dangerous, expensive, and slow. Simulation enables massively parallel, safe, cheap data collection. The dream is to train entirely in simulation and deploy zero-shot on real hardware. Sim-to-real has become the dominant paradigm for robot locomotion and is now being extended to manipulation.

## Key Ideas

- **Domain Randomization (DR)**: randomize simulation parameters (mass, friction, joint stiffness, motor torques, etc.) so the real world is "just another sample" from the training distribution. The most widely used technique; risks over-randomization that degrades behavior quality.
- **Student-Teacher Learning**: a "teacher" policy trained with privileged simulation information (true terrain heights, exact dynamics) distills into a "student" that uses only real-world-available observations (proprioception, depth images).
- **Sim-to-real gap sources**: rigid body dynamics simplifications, contact discontinuities, sensor noise models, actuator delays, unmodeled flexibility, visual differences (for pixel-based policies).
- **GPU simulation** (MuJoCo Playground, IsaacGym): enables fast, massively parallel sim-to-real loops; dramatically reduces wall-clock training time.

### Techniques Used in Ingested Papers

| Technique | Papers |
|-----------|--------|
| Domain Randomization | [[legged-locomotion-egocentric-vision]], [[urma-one-policy-to-run-them-all]], [[multi-embodiment-locomotion-urmav2]] |
| Student-Teacher / Distillation | [[legged-locomotion-egocentric-vision]], [[beyond-mimic]] |
| Elevation map (avoids depth gap) | [[perceptive-internal-model]] |
| GPU simulation | [[mujoco-playground]], [[fasttd3]] |
| Embodiment Randomization | [[multi-embodiment-locomotion-urmav2]] |

## Variants and Related Concepts

- [[humanoid-locomotion]] — sim-to-real is essential for humanoid deployment
- [[kinematic-graph-policies]] — topology-aware policies may transfer better across morphologies

## Key Papers

- [[legged-locomotion-egocentric-vision]] — strong sim-to-real for quadruped with egocentric vision
- [[mujoco-playground]] — framework designed for sim-to-real; zero-shot on multiple platforms
- [[fasttd3]] — first off-policy RL policy on full-size humanoid in real world
- [[perceptive-internal-model]] — avoids depth sim-to-real gap via elevation maps
- [[beyond-mimic]] — sim-to-real for dynamic humanoid motions via diffusion distillation
- [[urma-one-policy-to-run-them-all]] — multi-embodiment sim-to-real zero-shot
- [[multi-embodiment-locomotion-urmav2]] — zero-shot to real humanoid with extreme embodiment randomization

## Open Questions

- What is the primary failure mode when deploying graph-based policies to real hardware vs. MLP policies?
- Does graph structure help or hurt sim-to-real transfer? (Better generalization to real dynamics, or harder to train robustly?)
- How much domain randomization is appropriate for humanoid locomotion vs. manipulation?

## Contradictions

- [[perceptive-internal-model]] avoids depth image rendering entirely to close the sim-to-real gap, while [[legged-locomotion-egocentric-vision]] uses distillation to bridge depth sim-to-real. Both work, but for different robot types and terrain challenges.
