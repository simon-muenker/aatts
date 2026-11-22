// ---- theme
#import "@preview/aatts:0.1.0": constants, book, scales

// ---- partials
#import "partials/helpers.typ": meta
#import "partials/content.typ": byline, references

// ---- sections of the article, imported into the chapters below
#import "article.typ" as paper

#show: book.theme.style
#set document(
  title: "From Question to Chapter",
  author: "Author Name",
  date: auto,
)


// ============================================================
// Title Page
// ============================================================

#book.layouts.title(
  title: [From Question to Chapter: Structuring a Thesis with IMRaD],
  subtitle: [A short thesis on the structure of theses, written in the structure it describes],
  authors: byline,
  meta-top: meta[Master's Thesis · Department Name · University Name],
  meta-bottom: meta[
    First Supervisor: Supervisor Name \
    Second Supervisor: Supervisor Name \
    Submitted #datetime.today().display("[month repr:long] [day], [year]")
  ],
)


// ============================================================
// Front Matter
// ============================================================

#show: book.layouts.front-matter

#align(center)[
  #context block(
    inset: (top: scales().space.xxl),
    width: constants.span.p8
    )[
    #align(left)[
      *Abstract*
      Examiners read a thesis as a whole, but they still look for its question, its answer, and its evidence in fixed places. The IMRaD structure of Introduction, Methods, Results, and Discussion fixes those places for a research paper, yet neither its four headings nor the conventions of a thesis tell a student what belongs in each place. This thesis condenses the advice of two writing handbooks and three studies of scientific writing into one question and a small set of moves per section, illustrates the Results section with a worked example from a study of language models, and extends the scheme from the paper to the thesis. Each chapter of the main matter answers exactly one question of the reader: why the work matters, how it was done, what it found, and what that means. The front matter leads the reader in, and the back matter holds the sources and the material behind the argument. A student can check a draft against these questions chapter by chapter, and the same scheme carries over to a paper, a talk, and a poster.
    ]
  ]
]

#outline(depth: 2)

// both lists on one page: one chapter, the lists w/o their own titles below its (unlisted) sections
= Figures and Tables

#heading(level: 2, outlined: false)[List of Figures]

#book.layouts.figures(title: none)

#heading(level: 2, outlined: false)[List of Tables]

#book.layouts.tables(title: none)


// ============================================================
// Main Matter
// ============================================================

#show: book.layouts.main-matter

= Introduction

#paper.introduction("thesis")

*Structure of this thesis.* @ch-methods describes the material, the procedure, and the worked example. @ch-results reports the scheme section by section and extends it from the paper to the thesis. @ch-discussion discusses its meaning and limits, @ch-conclusion concludes, and @app-checklist turns the scheme into a checklist for revising a draft.

= Methods <ch-methods>

#paper.methods("thesis", placement: none)

// placeholder sections (lorem ipsum), replace w/ your own content

== Data and Code Availability

#lorem(120)

#lorem(100)

#lorem(70)

= Results <ch-results>

#paper.results("thesis", figure-width: 42%)

== From Paper to Thesis

A thesis answers the same four questions as a paper, but at greater length and for a different reader. Its sections grow into chapters, and it adds two parts that a paper leaves to the journal: front matter that leads the reader in, and back matter that holds what supports the argument without belonging to it. @tab-thesis lists the three parts and how they are numbered. For planning a thesis as a whole, from the first outline to the finished draft, see #cite(<dunleavy-2003-authoring>, form: "prose").

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    align: (left, left, left, left),
    table.header[Part][Holds][Pages][Chapters],
    [*Front Matter*], [title page, abstract, contents, lists], [i, ii, iii], [unnumbered],
    [*Main Matter*], [chapters, introduction to conclusion], [1, 2, 3], [1, 1.1],
    [*Back Matter*], [references, appendix, declaration], [continued], [A, A.1],
  ),
  caption: [The parts of a thesis and their numbering in this template.],
) <tab-thesis>

=== Front Matter

The front matter is everything before the first chapter: the title page with the work, the author, the degree, the institution, the supervisors, and the date of submission; the abstract, which makes the same moves as the abstract of a paper (@ch-results); and the contents and the lists of figures and tables, which let a reader find a part without reading the whole. Acknowledgments or a list of abbreviations may precede the contents. Its pages are numbered in roman numerals, so that the first chapter starts on page 1.

=== Main Matter

The main matter holds the argument, one chapter per question. Each chapter opens on a new page, so that a reader recognizes where one part ends and the next begins @booth-etal-2016-craft. Many theses add a chapter on the background and related work between the introduction and the methods; it belongs to the context and should end in the problem the thesis responds to. A separate conclusion restates the main point, adds a new significance, and calls for the research that remains @booth-etal-2016-craft.

=== Back Matter

The back matter holds what a reader may need to check the argument but not to follow it: the references, in the style the institution prescribes (here APA); the appendix with questionnaires, additional tables, or code, lettered so that a reference such as @app-checklist marks it as supplementary; and, at many universities, a signed declaration of authorship as the last page.

== Summary

#lorem(160)

#lorem(150)

#lorem(90)

= Discussion <ch-discussion>

#paper.discussion("thesis")

== Comparison with Prior Work

#lorem(80)

#lorem(60)

= Conclusion <ch-conclusion>

#paper.conclusion("thesis")

== Future Work

#lorem(130)

#lorem(120)

#lorem(60)

#references(title: [References])


// ============================================================
// Appendix
// ============================================================

#show: book.layouts.appendix

= Revision Checklist <app-checklist>

The checklist turns the scheme of @tab-imrad into questions for revising a draft, from the whole to the sentence @booth-etal-2016-craft.

*The whole.*

- Does every chapter answer exactly one of the four questions, and does the reader know which?
- Can the main point be found in the abstract, at the end of the introduction, and at the start of the conclusion?

*The chapters.*

- Does the introduction state a problem with a condition and a consequence, not just a topic?
- Do the methods define every measure before the results use it?
- Does every paragraph of the results open with its finding and point to its evidence?
- Does the discussion name the limits before a reader does?

*The sentences.*

- Does each sentence begin with familiar information and end with the new @gopen-swan-1990-science?
- Can any word be cut without loss @zinsser-2006-writing?

== Supplementary Material

#lorem(120)

#lorem(100)

#heading(numbering: none)[Declaration of Authorship]

I hereby declare that I have written this thesis independently, that I have used no sources or aids other than those indicated, and that all passages taken from other works, literally or in substance, are marked as such.

#v(2cm)

City, #datetime.today().display("[month repr:long] [day], [year]") #h(1fr) Author Name
