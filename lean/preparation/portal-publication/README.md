# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gravgaard–Lee Conjecture 2.8 (2026) on mixed continued-fraction sums modulo one

## Original statement

    For each $k\in\mathbb N$, let $F_{\le k}$ be the set of values of infinite regular continued fractions $[a_1,a_2,\ldots]$ with $1\le a_n\le k$ for every $n$. Set $B=\bigcup_{k\in\mathbb N}F_{\le k}$.
    
    Does the mixed sumset cover every residue class modulo one?
    $$
    B+\bigl([0,1]\setminus B\bigr)\equiv\mathbb R\pmod 1.
    $$
    Equivalently, for every $r\in\mathbb R$, do there exist $x\in B$, $y\in[0,1]\setminus B$, and $m\in\mathbb Z$ such that $x+y=r+m$?

## Source or original work

    Maiken Gravgaard and Ying Wai Lee, “Decomposition of real numbers into sums of Lüroth sets,” arXiv:2506.12513v2, 17 February 2026. §2.1, Conjecture 2.8, printed and PDF p. 9. The set congruence convention and regular continued-fraction classes are defined on pp. 1–2, §§1 and 1.1.

## Definitions and assumptions

    The continued fraction $[a_1,a_2,\ldots]$ is the limit of the finite nested reciprocals
    $$
    [\,]=0,\qquad [a_1,\ldots,a_n]=\frac{1}{a_1+[a_2,\ldots,a_n]}\quad(n\ge 1).
    $$
    For sets, $+$ denotes Minkowski addition, and $A\equiv C\pmod 1$ means $A+\mathbb Z=C+\mathbb Z$. The complement is relative to the closed unit interval. It includes every rational in $[0,1]$, including both endpoints, and the irrationals in that interval with unbounded partial quotients.
