# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dovgoshey–Rovenska Conjecture 4.2 on Edge-Minimal 3-Central Graphs

## Original statement

    For a finite metric space $(X,d)$, its center of distances is
    $$
    C(X)=\{t\in\mathbb{R}_{\ge 0}:\forall p\in X\;\exists y\in X,\ d(y,p)=t\}.
    $$
    The central graph $CG_X$ joins distinct vertices of $X$ whose distance belongs to $C(X)$. The diametrical graph $G_X$ joins distinct vertices of $X$ whose distance equals $\operatorname{diam}(X,d)$.
    
    Let $(X,d)$ be a finite ultrametric space with $|X|\ge 4$ and $|C(X)|=3$. The conjecture asserts that the following two conditions are equivalent for every such space.
    
    1. The graph $G_X$ is complete bipartite on a partition $X=X_1\sqcup X_2$ with $\min\{|X_1|,|X_2|\}=2$. There are star graphs $S_1$ and $S_2$ with $V(S_1)=X_1$ and $V(S_2)=X_2$ such that $CG_X=G_X\cup S_1\cup S_2$.
    2. For every finite metric space $(Y,\rho)$ with $|Y|=|X|$ and $|C(Y)|=3$, the central graphs satisfy
       $$
       |E(CG_X)|\le |E(CG_Y)|.
       $$
    

## Source or original work

    Oleksiy Dovgoshey and Olga Rovenska, On the Graph Corresponding to Center of Distances of Metric Space, arXiv:2610.11596v1 (8 October 2026), DOI 10.48550/arXiv.2610.11596. §4, Conjecture 4.2, clauses (i) and (ii), printed p. 13 (PDF p. 13).

## Definitions and assumptions

    $X$ is finite, $d$ is an ultrametric, $|X|\ge 4$, and $|C(X)|=3$. The distance $0$ is included in the count of three. The comparison ranges over all metrics $\rho$ on a finite $Y$ with $|Y|=|X|$ and $|C(Y)|=3$. Edges are unordered pairs of distinct vertices.
