// Bridge — layout for a loose-leaf learning binder.
//
// The binder is a sequence of SHEETS. A sheet is one piece of paper, printed
// on both sides; it is the unit of printing and of replacement. Content never
// flows from one sheet to the next, so editing a sheet never disturbs another.
//
// Sheet ID: `<unit>-<sheet>`, e.g. `2-2` or `2.5-1`. Both parts are positive
// decimals; sort by unit, then by sheet (2.15 comes before 2.2). To insert,
// take the shortest decimal between the neighbours: between 2 and 3 → 2.5,
// before 1 → 0.5. Nothing already printed is ever renumbered.
//
// The front of a sheet shows a dot after its ID; the back has no dot.
// Copied material is cited in the footer of every page it appears on.
//
// Sheet files hold content only. `bin/bridge build` assembles them into one
// document: `#show: binder`, then one `#sheet(...)` per file.

#import "@preview/tiaoma:0.3.0": qrcode

#let paper = "us-letter"
#let solutions = sys.inputs.at("solutions", default: "false") == "true"

// Modelled on the typography of the Flow Matching Guide (Lipman et al. 2024):
// Computer Modern text and math, a bold geometric sans for headings, labels
// and key terms, one blue, and soft filled panels instead of rules and frames.
#let ink = luma(20)
#let grey = luma(100)
#let blue = rgb("#1d5fb8")
#let panel = rgb("#eef2f7")
#let note-panel = rgb("#f5f2ea")
#let hair = 0.5pt + luma(60)

#let serif = "New Computer Modern"
#let math-font = "New Computer Modern Math"
#let sans = "Avenir Next"

#let _num = "([1-9][0-9]*(\\.[0-9]*[1-9])?|0\\.[0-9]*[1-9])"
#let _sheet-id = regex("^" + _num + "-" + _num + "$")

// ---------------------------------------------------------------- page furniture

#let _current() = {
  let starts = query(<bridge-sheet>).filter(m => m.location().page() <= here().page())
  if starts.len() > 0 { starts.last().value }
}

// Top right on every page: the sheet ID, with a dot on the front.
#let _header() = context {
  let s = _current()
  if s != none {
    let front = calc.odd(here().page())
    let mark = text(font: sans, size: 9.5pt, weight: "semibold", {
      s.id
      if front { h(4pt) + box(baseline: -0.4pt, circle(radius: 2.4pt, fill: ink)) }
    })
    let name = s.slug.replace("-", " ")
    let unit = text(font: sans, size: 8pt, fill: grey,
      upper(name.first()) + name.slice(1) + if solutions { " — answers" })
    let ref = text(font: sans, size: 8pt, fill: grey)[ref #s.rev]
    // Same place on every page: unit at the left; the revision and the
    // sheet ID at the right.
    grid(columns: (1fr, 1fr), align: (left + bottom, right + bottom), unit, ref + h(10pt) + mark)
  }
}

