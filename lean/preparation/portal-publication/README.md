# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Solfanelli–Buffoni–Cuccoli–Campisi’s half-ergotropy question for non-stationary states

## Original statement

    For every positive integer $d$, Hermitian Hamiltonian $H$ on $\mathbb{C}^d$, and density matrix $\rho$ with $H\rho\ne\rho H$, is the metrotropy $\mathcal M(H,\rho)$ at most half the ergotropy $\mathcal W(H,\rho)$? The proposition to prove or refute is
    $$\mathcal M(H,\rho)\le \tfrac12\mathcal W(H,\rho)$$
    for all such $d,H,\rho$.

## Source or original work

    Andrea Solfanelli, Lorenzo Buffoni, Alessandro Cuccoli and Michele Campisi. “Maximal energy extraction via quantum measurement.” J. Stat. Mech. (2019) 094003, DOI 10.1088/1742-5468/ab3721. arXiv:1905.10262v2 (8 September 2019). §3.1 “Remarks,” printed and PDF p. 8, immediately after Eq. (41), sentence beginning “Whether the relation”. The non-stationary optimizations are in Eqs. (39)–(40).

## Definitions and assumptions

    A density matrix $\rho$ is positive semidefinite with $\operatorname{Tr}(\rho)=1$. For any state $\sigma$ write $E_H(\sigma)=\operatorname{Re}\operatorname{Tr}(H\sigma)$, which equals $\operatorname{Tr}(H\sigma)$ for Hermitian $H,\sigma$.
    
    For $U\in\mathrm{U}(d)$ with columns $u_k$, let $P_k=u_ku_k^\dagger$. A complete rank-one projective measurement with its outcome discarded gives $\Phi_U(\rho)=\sum_{k=1}^d P_k\rho P_k$. The columns range over all orthonormal bases. The two amounts of energy extracted are
    $$\begin{aligned}
    \mathcal M(H,\rho)&=E_H(\rho)-\min_{U\in\mathrm{U}(d)}E_H(\Phi_U(\rho)),\\
    \mathcal W(H,\rho)&=E_H(\rho)-\min_{V\in\mathrm{U}(d)}E_H(V\rho V^\dagger).
    \end{aligned}$$
