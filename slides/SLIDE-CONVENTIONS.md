# INTL-I 522 — Slide Deck Conventions

*Created 2026-08-17. Adapted from `503 - IPE/slides/SLIDE-CONVENTIONS.md`, using the lighter markup pattern established in `103 - Global Business/Fall 2026 Course Site/slides/`. Read this before creating or editing any deck in this directory.*

---

## 1. What a 522 deck is for

522 is a discussion seminar with four students. A deck is not the class session; it is the twenty to thirty minutes of framing that makes the discussion possible. Students have already done the reading, so a deck that summarizes the reading wastes the only scarce resource in the room.

A 522 deck does one or more of four jobs. Every slide should be traceable to one of them:

1. **Context the reading assumes.** Sen assumes you know the Human Development Index exists. Kentikelenis and Stubbs assume you know what a Stand-By Arrangement is. Supply that.
2. **Empirical trends and key figures the reading asserts but does not show.** Koyama and Rubin describe the Great Divergence; the deck puts Broadberry's GDP-per-capita series on screen.
3. **Technical or theoretical scaffolding.** Growth models, the capability approach, identification in RCTs, the structure of industrial-policy measurement.
4. **The scholarly conversation the reading sits inside.** Who is this author arguing with, and what would the other side say?

If a slide does none of these, cut it.

## 2. Density: two tiers

The default is light. Density is earned by the content, not by the calendar.

**Light decks** run roughly 8–14 slides. They frame the day, put two or three figures on screen, and hand off to discussion. Use them for book sessions where the intellectual work belongs to the students.

**Dense decks** run roughly 18–28 slides and carry real technical exposition. Reserve them for sessions where students cannot participate without machinery they do not yet have: measurement, growth theory, the developmental-state literature, industrial-policy evidence, IMF program mechanics, RCT methodology, and the AI unit.

Both tiers use identical structure and styling. The difference is length and how much exposition sits between the section dividers.

## 3. Required elements

Every deck, light or dense, has these four in this order.

### 3.1 Today's Plan

First content slide, immediately after the title slide. A Big Question callout stacked above a plan table.

```markdown
## Today's Plan

::: {.callout-important icon=false title="Today's Big Question"}
**[One sentence framing the day's intellectual stakes.]**
:::

<table class="plan-table">
<thead><tr><th>Section</th><th>What we'll cover</th></tr></thead>
<tbody>
<tr><td class="sec">1 · [Section title]</td><td>[What students will be able to do after this section]</td></tr>
<tr><td class="sec">2 · [Section title]</td><td>[…]</td></tr>
<tr><td class="sec">3 · [Section title]</td><td>[…]</td></tr>
</tbody>
</table>
```

Rules:

- Stacked, never side by side. The question needs the vertical real estate.
- One sentence in the callout, bolded. It should state what is at stake intellectually, not restate the topic. "Does the developmental state require insulation from society, or embeddedness in it?" works; "Today we cover Evans" does not.
- Section column text must match the corresponding `# Section {background-color="#990000"}` divider exactly, so students recognize the transition when it arrives.
- "What we'll cover" is plain language, roughly 8–12 words, and describes what students will be able to do. Avoid "Discussion" and "Application" as descriptions.
- Light decks use three or four rows; dense decks use four to six.

### 3.2 Section dividers

`# Section Title {background-color="#990000"}` — full-bleed crimson, white text, handled by `custom.scss`. Titles match the plan table verbatim.

### 3.3 Handoff to discussion

**Decks never pose discussion questions.** The students run the discussion; putting questions on screen takes that away from them and turns the seminar into a response to the instructor's agenda. This is a deliberate departure from the 503 pattern, which used a "Key Takeaways" slide, and from the initial draft of this file, which proposed a question slide. Both are wrong for 522.

The lecture ends by putting the material on the table and stopping. A closing slide states what the framing has established, or simply marks the transition. It does not tell students what to argue about.

