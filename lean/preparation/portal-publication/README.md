# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reconstruction of the Ternary Operation of an Elementary 2-Solution of the Tetrahedron Equation (Bardakov et al., Question 9.12)

## Original statement

    For a set $X$, let $F(x,y,z)=[x,y,z]$ be a ternary operation for which $R(x,y,z)=(x,F(x,y,z),z)$ is an elementary 2-solution of the tetrahedron equation. Take $c\in X$ and $i:X\to X$ satisfying Proposition 9.11 as specified below. Define $x\circ y=F(c,x,y)$ and $x\mathbin{\cdot}y=F(x,i(y),c)$, the two operations used to reconstruct the solution from the resulting second tetrahedral 4-groupoid ($T_2$-groupoid). Must $F(x,y,z)=x\mathbin{\cdot}(y\circ z)=F(x,i(F(c,y,z)),c)$ hold for all $x,y,z\in X$ and every such choice of $X,F,c,i$?

## Source or original work

    Bardakov, Chuzinov, Emel’yanenkov, Ivanov, Kozlovskaya and Leshkov, Set-theoretical solutions of simplex equations, arXiv:2206.08906v1 (17 June 2022). §9.3, Question 9.12, p. 41. The reconstruction and its hypotheses are in Proposition 9.11 on the same page. Corollary 9.3, p. 38, gives the ternary identity.

## Definitions and assumptions

    By Corollary 9.3, the elementary 2-solution condition is $F(F(x,y,z),F(x,t,p),q)=F(x,F(y,t,q),F(z,p,q))$ for all $x,y,z,t,p,q\in X$. Proposition 9.11 requires $F(c,c,c)=c$, $i(F(c,x,c))=F(c,i(x),c)=x$ for all $x\in X$, and $F(i(x),i(y),c)=i(F(x,y,c))$ and $F(c,i(x),i(y))=i(F(c,x,y))$ for all $x,y\in X$. The other operations in the construction are $x*y=F(x,y,c)$ and $x/y=F(c,i(x),y)$.
