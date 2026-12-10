# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bubboloni–Cáceres conjecture on neighbourhood upsets

## Original statement

    Let $G=(V,E)$ be a finite simple undirected graph with $V\ne\varnothing$. For $x\in V$, let $B(x)=\{x\}\cup\{y\in V\mid\{x,y\}\in E\}$ be its closed neighbourhood. For $X\subseteq V$, let $N(X)=\bigcap_{x\in X}B(x)$ be the common closed neighbourhood, with $N(\varnothing)=V$.
    
    The neighbourhood-convex sets form the family $\mathcal{C}=\{\varnothing\}\cup\{N(Y)\mid Y\subseteq V\}$. Write $h$ for the neighbourhood-convex hull, given by $h(\varnothing)=\varnothing$ and $h(X)=N(N(X))$ for nonempty $X$. For $K\in\mathcal{C}$, let $\operatorname{ex}(K)=\{x\in K\mid K\setminus\{x\}\in\mathcal{C}\}$.
    
    Assume that this convexity is a convex geometry, meaning that $h(\operatorname{ex}(K))=K$ for every $K\in\mathcal{C}$. The conjecture asserts that every upset $U\subseteq V$ in the preorder $x\preceq y$ defined by $B(x)\subseteq B(y)$ belongs to $\mathcal{C}$. Here $U$ is an upset if for all $x,y\in V$, $x\in U$ and $x\preceq y$ imply $y\in U$.

## Source or original work

    Daniela Bubboloni and José Cáceres, The neighbourhood convexity, arXiv:2608.25912v1 (26 August 2026), DOI 10.48550/arXiv.2608.25912. “Conclusions and future lines of work,” pp. 25–26, the sentence beginning “We conjecture that, given a convex geometry (G, n), any upset”.

## Definitions and assumptions

    Assume that $V$ is finite and nonempty, $G$ is simple and undirected, and $h(\operatorname{ex}(K))=K$ for every $K\in\mathcal{C}$.
