# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A397345

## Original statement

    Let $a(n)$ be the coefficients of the ordinary generating series of OEIS A397345 defined by
    
    $$A(x)=\sum_{n\ge 0}a(n)x^n=\exp\!\left(x+\sum_{n\ge 2}\frac{5n^2-1}{5n^2}\,a(n)x^n\right).$$
    
    Paul D. Hanna conjectured that for every nonnegative integer $n$,
    
    $$a(n)\text{ is odd}\quad\Longleftrightarrow\quad \exists k\in\mathbb{N},\ n+1=2^k.$$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A397345 (2026), entry name and first item under COMMENTS.

## Definitions and assumptions

    Read the equation in $\mathbb{Q}[[x]]$. The series inside the exponential has zero constant term, so the exponential is formal substitution into $\sum_{j\ge 0}x^j/j!$. The Lean target includes the existence and uniqueness of the defining rational coefficient sequence and the integrality of its coefficients. Both $n$ and $k$ range over $\{0,1,2,\ldots\}$, including the case $a(0)=1$ and $2^0=1$.
