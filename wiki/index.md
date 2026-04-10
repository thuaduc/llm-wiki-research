---
type: index
date_updated: 2026-04-10
---

# Wiki Index

Master catalog of all wiki pages. Updated on every ingest, query, and lint pass.
One entry per page. Sorted alphabetically within each section.

---

## Papers

- [[beyond-mimic]] — BeyondMimic: motion tracking + diffusion distillation for versatile humanoid control; real hardware (2025, Liao et al.)
- [[continuity-of-rotation-representations]] — Proves quaternions/Euler angles are discontinuous; 6D representation is minimal continuous SO(3) rep (CVPR 2019, Zhou et al.)
- [[e-n-equivariant-graph-neural-networks]] — EGNNs: equivariant GNNs without spherical harmonics; simple, efficient, scalable to n-D (ICML 2021, Satorras et al.)
- [[fasttd3]] — FastTD3: fast off-policy TD3 for humanoid control; solves HumanoidBench locomotion in <3h on A100 (2025, Seo et al.)
- [[geodesic-trajectory-planning]] — Classical geodesic-based optimal trajectory planning for industrial robots on Riemannian manifolds (IJRA 2016)
- [[geometry-aware-rl-hepi]] — HEPi: heterogeneous equivariant policy for manipulation of varying/deformable objects; outperforms Transformers (ICLR 2025, Hoang et al.)
- [[graph-coupled-oscillator-networks]] — GraphCON: GNN framework from coupled oscillator ODEs; mitigates oversmoothing and gradient issues (ICML 2022)
- [[humanoidbench]] — HumanoidBench: 27-task simulated humanoid benchmark; SOTA RL fails; hierarchical RL with skills succeeds (2024, Sferrazza et al.)
- [[kinematics-flow-multi-embodiment-grasping]] — Equivariant flow-based grasp synthesis across diverse gripper types using kinematic structure (2024, Freiberg et al.)
- [[legged-locomotion-egocentric-vision]] — First end-to-end quadruped policy for stairs/gaps/stepping stones using egocentric depth camera; sim-to-real (CoRL 2022)
- [[mujoco-playground]] — MuJoCo Playground: open-source GPU robot learning framework; zero-shot sim-to-real on diverse platforms (2025, Zakka et al.)
- [[multi-embodiment-locomotion-urmav2]] — URMAv2: single policy for 50 robots with extreme embodiment randomization; zero-shot real-world transfer (2025, Bohlinger et al.)
- [[nervenet]] — NerveNet: first GNN policy on robot kinematic graph; better transfer than MLP across morphology variants (ICLR 2018, Wang et al.)
- [[neural-message-passing-mpnn]] — Founding MPNN paper: unifying framework for graph neural networks (ICML 2017, Gilmer et al.)
- [[perceptive-internal-model]] — PIM: elevation map-based perceptive policy for humanoid locomotion; continuous stair climbing on real robot (2024, Long et al.)
- [[ponita-fast-expressive-se-n]] — PONITA: efficient SE(n)-equivariant networks via group convolutions on position-orientation space (ICLR 2024, Bekkers et al.)
- [[se3-transformers]] — SE(3)-Transformers: equivariant self-attention for 3D point clouds and graphs (NeurIPS 2020, Fuchs et al.)
- [[simba-simplicity-bias]] — SimBa: simplicity bias architecture for scaling RL parameters; consistent gains with model size (ICLR 2025, Lee et al.)
- [[simbav2-hyperspherical-normalization]] — SimbaV2: hyperspherical normalization + distributional critic; SOTA on 57 continuous control tasks (2025, Lee et al.)
- [[subequivariant-graph-rl-3d]] — 3D-SGRL: subequivariant graph RL for full 3D morphology-agnostic locomotion (ICML 2023, Chen et al.)
- [[understanding-virtual-nodes]] — Theory of virtual nodes in MPNNs: oversquashing analysis; heterogeneous VN variant (ICLR 2025, Southern et al.)
- [[urma-one-policy-to-run-them-all]] — URMA: unified robot morphology architecture; single locomotion policy across diverse embodiments (2024, Bohlinger et al.)

## Concepts

- [[equivariant-neural-networks]] — Neural networks equivariant to geometric transformations (rotations, translations); key inductive bias for 3D robot learning
- [[humanoid-locomotion]] — Learning whole-body control for humanoid robots; central application domain of this research
- [[kinematic-graph-policies]] — Policies that explicitly encode robot kinematic graph structure; the core research question
- [[message-passing-neural-networks]] — MPNN framework: iterative neighborhood aggregation on graphs; foundation for GNN-based policies
- [[rotation-representation]] — How to encode 3D rotations for neural networks; 6D continuous representation preferred
- [[sim-to-real-transfer]] — Training in simulation, deploying on real robots; central challenge for humanoid RL

## Entities

- [[carmelo-sferrazza]] — Researcher (UC Berkeley); lead on HumanoidBench, co-author FastTD3 and MuJoCo Playground
- [[fasttd3-algorithm]] — FastTD3 RL algorithm; training algorithm used in this research project
- [[humanoidbench-benchmark]] — HumanoidBench; 27-task humanoid benchmark; primary evaluation environment for this project
- [[max-welling]] — Researcher (UvA); senior author on EGNN and SE(3)-Transformer
- [[mujoco-playground-framework]] — MuJoCo Playground; GPU robot learning framework for sim-to-real
- [[pieter-abbeel]] — Researcher (UC Berkeley); senior author on HumanoidBench, FastTD3, MuJoCo Playground

## Syntheses

<!-- entries added here when synthesis pages are created -->
