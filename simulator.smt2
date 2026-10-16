(declare-const a Int)
(assert (= a (div 1 0)))
(check-sat)
(get-model)

