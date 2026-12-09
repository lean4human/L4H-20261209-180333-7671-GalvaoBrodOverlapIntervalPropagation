# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Galvão–Brod interval propagation optimality with one unknown pure-state overlap

## Original statement

    Given two overlaps $x$ and $y$ with a common pure state, the three-state bounds for the third overlap have endpoints
    $$U(x,y)=\bigl(\sqrt{xy}+\sqrt{(1-x)(1-y)}\bigr)^2,$$
    $$L(x,y)=\begin{cases}
    \bigl(\sqrt{xy}-\sqrt{(1-x)(1-y)}\bigr)^2 & \text{if } x+y>1,\\
    0 & \text{if } x+y\le 1.
    \end{cases}$$
    
    Label the states by $0,\ldots,m-1$ and let $r_{ij}$ denote the given overlap for a prescribed pair. Write $F$ for the set of values of $|\langle\psi_{i_0},\psi_{j_0}\rangle|^2$ over all simultaneous realizations of the given data. Applying the three-state bounds through each common neighbor and taking their intersection gives endpoints
    $$\ell=\max_{k\notin\{i_0,j_0\}} L(r_{ki_0},r_{kj_0}),\qquad
    u=\min_{k\notin\{i_0,j_0\}} U(r_{ki_0},r_{kj_0}).$$
    
    For every realizable instance with exactly one unknown pair, do both $\ell=\inf F$ and $u=\sup F$ hold?

## Source or original work

    Ernesto F. Galvão and Daniel J. Brod, “Quantum and classical bounds for two-state overlaps,” arXiv:1902.11039v3 (19 May 2020), Phys. Rev. A 101, 062110 (2020), DOI 10.1103/PhysRevA.101.062110. §II.B, printed and PDF p. 3, paragraph beginning “After obtaining a complete graph” and asking “whether this procedure is optimal”. §II, Eq. (1), p. 1 defines pure-state overlaps. §II.A, Eqs. (2)–(3), p. 2 gives the three-state bounds. §II.B, pp. 2–3 describes intersecting the intervals over common neighbors and revisiting inferred edges.

## Definitions and assumptions

    There are $m\ge 3$ labelled pure states and the unknown unordered pair $\{i_0,j_0\}$ has $i_0\ne j_0$. For every ordered pair $i\ne j$ with $\{i,j\}\ne\{i_0,j_0\}$, the real array $(r_{ij})$ prescribes $r_{ij}=|\langle\psi_i,\psi_j\rangle|^2$. The diagonal and both entries of the unknown pair are ignored. A realization uses unit vectors $\psi_i\in\mathbb{C}^n$ in a common finite dimension $n$, which can vary between realizations. Assume at least one realization exists.
