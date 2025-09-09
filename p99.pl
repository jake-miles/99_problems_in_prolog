last([X], X).
last([_|Xs], X) :-
    last(Xs, X).

next_to_last([X,_], X).
next_to_last([_|Xs], X) :-
    next_to_last(Xs, X).

element_at(X, [X|Xs], 1).
element_at(X, [_|Xs], N) :-
    element_at(X, Xs, N0),
    N #= N0 + 1.

length([], 0).
length([_,Xs], N) :-
    length(Xs, N0),
    N #= N + 1.

reverse([], []).
reverse(Xs, R)) :-
    reverse_aux(Xs, [], R).

reverse_aux([], Racc, Racc).

reverse_aux([X|Xs], Racc0, Racc) :-
    reverse_aux(Xs, [X|Racc0], Racc).

palindrome(L) :-
    reverse(L, L).

flatten_deep(Xs, Flat) :-
    flatten_aux(Xs, [], FlatReversed),
    reverse(FlatReversed, Flat).

flatten_aux([], Acc, Acc).

flatten_aux([[]|Rest], Acc, Flat) :-
    flatten_aux(Rest, Acc, Flat).

flatten_aux([[X|RestOfList], Rest], Acc, Flat) :-
    flatten_aux(RestOfList, [X|Acc], FirstFlat),
    flatten_aux(Rest, FirstFlat, Flat).

flatten_aux(X, Acc, [X|Acc]).

eliminate_dups(Xs, Unique) :-
    eliminate_dups_aux(Xs, UniqueRev),
    reverse(UniqueRev, Unique).

eliminate_dups_aux([], Acc, Acc).

eliminate_dups_aux([X|Xs], [X|Acc0], Acc) :-
    eliminate_dups_aux(Xs, [X|Acc0], Acc).

eliminate_dups_aux([X|Xs], [Y|Acc0], Acc) :-
    X \= Y,
    eliminate_dups_aux(Xs, [Y,X|Acc0], Acc).

pack_dups(L, Packed) :-
    pack_dups_aux(L, [], Packed).

pack_dups_aux([], Acc, Acc).

pack_dups_aux([X|Rest], [[X|Xs]|Acc0], Acc) :-
    pack_dups_aux(Rest, [[X,X|Xs]|Acc0], Acc).

pack_dups_aux([X|Rest], [[Y|Ys]|Acc0], Acc) :-
    X \= Y,
    pack_dups_aux(Rest, [[X],[Y|Ys]|Acc0], Acc).
