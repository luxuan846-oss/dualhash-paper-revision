# Claude Code Conversation Export

- **Session ID**: `5b311fd6-992e-4671-8ebe-9f208e9e6c31`
- **Project**: `/Users/liluxuan/Documents/My_Papers/1_DualHash/20260402_SIIMS_mr`
- **Started**: 2026-11-15 11:46
- **Exported**: 2026-11-15 12:07

---

## User (2026-11-15 11:46)

老师说 这个里面用的函数和zhoushenglong老师 https://shenglongzhou.github.io/ 和xiu老师的损失函数是一样的 ？ 我不确定是哪篇文章了

---

## Assistant (2026-11-15 11:48)

老大，**老师说的应当是这一篇**：Shenglong Zhou, Shuai Li, Hui Zhang, Ziyan Luo, *Sharp-peak functions for exactly penalizing binary integer programming*, Mathematical Programming, 2026（[arXiv:2509.00895](https://arxiv.org/abs/2509.00895)，周老师主页 Selected Publications 第 [10] 篇）。

**函数对应关系**

该文的 sharp-peak function（SPF）原型定义在 $x\in[0,1]$ 上：

$$
g(x)=1-\lvert 2x-1\rvert .
$$

令 $t=2x-1$，则 $t\in[-1,1]$，且

$$
g=1-\lvert t\rvert=\bigl\lvert \lvert t\rvert-1\bigr\rvert .
$$

这正是本文 [problem_reformulation.tex:65](paper/sections/problem_reformulation.tex:65) 中 $\ell_1$ W-regularizer 在 $\lambda=1$ 时限制到盒子 $[-1,1]$ 上的形式。**所以在盒子内两者是同一个函数**，只差一个仿射变量替换。

**三处差别**

- **盒子外**：SPF 配合约束 $0\le x\le 1$ 使用；本文的 $\phi$ 定义在全空间，在 $\lvert t\rvert\gt 1$ 处延拓为 $\lvert t\rvert-1$，共轭和凸包络的显式形式依赖这一延拓。
- **函数类的条件**：SPF 的 c2) 要求次梯度在整个盒子上一致有下界 $\lvert\nu\rvert\ge c$；本文 (W3) 只要求在 $[0,\theta]$ 上有下降速率 $c_\theta$。因此 $\lambda\lvert\lvert t\rvert-1\rvert^2$ 属于 W-type，但不属于 SPF。两者都排除了 $x(1-x)$ 这类峰顶光滑的罚函数。
- **问题与算法**：该文处理无约束二元整数规划的精确罚、P-stationarity 和确定性 inexact ADMM；本文处理 $h\circ\mathcal{D}$ 的随机复合问题和 primal-dual 分解。

**关于修老师**

修乃华老师不在这篇的作者里。周老师与修老师合作的是 0/1 loss 系列（SIOPT 2021 的 smoothing Newton、TPAMI 2022 的 $L_{0/1}$ soft-margin SVM），那里的函数是阶跃函数，与 W 型不同。SPF 论文第 2 节引用了这两篇，老师可能是把这条线合在一起说的；建议跟老师确认一句。

该文还指出 $1-\lvert 2x-1\rvert^p$ 已在 Wu & Ghanem 的 $\ell_p$-Box ADMM（TPAMI 2019）中出现过。稿件 `refers.bib` 目前两篇都没有收录。

---

## User (2026-11-15 11:49)

<!-- reply 1 -->
> 修乃华老师不在这篇的作者里。周老师与修老师合作的是 0/1 loss 系列（SIOPT 2021 的 smoothing Newton、TPAMI 2022 的 $L_{0/1}$ soft-margin SVM），那里的函数是阶跃函数，与 W 型不同。SPF 论文第 2 节引用了这两篇，老师可能是把这条线合在一起说的；建议跟老师确认一句。

老师好像就是这个；


好像就是这个 ，给我系列比较相关的。

---

## Assistant (2026-11-15 11:50)

老大，这是周老师主页 "Step (0/1 Loss) Optimization" 一栏的完整系列，按与 DualHash 的相关度排序。**最值得读的是前两篇**。

**系列共用的函数与模型**

0/1 loss 即阶跃函数，对向量计正分量个数：

$$
\ell_{0/1}(t)=\begin{cases}1,& t\gt 0\\ 0,& t\le 0\end{cases}
\qquad
\min_{\mathbf{x}}\; f(\mathbf{x})+\lambda\,\lVert (A\mathbf{x}+\mathbf{b})_+\rVert_0 .
$$

**与本文的关系在结构上**：两者都是「非凸非光滑外层函数复合一个映射」，外层函数的 proximal mapping 有闭式，稳定性概念由 prox 定义（该系列称 P-stationarity）。函数本身的对应仍是上一轮的 sharp-peak 一文：阶跃函数不连续，W 型函数连续。

