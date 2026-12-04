# Bridge: high-school calculus → backpropagation

## Learner

Software engineer, comfortable with Python. Took calculus years ago.

## Anchors

What the learner already understands, with the evidence for it.

- Derivative as slope / rate of change: explained "how fast the output moves when you nudge the input" unprompted.
- Function composition: fluent from programming (`f(g(x))` as a pipeline).

## Target

Understand backpropagation well enough to derive the gradients of a 2-layer MLP by hand and recognise what autograd is doing.

## Gaps and misconceptions

- Believes the chain rule is "a formula to memorise", not a consequence of slopes multiplying.

## Notation

- Scalars italic ($x$), vectors bold ($bold(x)$), matrices capital bold ($bold(W)$).
- Loss is $L$. Derivatives in Leibniz form ($(dif y)/(dif x)$).

## Path

Written units carry their number (`- \`2.5-slug\` — goal`); planned units
have none yet (`- \`slug\` — goal`).

- `1-chain-rule` — the chain rule: CLP-1 §2.9 and its exercises.
- `backprop` — compute every weight's gradient in one right-to-left pass.