// The citation for copied material: who, what, where exactly, how to get it,
// license, and whether it was changed.
// The full citation, in the footer of the page where a section of a source
// begins (an excerpt with `cite:`).
#let _cite(e) = {
  [Source: #e.authors, #emph(e.title) (#e.edition), #e.cite. ]
  link(e.url, e.url.replace(regex("^https?://"), ""))
  [. #e.license, ]
  if e.changes == none [verbatim.] else [changed: #e.changes.]
}
// Elsewhere, only a change to the copied text is noted.
#let _change(e) = [#emph(e.title), #e.at: changed: #e.changes.]

// Footer: the source of every excerpt on this page, then the printed version.
#let _footer() = context {
  let s = _current()
  if s != none {
    let p = here().page()
    let on-page = query(<bridge-excerpt>).zip(query(<bridge-excerpt-end>)).filter(
      ((a, b)) => a.location().page() <= p and b.location().page() >= p,
    )
    set text(size: 7.5pt, fill: grey)
    set par(justify: false, leading: 0.4em, spacing: 0.4em)
    // the citation once, where a section of a source begins; elsewhere only
    // a note where a copied passage was cut or changed
    let lines = on-page.map(((a, _)) => {
      let e = a.value
      if e.cite != none and a.location().page() == p { _cite(e) }
      else if e.changes != none { _change(e) }
    }).filter(x => x != none).dedup()
    if lines.len() > 0 {
      line(length: 1.4in, stroke: 0.4pt + grey)
      v(1pt)
      for c in lines { par(c) }
    }
  }
}

// ---------------------------------------------------------------- binder

#let binder(body) = {
  set page(
    paper: paper,
    binding: left,
    margin: (inside: 1.1in, outside: 0.95in, top: 0.9in, bottom: 1.1in),
    header: _header(),
    header-ascent: 40%,
    footer: _footer(),
    footer-descent: 25%,
    numbering: none,
  )
  set text(font: serif, size: 10.5pt, fill: ink, hyphenate: true, lang: "en")
  show math.equation: set text(font: math-font)
  set par(justify: true, leading: 0.7em, spacing: 1.2em)
  show math.equation.where(block: true): set block(above: 1em, below: 1em)
  // Key terms and labels: bold sans in the one blue, as in the Guide.
  show strong: it => text(font: sans, weight: "semibold", fill: blue, size: 0.95em, it.body)
  show link: set text(fill: blue)
  set list(indent: 0.6em, body-indent: 0.5em, spacing: 0.6em)
  set enum(indent: 0.6em, body-indent: 0.5em, spacing: 0.6em)

  set heading(numbering: none)
  show heading: set text(font: sans, weight: "bold", fill: ink)
  show heading.where(level: 1): it => block(above: 0.3em, below: 1.2em, text(size: 16pt, it.body))
  show heading.where(level: 2): it => block(above: 1.7em, below: 0.8em, text(size: 12pt, it.body))
  show heading.where(level: 3): it => block(above: 1.3em, below: 0.6em, text(size: 10.5pt, weight: "semibold", it.body))

  // Tables: horizontal rules only.
  set table(stroke: none, inset: (x: 7pt, y: 4.5pt))
  set table.hline(stroke: 0.5pt + ink)
  show table: it => block(stroke: (top: 0.8pt + ink, bottom: 0.8pt + ink), it)
  // A long copied table may run from the front of a sheet onto its back,
  // and keeps with the caption that follows it.
  show figure.where(kind: table): set block(breakable: true, sticky: true)
  // Displayed math wider than its column is scaled down to fit.
  show math.equation.where(block: true): it => layout(size => {
    let w = measure(it).width
    if w > size.width { scale(size.width / w * 100%, reflow: true, it) } else { it }
  })

  show raw.where(block: true): set block(fill: luma(244), inset: 8pt, width: 100%)
  show raw: set text(size: 9.5pt)
  body
}

// A figure (with its caption) floats, as in a printed book: if it doesn't
// fit where it falls, it goes to the top of the next page and the text
// keeps flowing into the space, so pages don't end with a hole.
#let floating(body) = place(auto, float: true, clearance: 1em, block(width: 100%, body))

// One sheet: always starts on a front (odd) page, at most front + back.
// Exercises that aren't a numbered exercise of a copied section (the agent's
// own, or one copied on its own) are numbered 1, 2, 3 on each sheet.
#let _own-ex = counter("bridge-own-exercise")

#let sheet(id, slug, rev, body) = {
  pagebreak(to: "odd", weak: true)
  _own-ex.update(0)
  [#metadata((id: id, slug: slug, rev: rev)) <bridge-sheet>]
  body
  [#metadata(id) <bridge-sheet-end>]
}

// ---------------------------------------------------------------- sources

// Every source lives in /sources/<id>.toml (title, authors, edition, url,
// license; optional short, per_excerpt_url). Binders are for personal study,
// so any source may be copied; its license is recorded and printed with it.

#let _source(id) = {
  assert(
    type(id) == str and id.match(regex("^[a-z0-9]+(-[a-z0-9]+)*$")) != none,
    message: "source must be a registry id like \"openstax-calculus-1\"; got: " + repr(id),
  )
  let s = toml("/sources/" + id + ".toml")
  for f in ("title", "authors", "edition", "url", "license") {
    assert(f in s, message: "sources/" + id + ".toml lacks `" + f + "`")
  }
  s
}

// The full attribution, once per unit.
#let _attribution(id) = {
  let s = _source(id)
  [#s.authors, #emph(s.title) (#s.edition). #s.license. ]
  link(s.url, s.url.replace(regex("^https?://"), ""))
}

