(define traffic-light 'red)

(define (manage-traffic)
  (display "Current Light: ")
  (display traffic-light)
  (newline)
  (call/cc
   (lambda (k)
     (set! traffic-light 'green)
     (display "Green Light - Go!\n")
     (sleep 2) ; Simulate time passing
     (set! traffic-light 'yellow)
     (display "Yellow Light - Prepare to stop!\n")
     (sleep 1) ; Simulate time passing
     (set! traffic-light 'red)
     (display "Red Light - Stop!\n")
     (sleep 2) ; Simulate time passing
     (k #f))) ; Resume the loop here

  (manage-traffic))
