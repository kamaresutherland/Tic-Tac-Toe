# Project 0: Tic-tac-toe in Racket

In this project, you will implement a game of tic-tac-toe in
Racket. All of your code will be written in p0.rkt. We have given you
starter code: please modify only the code in p0.rkt and use the data
structures and representation prescribed in this guide. We encourage
you to read the GUI's implementation in gui.rkt if you are
interested---it uses functions from your e0.rkt.

You will implement the following five (or six) functions:

- (board? lst) -- checks whether a list l is a valid board
- (next-move board) -- checks which player moves next
- (valid-move? board row col player) -- checks whether a move is valid
- (make-move board row col player) -- updates a board
- (winner? board) -- checks whether a board has a winner
- (choose-next-move board) -- Bonus -- implements an AI

Grading is as follows:

- To achieve a score of "minimally satisfactory," you must pass all of
  the public tests.
- To achieve a score of "satisfactory," you must pass all of the
  (non-bonus) public and hidden tests.
- To achieve a score of "excellent," you must additionally pass all of
  the bonus tests.

For a minimally-satisfactory score, you must consider boards of only
3*3. To get a satisfactory (and excellent) score, you must consider
boards of arbitrary N*N size.

The reference solution uses the following functions:
```
first, rest, and, or, andmap, ormap, equal?, null?, if, cons
```

## 1. Representing boards

Board games are represented as a list of symbols of length n=k*k for
some k. Each row of the board is stored sequentially, so a 3*3 board
would be represented as a list of length 9, where the first three
elements represent the first three columns in the first row of the
board. Each element of a game board is one of three symbols: 'X, 'O,
or 'E (for empty).

For example, a 3*3 size initial game board:

||||
|:-|:-:|-:|
| E| E |E |
| E| E |E |
| E| E |E |

is represented in Racket as the list '(E E E E E E E E E)

If we place a X at the middle of the board:

||||
|:-|:-:|-:|
| E| E |E |
| E| X |E |
| E| E |E |

The board be represented by the list '(E E E E X E E E E)

## 3. Functions you are required to implement

### 3.0 (board? lst) -> boolean?

This is a Racket predicate to determine if a board is valid. A board is valid if and only if:

- Its length is a square of some integer (a "perfect square"), consider using integer?
- It contains only the symbols 'X 'O 'E
- The number of Xs and Os differ by at most 1
- X moves first (>= number of Xs than Os)

Recall that Racket predicates return either #t or #f.

### 3.1 (next-move lst)

This function accepts a board (satisfying board?) and returns either
'X or 'O based on who should make the next move. Player X makes the
first move.

For example, a board like this

||||
|:-|:-:|-:|
| E| E |E |
| E| X |E |
| E| E |E |

will be represented as `'(E E E E X E E E E)`, once you call
`(next-move '(E E E E X E E E E))` it should return `'O`

### 3.2 (valid-move? lst row col player) -> boolean?

This function takes in a board, and returns whether it is valid for
player it the player want to make a move at (row, col), determine
whether it's valid.  A move is valid when:

- lst is a list?
- row, col are both number?
- player is either 'X or 'O
- It is player's turn to move
- The specified position (row,col) is currently empty (holds 'E)

**Reminder**: consider boards of arbitrary N*N size to get full points

### 3.3 (make-move brd row col player) -> board?

Assume: 
```
brd : board?
row, col: nonnegative-integer?
p: {'X, 'O}
```

This function updates brd to make a move for player at position
(row,col). You may assume the move is valid and the board is
structured correctly (satisfies board?).

For example, before the move the board may look like this:

||||
|:-|:-:|-:|
| E| E |E |
| E| X |E |
| E| E |E |

Which is represented as `'(E E E E X E E E E)`

In this case, `(make-move '(E E E E X E E E E) 0 0 'O)` should return,
`'(O E E E X E E E E)` illustrated below:

||||
|:-|:-:|-:|
| O| E |E |
| E| X |E |
| E| E |E |


### 3.4 (winner? board) -> {'X, 'O, #f}

```
board: board?
returns either 'X, 'O, or #f
```

This checks whether a board has a winner and (if so) returns either 'X
or 'O as appropriate. A board has a winner when it has a row full of
'X, column full of 'X, or whose main diagonal is 'X, and mutatis
mutandi for 'O.

For example:

||||
|:-|:-:|-:|
| O| E |E |
| E| X |E |
| E| E |E |

Should return #f as there is no winner yet. But:

||||
|:-|:-:|-:|
| O| X |O |
| E| X |E |
| E| X |E |

will return 'X as the player 'X has a col with 3 connected marks.

The following:

|||||
|:-|:-:|-:|-:|
| O| E |X | E|
| E| X |O | E|
| X| X |E | E|
| E| E |E | E|

Returns #f: even though there's a length-three diagonal (of X), it
would have to be the longest diagonal.

### BONUS 3.5 (calculate-next-move board player) -> (cons x y)

This part is optional, and worth .5% Bonus Points (/4% possible,
total). You must submit before the *last in-class midterm exam* (not
final). Email me your submission at `kkmicins@syr.edu` and I will
handle awarding the bonus.

```
board: board?
player is either 'X or 'O
returns a cons cell of x and y.
```

This is for .5% , and thus this part of the project is a bit harder
and more open-ended. Tic-tac-toe has a precise brute-force solution:
you can *always* not-lose if you play correctly. In this part of the
project, you will implement a computer AI to beat your opponent at
tic-tac-toe.

To implement your AI, you should use the [MiniMax
algorithm](https://en.wikipedia.org/wiki/Minimax). MiniMax, in
general, says this:

- Every player should choose the move that will maximally bound the
  worst-case thing that could happen to them.

For tic-tac-toe, this means that we think carefully and consider all
different possible moves we might make, and then possible reponses to
those moves, and so on. You should then choose the move (which, for
tic-tac-toe, will always exist if you play this strategy from the
start) that makes it impossible for the other player to win. In other
words, you are *maximizing* your action under the (pessimmistic?)
assumption that the other player will *minimize* your winnings (by
maximizing their own!).

We discuss some examples in the video.

For grading of this part of the assignment (i.e., to get an excellent
mark) you will talk to one of the TAs (or instructor) and present your
solution. You must still submit it to the autograder (for archival and
cheat-detection purposes).

## 4. Play the Game

Once you have implemented these functions correctly, you can play the
game with it.  Open a terminal in the proper directory and run:

```
racket gui.rkt <args>
```
where args are:

* -v: verbose mode, it will print the board as list after each move, helpful when you want to debug
* -a: AI mode, you will play as 'X first, then an AI will play with you as player 'O
* -k size: specify the size of the board, default is set to 3

For example, if you want to play with AI, simply run:
```
racket gui.rkt -a
```

or enable verbose output on a 4*4 size board
```
racket gui.rkt -v -k 4
```

or simply play within a 3*3 table
```
racket gui.rkt
```

