# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Howroyd’s conjecture on the maximum number of rooks with escape paths

## Original statement

    Place at most one rook per square of an $n\times n$ board. Test each rook separately, keeping every other rook fixed. It must be able to reach a boundary square by steps to empty squares sharing a side. Turns are allowed. A rook already on the boundary can leave at once. Write $a(n)$ for the largest possible number of rooks.
    
    For $k=\lfloor n/3\rfloor$ put
    $$B(n)=\begin{cases}2k(3k+1)&n=3k,\\6k^2+6k+1&n=3k+1,\\(2k+1)(3k+4)&n=3k+2.\end{cases}$$
    Is $a(n)=B(n)$ for every positive integer $n$?

## Source or original work

    Andrew Howroyd proposed equality in OEIS A335445, revision 66, on November 29, 2026. Nicholas Tran introduced the rook sequence in 2020.

## Definitions and assumptions

    The side length $n$ is a positive integer. Paths may share empty squares because rooks are tested one at a time. The occupied squares may be disconnected.
