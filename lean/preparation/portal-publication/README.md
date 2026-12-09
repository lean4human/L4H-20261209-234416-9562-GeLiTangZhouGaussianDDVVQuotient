# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The expected DDVV quotient for independent Gaussian ensembles (Ge–Li–Tang–Zhou, Question 4.1)

## Original statement

    For the independent Gaussian samples below, define the DDVV quotient by
    $$
    Q(B_1,\ldots,B_m)=\frac{\sum_{r,s=1}^m\|[B_r,B_s]\|_F^2}{\left(\sum_{r=1}^m\|B_r\|_F^2\right)^2}.
    $$
    The sum is over ordered pairs and $[A,B]=AB-BA$. Set $Q=0$ at the all-zero family. For each $\beta\in\{1,2,4\}$, put $d_\beta=n+\beta\binom{n}{2}$. Does the expected quotient satisfy the following identity for every matrix order $n\ge 1$, sample count $m\ge 1$ and common scale $\sigma>0$?
    $$
    \mathbb{E}\!\left[Q(B_1,\ldots,B_m)\right]=\frac{\beta n(m-1)(d_\beta-1)}{d_\beta(md_\beta+2)}.
    $$
    For the same quaternionic samples, let $\Psi$ denote the standard complex representation. With the ordinary complex Frobenius norm on its $2n\times 2n$ matrices, does the expected quotient satisfy the following identity?
    $$
    \mathbb{E}\!\left[Q(\Psi(B_1),\ldots,\Psi(B_m))\right]=\frac{2n(m-1)(d_4-1)}{d_4(md_4+2)}.
    $$

## Source or original work

    Jianquan Ge, Fagui Li, Zizhou Tang and Yi Zhou, A survey on the DDVV-type inequalities, arXiv:2402.01085v1 (2 February 2024). Journal DOI 10.11845/sxjz.2024001a. §4.1, Question 4.1, p. 15, first sentence and displayed quotient. The sampling law here specializes that question to independent equal-scale Gaussian ensembles. The norm convention is in §1 (p. 2), and the complex representation is in §3.2 (p. 11).

## Definitions and assumptions

    The scalar algebra $\mathbb{F}$ is $\mathbb{R}$, $\mathbb{C}$ or $\mathbb{H}$ for the Gaussian orthogonal ensemble (GOE), Gaussian unitary ensemble (GUE) or Gaussian symplectic ensemble (GSE), respectively. The corresponding $\beta$ is the real dimension of $\mathbb{F}$. Draw $B_1,\ldots,B_m$ independently from the centered Gaussian law on the full real vector space of self-adjoint $n\times n$ matrices over $\mathbb{F}$. The covariance is $\sigma^2 I$ in an orthonormal basis for the real Frobenius inner product. Thus all real orthonormal coordinates are independent $N(0,\sigma^2)$ variables. The squared Frobenius norm is $\|A\|_F^2=\sum_{i,j}|A_{ij}|^2$ over each scalar algebra.
    
    For complex matrices $X,Y$, the second identity uses the following representation, with bars denoting entrywise complex conjugation.
    $$
    \Psi(X+Y\mathbf{j})=\begin{pmatrix}X&Y\\-\overline{Y}&\overline{X}\end{pmatrix}.
    $$
