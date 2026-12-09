# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Linear bounds for shuffle permutation covers (Grytczuk–Pawlik–Pleszczyński, Conjecture 3)

## Original statement

    Fix an alphabet of size $k$. A word is even if each letter occurs an even number of times. For $n\ge 1$, take a word $W$ of length $2n$. A permutation $\gamma$ of $\{1,\ldots,n\}$ covers $W$ if the positions of $W$ can be partitioned into two sets of size $n$ whose letters, read in their original order, give subwords $U$ and $V$ such that $U_i=V_{\gamma(i)}$ for every $i$, or $V_i=U_{\gamma(i)}$ for every $i$.
    
    Let $m_k(n)$ be the minimum size of a set of permutations that covers every even word of length $2n$ over the alphabet. Is it true that for every $k$ there is a constant $c_k$ such that $m_k(n)\le c_k n$ for every integer $n\ge 1$?

## Source or original work

    Jarosław Grytczuk, Bartłomiej Pawlik, and Mariusz Pleszczyński, Variations on Shuffle Squares, arXiv:2308.13882v2, 30 June 2024. §2.4, p. 8, Conjecture 3 and Proposition 2. See §2.1, pp. 3–4, for even words and shuffle similarity.

## Definitions and assumptions

    The alphabet has $k$ letters, and a word may omit letters. Its length is $2n$, with $n\ge 1$. The constant $c_k$ depends only on $k$ and may be taken to be a nonnegative integer. The covering set may depend on $k$ and $n$ and is shared by all even words of that length.
