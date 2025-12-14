board([1,2,3,4,5,6,7,8,9]).

display([A,B,C,D,E,F,G,H,I]) :-
    nl,
    write(A), write(' | '), write(B), write(' | '), write(C), nl,
    write('--+---+--'), nl,
    write(D), write(' | '), write(E), write(' | '), write(F), nl,
    write('--+---+--'), nl,
    write(G), write(' | '), write(H), write(' | '), write(I), nl.

replace([_|T], 1, X, [X|T]).
replace([H|T], I, X, [H|R]) :-
    I > 1,
    I1 is I - 1,
    replace(T, I1, X, R).

move(Board, Pos, Player, NewBoard) :-
    nth1(Pos, Board, Pos),
    replace(Board, Pos, Player, NewBoard).

win(B, P) :-
    member([P,P,P],
    [[B1,B2,B3],[B4,B5,B6],[B7,B8,B9],
     [B1,B4,B7],[B2,B5,B8],[B3,B6,B9],
     [B1,B5,B9],[B3,B5,B7]]),
    B = [B1,B2,B3,B4,B5,B6,B7,B8,B9].

draw(Board) :-
    \+ member(1, Board),
    \+ member(2, Board),
    \+ member(3, Board),
    \+ member(4, Board),
    \+ member(5, Board),
    \+ member(6, Board),
    \+ member(7, Board),
    \+ member(8, Board),
    \+ member(9, Board).

play :-
    board(B),
    turn(B, x).

turn(Board, Player) :-
    display(Board),
    write('Player '), write(Player), write(' choose position: '),
    read(Pos),
    ( move(Board, Pos, Player, NewBoard) ->
        next(NewBoard, Player)
    ; turn(Board, Player)
    ).

next(Board, Player) :-
    ( win(Board, Player) ->
        display(Board),
        write('Player '), write(Player), write(' wins!')
    ; draw(Board) ->
        display(Board),
        write('Game ended in draw between X and O'),
        nl,
        play
    ; switch(Player, Next),
        turn(Board, Next)
    ).

switch(x, o).
switch(o, x).
