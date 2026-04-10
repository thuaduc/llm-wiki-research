---
type: paper
title: "Understanding Virtual Nodes: Oversquashing and Node Heterogeneity"
authors: ["Southern, Joshua", "Di Giovanni, Francesco", "Bronstein, Michael", "Lutzeyer, Johannes F."]
year: 2025
venue: "ICLR 2025"
url: "https://arxiv.org/abs/2405.13526"
raw_file: "raw/2405.13526v3.pdf"
date_ingested: 2026-04-10
tags: [graph-neural-networks, oversquashing, virtual-nodes, mpnn, theoretical]
key_concepts: [message-passing-neural-networks]
key_entities: []
status: complete
---

## Summary

This paper provides a rigorous theoretical analysis of **virtual nodes (VNs)** in MPNNs — extra nodes connected to all other nodes, commonly added to improve information flow. It analyzes VNs through the lens of **oversquashing** (MPNNs' inability to propagate information across large graph distances) and sensitivity analysis.

Key finding: VNs reduce oversquashing by improving the graph's mixing abilities (reducing commute time), but classical VN instantiations assign **uniform importance** to all nodes, unlike Graph-Transformers which weight nodes differently. The paper proposes a **heterogeneous VN variant** with the same complexity as classical VNs but node-dependent sensitivity, and shows it is an efficient and effective baseline for graph-level tasks.

## Key Contributions

- First systematic theoretical study of VNs and their effect on oversquashing
- Shows VN improvement depends on graph topology (commute time)
- Identifies the gap between classical VNs (uniform sensitivity) and Graph-Transformers (non-uniform)
- Proposes heterogeneous VN: same complexity as classical VN but node-aware sensitivity
- Empirically: heterogeneous VN is a surprisingly strong baseline for graph-level tasks

## Methods

Theoretical analysis using spectral graph theory and commute time. Sensitivity analysis connects VN to Graph-Transformer behavior. Heterogeneous VN adds a learnable node-weighting to the VN aggregation (same O(n) complexity as classical VN, unlike O(n²) Graph-Transformers).

## Results

- Heterogeneous VN outperforms classical VN on multiple graph-level benchmarks
- Strong competitive performance vs. more complex Graph-Transformers at much lower cost
- Theoretical characterization of when VNs help most (sparse graphs, high commute time)

## Limitations

- Focused on graph-level tasks; node-level task analysis is less developed
- VNs don't fully close the expressiveness gap with Graph-Transformers
- Applicability to robot kinematic graphs (which are sparse trees) should be investigated

## Connections

- [[message-passing-neural-networks]] — addresses a key limitation of standard MPNNs
- [[graph-coupled-oscillator-networks]] — complementary: addresses oversmoothing vs. oversquashing
- [[kinematic-graph-policies]] — robot kinematic graphs are sparse trees; oversquashing may be relevant for long chains

## Quotes

> "Unlike Graph-Transformers (GTs), classical instantiations of the VN are often constrained to assign uniform importance to different nodes... we propose a variant of VN with the same computational complexity, which can have different sensitivity to nodes based on the graph structure." (Abstract)
