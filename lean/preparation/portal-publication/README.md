# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Complete monotonicity of the Xu–Yang Mills ratio remainders

## Original statement

    Let the Gaussian Mills ratio be
    
    $$R(x)=e^{x^2/2}\int_x^\infty e^{-t^2/2}\,dt,\qquad x\ge 0.$$
    
    For $a,b\in\mathbb R$, set
    
    $$Y_{a,b}(x)=(x^2+a)R(x)^2+bxR(x).$$
    
    For every positive integer $k$, define the coefficients of equation (3.7), with $\Gamma$ denoting the Euler gamma function, by
    
    $$u_k(a,b)=(b+1)\frac{2^k\Gamma(k+1/2)}{\Gamma(1/2)}+(k-a)(k-1)!\sum_{j=0}^{k-1}\frac{2^j\Gamma(j+1/2)}{\Gamma(1/2)j!}.$$
    
    For a positive integer $n$ and $x>0$, define the finite asymptotic remainder with $b=a-2$ by
    
    $$D_n(x,a)=Y_{a,a-2}(x)-\left(a-1+\sum_{k=1}^n\frac{(-1)^k u_k(a,a-2)}{x^{2k}}\right).$$
    
    Prove that for every integer $n\ge 2$, the function
    
    $$f_n(x)=(-1)^n D_n(x,-1)$$
    
    is completely monotone on $(0,\infty)$. That is, it is infinitely differentiable there and satisfies
    
    $$(-1)^m f_n^{(m)}(x)\ge 0\qquad( m\in\mathbb N_0,\; x>0).$$

## Source or original work

    Hui-Zuo Xu and Zhen-Hang Yang, Higher order monotonicity involving the Mills ratio with applications, Journal of Inequalities and Applications, 2026:98. DOI 10.1186/s13660-026-03505-9. Conjecture 7.1, Section 7, p. 27. Mills ratio on p. 2, equation (1.8) on p. 3, equation (3.7) on p. 6, and Theorem 4.2 on p. 14.

## Definitions and assumptions

    The truncation index is a natural number with $n\ge 2$ and the argument lies in $(0,\infty)$. The derivative order $m$ includes zero. The integral is taken with respect to Lebesgue measure. Conjecture 7.1 does not specify a lower bound on $n$. At $(a,b)=(-1,-3)$, equation (3.7) gives $u_1=u_2=0$, so $D_1(\cdot,-1)=D_2(\cdot,-1)$. Theorem 4.2(i) rules out complete monotonicity of $-D_2(\cdot,-1)$, so $n=1$ fails. Theorem 4.2(i)–(iii) proves the cases $n=2,3,4$ already. The question is the extension to every $n\ge 2$, including the previously untreated range $n\ge 5$. The empty truncation $n=0$ is the case covered at $a=-1$ by Remark 7.1.
