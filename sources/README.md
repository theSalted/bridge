# Source registry

One `<id>.toml` per source the agent copies from. Binders are for personal
study, so any source may be copied into a private project; the license is
recorded here exactly and printed on every excerpt. Licenses were checked on a
primary source (the book's site, its PDF copyright page, its repository's
LICENSE, or the arXiv abstract page of the exact version) on 2026-12-02.
Sources that are not openly licensed may only be used in `projects/`, never in
`examples/` or anywhere else in this repo.

Fields: `title`, `short`, `authors`, `edition` (the exact version: edition,
PDF date, tag or commit), `url`, `license` (as the source states it),
`license_url`, `fetch` (where the raw text is), `notes`, and
`per_excerpt_url = true` for sources whose content changes, where each
excerpt must link its exact version.

## Adding a source

- Read the license on the source itself, never from memory or a list.
  Record it exactly as stated (e.g. "CC BY-NC-ND" when no version is given,
  "© Springer, all rights reserved", "arXiv non-exclusive license 1.0").
- **arXiv papers:** licenses are set per version, and most papers use the
  arXiv default license, which is not open. Add one entry per paper version, e.g. `arxiv-2305.18290v3`, with `url` set to `/abs/<id>v<N>`
  and the license read from that exact version's abstract page. TeX source:
  `https://arxiv.org/e-print/<id>v<N>`.
- **Distill.pub:** the license is set per article in its "Reuse" section (CC BY
  4.0 or 2.0). Add one entry per article, keyed by its DOI. Figures marked
  "Figure from …" are not covered.
- **Dual-licensed sources:** record the CC option (Hefferon, Lebl, Wikipedia).
- Where a source's PDF and repository disagree, the statement on the book
  itself governs the text (e.g. `pml1`).

## Not openly licensed

Copy these into private projects only (personal use), with the license
printed as recorded.

| Source | License |
|---|---|
| Goodfellow, Bengio, Courville, *Deep Learning* | free to read online, no license; contract forbids copyable formats |
| Bishop, *Pattern Recognition and Machine Learning* | © Springer, all rights reserved (figures only: non-commercial reuse with acknowledgement) |
| Hastie, Tibshirani, Friedman, *Elements of Statistical Learning* | © Springer, posted with permission only |
| James et al., *An Introduction to Statistical Learning* (ISLR2, ISLP) | © Springer, no open license |
| MacKay, *Information Theory, Inference, and Learning Algorithms* | © CUP; on-screen viewing only |
| Deisenroth, Faisal, Ong, *Mathematics for Machine Learning* | personal use only; no redistribution or derivatives |
| Boyd, Vandenberghe, *Convex Optimization* and *VMLS* | © CUP, posted with permission only |
| Blondel, Roulet, *The Elements of Differentiable Programming* | arXiv default license |
| Ma lab, *Learning Deep Representations of Data Distributions* | personal use only |
| Sutton, Barto, *Reinforcement Learning: An Introduction* (2nd ed.) | CC BY-NC-ND 2.0 grants no explicit right to excerpts, and the same page says "all rights reserved" |
| Nielsen, *Neural Networks and Deep Learning* | withdrawn by the author (Nov 2026) |
| Kochenderfer et al., *Algorithms for Validation* | license covers "the work in full" only, plus extra restrictions |
| Beezer, *A First Course in Linear Algebra*; Grinstead, Snell, *Introduction to Probability* | GFDL only: requires the full license text in every printed copy |
| Lilian Weng's blog; colah.github.io; the Annotated Transformer's prose | no open license on the text |
| Landmark arXiv papers under the default license: *Attention Is All You Need* (1706.03762), ResNet (1512.03385), DDPM (2006.11239), ViT (2010.11929), LoRA (2106.09685), Scaling Laws (2001.08361), Llama 2 (2307.09288) | arXiv default license |

Not yet checked (record the license before copying): Bishop & Bishop *Deep
Learning: Foundations and Concepts*; Rasmussen & Williams *GPML*; Lattimore &
Szepesvári *Bandit Algorithms*; Shalev-Shwartz & Ben-David *Understanding
Machine Learning*; Bach *Learning Theory from First Principles*; Blitzstein &
Hwang *Introduction to Probability*.

