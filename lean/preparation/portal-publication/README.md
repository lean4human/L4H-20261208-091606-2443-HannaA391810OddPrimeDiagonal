# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s Odd-Prime Diagonal Formula (OEIS A391810, C.10)

## Original statement

    For each positive integer \(n\), let \(S_n(x)=\sum_{j\in\mathbb{Z}}x^j(1-x^j)^{n+j}\) be the formal Laurent series expanded at zero. For the column indices \(0\le k\le\lfloor(n+1)/2\rfloor^2\) in row \(n\), set \(T(n,k)=[x^{-k}]S_n(x)\).
    
    Prove that for every odd prime \(p\),
    
    \[T(p,p)=2.\]

## Source or original work

    Paul D. Hanna, OEIS A391810, revision 39 (3 February 2026). NAME and FORMULA (1) define the Laurent coefficients. The COMMENTS give the row bound and (C.10).

## Definitions and assumptions

    The row index satisfies \(n\ge 1\) and \(k\) is a nonnegative integer. Integer powers are taken in the formal Laurent series field \(\mathbb{Q}((x))\). Each coefficient in the sum over \(j\) has only finitely many contributing terms. The diagonal uses row \(p\) and column \(p\).
