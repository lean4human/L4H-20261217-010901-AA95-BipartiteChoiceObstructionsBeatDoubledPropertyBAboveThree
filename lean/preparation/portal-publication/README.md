# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanson–MacGillivray–Toft question on strictness of the Property B bound above list size three

## Original statement

    For every integer $k>3$, is $n(k)<2m(k)$?
    
    Erdős, Rubin and Taylor proved $m(k)\le n(k)\le 2m(k)$. Thus the known Property B estimates give the bounds $c\,2^k\sqrt{k/\log k}\le n(k)\le C\,k^2 2^k$ for some positive constants $c,C$ and all sufficiently large $k$.

## Source or original work

    Denis Hanson, Gary MacGillivray and Bjarne Toft, Choosability of Bipartite Graphs, Ars Combinatoria 44 (1996), pp. 183–192. Section 3, Conclusion, printed p. 191 (PDF p. 9), first sentence, the basic question of strict inequality for every list size greater than three.

## Definitions and assumptions

    A finite simple graph $G$ is $k$-choosable if for every assignment of a set $L(v)$ of exactly $k$ colors to each vertex $v$, there exists a proper vertex coloring $c$ with $c(v)\in L(v)$ for every $v$. The lists may differ between vertices. A proper coloring satisfies $c(u)\ne c(v)$ for every edge $uv$. Let $n(k)$ be the least number of vertices of a bipartite graph that is not $k$-choosable. For $k\ge 2$, let $m(k)$ be the smallest size of a finite family of distinct $k$-element sets without Property B. A family has Property B if there exists a set that meets every member and whose complement also meets every member.
