---
type: paper
title: "Learning Humanoid Locomotion with Perceptive Internal Model"
authors: ["Long, Junfeng", "Ren, Junli", "Shi, Moji", "Wang, Zirui", "Huang, Tao", "Luo, Ping", "Pang, Jiangmiao"]
year: 2024
venue: "preprint / Shanghai AI Laboratory"
url: "https://junfeng-long.github.io/PIM/"
raw_file: "raw/PIM.pdf"
date_ingested: 2026-04-10
tags: [humanoid-locomotion, perception, elevation-map, sim-to-real, internal-model]
key_concepts: [humanoid-locomotion, sim-to-real-transfer]
key_entities: []
status: complete
---

## Summary

PIM (Perceptive Internal Model) enables humanoid robots to locomote over challenging terrain — including continuous stair climbing — by incorporating elevation maps as additional observations. It is built on top of HIM (Hybrid Internal Model), which uses batch-level contrastive learning to optimize implicit latent representations of robot state.

The key design choice: instead of encoding raw depth images or point clouds, PIM uses **elevation maps** (structured height grids centered on the robot, updated with odometry). These are more robust to sensor noise and camera motion, and avoid the domain gap between simulated and real depth images. During simulation, ground-truth terrain heights are queried directly (no rendering overhead). During inference, heights are sampled from a LiDAR/RGB-D elevation map.

Training completes in ~3 hours on an RTX 4090 GPU. The method generalizes across humanoid robot types and diverse indoor/outdoor terrain.

## Key Contributions

- PIM: elevation map-based perceptive policy for humanoid locomotion, built on HIM
- Avoids depth image rendering in simulation (no overhead, no sim-to-real gap for depth)
- Supports continuous stair climbing on a real humanoid robot
- Trains in 3h on RTX 4090; generalizes across humanoid types and sensor configurations

## Methods

HIM base: batch-level contrastive learning for implicit velocity + latent state. PIM adds: elevation map (ground-truth heights in sim; LiDAR/RGB-D height map on robot). Heights are queried/sampled at positions surrounding the robot. Single-stage training, no distillation needed.

## Results

- Continuous stair climbing demonstrated on real humanoid
- Handles various indoor/outdoor terrains and sensor configurations (LiDAR, RGB-D)
- 3h training on RTX 4090

## Limitations

- Elevation map requires LiDAR or RGB-D sensor and odometry
- Elevation map is a structured representation; doesn't capture all scene features
- Focused on locomotion; manipulation not addressed

## Connections

- [[humanoid-locomotion]] — directly extends blind locomotion to terrain-aware
- [[legged-locomotion-egocentric-vision]] — related approach on quadruped using egocentric depth
- [[sim-to-real-transfer]] — careful design avoids depth sim-to-real gap
- [[humanoidbench]] — related benchmark (though PIM uses a different humanoid)

## Quotes

> "Unlike previous methods that directly encode depth maps or raw point clouds, our approach allows the robot to perceive the terrain beneath its feet clearly and is less affected by camera movement or noise." (Abstract)
