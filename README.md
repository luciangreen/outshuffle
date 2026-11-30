# outshuffle

Perfect out-shuffle (faro) simulator

Performs K perfect out-shuffles (faro shuffles) on an even-sized deck: cut it exactly in half and interleave the halves, keeping the top card on top.

Based on: prologgame, Vetusia Card Language Builder (card decks)

## Usage

```prolog
?- consult('outshuffle.pl').

?- run(faro(0,[1,2]), Out).
Out = [1,2].

?- run(faro(1,[1,2,3,4]), Out).
Out = [1,3,2,4].

?- run(faro(3,[1,2,3,4,5,6,7,8]), Out).
Out = [1,2,3,4,5,6,7,8].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `outshuffle.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
