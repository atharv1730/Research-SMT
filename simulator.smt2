(declare-const a Int)
(assert (> a 50))
(assert (< a 10))
(check-sat)
(get-model)
; This is a test comment


