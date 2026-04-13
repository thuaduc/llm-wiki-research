# Research Goal

This file defines the overarching goal and scope of this research wiki.
It is read by Claude at the start of every session alongside CLAUDE.md.

---

## Goal

Humanoid robots — machines with a human-like body capable of operating in human environments — represent one of the most ambitious frontiers in robotics. Achieving robust, general-purpose whole-body control requires solving a deeply hard problem: how do you teach a high-dimensional, underactuated system with dozens of joints to locomote, manipulate, and interact with the world?

**Simulation is the essential enabler.** Physical experimentation with humanoid hardware is unsafe, expensive, and painstakingly slow. Simulation allows training at massive scale — millions of environment steps per hour, across hundreds of parallel instances — with no risk of hardware damage. The central challenge that follows is **sim-to-real transfer**: ensuring that policies learned in simulation actually work when deployed on physical robots, where dynamics, sensor noise, and actuator imperfections differ from the idealized simulator.

Within this landscape, a specific question motivates this research: **do the structural properties of a robot's body matter for how we design its policy?**

Current deep RL methods treat robot observations as flat, unstructured vectors. This ignores the fact that a robot is a physical graph — joints connected by rigid links, with well-defined kinematic relationships. Forcing a flat MLP to discover these relationships from scratch is a mismatch between the inductive bias of the architecture and the structure of the problem. It increases sample complexity and may limit generalization to new configurations or tasks.

The research explores whether **topology-aware architectures** — policies that are explicitly aware of the robot's kinematic graph — can learn faster, generalize better, and transfer more reliably than flat baselines. Two architectural families are of particular interest: **graph neural networks** (which encode the kinematic graph directly) and **transformers** (which learn relational structure through attention over body parts and joints).

---

## Scope

**In scope:**

- Simulation-based reinforcement learning for humanoid whole-body control (locomotion and manipulation)
- Topology-aware and structure-aware policy architectures: GNNs and transformers applied to robot bodies
- Sample efficiency and generalization as evaluation axes
- Sim-to-real transfer methods and their relationship to policy architecture
- Literature on deep RL for continuous control, robot learning, and kinematic graph representations

**Out of scope:**

- Hardware / real-robot experiments (referenced as motivation and end-goal, not as primary evidence)
- Non-humanoid robot morphologies (unless directly relevant to architectural insights)
- Perception-heavy pipelines (vision, language, multimodal) — focus is on proprioceptive control
- Reward engineering or task design as a primary research axis
- Geometric equivariance (SE(3), E(n), subequivariance) — not a focus of this research

---

## Success Criteria

- A well-synthesized understanding of the state of the art in simulation-based humanoid RL and structure-aware policy architectures
- Clear evidence (from literature and experiments) of whether topology-aware architectures outperform flat MLPs, and a mechanistic understanding of *why*
- Identification of the most promising directions for future architecture design and sim-to-real transfer
- A growing wiki that connects papers, concepts, and findings into a coherent research narrative rather than isolated notes

---

## Constraints and Preferences

- Prefer papers with **empirical results** on continuous control benchmarks (MuJoCo, IsaacGym, HumanoidBench, etc.); always note the environment, number of seeds, and compute scale when reported
- **Highest priority**: papers addressing sim-to-real transfer, kinematic graph structure in policy learning, or attention over robot body parts
- Note **code availability** for all papers — reproducibility matters
- Prefer post-2020 work; include older foundational papers only when they directly inform current approaches
- When sources conflict, note the disagreement explicitly rather than papering over it
