;; Client Consent and Preferences Contract
;; Test contract for Pet Grooming Hygiene Compliance

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-unauthorized (err u500))

;; Data Variables
(define-data-var consent-counter uint u0)

;; Public Functions
(define-public (record-consent)
    (begin
        (var-set consent-counter (+ (var-get consent-counter) u1))
        (ok (var-get consent-counter))
    )
)

;; Read-only functions
(define-read-only (get-consent-count)
    (var-get consent-counter)
)