// A unit's contents: each section's first sheet, its title and the source
// it is copied from. `bin/bridge build` writes the rows from the sheets.
#let contents(sources: (), ..rows) = {
  table(
    columns: (auto, 1fr, auto),
    align: left,
    table.header([*Sheet*], [*Section*], [*Source*]),
    table.hline(),
    ..rows.pos().map(((id, title, src)) => ([#id], title, if src == none [] else [#_source(src).title])).flatten(),
  )
  if sources.len() > 0 {
    heading(level: 3)[Sources]
    set par(justify: false, hanging-indent: 1em)
    set text(size: 9pt)
    for id in sources { par(_attribution(id)) }
  }
}

#let _check-copy(id, src, at, url, changes) = {
  assert(
    type(at) == str and at.len() > 0,
    message: "copy from " + id + " needs at: — the section, and original page numbers if the source has them",
  )
  if src.at("per_excerpt_url", default: false) {
    assert(url != none, message: id + " needs url: — a permanent link to the exact version copied")
  }
}

#let _meta(source, src, at, url, changes, cite: none) = (
  source: source,
  cite: cite,
  short: src.at("short", default: src.title),
  at: at,
  title: src.title,
  authors: src.authors,
  edition: src.edition,
  license: src.license,
  url: if url != none { url } else { src.url },
  changes: changes,
)

// ---------------------------------------------------------------- content

// Copied material, set as the main text. Its citation goes in the footer of
// every page it appears on. While the body is laid out, _in-excerpt holds the
// source id, so exercises from the same source inside it share its citation.
#let _in-excerpt = state("bridge-in-excerpt", none)

#let excerpt(source, at: none, url: none, changes: none, cite: none, body) = {
  let src = _source(source)
  _check-copy(source, src, at, url, changes)
  [#metadata(_meta(source, src, at, url, changes, cite: cite)) <bridge-excerpt>]
  _in-excerpt.update(source)
  body
  _in-excerpt.update(none)
  [#metadata(none) <bridge-excerpt-end>]
}

// A labelled environment copied from a source, keeping the source's own label
// and number, styled as OpenStax prints it:
// - "Example N": a small tag, the title in bold, the text between thin rules;
// - "How To", "Q&A", "Media": the label in a narrow left column;
// - anything else (a definition or key rule): a light panel, the title on
//   its own line.
#let _margin-label(label, body) = grid(
  columns: (2.1cm, 1fr),
  column-gutter: 8pt,
  text(font: sans, size: 8.5pt, weight: "bold", fill: blue, upper(label)),
  body,
)

