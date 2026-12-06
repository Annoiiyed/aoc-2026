:- module(day04, [run/0]).
:- use_module(library(plunit)).

parse_barcodes(Raw, Barcodes) :-
  split_string(Raw, "\n", " ", Lines),
  exclude(==(""), Lines, BarcodeLines),
  maplist(string_chars, BarcodeLines, Barcodes).

chunk([], _, []).
chunk(List, N, [Chunk | RestChunks]) :-
    N > 0,
    List \= [],
    take(N, List, Chunk, Rest),
    chunk(Rest, N, RestChunks).

take(0, List, [], List) :- !.
take(_, [], [], []) :- !.
take(N, [Head | Tail], [Head | Taken], Rest) :-
    N > 0,
    N1 is N - 1,
    take(N1, Tail, Taken, Rest).

rightpad_barcode(Barcode, ChunkLength, Barcode) :-
  length(Barcode, BarcodeLength),
  BarcodeLength mod ChunkLength =:= 0,
  !.

rightpad_barcode(Barcode, ChunkLength, PaddedBarcode) :-
    length(Barcode, Len),
    PadLen is (ChunkLength - (Len mod ChunkLength)) mod ChunkLength,
    length(Padding, PadLen),
    maplist(=('?'), Padding),
    append(Barcode, Padding, PaddedBarcode).

letters_match([], []).
letters_match([_|Chunk], ['?'|Known]) :-
  !, % load bearing cut to not go O(n^3)
  letters_match(Chunk, Known).
letters_match([ChunkHead|Chunk], [ChunkHead|Known]) :- letters_match(Chunk, Known).

barcode_of_chunk(Barcode, Chunk) :-
  length(Chunk, ChunkLength),
  rightpad_barcode(Barcode, ChunkLength, PaddedBarcode),
  chunk(PaddedBarcode, ChunkLength, ChunkedBarcode),
  maplist(letters_match(Chunk), ChunkedBarcode).

total_instructions(Barcodes, Total) :-
  aggregate_all(
    sum(ChunkSize),
    (
      member(Barcode, Barcodes), % For every barcode...
      length(Barcode, BarcodeLength), % ... take its length,
      once(( % then find the first case in which...
        between(1, BarcodeLength, ChunkSize), % based on a chunk of size 1-n
        length(Chunk, ChunkSize), % a chunk exists
        barcode_of_chunk(Barcode, Chunk) % that completes the barcode
      ))
    ),
    Total
  ).

run :-
  read_file_to_string("inputs/4", Raw, []),
  parse_barcodes(Raw, Barcodes),
  total_instructions(Barcodes, Total),
  format("Instructions: ~w~n", [Total]),
  append(Barcodes, JoinedBarcode),
  total_instructions([JoinedBarcode], JoinedTotal),
  format("Instructions for single: ~w~n", [JoinedTotal]).

:- begin_tests(day04).

test(example, Total == 16) :-
  parse_barcodes("rgbrgbrgbr\n?rv\no??v???y\n??bg?v??\n??b?????\n???\n", Barcodes),
  total_instructions(Barcodes, Total).

:- end_tests(day04).
