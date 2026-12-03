#lang racket/base

(require net/url
         net/url-connect
         racket/file
         racket/port
         ycao-net/lib/output)

(define cv-url "https://raw.githubusercontent.com/yikerman/resume/master/resume.pdf")
(define cv-cache-path (string->path ".cache/cv.pdf"))

(define (fetch-cv-bytes)
  (displayln (format "Fetching ~a" cv-url))
  (define-values (in headers)
    (parameterize ([current-https-protocol 'secure])
      (get-pure-port/headers (string->url cv-url)
                             #:redirections 5
                             #:status? #t)))
  (define data
    (dynamic-wind
      void
      (λ () (port->bytes in))
      (λ () (close-input-port in))))
  (unless (regexp-match? #px"^HTTP/[0-9.]+ 200\\b" headers)
    (define status-line (car (regexp-match #px"^[^\r\n]*" headers)))
    (error 'generate-cv "failed to fetch ~a: ~a" cv-url status-line))
  (unless (regexp-match? #rx#"^%PDF-" data)
    (error 'generate-cv "response from ~a is not a PDF" cv-url))
  data)

;; Since ./dev.sh relys on the assumption of that racket main.rkt run fast
(define (ensure-cv-cached)
  (unless (file-exists? cv-cache-path)
    (define data (fetch-cv-bytes))
    (make-parent-directory* cv-cache-path)
    (display-to-file data cv-cache-path #:exists 'replace)))

(define (generate-cv _s)
  (ensure-cv-cached)
  (list
    (out-file
      (λ () (file->bytes cv-cache-path))
      (string->path "cv.pdf"))))

(provide generate-cv)
