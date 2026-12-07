:- use_module(library(plunit)).
:- consult('../src/routes.pl').

:- begin_tests(routes).

test(direct_edge, [nondet]) :-
    edge(begin, a).

test(no_direct_edge, [fail]) :-
    edge(begin, end).

test(reachable_from_begin, set(X == [a, b, begin, c, d, end])) :-
    reachable(begin, X).

test(unknown_place_unreachable, [fail]) :-
    reachable(begin, nowhere).

test(two_paths, all(P == [[begin, a, b, end], [begin, c, d, end]])) :-
    path(begin, end, P).

test(no_path_back_to_start, [fail]) :-
    path(begin, begin, _).

% From c, the cycle end -> begin makes every place reachable, including c.
test(reachable_from_c, set(X == [a, b, begin, c, d, end])) :-
    reachable(c, X).

% path(a, d, P) should find a path based on the same end-begin cycle as prev.
test(path_a_d, all(P == [[a, b, end, begin, c, d]])) :-
    path(a, d, P).

:- end_tests(routes).