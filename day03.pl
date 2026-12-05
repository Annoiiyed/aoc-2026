:- module(day03, [run/0]).
:- use_module(library(plunit)).

cell('#', t).
cell('.', e).

row(Line, Row) :-
  string_chars(Line, Chars),
  maplist(cell, Chars, Row).

parse_forest(Raw, Forest) :-
  split_string(Raw, "\n", " ", Lines),
  exclude(==(""), Lines, MapLines),
  maplist(row, MapLines, Forest).

tree(Forest, X-Y) :-
  nth0(Y, Forest, Row),
  nth0(X, Row, t).

corners(X-Y, N, Rot, [X-Y, B, C, D]) :-
  Bx is X + N - Rot,
  By is Y + Rot,
  B = Bx-By,
  Cx is Bx - Rot,
  Cy is By + N - Rot,
  C = Cx-Cy,
  Dx is Cx - N + Rot,
  Dy is Cy - Rot,
  D = Dx-Dy.

square(Forest, X-Y, N, Rot) :-
  corners(X-Y, N, Rot, Corners),
  maplist(tree(Forest), Corners).

squares_from_(Forest, ForestLength, X-Y, Count) :-
  % length(Range, ForestLength),
  aggregate_all(
    count,
    (
      between(1, ForestLength, N),
      MaxRot is N - 1,
      between(0, MaxRot, Rot),
      square(Forest, X-Y, N, Rot)
    ),
  Count).

squares_in_forest(Forest, Total) :-
  length(Forest, ForestLength),
  findall(X-Y, tree(Forest, X-Y), Trees),
  maplist(
    squares_from_(Forest, ForestLength),
    Trees,
    Squares
  ),
  sum_list(Squares, Total).

run :-
  read_file_to_string("inputs/3", Raw, []),
  parse_forest(Raw, Forest),
  squares_in_forest(Forest, Squares),
  format("Squares: ~w~n", [Squares]).

:- begin_tests(day03).

example(grid_aligned, 1, [
  [t,e,e,e,t],
  [e,e,e,e,e],
  [e,e,e,e,e],
  [e,e,e,e,e],
  [t,e,e,e,t]
]).

example(slightly_rotated, 1, [
  [e,t,e,e,e],
  [e,e,e,e,t],
  [e,e,e,e,e],
  [t,e,e,e,e],
  [e,e,e,t,e]
]).

example(diamond, 1, [
  [e,e,t,e,e],
  [e,e,e,e,e],
  [t,e,e,e,t],
  [e,e,e,e,e],
  [e,e,t,e,e]
]).

example(rotated_in_larger_map, 1, [
  [e,e,e,e,t,e,e],
  [e,e,e,e,e,e,e],
  [t,e,e,e,e,e,e],
  [e,e,e,e,e,e,e],
  [e,e,e,e,e,e,t],
  [e,e,e,e,e,e,e],
  [e,e,t,e,e,e,e]
]).

example(six_grid_aligned, 6, [
  [t,e,e,t,e,e,t],
  [e,e,e,e,e,e,e],
  [e,e,e,e,e,e,e],
  [t,e,e,t,e,e,t],
  [e,e,e,e,e,e,e],
  [e,e,e,e,e,e,e],
  [t,e,e,t,e,e,t]
]).

example(six_rotated, 6, [
  [e,e,t,e,e,e,e],
  [e,e,e,e,t,e,e],
  [e,t,e,e,e,e,t],
  [e,e,e,t,e,e,e],
  [t,e,e,e,e,t,e],
  [e,e,t,e,e,e,e],
  [e,e,e,e,t,e,e]
]).

example(squares_among_noise, 5, [
  [t,e,t,t,t],
  [e,t,t,e,t],
  [t,t,e,t,t],
  [e,t,e,t,e],
  [e,t,t,e,t]
]).

example(full_grid, 196, [
  [t,t,t,t,t,t,t],
  [t,t,t,t,t,t,t],
  [t,t,t,t,t,t,t],
  [t,t,t,t,t,t,t],
  [t,t,t,t,t,t,t],
  [t,t,t,t,t,t,t],
  [t,t,t,t,t,t,t]
]).

test(squares_in_forest, [forall(example(_Name, Expected, Forest)), Total == Expected]) :-
  squares_in_forest(Forest, Total).

:- end_tests(day03).
