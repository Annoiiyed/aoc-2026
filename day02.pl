:- module(day02, [run/0]).

%-- Define the order of colours
next_colour(r, o).
next_colour(o, y).
next_colour(y, g).
next_colour(g, b).
next_colour(b, v).
next_colour(v, r).

reverse_wheel([r,v,b,g,y,o]).

% If the colours match and there hasn't been a move yet,
% cycle to the next instance of Ca
dist_from_(Ca, Ca, 0, 6) :- !.

% If the colours match after the first move, we're done
dist_from_(Ca, Ca, Acc, Acc) :- !.

% Cb is NOT the next colour for Ca; acc increments and we cycle to the distance from Ca+1 to Cb
dist_from_(Ca, Cb, Acc, Distance) :-
  next_colour(Ca, Cnext),
  AccNext is Acc + 1,
  dist_from_(Cnext, Cb, AccNext, Distance).

dist_from(Ca, Cb, Distance) :-
  dist_from_(Ca, Cb, 0, Distance).

%-- Cycle for the whole route!
route_distance_([_Last], Acc, Acc).

route_distance_([Curr, Next], Acc, Distance) :-
  dist_from(Curr, Next, Step),
  AccNext is Acc + Step,
  route_distance_([Next], AccNext, Distance).

route_distance_([Curr,Next|Rest], Acc, Distance) :-
  dist_from(Curr, Next, Step),
  AccNext is Acc + Step,
  route_distance_([Next|Rest], AccNext, Distance).

route_distance(Route, Distance) :-
  route_distance_([r|Route], 0, Distance).

wheel_dist(Wheel, Colour, Dist) :-
  nth0(Index, Wheel, Colour),
  Dist is 6 - Index.

longest_route([Start|Route], LongestRoute) :-
  reverse_wheel(Wheel),
  maplist(wheel_dist(Wheel), [Start|Route], Dists),
  pairs_keys_values(Pairs, Dists, [Start|Route]),
  keysort(Pairs, Sorted),
  reverse(Sorted, LongestRoutePairs),
  pairs_values(LongestRoutePairs, LongestRoute).

% obbvb / 16
% roygbv / 11
% vbgyor / 30
% vvvvvv / 35

run :-
  read_file_to_string("inputs/2", Raw, []),
  split_string(Raw, "", "\n ", [Line]),
  string_chars(Line, Route),
  route_distance(Route, Distance),
  format('Route: ~w~n & Distance: ~w~n', [Route, Distance]),
  longest_route(Route, LongestRoute),
  route_distance(LongestRoute, LongestDisance),
  format('LongestRoute: ~w~n & LongestDisance: ~w~n', [LongestRoute, LongestDisance]).

