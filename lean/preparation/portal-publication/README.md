# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo 4 conjecture for the bilateral product in OEIS A380066

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb Z[[x]]$ and, for $j\in\mathbb Z$, write
    $$
    T_j(A,x)=x^j A(x)^j\bigl(A(x)^j+x\bigr)^{j-1}\bigl(A(x)+x^j\bigr)^{j-1}.
    $$
    Call $A$ a solution if $A(0)=1$ and it satisfies the bilateral identity
    $$
    \frac12=\sum_{j\in\mathbb Z} T_j(A,x).
    $$
    Use the coefficientwise interpretation below. Show that a solution exists and that for every solution and every positive integer $n$,
    $$
    a(n)\equiv 2\pmod 4.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A380066 (bibkey hanna2025a380066). The entry is dated February 1, 2025. The conjecture is the first COMMENTS item and the identity is FORMULA (1).

## Definitions and assumptions

    Take the integer powers in $T_j(A,x)$ in the field $\mathbb Q((x))$ of formal Laurent series. The bilateral identity requires that for every $N,K\in\mathbb Z_{\ge 0}$ with $K\ge N$,
    $$
    \sum_{j=-K}^{K}[x^N]T_j(A,x)=
    \begin{cases}
    \frac12,&N=0,\\
    0,&N>0.
    \end{cases}
    $$
