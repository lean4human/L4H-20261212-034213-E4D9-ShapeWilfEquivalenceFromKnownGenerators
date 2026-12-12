# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the known generators give every shape-Wilf equivalence?

## Original statement

    Let $\equiv_{\mathrm{sh}}$ denote shape-Wilf equivalence of finite permutations. Let $\equiv_{\mathrm{gen}}$ be the smallest equivalence relation containing
    $$k(k-1)\cdots 1\equiv_{\mathrm{gen}}12\cdots k\quad(k\ge 1),\qquad 231\equiv_{\mathrm{gen}}312$$
    and closed under taking the direct sum with the same permutation on the right:
    $$\alpha\equiv_{\mathrm{gen}}\beta\ \Longrightarrow\ \alpha\oplus\gamma\equiv_{\mathrm{gen}}\beta\oplus\gamma.$$
    Does $\alpha\equiv_{\mathrm{sh}}\beta$ imply $\alpha\equiv_{\mathrm{gen}}\beta$ for every pair of finite permutations $\alpha,\beta$? Equivalently, can every shape-Wilf-equivalent pair be connected by a finite chain of the displayed replacements in either direction, with an arbitrary common right summand on each step? A negative answer requires a shape-Wilf-equivalent pair that lies in different classes of the generated relation.

## Source or original work

    Vincent Vatter, An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting, arXiv:2602.16355v2 (2026). Question Three dot Five, page twelve, in the section on equivalence.

## Definitions and assumptions

    A Ferrers board is a finite diagram closed to the left and down, in coordinates increasing to the right and up. A full rook placement has exactly one rook in each row and column of the board. It contains a permutation $\sigma$ if some selected columns and rows form a full square subboard whose rooks have relative order $\sigma$. Every intersection of a selected column and a selected row must belong to the board.
    
    For a Ferrers board $\lambda$, let $\operatorname{Av}_{\lambda}(\sigma)$ be the set of full rook placements on $\lambda$ avoiding $\sigma$. The relation $\alpha\equiv_{\mathrm{sh}}\beta$ means that every such board satisfies $|\operatorname{Av}_{\lambda}(\alpha)|=|\operatorname{Av}_{\lambda}(\beta)|$. In $\alpha\oplus\gamma$, the entries of $\alpha$ come first, followed by the entries of $\gamma$ increased by $|\alpha|$.
