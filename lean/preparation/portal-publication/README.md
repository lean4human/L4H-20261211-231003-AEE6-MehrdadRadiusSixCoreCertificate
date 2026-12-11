# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A short certificate for Mehrdad’s radius-six lattice core minimum

## Original statement

    Give a short, independently checkable certificate that every core $S$ of $G_{2,6}$ contained in a lattice translate of $H_6$ has $|S|\ge 4560$. Mehrdad’s Proposition Six dot One proves $|S|\ge 4552$, and Appendix A gives a core of size $4560$ inside the prescribed hull. The certificate would establish the reported minimum for cores contained in that hull.

## Source or original work

    Navid Mehrdad, Minimum cores in lattice graphs: zonotope structure and quartic growth. arXiv 2611.18633, version one, 2026. Section Seven, subsection Two, page seventeen, the second paragraph.

## Definitions and assumptions

    The graph $G_{2,6}$ has vertex set $\mathbb Z^2$. Distinct points $p,q$ are adjacent when $\|p-q\|_\infty\le 6$. Write $B_6(p)=p+[-6,6]^2$ for the closed square in $\mathbb R^2$. A core is a finite nonempty set $S\subseteq\mathbb Z^2$ with at least as many neighbors inside $S$ as outside for every $p\in S$. Equivalently, $|S\cap B_6(p)|\ge 85$ for every $p\in S$, counting the center.
    
    Take one representative $d=(a,b)$ from each opposite pair of primitive integer vectors with $0<\|d\|_\infty\le 6$. Here primitive means $\gcd(|a|,|b|)=1$. For each representative set $k_d=\lfloor 6/\|d\|_\infty\rfloor$ and let
    $$H_6=\sum_d [0,k_d d]\subseteq \mathbb R^2,$$
    where the sum is a Minkowski sum of real line segments. Changing representatives translates $H_6$ by a lattice vector. The claim ranges over every $t\in \mathbb Z^2$ and every core $S$ with $S\subseteq t+H_6$.
