(define-fun mydiv ((a Int) (b Int)) Int
  (ite (= b 0) 5 (div a b)))

(declare-const x Int)
(declare-const y Int)

(assert (= y 0))
(assert (= x (mydiv 10 y)))
(check-sat)
(get-model)

