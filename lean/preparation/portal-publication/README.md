# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s Conjecture 5.2 on the first letter of a permutation with fixed major index

## Original statement

    For every integer k > 0, do there exist monic rational polynomials P and Q of degrees k + 1 and k such that, for every n ≥ k admitting a permutation of major index k, Q(n) ≠ 0 and the mean first letter among these permutations equals P(n)/((k + 1)Q(n))?

## Source or original work

    Peter Kagey, Expected value of letters of permutations with a given number of k-cycles, arXiv:2112.05281v1 (10 December 2021), §5.2, Conjecture 5.2, p. 20. The target is the general rational-function assertion. The paper displays the cases k = 1, 2, 3, 4 in equations (5.3)–(5.6).

## Definitions and assumptions

    Write permutations of {1,…,n} in one-line notation and weight them uniformly. Their major index is the sum of all positions i with π(i) > π(i+1), counting positions from 1. The conditional mean is defined only for a nonempty class. For example, the classes at (n,k)=(1,1) and (2,2) are empty. For a fixed k the same two polynomials must work across all admissible n.
