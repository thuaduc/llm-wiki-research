---
type: paper
title: "HumanoidBench: Simulated Humanoid Benchmark for Whole-Body Locomotion and Manipulation"
authors: ["Sferrazza, Carmelo", "Huang, Dun-Ming", "Lin, Xingyu", "Lee, Youngwoon", "Abbeel, Pieter"]
year: 2024
venue: "ICRA 2024 / arXiv:2403.10506"
url: "https://arxiv.org/abs/2403.10506"
raw_file: "raw/humanoidbench.pdf"
date_ingested: 2026-04-10
tags: [benchmark, humanoid-robotics, simulation, reinforcement-learning, mujoco]
key_concepts: [humanoid-locomotion, sim-to-real-transfer]
key_entities: [humanoidbench-benchmark, pieter-abbeel, carmelo-sferrazza]
status: complete
---

## Summary

HumanoidBench is the first comprehensive simulated benchmark for humanoid robot whole-body control, featuring a humanoid robot with dexterous hands in MuJoCo. It includes 27 tasks: 15 whole-body manipulation tasks (shelf rearrangement, package unloading, cabinet opening, etc.) and 12 locomotion tasks (walk, run, hurdle, crawl, maze, etc.).

The benchmark uses the Unitree H1 humanoid robot (with optional dexterous hands) and is built on MuJoCo physics. It provides standardized evaluation metrics and supports both learning and model-based controllers. Key finding: **state-of-the-art RL algorithms (SAC, PPO, TD-MPC2) largely fail on most HumanoidBench tasks after 48 hours of training**, highlighting the gap between current RL capabilities and the demands of humanoid control.

A hierarchical RL approach — where a high-level policy commands pre-trained low-level skills (walking, reaching) — achieves substantially better performance, suggesting that skill reuse and task decomposition are critical for humanoid control at this complexity level.

## Key Contributions

- 27 diverse whole-body locomotion and manipulation tasks in MuJoCo
- Humanoid robot with dexterous hands (high-dimensional: 54 DoF)
- Standardized benchmark for comparing RL algorithms on humanoid tasks
- Evidence that flat RL algorithms fail; hierarchical approaches with pre-trained skills succeed
- Open-source code: https://humanoid-bench.github.io

## Methods

MuJoCo physics. Unitree H1 humanoid body + dexterous hands. State observations include proprioception, joint velocities, etc. Tasks defined by reward functions. Benchmarked: SAC, PPO, TD-MPC2, hierarchical RL with pre-trained walking/reaching primitives.

## Results

- SOTA flat RL: fails on most manipulation tasks, partial success on simple locomotion
- Hierarchical RL with pre-trained walking/reaching primitives: substantially better, especially on manipulation
- FastTD3 (follow-up work) solves many locomotion tasks in <3h; still struggles on manipulation

## Limitations

- Simulation only; no real-robot evaluation reported in this paper
- Task diversity is strong for locomotion but manipulation tasks require dexterous hands not present in the base H1 robot
- Reward functions hand-designed per task

## Connections

- [[fasttd3]] — follow-up work that significantly accelerates training on HumanoidBench tasks
- [[mujoco-playground]] — alternative simulation framework with similar goals
- [[humanoid-locomotion]] — HumanoidBench is the primary benchmark for this research
- [[sim-to-real-transfer]] — benchmark is simulation-only; real transfer is the next step
- [[beyond-mimic]] — uses HumanoidBench environment family

## Quotes

> "Our findings reveal that state-of-the-art reinforcement learning algorithms struggle with most tasks, whereas a hierarchical learning approach achieves superior performance when supported by robust low-level policies, such as walking or reaching." (Abstract)
