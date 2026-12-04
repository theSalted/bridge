#import "/template/bridge.typ": *

#excerpt("clp1", at: "§2.9 One More Tool – the Chain Rule, “Statement of the Chain Rule” (cont.), Examples 2.9.5–2.9.8, Corollary 2.9.9, Example 2.9.10 (start), pp. 158–161", url: "https://personal.math.ubc.ca/~CLP/CLP1/clp_1_dc_text.pdf#page=165")[
The hardest part about applying the chain rule is recognising
when the function you are trying to differentiate is really
the composition of two simpler functions. This takes a little practice.
We can warm up with a couple of simple examples.

#env("Example 2.9.5")[
Let $f\(u\)= u^5$ and $g\(x\)= sin\(x\)$. Then set
$F\(x\)= f\(g\(x\)\)=\(sin\(x\)\)^5$. To find the
derivative of $F\(x\)$ we can simply apply the chain rule ---
the pieces of the composition have been laid out for us. Here
they are.
$ f\(u\) & = u^5 & f'\(u\) & = 5 u^4\
g\(x\) & = sin\(x\) & g'\(x\) & = cos x\
 $
We now just put them together as the chain rule tells us
$ frac(upright(d) F, upright(d) x) & = f'\(g\(x\)\)dot.op g'\(x\)\
 & = 5\(g\(x\)\)^4 dot.op cos\(x\) & upright("since ") f'\(u\)= 5 u^4\
 & = 5\(sin\(x\)\)^4 dot.op cos\(x\) $

Notice that it is quite easy to extend this to any power.
Set $f\(u\)= u^n$. Then follow the same steps and we arrive at
$ F\(x\) & =\(sin\(x\)\)^n & F'\(x\) & = n\(sin\(x\)\)^(n - 1) cos\(x\) $

]
This example shows one of the ways that the chain rule appears
very frequently --- when we need to differentiate the power of
some simpler function. More generally we have the following.

#env("Example 2.9.6")[
Let $f\(u\)= u^n$ and let $g\(x\)$ be any differentiable function.
Set $F\(x\)= f\(g\(x\)\)= g\(x\)^n$. Then
$ frac(upright(d) F, upright(d) x) = frac(upright(d), upright(d) x)\(g\(x\)^n\) & = n g\(x\)^(n - 1) dot.op g'\(x\) $
This is precisely the result in Example~2.6.6 and
Lemma~2.6.7.

]
#env("Example 2.9.7")[
Let $f\(u\)= cos\(u\)$ and $g\(x\)= 3 x - 2$. Find the derivative of
$ F\(x\) & = f\(g\(x\)\)= cos\(3 x - 2\). $

Again we should approach this by first writing down $f$ and $g$ and their
derivatives and then putting everything together as the chain rule tells us.
$ f\(u\) & = cos\(u\) & f'\(u\) & = - sin\(u\)\
g\(x\) & = 3 x - 2 & g'\(x\) & = 3 $
So the chain rule says
$ F'\(x\) & = f'\(g\(x\)\)dot.op g'\(x\)\
 & = - sin\(g\(x\)\)dot.op 3\
 & = - 3 sin\(3 x - 2\) $

]
This example shows a second way that the chain rule appears
very frequently --- when we need to differentiate some function
of $a x + b$. More generally we have the following.

#env("Example 2.9.8")[
Let $a\,b in bb(R)$ and let $f\(x\)$ be a differentiable function.
Set $g\(x\)= a x + b$. Then
$ frac(upright(d), upright(d) x) f\(a x + b\) & = frac(upright(d), upright(d) x) f\(g\(x\)\)\
 & = f'\(g\(x\)\)dot.op g'\(x\)\
 & = f'\(a x + b\)dot.op a $
So the derivative of $f\(a x + b\)$ with respect to $x$ is just $a f'\(a x + b\)$.

]
The above is a very useful result that follows from the chain rule, so let's make it a
corollary to highlight it.

#env("Corollary 2.9.9")[
Let $a\,b in bb(R)$ and let $f\(x\)$ be a differentiable function, then
$ frac(upright(d), upright(d) x) f\(a x + b\) & = a f'\(a x + b\). $

]
#env("Example 2.9.10", title: [Example 2.9.1, continued])[
Let us now go back to our motivating campfire example. There we had
$ f\(x\) & = upright(" temperature at position ") x\
x\(t\) & = upright(" position at time ") t\
F\(t\) & = f\(x\(t\)\)= upright(" temperature at time ") t $
The chain rule gave
$ F'\(t\) & = f'\(x\(t\)\)dot.op x'\(t\) $
Notice that the units of measurement on both sides of the equation agree
--- as indeed they must. To see this, let us assume that $t$ is measured
in seconds, that $x\(t\)$ is measured in metres and that $f\(x\)$ is measured in
degrees. Because of this $F\(x\(t\)\)$ must also be measured in degrees (since it is
a temperature).

]
]
