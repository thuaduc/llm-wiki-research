---
type: paper
title: "Legged Locomotion in Challenging Terrains using Egocentric Vision"
authors: ["Agarwal, Ananye", "Kumar, Ashish", "Malik, Jitendra", "Pathak, Deepak"]
year: 2022
venue: "CoRL 2022"
url: "https://arxiv.org/abs/2211.07638"
raw_file: "raw/legged locomotion.pdf"
date_ingested: 2026-04-10
tags: [locomotion, vision, sim-to-real, quadruped, depth-camera, recurrent]
key_concepts: [sim-to-real-transfer, humanoid-locomotion]
key_entities: []
status: complete
---

## Summary

This paper presents the first end-to-end locomotion system that can traverse stairs, curbs, stepping stones, and gaps using a single front-facing depth camera — on a medium-sized A1 quadruped robot. The policy is trained purely in simulation (two-phase) and transfers directly to the real world.

The core technical insight is that **egocentric vision requires memory**: the camera only sees what's ahead; the robot must remember terrain information to place feet on terrain it saw 1-2 steps earlier but is now under its body (out of view). This is solved with a recurrent policy (GRU/LSTM) over recent egocentric depth images + proprioceptive state.

Two-phase training: (1) RL with a cheap, simplified depth image variant; (2) supervised distillation into the final policy using the real depth input. This avoids costly depth rendering during the main RL loop.

## Key Contributions

- First end-to-end policy for traversing stairs, curbs, stepping stones, and gaps on a real quadruped
- Egocentric depth camera only — no elevation maps, no SLAM, no GPS
- Two-phase training: cheap RL training + depth distillation
- Recurrent policy for short-term terrain memory
- Transfers to real world; robust to pushes, slippery surfaces, rocky terrain

## Methods

Phase 1: RL (PPO) with a cheap depth-image variant. Recurrent policy (LSTM/GRU) over recent depth images + proprioceptive state. Phase 2: supervised distillation into a policy using true depth images. Sim-to-real via domain randomization.

## Results

- Traverses stairs, curbs (up to 26cm), stepping stones, gaps
- Runs in real-time on A1 robot's onboard compute
- Robust to perturbations; generalizes to diverse indoor/outdoor environments

## Limitations

- Quadruped, not humanoid — fewer DOF, more inherently stable
- Depth camera required — proprioception alone insufficient for challenging terrain
- Two-phase training adds engineering complexity

## Connections

- [[sim-to-real-transfer]] — exemplary sim-to-real via domain randomization + distillation
- [[humanoid-locomotion]] — quadruped locomotion; directly relevant methods apply to humanoid challenge
- [[perceptive-internal-model]] — similar problem (perceptive locomotion) on humanoid robot

## Quotes

> "We present the first end-to-end locomotion system capable of traversing stairs, curbs, stepping stones, and gaps." (Abstract)
