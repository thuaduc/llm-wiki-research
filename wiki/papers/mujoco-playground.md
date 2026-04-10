---
type: paper
title: "MuJoCo Playground"
authors: ["Zakka, Kevin", "Tabanpour, Baruch", "Liao, Qiayuan", "Haiderbhai, Mustafa", "Holt, Samuel", "Luo, Jing Yuan", "Allshire, Arthur", "Frey, Erik", "Sreenath, Koushil", "Kahrs, Lueder A.", "Sferrazza, Carmelo", "Tassa, Yuval", "Abbeel, Pieter"]
year: 2025
venue: "preprint / arXiv:2502.08844"
url: "https://arxiv.org/abs/2502.08844"
raw_file: "raw/2502.08844v1.pdf"
date_ingested: 2026-04-10
tags: [simulation, robot-learning, sim-to-real, mujoco, gpu-simulation, framework]
key_concepts: [sim-to-real-transfer, humanoid-locomotion]
key_entities: [mujoco-playground-framework, pieter-abbeel, carmelo-sferrazza]
status: complete
---

## Summary

MuJoCo Playground is a fully open-source robot learning framework built on MJX (MuJoCo XLA — the JAX-based GPU-accelerated branch of MuJoCo). It is designed to streamline simulation, training, and sim-to-real transfer, allowing researchers to train policies in minutes on a single GPU.

The framework supports diverse platforms: quadrupeds, humanoids, dexterous hands, and robot arms. Key innovation is an integrated stack: GPU physics engine (MJX) + batch renderer (Madrona) + training environments, all staying on-device to maximize GPU throughput. Achieves zero-shot sim-to-real transfer from both state and pixel observations across multiple real robot platforms (Berkeley Humanoid, Unitree Go1, G1, LEAP hand, Franka Arm).

## Key Contributions

- Unified open-source framework: `pip install playground` → train in minutes on single GPU
- GPU-native simulation via MJX (JAX); on-device batch rendering via Madrona
- Zero-shot sim-to-real transfer demonstrated on diverse robot platforms from both state and pixel inputs
- Accelerates the iterative reward design loop (time-to-robot)

## Methods

MJX (JAX-based MuJoCo) for physics; Madrona renderer for pixel observations; JAX-based RL training (on-policy and off-policy). Domain randomization for sim-to-real robustness.

## Results

- Policies trained in minutes vs. days/hours with CPU-based simulation
- Zero-shot sim-to-real: Berkeley Humanoid, Unitree Go1/G1, LEAP hand, Franka all demonstrated
- FastTD3 uses MuJoCo Playground for its real-robot deployment (Booster T1)

## Limitations

- MJX is JAX-based: different ecosystem from PyTorch-heavy pipelines
- On-device rendering via Madrona is an additional dependency
- Some tasks/robots not yet supported vs. IsaacGym/IsaacLab

## Connections

- [[fasttd3]] — uses MuJoCo Playground for real-robot deployment
- [[humanoidbench]] — complementary benchmark; different from Playground's focus
- [[sim-to-real-transfer]] — core motivation of the framework
- [[humanoid-locomotion]] — primary application domain

## Quotes

> "Locomotion and manipulation tasks which previously required days of training on multi-host setups, can now be solved within minutes or hours on a single GPU." (Introduction)
