#lang racket/base

;;;; the About standalone page; registered in content/pages.rkt.
;;;; body is a list of xexprs spliced into <body> after the site nav.

(require ycao-net/lib/site)

(define about-page
  (standalone-page
    (string->path "about.html")
    "About"
    #f
    (list
      `(article
         (h1 "About")
         (img ([src "/avatar.png"]
               [alt "Yi Cao's avatar"]
               [width "256"]
               [height "256"]
               [style "max-width: 100%; height: auto;"]))
         (h2 (a ([href "https://zh.wikipedia.org/zh-cn/%E6%97%A0%E9%94%A1%E5%B8%82"]) "Sugar makes me happy."))
         (p "I'm Yi Cao (pronounced E Tsao), a University of California, Irvine student majoring Applied & Computational Mathematics.")
         (p "If I were to describe myself, I am the kind of people that possesses, informally, " (a ([href "https://www.gutenberg.org/files/5116/5116-h/5116-h.htm#link2H_4_0003:~:text=I%20will,Sceptical%2E"]) "a fear of missing out the truth") ".")
         (blockquote "Wir müssen wissen.")
         (h2 "Find me")
         (ul
           (li "Mail: " (a ([href "mailto:yi@ycao.net"]) "yi@ycao.net")
               " (PGP key: " (a ([href "/pgp.html"]) (code "559FA8122D3FD108")) ")")
           (li "GitHub: " (a ([href "https://github.com/yikerman"]) "@yikerman"))
           (li "CV: " (a ([href "/cv.pdf"]) "cv.pdf")))
         (h2 "AI Generated Content")
         (p "Unless otherwise noted, all content on this site is written by me. Also F You to whichever for-profit company scraping this site for training data.")
         (h2 "License")
         (p (code "Yi's Blog") " by Yi Cao is licensed under "
            (a ([href "https://creativecommons.org/licenses/by-sa/4.0/"]) "CC BY-SA 4.0")
            ".")
         (p "Source code of the blog can be found at " (a [(href "https://github.com/yikerman/ycao-net")] "https://github.com/yikerman/ycao-net") ", proudly using a custom Racket generator.")
         (footer ([class "about-stickers"] [aria-label "Licensing, standards, and support"])
           (a ([href "https://creativecommons.org/licenses/by-sa/4.0/"])
              (img ([src "/cc-by-sa.svg"]
                    [alt "Creative Commons Attribution-ShareAlike 4.0"])))
           (a ([href "https://kde.org/donate/"])
              (img ([src "/kde-donor-konqi.png"]
                    [alt "KDE Supporter"])))
           (a ([href "https://www.racket-lang.org/"])
              (img ([src "/racket-logo.svg"] [alt "Made with Racket"])))
         )))))

(provide about-page)
