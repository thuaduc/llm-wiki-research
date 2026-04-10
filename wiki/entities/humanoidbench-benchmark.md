---
type: entity
title: "HumanoidBench"
entity_kind: dataset
aliases: ["HumanoidBench benchmark"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [benchmark, humanoid-robotics, simulation, mujoco]
affiliation: "UC Berkeley"
active_years: "2024–present"
---

## Overview

HumanoidBench is the primary benchmark for this research project. It provides 27 simulated whole-body control tasks (15 manipulation + 12 locomotion) for a Unitree H1 humanoid robot with optional dexterous hands, in MuJoCo. Open-source: https://humanoid-bench.github.io.

## Key Contributions

- 27 diverse tasks spanning locomotion and manipulation
- Unitree H1 humanoid body (54 DoF with hands)
- Standard evaluation metrics and task target returns
- Evidence that flat RL fails; hierarchical methods with pre-trained skills succeed

## Connections

- [[pieter-abbeel]] / [[carmelo-sferrazza]] — creators
- [[fasttd3-algorithm]] — fastest current solver on locomotion tasks
- [[humanoid-locomotion]] — the primary application concept

## Notes

Target returns per task defined in the project guide (walk: 700, run: 700, cabinet: 2500, etc.). The benchmark is used as the primary evaluation environment for this research project.
