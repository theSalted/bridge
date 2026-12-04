#import "/template/bridge.typ": *

#bridge[
  Backpropagation is this rule applied once per layer. Of the three
  statements of the theorem, the third (Leibniz notation) is the form used in
  the backpropagation literature.
]

#excerpt("clp1", at: "§2.9 One More Tool – the Chain Rule, opening and “Statement of the Chain Rule”, pp. 156–158", url: "https://personal.math.ubc.ca/~CLP/CLP1/clp_1_dc_text.pdf#page=163", cite: "§2.9 One More Tool – the Chain Rule, pp. 156–161")[
= One More Tool -- the Chain Rule
We have built up most of the tools that we need to express derivatives of
complicated functions in terms of derivatives of simpler known functions.
We started by learning how to evaluate

- derivatives of sums, products and quotients

- derivatives of constants and monomials

These tools allow us to compute derivatives of polynomials and
rational functions. In the previous sections, we added exponential and trigonometric
functions to our list. The final tool we add is called the chain rule.
It tells us how to take the derivative of a composition of two functions.
That is if we know $f\(x\)$ and $g\(x\)$ and their derivatives, then the chain
rule tells us the derivative of $f\(g\(x\)\)$.

Before we get to the statement of the rule, let us look at an
example showing how such a composition might arise (in the "real-world").

#env("Example 2.9.1")[
You are out in the woods after a long day of mathematics and are
walking towards your camp fire on a beautiful still night. The heat
from the fire means that the air temperature depends on your position.
Let your position at time $t$ be $x\(t\)$. The temperature of the air
at position $x$ is $f\(x\)$. What instantaneous rate of change of
temperature do you feel at time~$t$?

#align(center, image("campfire2.pdf", width: 80%))
- Because your position at time $t$ is $x = x\(t\)$, the temperature you feel
  at time $t$ is $F\(t\)= f\(x\(t\)\)$.

- The instantaneous rate of change of temperature that you feel is $F'\(t\)$. We have a
  complicated function, $F\(t\)$, constructed by composing two simpler functions, $x\(t\)$ and
  $f\(x\)$.

- We wish to compute the derivative, $F'\(t\)= frac(upright(d), upright(d) t) f\(x\(t\)\)$,
  of the complicated function $F\(t\)$ in terms of the derivatives, $x'\(t\)$
  and $f'\(x\)$, of the two simple functions. This is exactly what the
  chain rule does.

]
== Statement of the Chain Rule
#env("Theorem 2.9.2", title: [The chain rule --- version 1])[
Let $a in bb(R)$ and let $g\(x\)$ be a function that is differentiable at
$x = a$. Now let $f\(u\)$ be a function that is differentiable at
$u = g\(a\)$. Then the function $F\(x\)= f\(g\(x\)\)$ is differentiable at $x = a$ and
$ F'\(a\) & = f'\(g\(a\)\)thin g'\(a\) $

]
Here, as was the case earlier in this chapter, we have been very
careful to give the point at which the derivative is evaluated a special
name (i.e. $a$). But of course this evaluation point can really be
any point (where the derivative is defined).
So it is very common to just call the evaluation point "$x$" rather
than give it a special name like "$a$", like this:

#env("Theorem 2.9.3", title: [The chain rule --- version 2])[
Let $f$ and $g$ be differentiable functions then
$ frac(upright(d), upright(d) x) f\(g\(x\)\) & = f'\(g\(x\)\)dot.op g'\(x\) $

]
Notice that when we form the composition $f\(g\(x\)\)$ there
is an "outside" function (namely $f\(x\)$) and an "inside" function
(namely $g\(x\)$). The chain rule tells us that when we differentiate
a composition that we have to differentiate the outside and then
multiply by the derivative of the inside.
$ frac(upright(d), upright(d) x) f\(g\(x\)\) & = underbrace(f'\(g\(x\)\), upright("diff outside")) dot.op underbrace(g'\(x\), upright("diff inside")) $
Here is another statement of the chain rule which makes this idea more
explicit.

#env("Theorem 2.9.4", title: [The chain rule --- version 3])[
Let $y = f\(u\)$ and $u = g\(x\)$ be differentiable functions, then
$ frac(upright(d) y, upright(d) x) & = frac(upright(d) y, upright(d) u) dot.op frac(upright(d) u, upright(d) x) $

]
This particular form is easy to remember because it looks like we can just
"cancel" the $upright(d) u$ between the two terms.
$ frac(upright(d) y, upright(d) x) & = frac(upright(d) y, cancel(upright(d) u)) dot.op frac(cancel(upright(d) u), upright(d) x) $

Of course, $upright(d) u$ is not, by itself, a number or variable#footnote[In
this context $upright(d) u$ is called a differential. There are ways to
understand and manipulate these in calculus but they are beyond the scope of
this course.] that can be cancelled. But this is still a good memory aid.
]
