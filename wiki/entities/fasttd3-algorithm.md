---
type: entity
title: "FastTD3"
entity_kind: tool
aliases: ["Fast TD3", "FastTD3 algorithm"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [reinforcement-learning, td3, off-policy, humanoid, algorithm]
affiliation: "UC Berkeley (BAIR)"
active_years: "2025–present"
---

## Overview

FastTD3 is the RL training algorithm used in this research project. An off-policy TD3 variant with parallel simulation, large-batch updates, and a distributional critic. Solves most HumanoidBench locomotion tasks in <3h on a single A100 GPU.

## Key Contributions

- Speeds up humanoid RL training ~16× vs. SAC/PPO
- First off-policy RL policy deployed on a full-size real humanoid (Booster T1)
- Lightweight open-source implementation: https://younggyo.me/fast_td3
- Used as the base training algorithm in this project's actor architecture experiments

## Connections

- [[pieter-abbeel]] / [[carmelo-sferrazza]] — from their group
- [[humanoidbench-benchmark]] — primary evaluation benchmark
- [[fasttd3]] — paper describing the algorithm

## Notes

This is the algorithm that the actor architecture experiments (MLP, Transformer, EGNN) are built on top of. Changes to the actor (policy network) while keeping FastTD3's training loop fixed is the key experimental design.
