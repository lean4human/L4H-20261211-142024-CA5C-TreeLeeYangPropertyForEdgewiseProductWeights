# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Yang property for trees with edgewise product weights

## Original statement

    Let $T=(V,E)$ be a finite tree with at least two edges. For each edge $i\in E$, choose an ordering $(s_i,t_i)$ of its two endpoints, an integer $n_i\ge 2$, and a function $w_i:\{1,\ldots,n_i-1\}\to\mathbb R_{>0}$. Write
    $$\mathcal K=\prod_{i\in E}\{1,\ldots,n_i-1\},\qquad \rho(k)=\prod_{i\in E}w_i(k_i)\quad(k\in\mathcal K).$$
    For each split vector $k=(k_i)_{i\in E}\in\mathcal K$, assign $k_i$ to $s_i$ and $n_i-k_i$ to $t_i$. The mass at vertex $v\in V$ is
    $$m_v(k)=\sum_{i:s_i=v}k_i+\sum_{i:t_i=v}(n_i-k_i).$$
    For a spin configuration $\sigma:V\to\{0,1\}$, let
    $$d(\sigma)=\#\{i\in E:\sigma(s_i)\ne\sigma(t_i)\}.$$
    Here spin $1$ means up. For a real parameter $\tau\in[-1,1]$, define the polynomial
    $$P(\tau,x)=\sum_{k\in\mathcal K}\left(\prod_{i\in E}w_i(k_i)\right)\sum_{\sigma:V\to\{0,1\}}\tau^{d(\sigma)}x^{\sum_{v:\sigma(v)=1}m_v(k)}.$$
    Does the Lee–Yang property hold for every such tree, choice of edge totals and strictly positive edge weight functions, and every allowed $\tau$? That is, must every $z\in\mathbb C$ satisfying $P(\tau,z)=0$ have $|z|=1$?

## Source or original work

    Bartomeu Fiol, Jairo Martínez-Montoya and Alan Rios Fukelman, JHEP, 2020, article 161, Section Two, subsection Two, Equation Two dot Thirty and Conjecture One, printed pages thirteen and fourteen. The fixed Trureturing dossier poses the edgewise product restriction as a residual question in its Triage discussion under Product-weight version, open.

## Definitions and assumptions

    The tree is finite, simple, undirected, and connected. Edge endpoints are ordered only for the allocation of the two positive parts. Each weight is strictly positive at every allowed split, without a normalization requirement. Both endpoints of the real parameter interval are included.
