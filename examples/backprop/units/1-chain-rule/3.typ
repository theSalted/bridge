#import "/template/bridge.typ": *

= Exercises: the chain rule

#exercise(
  source: "clp1-problems",
  at: "Exercises 2.9, Q[1], p. 36; solution S-1, p. 292",
  solution: [
    (a)
    More urchins means less kelp, and fewer urchins means more kelp. This means kelp and urchins are negatively correlated, so $frac(upright(d) K, upright(d) U) < 0$.

    If you aren't sure why that is, we give a more detailed explanation here, using the definition of the derivative.
    When $h$ is a positive number, $U + h$ is greater than $U$, so $K\(U + h\)$ is less than $K\(U\)$, hence $K\(U + h\)- K\(U\)< 0$.
    Therefore:
    $ lim_(h arrow.r 0^(+)) frac(K\(U + h\)- K\(U\), h) = upright("negative") / upright("positive") < 0 . $

    Similarly, when $h$ is negative, $U + h$ is less than $U$, so $K\(U + h\)- K\(U\)> 0$, and
    $ lim_(h arrow.r 0^(-)) frac(K\(U + h\)- K\(U\), h) = upright("positive") / upright("negative") < 0 . $

    Therefore:
    $ frac(upright(d) K, upright(d) U) = lim_(h arrow.r 0) frac(K\(U + h\)- K\(U\), h) < 0 . $

    (b) More otters means fewer urchins, and fewer otters means more urchins. So, otters and urchins are negatively correlated: $frac(upright(d) U, upright(d) O) < 0$. \
    (c) Using the chain rule, $frac(upright(d) K, upright(d) O) = frac(upright(d) K, upright(d) U) dot.op frac(upright(d) U, upright(d) O)$. Parts (a) and (b) tell us both these derivatives are negative, so their product is positive: $frac(upright(d) K, upright(d) O) > 0$.

    We can also see that $frac(upright(d) K, upright(d) O) > 0$ by thinking about the relationships as described. When the otter population increases, the urchin population decreases, so the kelp population increases. That means when the otter population increases, the kelp population also increases, so kelp and otters are positively correlated. The chain rule is a formal version of this kind of reasoning.
  ],
)[
  Suppose the amount of kelp in a harbour depends on the number of urchins. Urchins eat kelp: when there are more urchins, there is less kelp, and when there are fewer urchins, there is more kelp. Suppose further that the number of urchins in the harbour depends on the number of otters, who find urchins extremely tasty: the more otters there are, the fewer urchins there are.

  Let $O$, $U$, and $K$ be the populations of otters, urchins, and kelp, respectively.

  #block[
    #set enum(numbering: "(a)", start: 1)
    + Is $frac(upright(d) K, upright(d) U)$ positive or negative?
    + Is $frac(upright(d) U, upright(d) O)$ positive or negative?
    + Is $frac(upright(d) K, upright(d) O)$ positive or negative?
  ]

  Remark: An urchin barren is an area where unchecked sea urchin grazing has decimated the kelp population, which in turn causes the other species that shelter in the kelp forests to leave. Introducing otters to urchin barrens is one intervention to increase biodiversity. A short video with a more complex view of otters and urchins in Canadian waters is available on YouTube: #link("https://youtu.be/ASJ82wyHisE")
]

#exercise(
  source: "clp1-problems",
  at: "Exercises 2.9, Q[2], p. 36; solution S-2, p. 293",
  solution: [
    $ frac(upright(d) A, upright(d) E) = frac(upright(d) A, upright(d) B) dot.op frac(upright(d) B, upright(d) C) dot.op frac(upright(d) C, upright(d) D) dot.op frac(upright(d) D, upright(d) E) < 0 $
    since we multiply three positive quantities and one negative.
  ],
)[
  Suppose $A\,med B\,med C\,med D\,med$ and $E$ are functions describing an interrelated system, with the following signs: $frac(upright(d) A, upright(d) B) > 0$, $frac(upright(d) B, upright(d) C) > 0$, $frac(upright(d) C, upright(d) D) < 0$, and $frac(upright(d) D, upright(d) E) > 0$. Is $frac(upright(d) A, upright(d) E)$ positive or negative?
]

#exercise(
  source: "clp1-problems",
  at: "Exercises 2.9, Q[4], p. 37; solution S-4, p. 293",
  solution: [
    Using the chain rule,
    $ f'\(x\) & = frac(upright(d), upright(d) x) {(x^2 + 2)^5}\
     & = 5 (x^2 + 2)^4 dot.op frac(upright(d), upright(d) x) { x^2 + 2 }\
     & = 5\(x^2 + 2\)^4 dot.op 2 x\
     & = 10 x\(x^2 + 2\)^4 $
  ],
)[
  Evaluate the derivative of $f\(x\)= (x^2 + 2)^5$.
]

#exercise(
  source: "clp1-problems",
  at: "Exercises 2.9, Q[26], p. 38; solution S-26, p. 299",
  solution: [
    By the chain rule,
    $ frac(upright(d), upright(d) x) {h (x^2)} & = h'\(x^2\)dot.op 2 x $
    Using the product rules and the result above,
    $ g'(x) & = 3 x^2 h(x^2) + x^3 h'(x^2) 2 x $
    Plugging in $x = 2$:
    $ g'(2) & = 3(2^2) h(2^2) + 2^3 h'(2^2) 2 times 2\
     & = 12 h(4) + 32 h'(4) = 12 times 2 - 32 times 2\
     & = -40 $
  ],
)[
  Find $g'\(2\)$ if $g\(x\)= x^3 h\(x^2\)$, where $h\(4\)= 2$ and $h'\(4\)= - 2$.
]

#exercise[
  What still feels fuzzy, or what did you have to guess at?
]