#let env(label, title: none, body) = {
  let plain = if type(label) == str { label } else { repr(label) }
  let has(k) = plain.contains(k)
  if has("Example") {
    block(width: 100%, above: 1.6em, below: 1.6em, inset: (y: 8pt), stroke: (top: hair, bottom: hair), {
      box(fill: blue, inset: (x: 5pt, y: 2.5pt), text(font: sans, size: 7.5pt, weight: "bold", fill: white, upper(label)))
      if title != none {
        linebreak()
        v(2pt)
        text(font: sans, size: 10pt, weight: "semibold", title)
      }
      v(1pt)
      body
    })
  } else if has("How To") or has("Q&A") or has("Media") or has("Learning Objectives") {
    block(width: 100%, above: 1.4em, below: 1.4em, _margin-label(label, {
      if title != none { strong(title); linebreak() }
      body
    }))
  } else {
    // a definition or key rule: its title on its own line, as OpenStax prints it
    block(width: 100%, above: 1.4em, below: 1.4em, inset: (x: 11pt, y: 10pt), radius: 2pt, fill: panel, {
      block(below: 0.8em, text(font: sans, size: 10pt, weight: "semibold", fill: blue, {
        label
        if title != none [ (#title)]
      }))
      body
    })
  }
}

// Text written by the agent, not taken from a source: kept short, and always
// visibly marked so the learner knows what is source and what is glue.
#let bridge(body) = block(
  width: 100%,
  above: 1.3em,
  below: 1.3em,
  inset: (x: 10pt, y: 9pt),
  radius: 3pt,
  fill: note-panel,
  {
    set par(spacing: 0.8em)
    text(font: sans, size: 8.5pt, weight: "semibold", fill: grey)[Editor's note]
    linebreak()
    body
  },
)

// An exercise, copied from a source (source: + at:) or written by the agent,
// set compactly as a textbook sets it: label, then the problem. There is no
// answer space; the learner works in a notebook, citing sheet ID and label.
// solution: shown in the answers copy. An exercise never splits across pages.
// Inside an excerpt of the same source the excerpt's citation covers it: its
// label is its `at:` (e.g. "Try It #2", "Exercise 7").
#let exercise(solution: none, source: none, at: none, url: none, changes: none, key: false, body) = context {
  let inside = _in-excerpt.get()
  assert(
    inside == none or source == none or source == inside,
    message: "an exercise from " + repr(source) + " cannot sit inside an excerpt from " + repr(inside),
  )
  let nested = source != none and source == inside
  let src = if source != none { _source(source) }
  if source != none { _check-copy(source, src, at, url, changes) }
  let cited = source != none and not nested
  // an exercise copied on its own is cited where it stands
  if cited { [#metadata(_meta(source, src, at, url, changes, cite: at)) <bridge-excerpt>] }
  if cited { [#metadata(none) <bridge-excerpt-end>] }
  let answer = if solutions {
    block(above: 0.5em, inset: (left: 1em), {
      emph[Answer. ]
      if solution == none [No answer is given in the source.] else { solution }
    })
  }
  let num = if nested and at.starts-with("Exercise ") { at.slice(9) } else { none }
  if nested and at.starts-with("Try It") {
    // a textbook's in-text practice item: its label in the left column
    block(width: 100%, breakable: false, above: 1.3em, below: 1.3em, _margin-label(at, { body; answer }))
  } else {
    if not nested { _own-ex.step() }
    block(width: 100%, breakable: false, above: 1em, below: 1em, {
      let label = if num != none [#num] else if nested [#at] else [#context _own-ex.display()]
      if key {
        // a key exercise: chosen by the editor as the most valuable to do
        box(fill: blue, inset: (x: 3pt, y: 2pt), outset: (y: 1pt), radius: 1.5pt,
          text(font: sans, weight: "bold", size: 9pt, fill: white, label))
      } else {
        text(font: sans, weight: "bold", size: 9.5pt, label + [.])
      }
      h(0.45em)
      body
      answer
    })
  }
  if cited { [#metadata(none) <bridge-excerpt-end>] }
}

// Short exercises side by side, as a textbook sets them.
// Rows are spaced from the ink, not the line box: a tall fraction or radical
// otherwise reaches into the row above or below it.
#let exrow(cols, ..items) = block(width: 100%, above: 1em, below: 1em, {
  set text(top-edge: "bounds", bottom-edge: "bounds")
  grid(
    columns: (1fr,) * cols,
    column-gutter: 1.6em,
    ..items.pos().map(it => { set block(above: 0pt, below: 0pt); it }),
  )
})

// A figure copied from a source: centred, at its print width, never wider
// than the column it sits in (a box narrows the column).
#let fig(path, width) = layout(size => align(center, image(path, width: calc.min(width, size.width))))

// One further resource, set inline beside the text it relates to: a video,
// lecture, interactive, article or paper chosen for this binder from
// /resources/<topic>.toml (item i), with a QR code to scan.
#let resource(topic, i) = {
  let it = toml("/resources/" + topic + ".toml").item.at(i)
  block(width: 100%, above: 1.1em, below: 1.1em, breakable: false, grid(
    columns: (1.25cm, 1fr),
    column-gutter: 9pt,
    align: horizon,
    qrcode(it.url, width: 1.25cm),
    {
      set par(justify: false, leading: 0.4em, spacing: 0.35em)
      set text(size: 8.5pt)
      text(font: sans, weight: "semibold", it.title)
      linebreak()
      text(fill: grey, it.creator)
    },
  ))
}

// A lettered part of a problem, ⓐ ⓑ ⓒ as in the book, drawn rather than
// taken from a font so its size and the gap after it are always the same.
#let part(letter) = box(baseline: 0.06em, height: 0.7em, circle(
  radius: 0.46em,
  stroke: 0.5pt + ink,
  inset: 0pt,
  align(center + horizon, text(size: 0.72em, letter)),
)) + h(0.45em)

// A web link on paper: its text with a small QR code to scan.
#let qrlink(url, body) = box(baseline: 45%, grid(
  columns: (1.25cm, auto),
  column-gutter: 6pt,
  align: horizon,
  qrcode(url, width: 1.25cm),
  link(url, body),
))

// Cross-reference: `#see("2-2")`, a sheet ID, printed as written.
#let see(id) = {
  assert(
    type(id) == str and id.match(_sheet-id) != none,
    message: "see() takes a sheet ID like \"2-2\" or \"2.5-1\"; got: " + repr(id),
  )
  [#metadata(id) <bridge-ref>]
  [→ sheet #id]
}
