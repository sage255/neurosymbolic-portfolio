% First exercise suggested by AI

person(alice).
person(bob).
person(carol).

likes(alice, prolog).
likes(bob, python).
likes(carol, prolog).
likes(alice, python).

/* Results:
?- consult('facts.pl').
true.

?- person(bob).
true.

?- person(jim).
false.

?- likes(alice, X).
X = prolog ;
X = python.

?- likes(bob, cplusplus).
false.

?- likes(bob, X).
X = python.

? - 
*/