| 排序 | 文章 | 与 DualHash 的关系 |
|---|---|---|
| 1 | Zhou, Pan, Xiu, Qi, *Quadratic convergence of smoothing Newton's method for 0/1 loss optimization*, SIOPT 31, 2021，[arXiv:2103.14987](https://arxiv.org/abs/2103.14987) | 系列的理论核心：上面的复合模型、阶跃函数 prox 闭式、P-stationarity 与最优性条件 |
| 2 | Wang, Shao, Zhou, Zhang, Xiu, *Support vector machine classifier via $L_{0/1}$ soft-margin loss*, TPAMI 44, 2022，[arXiv:1912.07418](https://arxiv.org/abs/1912.07418) | 同一损失用于 SVM，ADMM 求解并收敛到 P-stationary 点；机器学习应用最直接 |
| 3 | Zhang, Zhou, Li, Xiu, Wang, *A step function based recursion method for 0/1 deep neural networks*, Appl. Math. Comput. 488, 2025，[arXiv:2206.09379](https://arxiv.org/abs/2206.09379) | 阶跃激活的深度网络训练，应用场景最接近 deep hashing 的二值输出 |
| 4 | Zhou, Luo, Xiu, Li, *Computing one-bit compressive sensing via double-sparsity constrained optimization*, TSP 70, 2022，[arXiv:2101.03599](https://arxiv.org/abs/2101.03599) | 观测为 $\operatorname{sgn}$ 量化，与哈希码 $\operatorname{sgn}(\mathcal{D}_i(\mathbf{x}))$ 同属符号量化；信号处理应用 |
| 5 | Zhou, Pan, Xiu, Li, *A 0/1 constrained optimization solving sample average approximation for chance constrained programming*, MOR 50, 2024，[arXiv:2210.11889](https://arxiv.org/abs/2210.11889) | 0/1 函数作约束，半光滑 Newton；与本文较远 |
| 6 | Zhou, Pan, Xiu, *Heaviside set constrained optimization: optimality and Newton method*, 2020，[arXiv:2007.15737](https://arxiv.org/abs/2007.15737) | 第 5 篇的前身预印本 |
| 7 | Wang, Xiu, Zhou, *Optimality conditions for double-sparsity constrained optimization*, Adv. Math. (China) 53(6), 2024 | 第 4 篇模型的最优性条件；无 arXiv 版 |

同栏还有上一轮的 sharp-peak 一文（Math. Program. 2026，[arXiv:2509.00895](https://arxiv.org/abs/2509.00895)），修老师不在作者中，但它是函数形式与本文 $\ell_1$ W-regularizer 一致的那篇。

**引用建议**：若在稿件里体现这条线，第 1 篇适合放在非凸复合优化与 prox 型稳定性的相关工作处，sharp-peak 一文适合放在 W-type regularizer 定义处。第 2–4 篇的函数形式我依据标题与对该系列的了解给出，未逐篇打开正文核对，引用前需看一眼各自的模型式。

---

## User (2026-11-15 11:52)

他们关注的 ”你们这个hash函数和修老师我们提出的阶跃优化(01损失优化)中的01损失函数是一样的[强]“

---

## Assistant (2026-11-15 11:53)

老大，这句话指的是 **hash 函数 $\operatorname{sgn}$**，对应关系成立：**它与 0/1 损失只差一个仿射变换**。

**函数关系**

对 $t\neq 0$，

$$
\operatorname{sgn}(t)=2\,\ell_{0/1}(t)-1 ,
$$

两者只在 $t=0$ 处的取值约定上可能不同（0/1 损失取 $\ell_{0/1}(0)=0$）。码之间的 Hamming 距离也能直接写成 0/1 损失：对 $\mathbf{b},\mathbf{b}'\in\{-1,1\}^d$，

$$
d_H(\mathbf{b},\mathbf{b}')=\sum_{j=1}^{d}\ell_{0/1}\left(-b_j b'_j\right).
$$

**这对本文意味着什么**

输出层取 $\operatorname{sgn}$ 的 hashing 网络，就是末层用阶跃激活的网络，原始的离散哈希问题因此属于他们的阶跃优化框架。两条路线处理同一个不连续性：

- **阶跃优化**直接保留阶跃函数，利用其 prox 闭式和 P-stationarity 设计 Newton 或 ADMM 类算法。
- **DualHash** 把 $\operatorname{sgn}$ 松弛为连续输出加 W-type 罚项，再对 $h\circ\mathcal{D}_i$ 做 primal-dual 分解。

他们自己的连续罚路线是 sharp-peak 一文，其函数与本文 $\ell_1$ W-regularizer 一致，这是上上轮的结论，仍然有效。

**按这个理解重排的相关度**

1. *A step function based recursion method for 0/1 deep neural networks*（Appl. Math. Comput. 2025，[arXiv:2206.09379](https://arxiv.org/abs/2206.09379)）：阶跃激活网络的训练，与 hashing 层最直接对应。
2. *Quadratic convergence of smoothing Newton's method for 0/1 loss optimization*（SIOPT 2021，[arXiv:2103.14987](https://arxiv.org/abs/2103.14987)）：系列的理论核心。
3. *Support vector machine classifier via $L_{0/1}$ soft-margin loss*（TPAMI 2022，[arXiv:1912.07418](https://arxiv.org/abs/1912.07418)）。
4. *Computing one-bit compressive sensing via double-sparsity constrained optimization*（TSP 2022，[arXiv:2101.03599](https://arxiv.org/abs/2101.03599)）：观测本身就是 $\operatorname{sgn}$ 量化。
5. *Sharp-peak functions for exactly penalizing binary integer programming*（Math. Program. 2026，[arXiv:2509.00895](https://arxiv.org/abs/2509.00895)）：对应 W 型罚函数。

**稿件中的落点**：[introduction.tex:16](paper/sections/introduction.tex:16) 讨论 $\operatorname{sgn}$ 不连续带来的困难，那里可以用一句话引用第 1、2 篇作为直接处理阶跃函数的路线；第 5 篇放在 W-type regularizer 定义处。0/1 深度网络一文的模型式我依据标题和摘要层面的了解给出，引用前需打开正文确认其激活函数的具体写法。


