% ------------------------------
% Family Tree — Prolog (SWI-Prolog)
% File: family_tree.pl
% ------------------------------

% ---- Basic facts ----
% parent(Parent, Child).
parent(john,   bob).
parent(alice,  bob).
parent(john,   carol).
parent(alice,  carol).

parent(bob,    emma).
parent(diana,  emma).
parent(bob,    frank).
parent(diana,  frank).

parent(carol,  grace).
parent(ethan,  grace).

parent(nathan, diana).
parent(mary,   diana).

% gender
male(john).
male(bob).
male(ethan).
male(nathan).
male(frank).

female(alice).
female(carol).
female(diana).
female(mary).
female(emma).
female(grace).

% ---- Convenience predicates ----
child(C, P) :- parent(P, C).

mother(M, C) :- parent(M, C), female(M).
father(F, C) :- parent(F, C), male(F).

% ---- Recursive ancestry utilities ----
ancestor(A, D) :- parent(A, D).
ancestor(A, D) :- parent(A, X), ancestor(A, X, D).

ancestor(A, Mid, D) :- parent(Mid, D), ancestor(A, Mid).

nth_ancestor(1, A, D) :- parent(A, D).
nth_ancestor(N, A, D) :-
    N > 1,
    N1 is N - 1,
    parent(A, X),
    nth_ancestor(N1, X, D).

% ---- Required derived relationships ----
grandparent(GP, GC) :- nth_ancestor(2, GP, GC).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(B, S) :- sibling(B, S), male(B).
sister(Sis, S) :- sibling(Sis, S), female(Sis).

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% ---- Descendants via recursion ----
descendant(D, A) :- parent(A, D).
descendant(D, A) :-
    parent(A, X),
    descendant(D, X).

all_descendants(A, List) :-
    setof(D, descendant(D, A), List), !.
all_descendants(_, []) :- true.

print_descendants(A) :-
    all_descendants(A, L),
    format('Descendants of ~w:~n', [A]),
    forall(member(X, L), format('- ~w~n', [X])).
