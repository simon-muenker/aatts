// ---- theme
#import "@preview/aatts:0.1.0": constants, poster

// ---- partials
#import "partials/helpers.typ": gap, note, meta
#import "partials/plugins.typ": tree, qr
#import "partials/content.typ": byline, website, imrad, ega-figure, references

#show: poster.theme.style
#set document(
  title: "IMRaD on One Page",
  author: "Author Name",
  date: auto,
)


// ============================================================
// Header
// ============================================================

#let hero = (
  title: [IMRaD on One Page],
  subtitle: [What each section of a research poster owes its reader, shown in the structure it describes],
  meta-top: [
    #byline
    #h(1fr)
    #meta[Conference Name · Venue, Date · author\@affiliation.org]
  ],
  abstract: [
    Readers look for the question, the answer, and the evidence in fixed places. IMRaD fixes those places, but not what belongs in them. We condense the advice of two writing handbooks into one question per section: why it matters, how it was studied, what was found, and what it means. A poster answers the same four questions as a paper, in a few minutes of reading while standing.
  ],
  aside: stack(qr(website, width: 12cm)),
)


// ============================================================
// Body
// ============================================================

#let body = [

  == Introduction

  *Context.* Readers of research do not read from the first word to the last; they look for the question, the answer, and the evidence @booth-etal-2016-craft. IMRaD puts each in a fixed place, and became the norm in medical journals by the 1980s @sollaci-pereira-2004-imrad.

  #gap

  *Problem.* The four headings do not say what goes under them. A section can still retell the history of a project or string sources together without stating a problem @booth-etal-2016-craft.

  #gap

  #poster.widgets.card(title: [Research Question], highlight: constants.palette.green)[
    What does each IMRaD section owe its reader, and how can a writer check that a draft delivers it?
  ]

  == Methods

  *Material.* Two handbooks on writing @booth-etal-2016-craft @zinsser-2006-writing, complemented by studies of research introductions @swales-1990-genre and of reader expectations @gopen-swan-1990-science.

  #gap

  *Procedure.* Each piece of advice was assigned to the section where a reader expects it, then grouped into the _moves_ a section makes.

  #gap

  #tree(scale: 170%, stroke: "sm", imrad)

  #gap

  *Worked example.* The Results are illustrated with the reliability of answers to the Humor Styles Questionnaire @munker-2025-fingerprinting, measured as Cronbach's $alpha$ of $k$ items:

  #gap

  $ alpha = k / (k - 1) (1 - (sum_(i=1)^k sigma_i^2) / sigma_X^2) $

  #colbreak()

  == Results

  *One question per section.* Each IMRaD section answers exactly one question of the reader: the Introduction why the work matters, the Methods how it was studied, the Results what was found, and the Discussion what it means.

  #gap

  *Human answers form four groups.* The items of the questionnaire group into one community per humor style.

  #gap

  #ega-figure(width: 80%)

  #gap

  *Humans answer most consistently.* The full human condition reaches the highest $alpha$ in every style; most models stay far below it.

  #let group(title) = (
    table.hline(stroke: 0.05em),
    table.cell(colspan: 5, align: center, strong(title)),
    table.hline(stroke: 0.05em),
  )

  #gap

  #figure(
    kind: table,
    text(size: 0.8em, table(
      columns: 5,
      align: (left, right, right, right, right),
      stroke: none,
      table.vline(x: 1, stroke: 0.05em),

      table.header[][Aff.][See.][Agg.][Sed.],

      ..group[Baseline Conditions],
      [Random],       [0.089],   [0.134],   [0.083],   [0.065],
      [Human Items],  [0.118],   [0.105],   [0.084],   [0.103],
      [Human Full],   [*0.841*], [*0.820*], [*0.790*], [*0.815*],

      ..group[LLMs w/ 5-item context window],
      [Llama3.1 8B],  [0.138],   [0.091],   [0.087],   [0.149],
      [Llama3.3 70B], [0.063],   [0.144],   [0.087],   [0.076],
      [Mistral 7B],   [0.460],   [0.513],   [0.514],   [*0.617*],
      [Mistral 123B], [0.220],   [0.242],   [0.157],   [0.232],
      [Qwen2.5 7B],   [*0.492*], [*0.535*], [*0.551*], [0.298],
      [Qwen2.5 72B],  [0.094],   [0.138],   [0.084],   [0.113],
    )),
    caption: [
      Cronbach's $alpha$ per humor style of the HSQ @munker-2025-fingerprinting. The highest score per column and group is set in bold.
    ],
  )

  #colbreak()

  == Discussion

  *Main point.* The headings mark the places; one question per section fills them. A writer can check every paragraph against the four questions and cut or move what answers none of them @zinsser-2006-writing.

  #gap

  *Other formats.* A talk, a poster, and a thesis answer the same four questions at different lengths. On slides, a title that states the finding improves comprehension @garner-alley-2013-slides.

  #gap

  #poster.widgets.card(title: [Limits], highlight: constants.palette.blue)[
    A small set of English-language sources, no test with readers. IMRaD is a convention: many fields merge Results and Discussion or argue in a plan of their own.
  ]

  == Conclusion

  *Write for the reader who is looking for something.* Put the question, the answer, and the evidence where that reader will look, and stop when the point is made.

  #gap

  #note[Scan the code for the paper, the slides, and the template.]

  #references(title: [References])
]

// `body` is a variable, main.typ reuses it (w/ `hero`) for the preview
#show: poster.layouts.base.with(..hero)

#body
