# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can entangled qubit states exceed the fully separable Wigner distance bound?

## Original statement

    Use the fixed Wootters product frame. For each $n\ge 2$, let $C_n(\rho)$ be the $\ell^1$ distance of the Wigner function of an $n$-qubit density matrix $\rho$ to the convex hull of the Wigner functions of all pure $n$-qubit Pauli stabilizer states. The maximum of $C_n$ among fully separable states is
    $$
    B_n=\left(\frac{1+\sqrt{3}}{2}\right)^n-1.
    $$
    Does there exist an integer $n\ge 2$ and an $n$-qubit density matrix $\rho$ that is entangled and satisfies $C_n(\rho)>B_n$? For the two-qubit case, the same existence question with $n=2$ asks whether $C_2(\rho)>\sqrt{3}/2$ is possible.

## Source or original work

    Soumyojyoti Dutta and Tushar, A Phase-Space Geometric Measure of Magic in Qubit Systems, arXiv:2603.20792v4 (2026), printed page 15, Section 8.4, item (v), Maximum of C for two and more qubits.

## Definitions and assumptions

    An $n$-qubit density matrix is positive semidefinite and has trace one on $(\mathbb{C}^2)^{\otimes n}$. Fully separable states are convex mixtures of tensor products of $n$ single-qubit density matrices. Here an entangled state means one outside that convex hull.
    
    For $q,p\in\mathbb{F}_2$, set
    $$
    A_{q,p}=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr).
    $$
    At $\alpha=(\alpha_1,\ldots,\alpha_n)$, set $A_\alpha=\bigotimes_{j=1}^n A_{\alpha_j}$ and $W_\rho(\alpha)=2^{-n}\operatorname{Tr}(\rho A_\alpha)$. The $\ell^1$ norm sums absolute values over all phase points. A pure Pauli stabilizer state is the normalized rank-one projector onto the common $+1$ eigenspace of an abelian subgroup of order $2^n$ of the $n$-qubit Pauli group. Pauli group elements are tensor products of $I,X,Y,Z$ with a scalar phase in $\{1,-1,i,-i\}$. The free Wigner polytope includes the Wigner functions of entangled stabilizer states.
