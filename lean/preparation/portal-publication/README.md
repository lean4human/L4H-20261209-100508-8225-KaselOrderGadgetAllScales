# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kasel’s all-scale order gadget conjecture for the Erdős–Graham two-set permutation problem

## Original statement

    For every integer $M \ge 16$, the order gadget $\mathrm{OG}(M)$ is infeasible. That is, no strict linear order $\prec$ on the integers $\{M+1,\ldots,2M\}$ satisfies both conditions below.

## Source or original work

    William Kasel. Structural rigidity in the Erdős–Graham two-set permutation problem. arXiv:2609.02939v1, 31 August 2026. Remark 30 in §6 states the conjecture on p. 14. Definition 15 in §5 defines the gadget on p. 8.

## Definitions and assumptions

    1. For all $a<b<c$ in the block with $a+c=2b$, neither $a\prec b\prec c$ nor $c\prec b\prec a$ holds.
    2. For each $x\in\{15,16\}$ and each integer $j$ with $1\le j\le\lfloor x/2\rfloor$, the guard $2M+2j-x$ precedes the bottom $M+j$ in $\prec$.
    
    These are seven guard inequalities for $x=15$ and eight for $x=16$.
