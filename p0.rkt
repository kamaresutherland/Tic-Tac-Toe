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
;;E E E
;;E E E
;;E E E

;;(define board '(E E E E E E E E E))

;; Check whether a list is a valid board
(define (board? board)
 (define X (count (lambda (x) (equal? x 'X)) board))
 (define O (count (lambda (x) (equal? x 'O)) board))
 (define E (count (lambda (x) (equal? x 'E)) board))
   (and (integer? (sqrt(length board)))
        (equal?(+ (+ X O) E)(length board));; if list only has 'X 'O 'E then their sums should add up to the length of the list 
        (<= (- X O) 1))) ;;checks to see if numbers of X and O differ by most one 
      
;; From the board, calculate who is making a move this turn
(define (next-move board)
  (define number-X (count (lambda (x) (equal? x 'X)) board)) ;; get's the count of X in board
  (define number-O(count (lambda (x) (equal? x 'O)) board))
   (if (equal? number-X 0) ;; first play 
       'X
   (if (> number-X number-O)
       'O
       'X))) ;; under assumption O will never be greater than X unless they win 
(define next-player next-move)

;; formula
(define (index board row col)
  (+(* row (sqrt(length board)))col)) ;; takes the row(val then multplies that result by the sqrt of
                                          ;;the length of the board and adds the column to that result
;;e.g
;; for the board '(E E E E X E E E E) row = 1 and column = 1 
  
;; If player ('X or 'O) want to make a move, check whether it's this
;; player's turn and the position on the board is empty ('E)
(define (valid-move? board row col player)
  (define n (sqrt (length board)))
  (and(not(empty? board));; checks to see if board isn't '(), if it isn't that means it must be a list
      (< row n)
      (< col n)
       #;(or (<= row (sqrt(length board))) (<= col (sqrt(length board))))
       (exact-integer? row) ;; checks that row is only a whole number
       (exact-integer? col);; checks that col is only a whole number
       (or (equal? player 'X) (equal? player 'O)) ;; checks to see if player is either 'X or 'O
       (equal? player (next-move board)) ;; (val(checks to see if it's the person playing turn 
       (equal? (list-ref board (index board row col))'E))) ;; checks to see if the play the person makes is free 
  
;; To make a move, replace the position at (row,col) to the player's
;; (either 'X or 'O).
;; 
;; Hint: the board is a one-dimensional list. Figure out a formula for
;; (row,col) in terms of the board and use list-set.



(define (make-move board row col player)
 (list-set board (index board row col) player))
  ;; does the board have to update itself before each call?
  
  
    
 ;; (make-move board row col player)) ;; replaces the 'E with the players move 
       
;; Determine whether or not there is a winner
;; 
;; Hint: write a function to grab all rows, all columns, and the
;; diagonals. Then check if any of them (consider using `ormap`) has
;; the property that the count of cells with 'X (or 'O) is equal to
;; its length.
  
;; (define (get-all-rows board)
;;  (define size (sqrt (length board)))
;;   (define (b i) ;; helper function 
;;   (if (equal? i size)
;;    '()
;;    (cons (take (drop board (* i size)) size)(b (+ i 1)))))
;;    (b 0))

(define (get-row board i)
  (define size (sqrt (length board)))
  (take (drop board (* i size)) size))

(define (get-all-rows board)
  (define size (sqrt(length board)))
   (define (v i) ;; helper function
     (if (equal? i size)
     '()
     (cons (get-row board i)(v (+ i 1)))))
  (v  0))


(define (get-column board j)
  (define size (sqrt (length board)))
  (define (h i)  ;; j as parameter
    (if (equal? i size)
        '()
        (cons (list-ref board (+ j (* size i))) (h (+ i 1)))))  ;; pass j along
  (h 0))  ;; pass j when calling h

(define (get-all-cols board)
  (define size (sqrt (length board)))
  (define (k n j)
    (if (equal? n size )
        '()
        (cons (get-column board n) (k (+ n 1) j))))
  (k 0 1))

(define (get-left-diag board)
  (define size (sqrt (length board)))
   (define (h board i)
    (if (equal? i size) ;; runs until i = 3
        '()
        (cons (list-ref board (*(+ (sqrt(length board)) 1) i))(h board (+ i 1))))) 
       ;; say length of board = 9, then we add 3 to 1 and times it by 0, this gives us elment at index 0
       ;; then the next run += i by 1 so now 4 will be mulipllied by 1 --> element at index 4
       ;; then final run we += i again so now 4 will be multiplied by 2 ---> element at index 8
  (h board 0))
 
 

(define (get-right-diag board)
  (define size (sqrt (length board)))
   (define (h board i)
    (if (equal? i (+ size 1)) ;; runs until i = 4 since we set i = 1 not 0 
        '()
        (cons (list-ref board (*(- (sqrt(length board)) 1) i))(h board (+ i 1))))) 
       ;; say length of board = 9, then we subtract 1 from 3 and times it by 1, this gives us the element at index 2
       ;; then the next run += i by 1 so now 2 will be mulipllied by 2 --> element at index 4
       ;; then final run we += i again so now 2 will be multiplied by 3 --> element at index 6
  (h board 1))

;; (define (get-rc)
;;   (cons (get-all-rows) (get-all-cols)))
;; 
;; (define (get-diag)
;;   (cons (get-left-diag) (get-right-diag)))

(define (winner? board)
  (define n (sqrt(length board)))
  ;; both rows and cols are lists within lists, so you need ormap to hit everyone 
  (if (ormap (lambda (x) (= (count (lambda (x) (equal? x 'X)) x) n))
       (get-all-rows board))
     'X
     (if (ormap (lambda (x) (= (count (lambda (x) (equal? x 'O)) x) n))
       (get-all-rows board))
     'O
     (if (ormap (lambda (x) (= (count (lambda (x) (equal? x 'X)) x) n))
       (get-all-cols  board))
     'X
     (if (ormap (lambda (x) (= (count (lambda (x) (equal? x 'O)) x) n))
       (get-all-cols board))
     'O
     ;;switch to diagonals which only has one list instead of multiple
     (if (= (count (lambda (x) (equal? x 'X))  (get-left-diag board)) n)
     'X
     (if (= (count (lambda (x) (equal? x 'O))  (get-left-diag board)) n)
     'O
     (if (= (count (lambda (x) (equal? x 'X)) (get-right-diag board)) n)
     'X
     (if (= (count (lambda (x) (equal? x 'O)) (get-right-diag board)) n)
     'O
     #f)))))))))
     
     

 ;;(ormap (lambda (x) (equal? x 'X)) '((E E X) (E X E) (X E E))) ;; one for cols, one for rows, and one for left& right diag
;;(define number-X (count (lambda (x) (equal? x 'X)) board)) 
  ;;(define number-O(count (lambda (x) (equal? x(win 'O)) board))
 
;;
;; BONUS part! Do not do *attempt* this part until you have 100% on
;; the autograder! (Reach out to kkmicins@syr.edu to grade)
;; 

;; The board is the list containing E O X
;; Player will always be 'O
;; returns a pair of x and y
(define (calculate-next-move board player)
  'todo)

