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

%! reachable(?From, ?To) is nondet.
%
% True when To is reachable from From by one or more edge/2 steps.
% On backtracking, finds other paths. The same destination may be returned
% more than once if multiple paths reach it.

reachable(X, Y) :-
    edge(X, Y).

reachable(X, Y) :-
    edge(X, Z),
    reachable(Z, Y).

%! path(?From, ?To, -Points) is nondet.
%
% Points is a path from From to To, including both endpoints.
path(X, Y, [X, Y]) :-
    edge(X, Y).

path(X, Y, [X | Rest]) :-
    edge(X, Z),
    path(Z, Y, Rest).

/* Results:

?- consult('routes.pl').
true.

?- edge(begin, a).
true ;
false.

?- edge(begin, end).
false.

?- reachable(c, b).
false.

?- reachable(a, end).
true ;
false.

?- reachable(begin, end).
true ;
true ;
false.

?- path(a, end).
ERROR: Unknown procedure: path/2
ERROR:     However, there are definitions for:
ERROR:         path/3
false.

?- path(a, end, Path).
Path = [a, b, end] ;
false.

?- path(begin, end, Path).
Path = [begin, a, b, end] ;
Path = [begin, c, d, end] ;
false.

?- 

*/
