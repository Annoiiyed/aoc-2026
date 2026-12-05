:- module(day01, [run/0]).
:- use_module(library(dcg/basics)).
:- use_module(library(pure_input)).
:- use_module(library(lists)).
:- use_module(library(plunit)).

input([N|Ns]) --> blanks, integer(N), !, input(Ns).
input([])     --> blanks, eos.

occurances(Input, Occurances) :-
    msort(Input, Sorted),
    clumped(Sorted, Clumped),
    transpose_pairs(Clumped, Occurances).

solution_one(Occurances, Output) :-
    reverse(Occurances, [_-A, _-B, _-C|_]),
    Output is A * B * C.

solution_two([_-A, _-B, _-C|_], Output) :-
    Output is A * B * C.

run :-
    % Input = [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76],
    phrase_from_file(input(Input), "inputs/1"),
    occurances(Input, O),
    solution_one(O, Output1),
    solution_two(O, Output2),
    format('Solution 1: ~w~n', [Output1]),
    format('Solution 2: ~w~n', [Output2]).
