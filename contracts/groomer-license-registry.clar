;; Groomer License Registry Contract
;; Test contract for Pet Grooming Hygiene Compliance

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-unauthorized (err u100))

;; Data Variables
(define-data-var counter uint u0)

;; Public Functions
(define-public (increment)
    (begin
        (var-set counter (+ (var-get counter) u1))
        (ok (var-get counter))
    )
)

;; Read-only functions
(define-read-only (get-counter)
    (var-get counter)
)