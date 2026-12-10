# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A400361 conjecture on the exact second-order Pillai minus floor-gcd sum

## Original statement

    For each positive integer $n$, put $P(n)=\sum_{k=1}^{n}\gcd(n,k)$ and $F(n)=\sum_{k=1}^{n}\gcd(n,\lfloor n/k\rfloor)$. Define the signed integer $a(n)=P(n)-F(n)$, the sequence OEIS A400361.
    
    Prove that the series in the following specified constant is absolutely convergent:
    
    $$C=\frac{3}{\pi^2}\left(-\frac12+2\gamma-\frac{6\zeta'(2)}{\pi^2}\right)-\frac{\pi^2}{12}-\frac12\sum_{d=1}^{\infty}\frac{\varphi(d)\bigl(\psi(1+1/d)+\gamma\bigr)}{d^2}.$$
    
    Here $\gamma$ is the Euler–Mascheroni constant, $\varphi$ is Euler’s totient function, $\psi(x)=\Gamma'(x)/\Gamma(x)$ is the digamma function, and $\zeta$ is the Riemann zeta function. Prove that, as $N\to\infty$ through all positive integers,
    
    $$\sum_{n=1}^{N}a(n)=\frac{3}{\pi^2}N^2\log N+CN^2+o(N^2).$$

## Source or original work

    The On-Line Encyclopedia of Integer Sequences (OEIS), A400361 (2026), sequence entry by Ctibor O. Zizka, revision 17. OEIS A400361, revision 17 (2026), COMMENTS, line beginning “Conjecture: Sum_{k=1..n} a(k)”. NAME and OFFSET specify the sequence and its positive index range. The sequence entry credits Ctibor O. Zizka (24 September 2026). The conjecture sentence is unsigned. https://oeis.org/A400361

## Definitions and assumptions

    The indices $n,k,d,N$ are positive integers. Subtraction in $a(n)$ is signed. The logarithm is natural, and the zeta derivative at $2$ is taken on the real restriction of Riemann zeta.
