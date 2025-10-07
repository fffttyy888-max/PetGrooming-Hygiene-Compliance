;; Chemical Safety and Product Lots Contract
;; Test contract for Pet Grooming Hygiene Compliance

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-unauthorized (err u300))

;; Data Variables
(define-data-var product-counter uint u0)

;; Public Functions
(define-public (register-product)
    (begin
        (var-set product-counter (+ (var-get product-counter) u1))
        (ok (var-get product-counter))
    )
)

;; Read-only functions
(define-read-only (get-product-count)
    (var-get product-counter)
)