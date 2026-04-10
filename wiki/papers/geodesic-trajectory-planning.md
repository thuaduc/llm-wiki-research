---
type: paper
title: "Optimal Trajectory Planning of Industrial Robots using Geodesic"
authors: ["Sahu, Pradip Kumar", "Jena, Amit", "Sujan, Chowdary", "Biswal, B.B.", "Pati, K.C."]
year: 2016
venue: "International Journal of Robotics and Automation (IJRA), Vol. 5, No. 3"
url: ""
raw_file: "raw/1016-5716-1-PB.pdf"
date_ingested: 2026-04-10
tags: [trajectory-planning, geodesic, riemannian-geometry, robot-kinematics]
key_concepts: [rotation-representation]
key_entities: []
status: complete
---

## Summary

This 2016 paper proposes using geodesics on Riemannian manifolds for optimal trajectory planning of industrial robot end-effectors. Rather than planning position and orientation separately (as classical polynomial interpolation does), the approach combines them into a unified Riemannian metric over the robot's workspace. Geodesics (shortest-path curves on this manifold) then give smooth, accurate, optimal trajectories.

Validated on a Kawasaki RS06L robot model via numerical simulation.

**Relevance to this research**: This is a relatively older, less central paper. Its connection to the main research thread is the idea that robot configuration space has Riemannian/manifold structure — a theme also present in continuous rotation representations (6D rotations) and equivariant networks. However, it does not directly address learning-based or RL approaches.

## Key Contributions

- Unified Riemannian metric combining position and orientation for robot workspace
- Geodesic-based optimal trajectory planning: smooth, accurate, minimal-path end-effector motion
- Validation on Kawasaki RS06L

## Methods

Riemannian metric assigned to SE(3) workspace. Geodesic equations derived for given initial conditions. Joint trajectories obtained from Cartesian geodesics via inverse kinematics. Numerical integration to solve geodesic equations.

## Results

- Smooth, accurate end-effector trajectories
- Confirmed optimal path lengths vs. standard polynomial interpolation

## Limitations

- Classical (non-learning) approach; no RL or neural networks
- Only industrial manipulator (fixed-base), not legged/humanoid robots
- 2016: predates modern sim-to-real and deep RL methods

## Connections

- [[rotation-representation]] — same underlying theme: robot configuration space as a manifold
- [[kinematic-graph-policies]] — classical vs. learning-based approaches to kinematic structure

## Quotes

> "Geodesic is a distance minimizing curve between any two points on a Riemannian manifold. A Riemannian metric has been assigned to the workspace by combining its position and orientation space together." (Abstract)
