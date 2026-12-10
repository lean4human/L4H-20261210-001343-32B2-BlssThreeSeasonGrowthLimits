# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benaïm–Lobry–Sari–Strickler Conjecture 2 on growth limits under three-season unidirectional migration

## Original statement

    Let $a,b\in\mathbb{R}$ with $b\le a$. For each migration rate $m>0$ and period $T>0$, put $h=T/3$. In system (39), the column state follows $\dot x=A_i x$ in season $i$, with the generators below.
    
    $$
    \begin{aligned}
     A_1 &= \begin{pmatrix} a-m&0&0\\ m&b&0\\ 0&0&b \end{pmatrix},\\[3pt]
     A_2 &= \begin{pmatrix} b&0&m\\ 0&b&0\\ 0&0&a-m \end{pmatrix},\\[3pt]
     A_3 &= \begin{pmatrix} b&0&0\\ 0&a-m&0\\ 0&m&b \end{pmatrix}.
    \end{aligned}
    $$
    
    The seasons run in the order $A_1,A_2,A_3$, each for time $h$, and repeat every $T$. The monodromy matrix $M_{a,b}(m,T)$ and the growth rate $\Lambda(m,T)$ are given by the following formulas, where $\rho$ is the spectral radius over $\mathbb{C}$.
    
    $$
     M_{a,b}(m,T)=e^{hA_3}e^{hA_2}e^{hA_1},
     \qquad \Lambda(m,T)=\frac{\log \rho(M_{a,b}(m,T))}{T}.
    $$
    
    Conjecture 2 asserts that for every such $a,b$, both of the following limits hold for every positive value of the parameter kept fixed.
    
    $$
    \begin{aligned}
     \lim_{m\to+\infty}\Lambda(m,T)&=b && (T>0),\\
     \lim_{T\to+\infty}\Lambda(m,T)&=\frac{a+b-m}{2} && (m>0).
    \end{aligned}
    $$

## Source or original work

    Michel Benaïm, Claude Lobry, Tewfik Sari and Edouard Strickler, Dispersal-induced growth or decay in a time-periodic environment. The case of reducible migration matrices, arXiv:2407.07553v2 (10 June 2025). §3.2.2, p. 30, Conjecture 2, beginning “For the system (39) we conjecture”. System (39), matrices (40) and the ordering b ≤ a are on p. 29, including Fig. 9.

## Definitions and assumptions

    The growth parameters are real with $b\le a$. The migration rate and period are positive, and each season lasts $T/3$.
