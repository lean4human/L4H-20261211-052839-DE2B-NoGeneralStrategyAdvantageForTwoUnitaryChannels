# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    No general strategy advantage for discriminating two unitary channels

## Original statement

    Let $d$ and $k$ be positive integers. Two distinct unitary channels on $\mathbb C^d$ are represented by unitary matrices $U_0$ and $U_1$. A label $i\in\{0,1\}$ is drawn with probability $p_i$, and the same unknown channel is used in all $k$ slots. The goal is to guess $i$ with the largest average probability of success.
    
    Write $J(U)=|U\rangle\!\rangle\langle\!\langle U|$ for the unnormalized Choi matrix of the unitary channel, where $|U\rangle\!\rangle=\sum_{a=1}^d |a\rangle\otimes U|a\rangle$. The assumption of distinct channels is $J(U_0)\ne J(U_1)$. A tester consists of two positive semidefinite operators $T_0,T_1$ on $\bigotimes_{r=1}^k(\mathcal H_{I_r}\otimes\mathcal H_{O_r})$, with $W=T_0+T_1$. Its average success is
    $$
    S(T)=\sum_{i=0}^1 p_i\,\operatorname{Tr}\bigl(T_i J(U_i)^{\otimes k}\bigr).
    $$
    
    For a general tester, require
    $$
    \operatorname{Tr}\bigl(W(C_1\otimes\cdots\otimes C_k)\bigr)=1
    $$
    for every independently chosen tuple of Choi matrices $C_r$ of completely positive trace-preserving maps. In each slot these are precisely $C_r\succeq 0$ with $\operatorname{Tr}_{O_r}C_r=\mathbf 1_{I_r}$.
    
    For a sequential tester in the order $1,\ldots,k$, require $\operatorname{Tr} W=d^k$. For a wire $X$, write $\mathcal R_X$ for the operation of taking the partial trace over $X$ and reinserting $\mathbf 1_X/d$ in its place. For each $r$, let $W_r$ be obtained from $W$ by applying $\mathcal R_{I_j}$ and $\mathcal R_{O_j}$ for every $j>r$. Require $\mathcal R_{O_r}(W_r)=W_r$ for every $r$.
    
    Write $\mathcal T_{\mathrm{gen}}$ and $\mathcal T_{\mathrm{seq}}$ for the two classes of testers. Prove the conjecture that for every such ensemble and every $k$, the optimal success probabilities coincide.
    $$
    \max_{T\in\mathcal T_{\mathrm{gen}}} S(T)=\max_{T\in\mathcal T_{\mathrm{seq}}} S(T).
    $$

## Source or original work

    Jessica Bavaresco, Mio Murao and Marco Túlio Quintino. Unitary channel discrimination beyond group structures: Advantages of sequential and indefinite-causal-order strategies. Journal of Mathematical Physics 63, 042203 (2022). Section Seven, Conclusion, page nine, right column, the paragraph beginning “Furthermore, we also conjecture”. See also the subsections on sequential strategies and general strategies in Section Three.

## Definitions and assumptions

    The prior is arbitrary with $p_0,p_1\ge 0$ and $p_0+p_1=1$. Every input and output space has dimension $d$. The tester may be chosen using the ensemble and its prior.
