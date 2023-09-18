; Define the student attendance records
(define student-attendance
  '("present" "absent" "absent" "present" "absent"))

; Define a lambda function to count absences
(define count-absences
  (lambda (record)
    (equal? record "absent"))) ; This function checks if a record is "absent"

; Use the filter function to select "absent" records
(define absent-records
  (filter count-absences student-attendance))

; Calculate the number of absences
(define absences
  (length absent-records))

; Display the result
(display "Student absences: ")
(display absences)