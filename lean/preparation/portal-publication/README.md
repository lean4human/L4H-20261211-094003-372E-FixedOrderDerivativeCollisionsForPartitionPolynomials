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

## Source attribution

Authors: Madeline Locus Dawsey, Tyler Russell, Dannie Urban

Location: Section Three, printed page nine, first paragraph after Question Nine, immediately before Proposition Ten. Partition and partition polynomial definitions are on printed pages one and two. 第三节印刷第九页，问题九之后、命题十之前的第一段。整数分拆和分拆多项式的定义见印刷第一页和第二页。

Dawsey, Russell, and Urban pose the fixed-order search and prove a second-order case in Proposition Ten. They credit Matthew Just for introducing partition polynomials. 道西、拉塞尔和厄本提出这一固定阶数的子问，并在命题十中证明二阶情形。论文将分拆多项式的引入归功于 Matthew Just。

Previous manuscript commit: `de372a6c3c02d479aeaac42240f45c2f439c1311`

## 中文题面

对每个正整数 $d$，是否都存在两个不同的整数分拆 $\lambda$ 和 $\mu$，使得
$$f_\lambda^{(r)}(1)=f_\mu^{(r)}(1)\qquad\text{对每个满足 }0\le r\le d\text{ 的整数 }r\text{ 都成立？}$$
这对分拆可以随 $d$ 选取。分拆大小未预先指定，$d$ 不受两个分拆最大部件的限制。
