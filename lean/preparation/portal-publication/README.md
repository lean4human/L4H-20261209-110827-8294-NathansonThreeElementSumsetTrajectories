# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson’s Problem 12 on initial sumset-size trajectories of three integers

## Original statement

    Compute the set $R^{\sharp}_{\mathbb Z}(\ell,3)$ of all initial trajectories $(|A|,|2A|,\ldots,|\ell A|)$ of three-element sets $A\subseteq\mathbb Z$ for every integer $\ell\ge 4$. Show that
    
    $$
    R^{\sharp}_{\mathbb Z}(\ell,3)
     = \bigl\{(f_b(1),\ldots,f_b(\ell))\ \bigm|\ b\in\mathbb Z,\ 2\le b\le\ell+1\bigr\},
    \qquad
    f_b(h)=\binom{h+2}{2}-\binom{\max(0,h+2-b)}{2}.
    $$

## Source or original work

    Melvyn B. Nathanson, Problems in Additive Number Theory, VI: Sizes of Sumsets of Finite Sets, arXiv:2411.02365v5 (2025), DOI 10.48550/arXiv.2411.02365.

## Definitions and assumptions

    For $h\ge 1$, the ordinary sumset $hA$ consists of all sums of exactly $h$ elements of $A$, with repetitions allowed. A single set $A$ supplies all $\ell$ coordinates. For $n=0$ or $n=1$ use $\binom{n}{2}=0$.
