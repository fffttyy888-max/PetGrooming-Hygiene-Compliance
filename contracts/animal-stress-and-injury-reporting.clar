;; Animal Stress and Injury Reporting Contract
;; Test contract for Pet Grooming Hygiene Compliance

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-unauthorized (err u400))

;; Data Variables
(define-data-var incident-counter uint u0)

;; Public Functions
(define-public (report-incident)
    (begin
        (var-set incident-counter (+ (var-get incident-counter) u1))
        (ok (var-get incident-counter))
    )
)

;; Read-only functions
(define-read-only (get-incident-count)
    (var-get incident-counter)
)