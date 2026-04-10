---
type: concept
title: "Rotation Representation"
aliases: ["rotation encoding", "SO(3) representation", "joint angle representation"]
date_created: 2026-04-10
date_updated: 2026-04-10
tags: [rotation, so3, kinematics, neural-networks, continuous-representation]
source_count: 2
---

## Definition

How 3D rotations are numerically represented when used as inputs to or outputs of neural networks. The choice matters because neural networks approximate continuous functions more easily when the representation is topologically continuous — a discontinuous representation introduces hard-to-learn "seams" in the mapping.

## Background

Common representations and their properties:
- **Euler angles** (3D): intuitive, but have gimbal lock and are topologically discontinuous
- **Axis-angle** (3D/4D): also discontinuous for full SO(3)
- **Quaternions** (4D): discontinuous (double-cover: q and -q represent the same rotation; discontinuity at the sphere boundary)
- **Rotation matrix** (9D): continuous, but constrained (must be orthonormal) — wasteful parameterization
- **6D representation** (Zhou et al.): first two columns of rotation matrix; continuous; recovered via Gram-Schmidt. **Minimal continuous representation for 3D rotations.**
- **5D representation**: slightly more compact continuous option

## Key Ideas

- Zhou et al. (2019) prove that for SO(3), all representations in 4 or fewer real dimensions are topologically discontinuous. Quaternions and Euler angles fall into this category.
- **6D is the minimum continuous representation** for 3D rotations. It consistently outperforms 4D representations on rotation regression tasks.
- For robot joint angles bounded to a range (e.g., ±π), the continuity argument is less critical (no need to traverse the full SO(3)), but 6D still avoids numerical discontinuities at boundaries.
- **Geodesic trajectory planning** ([[geodesic-trajectory-planning]]) is a classical approach that treats robot configuration space as a Riemannian manifold — related perspective on continuous geometry in robot control.

## Variants and Related Concepts

- [[equivariant-neural-networks]] — equivariance is a geometric constraint related to (but distinct from) representation choice
- [[kinematic-graph-policies]] — predicting joint rotations is part of robot policy output; representation matters

## Key Papers

- [[continuity-of-rotation-representations]] — core theoretical and empirical analysis of rotation representations (CVPR 2019)
- [[geodesic-trajectory-planning]] — classical use of Riemannian geometry for robot rotation trajectories

## Open Questions

- Should humanoid joint angle outputs use 6D rotation representations, or is bounded angle parameterization sufficient?
- How does rotation representation choice interact with equivariant network architectures?

## Contradictions

None identified yet.
