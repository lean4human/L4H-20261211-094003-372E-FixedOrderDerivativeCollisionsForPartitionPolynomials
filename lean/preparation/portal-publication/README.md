# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fixed-order derivative collisions for partition polynomials

## Original statement

    For every positive integer $d$, do there exist two distinct integer partitions $\lambda$ and $\mu$ such that
    $$f_\lambda^{(r)}(1)=f_\mu^{(r)}(1)\qquad\text{for every integer }0\le r\le d?$$
    The pair may depend on $d$. The partition sizes are not prescribed, and no bound on $d$ in terms of the largest parts is imposed.

## Source or original work

    Madeline Locus Dawsey, Tyler Russell, and Dannie Urban. Derivatives and Integrals of Polynomials Associated with Integer Partitions. Journal of Integer Sequences, volume twenty-five, 2022, article twenty-two dot five dot one. Section Three, printed page nine, first paragraph after Question Nine, immediately before Proposition Ten. Partition and partition polynomial definitions are on printed pages one and two.

## Definitions and assumptions

    An integer partition is a finite nonincreasing sequence of positive integers. Its size is the sum of the parts. The empty partition of zero is allowed. If $m_i(\lambda)$ denotes the multiplicity of the part $i$, the partition polynomial is
    $$f_\lambda(x)=\sum_{i\ge 1} m_i(\lambda)x^i.$$
    Only finitely many terms are nonzero. The order-zero derivative is the polynomial itself. Distinct partitions have different multisets of parts.
