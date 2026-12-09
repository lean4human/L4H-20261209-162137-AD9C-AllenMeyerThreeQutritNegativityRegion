# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Allen–Meyer’s negativity region conjecture for three qutrits

## Original statement

    Let $|\psi\rangle$ be any unit vector in $(\mathbb{C}^3)^{\otimes 3}$ on the parties $A,B,C$, let $\rho_{ABC}=|\psi\rangle\langle\psi|$, and set $\rho_{AB}=\operatorname{Tr}_C\rho_{ABC}$ and $\rho_{AC}=\operatorname{Tr}_B\rho_{ABC}$. For a bipartite density matrix $\rho$, put $N(\rho)=\|\rho^{T_A}\|_1-1$, where $T_A$ is partial transposition on $A$ and $\|\cdot\|_1$ is the trace norm. Write $N_{A|B}=N(\rho_{AB})$, $N_{A|C}=N(\rho_{AC})$, and $N_{A|BC}=N(\rho_{ABC})$ for the indicated cuts.
    
    Does every such $|\psi\rangle$ have the same triple $(N_{A|C}^2,N_{A|B}^2,N_{A|BC}^2)$ as some normalized state from Eq. (13) at $D=3$?
    
    $$
    |\Phi(a,b,c,d)\rangle
    = d|000\rangle+\sum_{j=1}^{2}\bigl(a|j0j\rangle+b|jj0\rangle+c|jjj\rangle\bigr).
    $$

## Source or original work

    Grant W. Allen and David A. Meyer, Polynomial Monogamy Relations for Entanglement Negativity, Physical Review Letters 118, 080402 (2017), doi:10.1103/PhysRevLett.118.080402, arXiv:1502.04807v2. arXiv:1502.04807v2, printed and PDF p. 4, left column, Eq. (13) and the paragraph ending “for D > 2 as well”, restricted to D = 3. Page 2, Eqs. (2)–(3), gives the negativity convention and real nonnegative coefficients carried into Eq. (13).

## Definitions and assumptions

    The local dimension is $3$ and the input is a pure state with $\sum_{i,j,k=0}^{2}|\psi_{ijk}|^2=1$. The family uses real coefficients $a,b,c,d\ge 0$, with the same $a,b,c$ for both values of $j$, and satisfies $d^2+2(a^2+b^2+c^2)=1$.
