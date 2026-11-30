%% outshuffle - Perfect out-shuffle (faro) simulator
%% Based on: prologgame, Vetusia Card Language Builder (card decks)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(faro(K, Deck), Out) :- shuffles(K, Deck, Out).

shuffles(0, D, D) :- !.
shuffles(K, D0, D) :- out_shuffle(D0, D1), K1 is K - 1, shuffles(K1, D1, D).

out_shuffle(D, S) :- length(D, N), H is N // 2, length(Top, H), append(Top, Bottom, D), interleave(Top, Bottom, S).

interleave([], [], []).
interleave([A|As], [B|Bs], [A, B|S]) :- interleave(As, Bs, S).
