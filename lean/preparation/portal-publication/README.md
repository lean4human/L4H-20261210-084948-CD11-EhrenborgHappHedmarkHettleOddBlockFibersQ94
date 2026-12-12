# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniform fibers for odd-block partitions (Ehrenborg–Happ–Hedmark–Hettle, Question 9.4)

## Original statement

    Let $m,r\ge 0$ be integers and put $n=2r$. Let $A_{m,r}$ be the set of partitions of $[m+2r]$ into $2r$ blocks of odd size. Let $B_{m,r}$ be the set of partitions of $[m+r]$ into $r$ blocks such that, when the blocks are ordered by increasing least element, the least element of block $i$ is congruent to $i$ modulo $2$ for each $1\le i\le r$. For every $m,r$, does there exist a map $f\colon A_{m,r}\to B_{m,r}$ such that $|f^{-1}(\{b\})|=2^m$ for every $b\in B_{m,r}$?

## Source or original work

    Richard Ehrenborg, Alex Happ, Dustin Hedmark, and Cyrus Hettle, Box polynomials and the excedance matrix, arXiv:1708.09804v1 (31 August 2017). §9, Question 9.4, printed and PDF p. 21. Standard form is defined in §4, p. 8. Propositions 4.2 and 4.3 are on pp. 10–11.

## Definitions and assumptions

    For $q\ge 0$, use $[q]=\{1,\ldots,q\}$ with $[0]=\varnothing$. A partition consists of pairwise disjoint nonempty blocks covering the set. The empty set has one partition into zero blocks.

## Source attribution

Authors: Richard Ehrenborg, Alex Happ, Dustin Hedmark, Cyrus Hettle

Location: §9, Question 9.4, printed and PDF p. 21. Standard form is defined in §4, p. 8. Propositions 4.2 and 4.3 are on pp. 10–11.

Ehrenborg, Happ, Hedmark, and Hettle pose the uniform-fiber map question in Question 9.4. The cited Trureturing dossier disproves the universal statement using two source blocks and one extra element. Its deletion and insertion bijection gives the requested fibers for even excess. Over the full parameter range it treats the codomain with an even number of positions after the last block minimum, using the empty-partition convention at zero blocks.

Previous manuscript commit: `36caf86f45f0def89aaee23e185fe3319c999aac`

## 中文题面

设 $m,r\ge 0$ 为整数，令 $n=2r$。记 $A_{m,r}$ 为把 $[m+2r]$ 划分成 $2r$ 个奇数大小的块所得到的全体集合划分。记 $B_{m,r}$ 为 $[m+r]$ 的所有满足以下性质的 $r$ 块划分。按块的最小元素递增排列后，对于每个 $1\le i\le r$，第 $i$ 块的最小元素与 $i$ 模 $2$ 同余。是否对每一对 $m,r$ 都存在映射 $f\colon A_{m,r}\to B_{m,r}$，使得每个 $b\in B_{m,r}$ 都满足 $|f^{-1}(\{b\})|=2^m$？

## Mathematical value

A map whose fibers all have size two raised to the difference between the size of the source ground set and its block count would explain that factor combinatorially in the paper’s proposed relation between the two partition families.

## 中文价值说明

如果存在这样的映射，使每条纤维的大小均为二的幂，且指数等于源划分的底集大小减去块数，它就能为论文所述两类划分计数关系中的这一因子提供组合解释。
