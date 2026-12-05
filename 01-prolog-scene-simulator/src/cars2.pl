% Second knowledge base of my own - defining a vehicle with multiple properties.

vehicle(mustang, ford, car).
vehicle(ranger, ford, suv).
vehicle(focus, ford, car).
vehicle(fusion, ford, car).

vehicle(liberty, jeep, suv).
vehicle(compass, jeep, suv).

vehicle(camry, toyota, car).

vehicle(civic, honda, car).
vehicle(passport, honda, suv).


owner(andrew, mustang).
owner(andrew, compass).

owner(sarah, camry).

owner(elizabeth, civic).
owner(elizabeth, passport).

owned_make(Owner, Make) :-
    owner(Owner, Model),
    vehicle(Model, Make, _).

owned_type(Owner, Type) :-
    owner(Owner, Model),
    vehicle(Model, _, Type).

/* Results:

?- consult('cars2.pl').
true.

?- owner(andrew, X).
X = mustang ;
X = compass.

?- owned_make(andrew, X).
X = ford ;
X = jeep.

?- owned_type(andrew, X).
X = car ;
X = suv.

*/
