(display "Temperature Program in Celsius")
(define (check_temperature patient-name temperature)
  (define (is-valid-temperature? temp)
    (and (number? temp) (<= temp 200))) ; Adjust the upper limit as needed

  (let ((valid-temperature? (is-valid-temperature? temperature)))
    (if (not valid-temperature?)
        (error "Invalid temperature value")
        (if (> temperature 98.6)
            (display (string-append "Alert: " patient-name " has a fever!"))
            (display (string-append patient-name " is within the normal temperature range."))))))
