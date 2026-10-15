(declare-const x Real)
(declare-const y Real)
(assert (= (* x x) 2))    ; x² = 2, so x = √2
(assert (= (* y y) 3))    ; y² = 3, so y = √3
(assert (< (* x y) 0))    ; x*y < 0
(check-sat)
(get-model)
