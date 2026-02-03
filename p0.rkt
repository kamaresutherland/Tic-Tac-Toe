#lang racket

;; Project 0 Tic-tac-toe with Racket
;;
;; Please immediately read README.md

(provide board?
         next-player
          valid-move?
          make-move
          winner?
          calculate-next-move)

;;
;; Useful utility functions
;;

;; Returns the number of elements in l for which the predicate f
;; evaluates to #t. For example:
;;
;;    (count (lambda (x) (> x 0)) '(-5 0 1 -3 3 4)) => 3
;;    (count (lambda (x) (= x 0)) '(-5 0 1 -3 3 4)) => 1
;;
;; This function is useful for later parts, especially winner?, where
;; you can use it to count if the length of the row is equal to the
;; number of elements in the row containing 'X (or 'O).
(define (count f l)
  (cond [(empty? l) 0]
        [(f (car l)) (add1 (count f (cdr l)))]
        [else (count f (cdr l))]))

;;
;; Your solution begins here
;;

;; Check whether a list is a valid board
(define (board? lst)
  (define xcount (count (lambda (x) (eq? x 'X)) lst))
  (define ocount (count (lambda (x) (eq? x 'O)) lst))
  (define ecount (count (lambda (x) (eq? x 'E)) lst))
  (and
   (integer? (sqrt(length lst)))
   (or (= xcount ocount) (= xcount (add1 ocount)))
   (= (+ xcount ocount ecount) (length lst))
   )
  )

;; From the board, calculate who is making a move this turn
(define (next-player board)
  (if (> (count (lambda (x) (eq? x 'X)) board) (count (lambda (e) (eq? e 'O)) board))
      'O 'X)
  )

;; If player ('X or 'O) want to make a move, check whether it's this
;; player's turn and the position on the board is empty ('E)
(define (valid-move? board row col player)
  (define n (sqrt (length board)))
  (define index (+ (* row n) col))
  (and
   (< index n)
   (board? board)
   (eq? (next-player board) player)
   (eq? (list-ref board index) 'E)))

;; To make a move, replace the position at (row,col) to the player's
;; (either 'X or 'O).
;;
;; Hint: the board is a one-dimensional list. Figure out a formula for
;; (row,col) in terms of the board and use list-set.
(define (make-move board row col player)
  (define n (sqrt (length board)))
  (define index (+ (* row n) col))
  (list-set board index player))

;; Determine whether or not there is a winner
;;
;; Hint: write a function to grab all rows, all columns, and the
;; diagonals. Then check if any of them (consider using `ormap`) has
;; the property that the count of cells with 'X (or 'O) is equal to
;; its length.
(define (map-row i n)
 
  (quotient i n)
  )
(define( map-col i n)
  (remainder i n))
(define( map-diag i n)
  (if (eq? (quotient i n) (remainder i n))
      1
      (if (eq? (+ (quotient i n) (remainder i n)) (- n 1))
          2
          3)))
(define (populate-hash board)
 (define n (sqrt (length board)))
   (define (loop lst i r c d)
    (match lst
      [`() `( ,r ,c ,d)]
      [_
       (define curr-row (map-row i n))
       (define curr-col (map-col i n))
       (define curr-diag (map-diag i n))
       (define r+ (hash-set r curr-row (cons (first lst) (hash-ref r curr-row '()))))
       (define c+ (hash-set c curr-col (cons (first lst) (hash-ref c curr-col '()))))
       (define d+ (hash-set d curr-diag (cons (first lst) (hash-ref d curr-diag '()))))
       (define d++
         (if
          (and (eq? (quotient i n) (remainder i n)) (eq? (+ (quotient i n) (remainder i n)) (- n 1)))
          (hash-set d+ 2 (cons (first lst) (hash-ref d+ 2 '()))) d+))
       (loop (rest lst) (+ 1 i) r+ c+ d++)
                     
                     ]))
  (loop board 0 (hash) (hash) (hash))
  )
(define (check-hash player m)
    (ormap
   (lambda (row)
     (andmap
      (lambda (element)
        (eq? element player))
      row))
     (hash-values m)))
(define (check-player-wins player r c d)
  (or (check-hash player r) (check-hash player c) (check-hash player d)))
   

(define (winner? board)
  (define n (sqrt (length board)))
     (match-define `(,r ,c ,d)  (populate-hash board))
    (if
     (check-player-wins 'X r c d)
     'X
     (if (check-player-wins 'O r c d)
         'O
         #f)))
   
   
 
;; (0,2) (1,1) (2,0)


;;
;; BONUS part! Do not do *attempt* this part until you have 100% on
;; the autograder! (Reach out to kkmicins@syr.edu to grade)
;;

;; The board is the list containing E O X
;; Player will always be 'O
;; returns a pair of x and y
(define (calculate-next-move board player)
  'todo)