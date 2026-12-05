% First knowledge base of my own, with AI help on owned_make().

make(ford).
make(jeep).
make(honda).
make(toyota).

owner(andrew, mustang).
owner(andrew, compass).

owner(sarah, camry).

owner(elizabeth, civic).
owner(elizabeth, passport).

model(mustang, ford).
model(ranger, ford).
model(focus, ford).
model(fusion, ford).

model(liberty, jeep).
model(compass, jeep).

model(camry, toyota).

model(civic, honda).
model(passport, honda).

owned_make(Owner, Make) :-
    owner(Owner, Model),
    model(Model, Make).

/* Results:

?- consult('cars.pl')
|    .
true.

?- make(_).
true ;
true ;
true ;
true.

?- make(X).
X = ford ;
X = jeep ;
X = honda ;
X = toyota.

?- model(x).
ERROR: Unknown procedure: model/1
ERROR:     However, there are definitions for:
ERROR:         model/2
false.

?- model(X,Y).
X = mustang,
Y = ford ;
X = ranger,
Y = ford ;
X = focus,
Y = ford ;
X = fusion,
Y = ford ;
X = liberty,
Y = jeep ;
X = compass,
Y = jeep ;
X = camry,
Y = toyota ;
X = civic,
Y = honda ;
X = passport,
Y = honda.

?- owner(Andrew, X).
Andrew = andrew,
X = mustang ;
Andrew = andrew,
X = compass ;
Andrew = sarah,
X = camry ;
Andrew = elizabeth,
X = civic ;
Andrew = elizabeth,
X = passport.

?- owner(andrew, X).
X = mustang .

?- owner(andrew, X).
X = mustang ;
X = compass.

?- owned_make(andrew, X).
X = ford ;
X = jeep.

?- 

*/