Instead, the points the instructor wants to be sure get hit live in a **private list** — see §3.5.

### 3.4 The instructor's points list (private)

Every deck has a companion file at `teaching-notes/dayXX-points.md`. This is Sarah's list of the substantive points that must surface during the session, whether the students get there on their own or she has to steer.

- **`teaching-notes/` is gitignored** and never renders to the site. Verify with `git check-ignore -v teaching-notes/dayXX-points.md` before any publish.
- Do not put this material in revealjs `::: {.notes}` blocks. Speaker notes compile into the published HTML and are reachable from presenter mode, so they are effectively public in a public repo.
- Format: a flat list of points, each with a one-line cue for how to raise it if discussion does not get there. Order it by likely sequence, not by importance.
- Distinguish points that must be made from points worth making if time allows.

Speaker notes in the deck itself remain fine for delivery reminders tied to a specific slide — what a figure shows, where a number came from, a transition line. Keep the strategic material in the private file.

### 3.5 Looking Ahead

Last slide. A short bridge to the next session.

```markdown
## Looking ahead

- **[Day, Date]:** [Topic] — [reading]
- [One sentence on what to watch for while reading]
```

Keep it to two or three lines. This is a graduate seminar; the schedule page carries the detail.

## 3.6 Voice

Slide prose is drafted in Sarah's voice and is subject to the banned-language list in the course ground rules. Slides invite the violations more than prose does, because the format rewards compression. Check every deck against these before handing it over:

- No aphoristic or headline-cadence slide titles. "The line moved" is wrong; "The World Bank moved the poverty line in 2025" is right. A slide title is a descriptive sentence fragment, not a hook.
- No "it's not X, it's Y" formulations in any variant, including inverted ones like "divergence is the material, not a problem to resolve."
- No clipped parallel fragments used as a rhythmic device. "Measurable. Comparable. Says nothing about how anyone got there." should be one ordinary sentence.
- No punchline last lines. A slide that ends on "Nobody's income changed" or "Be careful with the word 'global'" is performing rather than explaining. Fold the point into the paragraph above it.
- No clipped tricolons ("an address, a budget, and a politics") unless the three items are genuinely a list rather than a cadence.
- No metaphor where a plain statement will do, and no spine, backbone, or vertebrae metaphors at all.
- No analytic use of the verb "read." Use interpret, examine, notice, account for.

Bullet lists are the one place where compression is legitimate, because the list structure carries the parallelism honestly. The prose blocks between them should be normal, slightly longer, slightly more digressive sentences.

Allowed by exception, since they are delivery rather than prose: "sit with," "hold that thought," "keep that in mind."

## 3.7 Do not narrate the figure

**The single most common failure in these decks (flagged by Sarah, 2026-08-18): too many words on the slide.**

A figure and a paragraph explaining the figure are redundant. The instructor is standing in the room. Whatever the paragraph says, she will say better, and the students will read the paragraph instead of listening.

Rules:

- **A slide built around a figure gets the figure and nothing else.** No column of prose beside it, no summary paragraph beneath it. Full width, as large as the frame allows.
- What the paragraph would have said goes in `::: {.notes}` as a delivery cue, or into `teaching-notes/dayXX-points.md` if it is a point that must land.
- If text genuinely must appear with a figure — a definition, a caveat that changes how the chart is interpreted — it goes **underneath**, as three or four terse bullets, never as sentences and never in a side column.
- A bullet here is a fragment, not a sentence. "Global HDI 0.756; inequality-adjusted 0.590" rather than "Global HDI stands at 0.756, and adjusted for inequality it falls to 0.590."
- The two-column figure-plus-prose layout is banned. Use it only for genuinely paired content, such as a photograph beside biographical detail.

Default to underfilling. Five words the students read is worth more than fifty they skim.

## 4. Markup and styling

**Use the 103 pattern, not the 503 pattern.** 503 decks are R-heavy, run 60–100 KB each, and carry a long list of kableExtra rendering gotchas. 103 decks do the same visual work in 4–7 KB of plain markdown and HTML.

