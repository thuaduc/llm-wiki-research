---
type: paper
title: "FastTD3: Simple, Fast, and Capable Reinforcement Learning for Humanoid Control"
authors: ["Seo, Younggyo", "Sferrazza, Carmelo", "Geng, Haoran", "Nauman, Michal", "Yin, Zhao-Heng", "Abbeel, Pieter"]
year: 2025
venue: "preprint / arXiv:2505.22642"
url: "https://arxiv.org/abs/2505.22642"
raw_file: "raw/fasttd3.pdf"
date_ingested: 2026-04-10
tags: [reinforcement-learning, humanoid-robotics, td3, off-policy, benchmark]
key_concepts: [humanoid-locomotion, sim-to-real-transfer]
key_entities: [fasttd3-algorithm, pieter-abbeel, carmelo-sferrazza, humanoidbench-benchmark]
status: complete
---

## Summary

FastTD3 is a fast, off-policy RL algorithm designed for humanoid control. The recipe is simple: TD3 with four key modifications — (1) parallel simulation for data collection, (2) large-batch updates, (3) a distributional critic, and (4) carefully tuned hyperparameters. Despite its simplicity, it achieves dramatic speedups over prior methods.

FastTD3 **solves a range of HumanoidBench locomotion tasks in under 3 hours on a single A100 GPU**, compared to 48+ hours for previous methods. It also represents, per the authors' claim, the first documented successful deployment of an off-policy RL policy on a full-size humanoid robot in the real world (Booster T1 robot, via MuJoCo Playground simulation).

This is the training algorithm used in the research project that this wiki supports.

## Key Contributions

- Simple, reproducible off-policy RL recipe for humanoid control
- ~16× speedup over SAC and PPO on HumanoidBench
- First off-policy RL policy successfully deployed on a full-size humanoid robot (Booster T1)
- Lightweight, open-source implementation: https://younggyo.me/fast_td3
- Validated on HumanoidBench, IsaacLab, and MuJoCo Playground

## Methods

TD3 base with:
- Parallel simulation (many environments simultaneously)
- Large-batch gradient updates
- Distributional critic (C51-style) for more stable value estimation
- Carefully tuned hyperparameters (actor/critic LR, update frequency, etc.)

## Results

- Solves most HumanoidBench locomotion tasks in <3h on A100 (vs. 48h+ for SAC/PPO)
- Outperforms SimbaV2, TD-MPC2 on normalized HumanoidBench return within same wall-clock budget
- Successful real-world deployment on Booster T1 humanoid via MuJoCo Playground training

## Limitations

- Still struggles on manipulation tasks in HumanoidBench (not just locomotion)
- Requires careful hyperparameter tuning; "simple recipe" still has several non-obvious choices
- Distributed critic adds some complexity vs. vanilla TD3

## Connections

- [[humanoidbench]] — primary benchmark used for evaluation
- [[mujoco-playground]] — simulation framework used for real-robot transfer experiment
- [[humanoid-locomotion]] — core application domain
- [[sim-to-real-transfer]] — first documented off-policy sim-to-real for full-size humanoid
- [[simbav2-hyperspherical-normalization]] — compared against as a competing architecture
- [[simba-simplicity-bias]] — predecessor architecture (SimBa) also compared

## Quotes

> "FastTD3 solves a range of HumanoidBench tasks in under 3 hours on a single A100 GPU, while remaining stable during training." (Abstract)
> "This represents, to the best of our knowledge, the first documented instance of a successful deployment of an off-policy RL policy on a full-size humanoid robot in the real world." (Figure 1 caption)
