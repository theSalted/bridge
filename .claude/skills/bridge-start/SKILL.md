---
name: bridge-start
description: Start a new Bridge learning project. Pin down the target, then map what the learner truly understands by probing a prerequisite tree recursively, one breadth-first round of questions per level, until every branch reaches solid ground. Then create the project, with the tree and a Path derived from it. Use when someone wants to learn a new math or ML topic, or says "start a project", "I want to understand X".
---

# Start a Bridge project

The goal is an accurate map: a testable target, and beneath it a tree of
prerequisites, each node marked by evidence, never by self-rating. A wrong
map wastes every sheet after it, so take the time here.

## 1. Pin down the target

Ask what they want to understand and **why**: a paper they're reading, a model
they're building, an exam, curiosity. Then make it testable: "When you get
there, what will you be able to explain, derive or build?"

- Bad: "understand transformers".
- Good: "read the attention equation in the original paper and explain what
  each matrix does and why the scaling by $sqrt(d_k)$ is there".

## 2. Probe the prerequisite tree, breadth-first, until solid ground

The target is the root. A node's **children** are the concepts it directly
builds on. Read them off the sources you will copy from: what does that
section use without explaining? Every node gets a status:

| status | meaning | descend? |
|---|---|---|
| `solid` | answered correctly *with the mechanism* | no: this is ground to build on |
| `shaky` | partly right, right answer by wrong reasoning, or slow | yes |
| `gap` | can't answer, or says they don't know | yes |
| `?` | not yet probed | probe it next round |

**One round = one level.** Collect every `?` child of every `gap` or `shaky`
node and ask about all of them in one message, numbered, one question per
node. Then classify the answers, record the evidence, add the children of
each new `gap`/`shaky` node as `?`, and ask the next round. Stop when no
`?` nodes remain under a `gap`/`shaky` node, or when a branch reaches the
floor (school arithmetic and algebra: probe those too if a branch goes there).

**Writing good probes:**
- One concrete question per node: compute a tiny example, predict an output,
  explain in a sentence, read three lines of code. Never "do you know X?".
- Make each answerable in a line or two, in a few seconds when it's solid.
- Tell the learner to answer from their head, that short and "no idea"
  answers are useful, and that this round exists because of their last answers.
- A concept reached from two parents is one node; probe it once.
- About 6–12 questions per round. If a level is larger, split it across rounds.

**When the learner says "I know this" instead of answering,** ask once more
with a concrete one-line question. If they decline again, don't push: leave
the node `?` marked "self-rated", stop descending there, and verify it with an
exercise on paper in the first unit that uses it.

**Classify with care.** A correct final answer without the reason is `shaky`.
A wrong answer that shows a consistent wrong model is a **misconception**:
quote it exactly, because it matters more than a gap.

## 3. Create the project

```
bin/bridge new <project-name>
```

Fill `projects/<name>/bridge.md`:
- **Learner** and **Target**.
- **Prerequisite tree**: every node with its status and evidence, e.g.
  `- **derivative** [shaky]: f'(3)=6 right, but "slope of the whole curve"
  (round 2, 2026-12-02)`. Children are indented under their parent; a node
  that appears under a second parent is written `→ see <node>` there.
- **Misconceptions**, quoted.
- **Notation**: conventions suited to the field and the sources.

Commit after every round, so the history shows how the map grew.

## 4. Derive the Path from the tree

The Path lists the `gap` and `shaky` nodes in **dependency order**: a node
comes after all of its children (post-order). Group a few small neighbouring
nodes into one unit when one source section teaches them together. Each unit:
`- \`slug\` — goal; source section`, choosing from `sources/` first. A unit
whose nodes are all `solid` doesn't exist. When a gap has no good source, say
so in the Path line.

Leave room for insertion: number the first written units 1, 2, 3, so that
later gaps can go in between (1.5) or in front (0.5).

## 5. Commit and continue

```
git -C projects/<name> add -A && git -C projects/<name> commit -m "bridge: tree complete, path derived"
```

Show the learner the map in a few lines (solid ground → target, and the
path) and ask whether it matches their sense of things. Then continue with
`bridge-unit`, which probes each unit's own nodes again before writing it.
