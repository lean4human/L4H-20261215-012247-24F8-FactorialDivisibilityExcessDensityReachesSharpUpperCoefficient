# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 400: Density-one factorial divisibility excess at the sharp asymptotic bound

## Original statement

    For every fixed $k$ as above, is $g_k(n)=c_k\log x+o(\log x)$ for almost all integers $1\le n<x$ as the positive integer $x$ tends to infinity? Specifically, does the following limit hold for every $\varepsilon>0$?
    $$\lim_{x\to\infty}\frac{\#\{n\in\mathbb{Z}:1\le n<x,\ \lvert g_k(n)-c_k\log x\rvert\le\varepsilon\log x\}}{x}=1.$$

## Source or original work

    Paul Erdős and Ronald Graham, Old and New Problems and Results in Combinatorial Number Theory (1980), printed page 77, lower half.

## Definitions and assumptions

    Fix an integer $k\ge 2$. For each integer $n\ge 1$, let $g_k(n)$ be the maximum of $a_1+\cdots+a_k-n$ over positive integers $a_1,\ldots,a_k$ satisfying $a_1!\cdots a_k!\mid n!$. All logarithms are natural. Let $c_k$ be the infimum of real numbers $C$ for which $g_k(n)<C\log n$ holds for all sufficiently large $n$. This is the best asymptotic upper coefficient.
