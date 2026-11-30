# Proof: outshuffle

## Specification

`run(faro(K, D), Out)` for |D| = 2n: one out-shuffle maps [a₁..aₙ, b₁..bₙ] to [a₁, b₁, a₂, b₂, …, aₙ, bₙ]. Out is the result of K shuffles.

## Proof

**Termination.** K decreases to 0.

**Correctness.** `length(Top, n)` fixes the cut point exactly at half, and `interleave/3` zips the halves together, by induction.

**Position theorem.** One out-shuffle sends the card at 0-based position i < 2n−1 to position 2i mod (2n−1), and the last card stays where it is. By induction on K, position i goes to 2ᴷ·i mod (2n−1). The `position_law` lemma checks every card of every deck against this closed form, which gives an independent derivation. The top and bottom cards stay fixed.

**Determinism.** `length/2` with a fixed H, and interleave has disjoint heads.

## Lemmas (machine-checked on all 200 pairs)

- `permutation`
- `ends_fixed`
- `position_law`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