- **Tables:** raw HTML with `class="plan-table"` and `class="sec"` on the first cell. Do not use `kable`/`kableExtra` for layout tables. The existing SCSS handles the styling.
- **R chunks:** only for figures generated from real data. Never for layout.
- **Chunk labels:** never prefix with `fig-` unless auto-numbering is wanted — it silently consumes vertical space.
- **Columns:** `::: {.columns}` / `::: {.column width="50%"}` for figure-plus-text slides.
- **Citations under figures:** `[Source: …, accessed August 2026]{.cite}`.
- **Theme:** copy `custom.scss` and `iu-trident.png` from the 103 slides directory. IU crimson `#990000`, Roboto Slab headings, Open Sans body, 32px root, 1600×900.
- **Package dependencies:** keep them few and declare them. Day 01 uses `ggplot2`, `dplyr`, `tidyr`, `readr`, `scales`, and `treemapify`. Anything heavier — spatial packages, cartogram solvers, network layouts — goes in a standalone script under `slides/data/` that writes a PNG into `slides/img/`, so a failed install cannot break a whole deck render.
- **Making figures actually large.** Three things conspire to shrink them, and all three have to be dealt with together:
  1. `margin` in the revealjs YAML reserves empty space on all four sides. At the inherited `0.15` a "100% width" figure is really 70% of the frame. Day 01 runs at `0.06`.
  2. `auto-stretch: false` (inherited from the 103 template) disables reveal's `.r-stretch`, which is the mechanism that sizes a lone figure to the remaining height. Turn it on.
  3. `.reveal img { max-height: 70vh }` in `custom.scss` clamps everything. `custom.scss` now lifts that cap for stretched figures.
- **`{.bigfig}` on a slide heading** makes a figure-only slide full-bleed — the figure ignores the reveal margin and runs to 86vh. Use it for any slide whose entire content is one figure.
- **Figure palette:** when income group is the encoding, use the same four colours across every figure in the deck so the categories stay recognisable — crimson `#990000` high, `#C25B5B` upper-middle, `#9A8E8E` lower-middle, `#535054` low, `#C9C4C4` not classified.
- **Speaker notes:** `::: {.notes}` on every substantive slide. For a light deck this is often the majority of the actual lecture content — the slide holds the figure, the notes hold what you say about it.

Standard YAML header:

```yaml
---
title: "Global Development"
subtitle: "INTL-I 522 | Day XX — [Topic]"
author: "Prof. Sarah Bauerle Danzman"
date: "2026-MM-DD"
date-format: long
format:
  revealjs:
    theme: [default, custom.scss]
    slide-number: true
    preview-links: auto
    footer: "INTL-I 522 | Global Development"
    transition: fade
    width: 1600
    height: 900
    margin: 0.15
    fig-align: center
    auto-stretch: false
    logo: iu-trident.png
    title-slide-attributes:
      data-background-image: iu-trident.png
      data-background-size: 15%
      data-background-position: 2% 2%
---
```

## 5. Naming and registration

- Files: `dayXX-topic.qmd`, zero-padded, numbered by class session in the Fall 2026 schedule. Day 01 is Aug 24.
- Every deck must be added explicitly to the `render:` list in `_quarto.yml`. Quarto will not pick it up otherwise.
- Superseded decks go to `_archive/slides/` with a note in `_quarto.yml` explaining the retirement, following the 103 precedent for the retired `day04-fdi.qmd`.
- Variant decks (lecture vs. workshop version of the same session) are separate files, and the corresponding `content/dayXX.qmd` must link to the version actually being taught.

## 6. Sourcing rules

**Do not lift figures from the 203 archive.** Most of them are Baker textbook PDFs (`Baker_Figure*.pdf`, `Baker_Map*.pdf`, `Baker_Table*.pdf`). The `intl522` repository is public on GitHub Pages, so those cannot ship. Rebuild the equivalent from current public data — World Bank WDI, Penn World Table, Maddison Project, UNDP HDR, IMF WEO, UNU-WIDER GRD.

