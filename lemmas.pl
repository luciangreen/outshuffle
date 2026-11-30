% Machine-checked lemmas for outshuffle: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(permutation).
lemma_name(ends_fixed).
lemma_name(position_law).

lemma(permutation, faro(_, D), Out) :- msort(D, S), msort(Out, S).
lemma(ends_fixed, faro(_, D), Out) :- D = [F|_], Out = [F|_], last(D, L), last(Out, L).
% position law: the card at 0-based position i moves to 2^K * i mod (n-1) (for i < n-1)
lemma(position_law, faro(K, D), Out) :- length(D, N), M is N - 1, ( M =:= 1 -> true ; forall((nth0(I, D, C), I < M), (J is (2^K * I) mod M, nth0(J, Out, C))) ).
