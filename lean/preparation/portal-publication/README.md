# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bulchandani–Burnell–Sondhi’s Fibonacci conjecture for the odd polygon game

## Original statement

    Let $P\ge 3$ be odd. Place the players at the vertices $i\in\mathbb Z/P\mathbb Z$ of a cycle, with edge $i$ going from $i$ to $i+1$. Draw $x=(x_i)_i$ uniformly from all $2^P$ bit strings. Each player sees only $x_i$. A deterministic local response table $s$ returns $(a_i,b_i^0,c_i)$ on input $0$ and $(d_i,b_i^1,e_i)$ on input $1$, with all entries bits.
    
    The players win on $x$ when every returned triple has even parity, the sum of the returned middle bits $\sum_i b_i^{x_i}$ is even, and every matching $M$ whose covered vertices are exactly the ones of $x$ satisfies
    $$
    \sum_{i\in M}(d_i+e_{i+1})+\sum_{j\notin V(M)}a_j
    \equiv |M|\pmod 2.
    $$
    Here $V(M)$ is the set of vertices covered by $M$. We index $M$ by its oriented edges and allow the empty matching. If $x$ comes from no matching, only the two parity requirements apply.
    
    Write $w_P(s)$ for the fraction of inputs won by $s$. A shared-randomness classical strategy samples such a table independently of $x$, with weights $\mu(s)\ge 0$ and $\sum_s\mu(s)=1$. Is the optimal classical winning probability
    $$
    p_{\mathrm{cl}}^*(P)=1-\frac{F_{P-1}}{2^P},
    \qquad F_0=0,\quad F_1=1,\quad F_{n+2}=F_{n+1}+F_n
    $$
    for every odd $P\ge 3$? Equivalently, every such $\mu$ must satisfy $\sum_s\mu(s)w_P(s)\le 1-F_{P-1}/2^P$, and for each such $P$ some deterministic table $s$ must attain $w_P(s)=1-F_{P-1}/2^P$.

## Source or original work

    Vir B. Bulchandani, Fiona J. Burnell and S. L. Sondhi. Playing nonlocal games with phases of quantum matter. Phys. Rev. B 107, 045412 (2023). DOI 10.1103/PhysRevB.107.045412. arXiv:2206.11252v2 (13 January 2023). §IV.A.3, Classical winning probabilities, printed/PDF p. 14, Eq. (94) and the immediately following sentence “We conjecture that this bound is tight.” The rules are in §IV.A.1, pp. 12–13, Conditions 1–6, including Eq. (84).

## Definitions and assumptions

    The game has an odd number $P\ge 3$ of players and the uniform distribution on all input strings in $\{0,1\}^P$. Each response depends on the player's own input and any pre-shared randomness. Both middle-bit responses $b_i^0$ and $b_i^1$ are part of the table and may differ. A matching consists of cycle edges with disjoint endpoints.