The 203 `.tex` sources are a different matter and are genuinely useful: the argument structure, the sequencing, and the causal-chain framing all transfer. Use the prose, rebuild the graphics.

Every empirical claim gets a current check before it goes on a slide. The 203 material dates from 2016–2021 and the numbers have moved. Label point-in-time figures with the source and the access date.

## 7. Pitch

The 203 decks were built for a 100-plus-person undergraduate lecture course. Two adjustments are required for every piece of salvaged content:

- **Cut the scaffolding.** Definitional slides, "what is GDP" explainers, and roadmap-of-the-lecture slides are not needed for four masters students who have read the assigned chapters.
- **Add the disagreement.** Where 203 presented a finding, 522 presents the finding and the credible objection to it. Acemoglu, Johnson and Robinson goes up alongside Albouy's critique of the settler-mortality data; Sachs goes up alongside Rodrik.

## 8. Which days get decks

**Undecided, by design (Sarah, 2026-08-17).** Decks get built one at a time, as the session approaches and the content warrants it. There is no semester-wide list and one should not be proposed. Number each deck by its class session (Day 01 = Aug 24) so the sequence stays legible even when most numbers are unused.

Sessions with no deck are the normal case, not an exception.

## 9. Salvage map

What in `203 - Development/` supports which 522 topic, for whenever a deck on that topic gets built. The `.tex` files are the useful form; the 2021 PowerPoints are mostly duplicative.

| Topic | 203 source |
|---|---|
| Course introduction; experts and development | `203 Spring 2019/Lectures/Lecture 1 - Introduction/`; `Lecture 2 - Experts and Development/` |
| Sen; human development | `Lecture 19 - Human Development Approaches/`; 2017 `Lecture 2 - Economic vs. Human Development` |
| Measurement; inequality | `2021 Spring/Lectures/Week 2 - Measuring Development/`; `Lecture 4 - Measuring Inequality/` |
| History of the development project | `Lecture 6 - The Post WWII Development Organizations/`; `Lecture 7 - The Contemporary Aid Community/` |
| Growth theory; modernization | `Lecture 5 - Modernization Theory and The Big Push/` |
| Geography; divergence; colonial legacies | `Week 3 - Geography and Development First Order Effects/`; `Week 4 - Historical Legacies/`; `Files for Engerman and Sokoloff/` |
| Developmental state | 2017 `Lecture 8 - Can States Lead Development`; `Lecture 11 - Structuralism and State-Led Development/`; `Lecture 18 - State Centric Projects/` |
| African development; informality | `2021 Spring/Lectures/Week 12 - Informality/`; `Week 14 - Violence/`; `Blattman Stuff/6-Post-independence-politics.pdf` |
| IFIs; conditionality; globalization | 2017 `Lecture 6 - Do International Institutions and Aid Prevent Development`; `Week 5 - Globalization and Neocolonialism/`; `Week 6 - Aid, Institutions, and Development/` |
| RCTs; cash transfers; effective altruism | `Lecture 20 - Cash Transfers/`; `Lecture 21 - Effective Altruism/`; `Week 9 - Development as a Cooperation Problem/` |
| Industrial policy; Rodrik & Stiglitz; the AI unit | No source — build from scratch |

## 10. Housekeeping

- `.gitignore` must exclude `readings/`, `teaching-notes/`, `_archive/`, and any textbook-derived figure assets. Verify with `git check-ignore -v <path>`. Never put a trailing comment on a `.gitignore` pattern line.
- Claude cannot render Quarto or R in the sandbox. Every layout decision is a best guess from source; Sarah does a render-and-skim pass before class.
- A change to `custom.scss` affects every finished deck. Re-check tightly packed slides across the whole set after any global styling edit.

---

*Amend this file in place as conventions emerge.*
