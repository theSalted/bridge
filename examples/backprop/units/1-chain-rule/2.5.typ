#import "/template/bridge.typ": *

#excerpt("clp1", at: "§2.9 One More Tool – the Chain Rule, Example 2.9.10 (cont.), p. 161", url: "https://personal.math.ubc.ca/~CLP/CLP1/clp_1_dc_text.pdf#page=168")[
#env("Example 2.9.10 (continued)", title: [Example 2.9.1, continued])[
What about the derivatives? These are rates of change. So

- $F'\(t\)$ has units $upright("degrees") / upright("second")$,

- $f'\(x\)$ has units $upright("degrees") / upright("metre")$, and

- $x'\(t\)$ has units $upright("metre") / upright("second")$.

Hence the product
$ f'\(x\(t\)\)dot.op x'\(t\) & upright(" has units ") = upright("degrees") / upright("metre") dot.op upright("metre") / upright("second") = upright("degrees") / upright("second") . $
has the same units as $F'\(t\)$.
So the units on both sides of the equation agree. Checking
that the units on both sides of an equation agree is a good
check of consistency, but of course it does not prove that both sides
are in fact the same.

]
]
