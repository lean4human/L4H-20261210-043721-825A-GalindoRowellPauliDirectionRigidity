# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Galindo–Rowell Conjecture 10.6 on rigidity in fixed Pauli directions

## Original statement

    Let $d\ge 2$ satisfy $4\nmid d$. Let $w$ be a primitive $d$th root of unity in $\mathbb C$ and let $\alpha\in(\mathbb Z/d\mathbb Z)^\times$. On the standard basis $(e_j)_{j\in\mathbb Z/d\mathbb Z}$ of $V=\mathbb C^d$, define $Xe_j=e_{j+1}$ and $Ze_j=w^j e_j$. Put $P_\alpha=X\otimes Z^\alpha$ and $\tau_\alpha(s,t)=w^{\alpha st}$.
    
    For a coefficient vector $a=(a_t)_{t\in\mathbb Z/d\mathbb Z}$ with $a_0=1$ and $|a_t|=1$ for every $t$, put
    $$
    R=R_\alpha(a)=\sum_{t\in\mathbb Z/d\mathbb Z}a_t P_\alpha^t.
    $$
    Suppose $R$ is projectively unitary, meaning $cR$ is unitary for some $c\in\mathbb C^\times$, and satisfies the braid form of the Yang–Baxter equation on $V^{\otimes 3}$:
    $$
    (R\otimes I)(I\otimes R)(R\otimes I)=(I\otimes R)(R\otimes I)(I\otimes R).
    $$
    Must there be a single sign $\varepsilon\in\{+1,-1\}$ such that
    $$
    a_{s+t}=a_s a_t\,\tau_\alpha(s,t)^\varepsilon
    \qquad\text{for every }s,t\in\mathbb Z/d\mathbb Z?
    $$

## Source or original work

    César Galindo and Eric C. Rowell, arXiv:2608.16865v1, §10.2.7, p. 43, Conjecture 10.6.

## Definitions and assumptions

    The indices and exponents are taken modulo $d$. The normalization $a_0=1$ and coefficientwise unimodularity $|a_t|=1$ are imposed in addition to projective unitarity of $R_\alpha(a)$. The sign is required to be independent of $s,t$.
