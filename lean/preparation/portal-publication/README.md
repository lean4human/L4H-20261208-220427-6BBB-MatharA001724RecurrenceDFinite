# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s recurrence and ordinary-series D-finiteness conjecture for OEIS A001724

## Original statement

    Set
    $$
    s(N,K)=[X^K]\prod_{i=0}^{N-1}(X-i),\qquad
    a(n)=\sum_{k=0}^n(-1)^{n+k}\binom{k+4}{4}5^k s(n+4,k+4).
    $$
    
    Does this sequence satisfy the following recurrence for every natural $n\ge 5$?
    
    $$
    \begin{aligned}
    a(n)&+5(-n-6)a(n-1)+5(2n^2+22n+61)a(n-2)\\
    &-5(n+5)(2n^2+20n+51)a(n-3)\\
    &+(5n^4+90n^3+610n^2+1845n+2101)a(n-4)
     -(n+4)^5a(n-5)=0.
    \end{aligned}
    $$
    
    Is the ordinary formal generating series $O(X)=\sum_{n\ge0}a(n)X^n$ D-finite over $\mathbb Q$? Specifically, do there exist $r\in\mathbb N$ and polynomials $p_0,\ldots,p_r\in\mathbb Q[X]$, at least one nonzero, such that
    
    $$
    \sum_{j=0}^r p_j(X)D^j O(X)=0.
    $$

## Source or original work

    R. J. Mathar, OEIS A001724, Generalized Stirling numbers, [n+9,9]_5. FORMULA line 4 was added on July 20, 2026 in revision 42 and retained in revision 43. FORMULA line 1 gives Borislav Crstici’s signed sum, dated January 26, 2004. The entry is licensed under CC BY-SA 4.0.

## Definitions and assumptions

    The Stirling numbers $s(N,K)$ are signed, and the empty product is $1$. The sum includes both endpoints. Its binomial coefficients are computed in $\mathbb N$ and cast to $\mathbb Z$. The recurrence uses integer arithmetic and natural-number subscripts. The bound $n\ge5$ is the range where all five lagged indices exist. The choice of the ordinary series fixes the reading of D-finiteness for this target. In the equation, polynomials embed into $\mathbb Q[[X]]$, $D$ is formal differentiation, and $D^0$ is the identity.
