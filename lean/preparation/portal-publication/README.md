# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Iqbal’s Extended Complementary Quantum Correlations conjecture for bipartite pure states in local dimension five

## Original statement

    Let $\psi$ be any normalized pure state of two five-dimensional systems $A$ and $B$. For each $i\in\{0,1,2,3,4,5\}$, measure each subsystem in the column basis of $M_i$ specified below and denote the outcomes by $M_i^A$ and $M_i^B$. Does every such $\psi$ satisfy
    $$
    \min_{\substack{S\subseteq\{0,1,2,3,4,5\}\\|S|=5}}
    \sum_{i\in S} I(M_i^A:M_i^B)\ \le\ I(A:B)?
    $$
    Here $I(M_i^A:M_i^B)$ is the classical mutual information of the two outcomes and $I(A:B)$ is the quantum mutual information before measurement.

## Source or original work

    Hasan Iqbal, On the CQC Conjecture: A sufficient condition and an extension, arXiv:2509.08286v2 (2026). §5, Closing Remarks and Future Works, p. 24. Use Conjecture 3.1, Eq. (6), §3.1, p. 6, on pure states in local dimension five with the six bases of §4.4.2, pp. 22–23.

## Definitions and assumptions

    Indices $x,y,a,b$ lie in $\mathbb Z/5\mathbb Z$ and $\sum_{x,y}|\psi(x,y)|^2=1$. Set $\omega=e^{2\pi i/5}$ and let $D$ be diagonal. The six bases are given by
    $$
    M_0=F,\qquad M_1=I_5,\qquad M_{k+1}=D^kF\quad(1\le k\le4),
    \qquad F_{xa}=\frac{\omega^{xa}}{\sqrt5},\quad D_{xx}=\omega^{x^2}.
    $$
    Both parties use the same column basis for each $i$. The joint law is
    $$
    p_i(a,b)=\left|\sum_{x,y\in\mathbb Z/5\mathbb Z}
    \overline{(M_i)_{xa}}\,\overline{(M_i)_{yb}}\,\psi(x,y)\right|^2.
    $$
    Use Shannon entropy for classical outcomes and von Neumann entropy for density matrices, in bits with $0\log_2 0=0$. The premeasurement state is $\rho_{AB}=|\psi\rangle\langle\psi|$, with $\rho_A=\operatorname{Tr}_B\rho_{AB}$ and $\rho_B=\operatorname{Tr}_A\rho_{AB}$. The quantum mutual information is $I(A:B)=H(\rho_A)+H(\rho_B)-H(\rho_{AB})$.
