# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Independence Number Bounds for Exact Hosts of Trees

## Original statement

    The first numbered problem proposes that every finite tree $T$ satisfies
    $$
    (\alpha(T)-1)(|V(T)|-1) \le f(T) \le (\alpha(T)-1)|V(T)|.
    $$
    Here $\alpha(T)$ is the independence number of $T$. The same item also asks for the exact value of $f(T)$ for every tree. The Lean target states the displayed two-sided claim.
    
    The proposing paper itself supplies a complete refutation of the printed universal bound. Fact Two dot One, item seven, gives $f(P_3)=4$, where $P_3$ is the three-vertex path and $\alpha(P_3)=2$, so the proposed upper bound is $3$. Likewise, the paper gives $f(P_4)=5$, while the proposed upper bound for the four-vertex path is $4$. The proof of Proposition Three dot Five explicitly identifies the four-cycle as an exact host of the three-vertex path, using the case of order three. These counterexamples also disprove the bound if it is restricted to trees on at least three vertices, or even at least four vertices. Theorem Five dot One, part three, proves the lower bound for trees on at least three vertices. The general determination of the exact extremal value for every tree is the separate alternative question in the same item.

## Source or original work

    Yair Caro, Zsolt Tuza and Christina Zarb, Induced/Incomparable versus Ramsey, 2026. Section Seven, first numbered problem, page twenty-four. Refutation from Section Three, Proposition Three dot Five and its proof, page seven, and Section Two, Fact Two dot One, item seven, page five.

## Definitions and assumptions

    All graphs are finite and simple. A tree is a nonempty connected acyclic graph. Write $k=|V(T)|$. A graph $G$ is $T$-exact if $|V(G)|\ge k$ and every set of $k$ vertices of $G$ induces a graph isomorphic to $T$ or incomparable with $T$ under ordinary subgraph containment. A graph contains another graph if it has a subgraph isomorphic to it. Incomparability means that neither graph contains the other.
    
    The extremal order is $f(T)=\max\{\,|V(G)| : G\text{ is } T\text{-exact}\,\}$, with $f(T)=\infty$ when the host orders are unbounded, as in Theorem Four dot Two. The independence number is the largest size of a vertex set containing no adjacent pair. The universal quantifier includes one- and two-vertex trees, for which the host orders are unbounded.
