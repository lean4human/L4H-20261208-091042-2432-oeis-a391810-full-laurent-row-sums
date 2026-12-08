# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s zero row-sum conjecture for OEIS A391810, Formula (2)

## Original statement

    For each positive integer $n$, take the formal Laurent expansion at $x=0$ of the bilateral series and define the row entries by
    $$
    S_n(x)=\sum_{j\in\mathbb Z}x^j(1-x^j)^{n+j},\qquad T(n,k)=[x^{-k}]S_n(x).
    $$
    Prove that the sum of the signed entries over the full row is zero for every $n\ge 1$.
    $$
    \sum_{k=0}^{\left\lfloor (n+1)/2\right\rfloor^2} T(n,k)=0.
    $$

## Source or original work

    Paul D. Hanna proposed Formula (2) in OEIS A391810, whose author line is dated 21 December 2025. Ma and Zhang subsequently proved it in Corollary 5 of their version 4 note.

## Definitions and assumptions

    The row index is $n\in\mathbb N$ with $n\ge1$. The formal series is over $\mathbb Q((x))$. The outer index $j$ runs over all integers. Negative integer powers use inversion in the Laurent field. The $j=0$ term vanishes and each coefficient has finitely many contributions. The row includes $k=0$ and $k=\left\lfloor(n+1)/2\right\rfloor^2$.
