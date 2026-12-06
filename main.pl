:- initialization(main, main).

:- use_module(library(main)).
:- use_module(library(option)).

% Day modules are loaded with an empty import list: they all export run/0,
% so each one is called through its module name instead.
:- use_module(day01, []).
:- use_module(day02, []).
:- use_module(day03, []).
:- use_module(day04, []).

solver(1, day01).
solver(2, day02).
solver(3, day03).
solver(4, day04).

opt_type(day, day, integer).
opt_type(d,   day, integer).

opt_help(day, "Which day to run").

main(Argv) :-
    argv_options(Argv, _Positional, Options),
    (   option(day(Day), Options)
    ->  run_day(Day)
    ;   argv_usage(debug),
        halt(1)
    ).

run_day(Day) :-
    solver(Day, Module),
    !,
    Module:run.
run_day(Day) :-
    format(user_error, "No solver for day ~d~n", [Day]),
    halt(1).
