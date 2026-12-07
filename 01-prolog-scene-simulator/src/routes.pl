/* Recursion

      a - b 
begin       end
      c - d
*/

%! edge(?From, ?To) is nondet.
%
% True when there is a direct, one-way edge from From to To.
% On backtracking, finds other direct edges.

edge(begin, a).
edge(a, b).
edge(b, end).
edge(begin, c).
edge(c, d).
edge(d, end).
edge(end, begin). % test with cycle.

%! reachable(?From, ?To) is nondet.
%
% True when To is reachable from From by one or more edge/2 steps.
% On backtracking, finds other paths. The same destination may be returned
% more than once if multiple paths reach it.

 :- table reachable/2.

reachable(X, Y) :-
    edge(X, Y).

reachable(X, Y) :-
    edge(X, Z),
    reachable(Z, Y).

%! path(?From, ?To, -Points) is nondet.
%
% Points is a path from From to To, including both endpoints.
path(From, To, Path) :-
    path(From, To, [From], Path).

% Case 1: one step straight to To, if To is new.
path(From, To, Visited, [From, To]) :-
    edge(From, To),
    \+ memberchk(To, Visited).

% Case 2: step to Next, if Next is new, then keep going.
path(From, To, Visited, [From | Rest]) :-
    edge(From, Next),
    \+ memberchk(Next, Visited),
    path(Next, To, [Next | Visited], Rest).
