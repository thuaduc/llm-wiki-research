---
type: paper
title: "On the Continuity of Rotation Representations in Neural Networks"
authors: ["Zhou, Yi", "Barnes, Connelly", "Lu, Jingwan", "Yang, Jimei", "Li, Hao"]
year: 2019
venue: "CVPR 2019"
url: "https://arxiv.org/abs/1812.07035"
raw_file: "raw/6d.pdf"
date_ingested: 2026-04-10
tags: [rotation-representation, 3d-learning, kinematics, continuous-representation]
key_concepts: [rotation-representation]
key_entities: []
status: complete
---

## Summary

This paper addresses a fundamental problem in learning 3D rotations with neural networks: popular representations like quaternions and Euler angles are topologically discontinuous in 4D or fewer real Euclidean dimensions, making them difficult for networks to regress. The paper formalizes the notion of "continuity of representation" — whether a representation function is continuous in the topological sense — and proves that for 3D rotations (SO(3)), all representations in 4 or fewer real dimensions are discontinuous.

The practical conclusion is that **6D and 5D representations are the minimal continuous representations for 3D rotations**. The 6D representation uses the first two columns of the rotation matrix (6 numbers), from which the full rotation matrix can be recovered via Gram-Schmidt orthogonalization. The 5D representation further reduces dimensionality by exploiting an additional degree of freedom.

Empirically, the 6D representation consistently outperforms quaternions, Euler angles, and axis-angle representations on rotation regression tasks in graphics and vision.

## Key Contributions

- Formal definition of continuity for rotation representations in neural networks, grounded in topology
- Proof that quaternions and Euler angles are discontinuous for 3D rotation regression
- Construction of continuous 6D and 5D representations for SO(3) and generalization to SO(n)
- Empirical validation on: autoencoder sanity test, 3D point cloud rotation estimation, inverse kinematics for 3D poses

## Methods

The 6D representation extracts two orthonormal vectors from a rotation matrix. Any predicted 6D vector can be mapped back to a valid rotation via Gram-Schmidt. The representation is continuous because SO(3) embeds continuously into R6.

## Results

- 6D and 5D representations consistently outperform quaternion, Euler angle, and axis-angle representations across all evaluated tasks
- Largest improvements on tasks requiring full SO(3) coverage (not limited to small rotation angles)

## Limitations

- Focused on rotation regression in graphics/vision; applicability to robot joint angle control (where angles may be bounded) is less clear
- 6D representation is larger than quaternion (6 vs 4 numbers), adding minor overhead

## Connections

- [[rotation-representation]] — core concept this paper addresses
- [[equivariant-neural-networks]] — related: both deal with geometric structure in neural networks
- [[kinematic-graph-policies]] — robot policies often need to predict joint rotations; this representation matters for output parameterization

## Quotes

> "For 3D rotations, all representations are discontinuous in the real Euclidean spaces of four or fewer dimensions. Thus, widely used representations such as quaternions and Euler angles are discontinuous and difficult for neural networks to learn." (Abstract)
