---
type: paper
title: "BeyondMimic: From Motion Tracking to Versatile Humanoid Control via Guided Diffusion"
authors: ["Liao, Qiayuan", "Truong, Takara E.", "Huang, Xiaoyu", "Tevet, Guy", "Sreenath, Koushil", "Liu, C. Karen"]
year: 2025
venue: "preprint / arXiv:2508.08241"
url: "https://beyondmimic.github.io/"
raw_file: "raw/beyond mimic.pdf"
date_ingested: 2026-04-10
tags: [humanoid-locomotion, motion-imitation, diffusion, sim-to-real, motion-capture]
key_concepts: [humanoid-locomotion, sim-to-real-transfer]
key_entities: []
status: complete
---

## Summary

BeyondMimic addresses two missing capabilities in learning-from-motion-capture approaches for humanoid control: (1) a **high-quality motion tracking framework** that faithfully converts large-scale kinematic references into robust, dynamic behaviors; and (2) a **diffusion-based distillation** that composes motion primitives for zero-shot task-specific control at test time.

The framework trains motion tracking policies (π₁, π₂, π₃) for diverse skills (jumping spins, sprinting, cartwheels) with state-of-the-art motion quality. These are then distilled offline into a **state-action diffusion model**. At test time, simple cost functions (desired yaw velocity, waypoint, obstacle position) guide the diffusion sampling, enabling zero-shot generalization to navigation, joystick teleoperation, and obstacle avoidance — without any task-specific training.

Deployed on hardware. UC Berkeley + Stanford collaboration.

## Key Contributions

- High-quality motion tracking pipeline for extremely dynamic skills (cartwheels, jumping spins)
- Offline distillation into a state-action diffusion model (composable motion primitives)
- Zero-shot task control at test time via guidance (cost functions steer diffusion sampling)
- Real hardware deployment: waypoint navigation, joystick control, obstacle avoidance
- Bridges sim-to-real motion tracking and flexible motion primitive synthesis

## Methods

Phase 1: RL motion tracking policies (one per skill category) trained in MuJoCo. Phase 2: offline distillation — rollout tracking policies, collect state-action pairs, train a diffusion model over them. Inference: diffusion sampling guided by task cost function (no task-specific training needed).

## Results

- State-of-the-art motion quality on jumping spins, sprinting, cartwheels
- Zero-shot deployment: waypoint navigation, joystick, obstacle avoidance on hardware
- Avoids over-randomization artifacts that degrade motion quality in prior methods

## Limitations

- Requires diverse high-quality motion capture data
- Diffusion inference is slower than direct policy networks
- Generalization to truly novel motions not in the training distribution is unclear

## Connections

- [[humanoid-locomotion]] — demonstrates state-of-the-art whole-body control with motion priors
- [[sim-to-real-transfer]] — full pipeline from sim training to real hardware
- [[humanoidbench]] — different evaluation setting but related task space (walk, run, etc.)

## Quotes

> "Moving beyond simply mimicking existing motions, we further introduce a unified diffusion policy that enables zero-shot task-specific control at test time using simple cost functions." (Abstract)
