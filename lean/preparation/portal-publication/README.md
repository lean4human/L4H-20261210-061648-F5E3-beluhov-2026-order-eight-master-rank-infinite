# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beluhov’s question on the diamond rank of the order-eight master Somos sequence

## Original statement

    Let $S=(S_i)_{i\in\mathbb{Z}}$ be the order-eight master Somos sequence over $K=\mathbb{Q}(\alpha_1,\alpha_2,\alpha_3,\alpha_4,x_0,\ldots,x_7)$. Its seed is $S_i=x_i$ for $0\le i<8$, and for every $i\in\mathbb{Z}$ it satisfies
    $$
    S_i S_{i+8}=\alpha_1 S_{i+1}S_{i+7}+\alpha_2 S_{i+2}S_{i+6}
    +\alpha_3 S_{i+3}S_{i+5}+\alpha_4 S_{i+4}^2.
    $$
    
    Does the matrix $(S_iS_j)_{i,j\in\mathbb{Z}}$ have infinite diamond rank? Equivalently, for every positive integer $k$, do there exist a parity $\varepsilon\in\{0,1\}$ and two lists $u_0,\ldots,u_{k-1}$ and $v_0,\ldots,v_{k-1}$ of integers, each with pairwise distinct terms, such that
    $$
    \det\bigl(S_{u_a+v_b+\varepsilon}S_{v_b-u_a}\bigr)_{0\le a,b<k}\ne 0.
    $$

## Source or original work

    Nikolai Beluhov, Diamond Determinants and Somos Sequences, arXiv:2602.24239v2 (17 June 2026). §10, printed and PDF p. 23, second paragraph, first question, master-sequence clause.

## Definitions and assumptions

    The four coefficients and eight seed entries are algebraically independent indeterminates over $\mathbb{Q}$. Specializing them all to $1$ yields strictly positive terms in both directions, so the rational-function recurrence never divides by zero and determines $S$ uniquely on $\mathbb{Z}$. The offsets of the diagonals are $2u_a+\varepsilon$, and those of the anti-diagonals are $2v_b+\varepsilon$. A diagonal and an anti-diagonal meet at an integral position exactly when their offsets have the same parity.
