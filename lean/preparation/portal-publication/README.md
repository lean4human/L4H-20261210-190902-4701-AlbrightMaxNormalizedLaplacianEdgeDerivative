# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum edge derivative of a normalized-Laplacian eigenvalue (Albright et al., Conjecture 2.20)

## Original statement

    Among all finite connected simple unweighted graphs $G$, distinct vertex pairs $\{x,y\}$, and eigenvalues $\lambda$ of the normalized Laplacian of $G$, the maximum of $\partial_{\{x,y\}}\lambda$ is $1$. In particular, every such value is at most $1$ and at least one graph, pair and eigenvalue attain $1$.

## Source or original work

    Connor Albright, Kimberly P. Hadaway, Ari Holcombe Pomerance, Joel Jeffries, Kate J. Lorenzen, and Abigail K. Nix. On the Edge Derivative of the Normalized Laplacian with Applications to Kemeny’s Constant. arXiv:2211.01495v2 (2023). §2.4, Conjecture 2.20, printed and PDF p. 14. The derivative is defined in Lemma 2.3, equation (2.3), on p. 4.

## Definitions and assumptions

    A graph has at least two vertices. For the chosen pair, add $t$ to the two adjacency entries $A_{xy}$ and $A_{yx}$, starting at weight $1$ for an edge and $0$ for a non-edge. At each $t$ use the diagonal matrix $D(t)$ of row sums of $A(t)$ in $L(t)=I-D(t)^{-1/2}A(t)D(t)^{-1/2}$. Take any eigenvalue $\lambda$ of $L(0)$ of multiplicity $k\ge 1$ and an orthonormal basis $v_1,\ldots,v_k$ of its full eigenspace. With $d_x,d_y$ the positive degrees at $t=0$, the derivative at zero in the sense of Lemma 2.3 is $\frac1k\sum_{i=1}^{k}\big[(1-\lambda)\big(v_{i,x}^2/d_x+v_{i,y}^2/d_y\big)-2v_{i,x}v_{i,y}/\sqrt{d_xd_y}\big]$. The same definition includes simple and repeated eigenvalues.
