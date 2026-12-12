# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can entangled qubit states exceed the fully separable Wigner distance bound?

## Original statement

    Use the fixed Wootters product frame. For each $n\ge 2$, let $C_n(\rho)$ be the $\ell^1$ distance of the Wigner function of an $n$-qubit density matrix $\rho$ to the convex hull of the Wigner functions of all pure $n$-qubit Pauli stabilizer states. The maximum of $C_n$ among fully separable states is
    $$
    B_n=\left(\frac{1+\sqrt{3}}{2}\right)^n-1.
    $$
    Does there exist an integer $n\ge 2$ and an $n$-qubit density matrix $\rho$ that is entangled and satisfies $C_n(\rho)>B_n$? For the two-qubit case, the same existence question with $n=2$ asks whether $C_2(\rho)>\sqrt{3}/2$ is possible.

## Source or original work

    Soumyojyoti Dutta and Tushar, A Phase-Space Geometric Measure of Magic in Qubit Systems, arXiv:2603.20792v4 (2026), printed page 15, Section 8.4, item (v), Maximum of C for two and more qubits.

## Definitions and assumptions

    An $n$-qubit density matrix is positive semidefinite and has trace one on $(\mathbb{C}^2)^{\otimes n}$. Fully separable states are convex mixtures of tensor products of $n$ single-qubit density matrices. Here an entangled state means one outside that convex hull.
    
    For $q,p\in\mathbb{F}_2$, set
    $$
    A_{q,p}=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr).
    $$
    At $\alpha=(\alpha_1,\ldots,\alpha_n)$, set $A_\alpha=\bigotimes_{j=1}^n A_{\alpha_j}$ and $W_\rho(\alpha)=2^{-n}\operatorname{Tr}(\rho A_\alpha)$. The $\ell^1$ norm sums absolute values over all phase points. A pure Pauli stabilizer state is the normalized rank-one projector onto the common $+1$ eigenspace of an abelian subgroup of order $2^n$ of the $n$-qubit Pauli group. Pauli group elements are tensor products of $I,X,Y,Z$ with a scalar phase in $\{1,-1,i,-i\}$. The free Wigner polytope includes the Wigner functions of entangled stabilizer states.

## Source attribution

Authors: Soumyojyoti Dutta, Tushar

Location: arXiv:2603.20792v4, printed page 15, Section 8.4, item (v), the question following the fully separable maxima.

Dutta and Tushar defined the Wigner distance to the full stabilizer polytope and proved the fully separable maximum at every qubit count. They report numerical optimization over two-qubit pure states and a three-qubit comparison with the Hoggar state.

Previous manuscript commit: `c17683d244c376dfb307017cb1f3717de4e2958e`

## 中文题名

纠缠量子比特态能否超过全可分态的 Wigner 距离上界？

## 中文题面

固定 Wootters 乘积框架。对每个 $n\ge 2$，记 $C_n(\rho)$ 为 $n$ 量子比特密度矩阵 $\rho$ 的 Wigner 函数到所有纯 $n$ 量子比特 Pauli 稳定子态的 Wigner 函数所张成的凸包的 $\ell^1$ 距离。$C_n$ 在全可分态上的最大值为
$$
B_n=\left(\frac{1+\sqrt{3}}{2}\right)^n-1.
$$
是否存在整数 $n\ge 2$ 和纠缠的 $n$ 量子比特密度矩阵 $\rho$，使得 $C_n(\rho)>B_n$？取 $n=2$ 时，相应的存在性问题是能否达到 $C_2(\rho)>\sqrt{3}/2$。

## 中文假设

$n$ 量子比特密度矩阵是 $(\mathbb{C}^2)^{\otimes n}$ 上迹为一的半正定矩阵。全可分态是由 $n$ 个单量子比特密度矩阵的张量积所组成的凸混合。这里的纠缠态指该凸包之外的密度矩阵。

对 $q,p\in\mathbb{F}_2$，定义
$$
A_{q,p}=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr).
$$
对相点 $\alpha=(\alpha_1,\ldots,\alpha_n)$，令 $A_\alpha=\bigotimes_{j=1}^n A_{\alpha_j}$，$W_\rho(\alpha)=2^{-n}\operatorname{Tr}(\rho A_\alpha)$。$\ell^1$ 范数对所有相点取绝对值之和。纯 Pauli 稳定子态是 $n$ 量子比特 Pauli 群的一个阶为 $2^n$ 的阿贝尔子群的共同 $+1$ 特征空间上的归一化秩一投影。Pauli 群元素为 $I,X,Y,Z$ 的张量积乘以相位 $\{1,-1,i,-i\}$ 中的一个标量。自由 Wigner 多胞体也包含纠缠稳定子态的 Wigner 函数。

## 中文来源说明

Soumyojyoti Dutta 与 Tushar，《A Phase-Space Geometric Measure of Magic in Qubit Systems》，arXiv:2603.20792v4（2026 年），印刷第 15 页，第 8.4 节第 (v) 项，两个及更多量子比特的 Wigner 距离最大值。

## Mathematical value

Decides whether the exact fully separable maximum is also the global Wigner distance maximum at every qubit count.

## 中文价值说明

判定全可分态的精确最大值是否在所有量子比特数下都等于 Wigner 距离的全局最大值。
