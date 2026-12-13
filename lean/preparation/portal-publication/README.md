# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry’s Conjecture 38 on Two-Striped Production of Sprugnoli Matrices

## Original statement

    Prove that under the stated assumptions \(M\) is a Sprugnoli matrix. In the sense of Definition 3, this means finding \(g,f_1,f_2\in K[[x]]\) such that \(g(0)\ne 0\), both \(f_1\) and \(f_2\) have order one, and \(f_2\in xK[[x^2]]\). For every \(n,m\in\mathbb N\), the entries must satisfy
    \[
    M_{n,2m}=[x^n]\,g(x)(x f_2(x))^m,\qquad
    M_{n,2m+1}=[x^n]\,g(x)f_1(x)(x f_2(x))^m.
    \]

## Source or original work

    Paul Barry, A New Group in the Riordan Family of Matrix Groups: the Sprugnoli Group, The Electronic Journal of Combinatorics, 2026. Conjecture Thirty-Eight on page 27.

## Definitions and assumptions

    Let \(K\) be a field and let \(M\) be an invertible lower-triangular matrix over \(K\), with both indices starting at zero. Write \(\overline M\) for \(M\) with row zero deleted. Assume that the production matrix \(P=M^{-1}\overline M\) has the two-striped form in Equation Ten. More explicitly, there are \(A,B,Z\in K[[x]]\) such that for all \(i,j\in\mathbb N\),
    \[
    P_{i,j}=
    \begin{cases}
    [x^i]Z(x),&j=0,\\
    0,&j>i+1,\\
    [x^{i+1-j}]A(x),&1\le j\le i+1,\ j\text{ odd},\\
    [x^{i+1-j}]B(x),&1\le j\le i+1,\ j\text{ even}.
    \end{cases}
    \]
    The production identity is equivalently \(M_{n+1,j}=\sum_{i=0}^{n}M_{n,i}P_{i,j}\) for every \(n,j\in\mathbb N\). Assume that \(A(x)+B(x)\) is even, so \([x^{2r+1}](A(x)+B(x))=0\) for every \(r\in\mathbb N\).
