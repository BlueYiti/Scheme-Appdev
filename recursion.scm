(define (calculate-final-grade midterm-score final-score)
  (define average-score (/ (+ midterm-score final-score) 2))
  (define letter-grade
    (cond
      ((>= average-score 90) "A")
      ((>= average-score 80) "B")
      ((>= average-score 70) "C")
      ((>= average-score 60) "D")
      (else "F")))
  (list average-score letter-grade))

(display "Enter midterm score: ")
(define midterm (read))
(display "Enter final exam score: ")
(define final (read))

(define result (calculate-final-grade midterm final))

(display "Average score: ")
(display (car result))
(display " Letter grade: ")
(display (cadr result))
(newline))