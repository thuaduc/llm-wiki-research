---
type: entity
title: "MuJoCo Playground"
entity_kind: tool
aliases: ["Playground", "MJX Playground"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [simulation, mujoco, gpu, robot-learning, framework]
affiliation: "UC Berkeley / Google DeepMind"
active_years: "2025–present"
---

## Overview

MuJoCo Playground is an open-source robot learning framework built on MJX (JAX-based GPU MuJoCo). Designed for rapid iteration and sim-to-real deployment. Supports diverse robot platforms.

## Key Contributions

- GPU-native simulation; train in minutes on single GPU
- Zero-shot sim-to-real demonstrated on Berkeley Humanoid, Unitree robots, LEAP hand, Franka
- Used by FastTD3 for its real-robot deployment experiment

## Connections

- [[pieter-abbeel]] / [[carmelo-sferrazza]] — co-creators (with Google DeepMind team)
- [[fasttd3-algorithm]] — uses Playground for real-robot deployment
- [[mujoco-playground]] — paper describing the framework
