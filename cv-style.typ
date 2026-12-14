// ---- CV visual style ----
// Accent color: change this one line to retheme the whole document
#let accent = rgb("#1b4965")

#set text(size: 10pt, lang: "en")
#set par(justify: false, leading: 0.55em)
#set block(spacing: 0.65em)
#set heading(numbering: none)

// (sticky headings need a newer Typst; removed for compatibility)

// Section headings (## in markdown -> level 2)
#show heading.where(level: 2): it => [
  #v(0.9em)
  #text(size: 13pt, weight: "bold", fill: accent)[#upper(it.body)]
  #v(-0.55em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.2em)
]

// Subsection headings (### -> level 3)
#show heading.where(level: 3): it => [
  #v(0.4em)
  #text(size: 10.5pt, weight: "bold", style: "italic", fill: accent.darken(10%))[#it.body]
  #v(0.1em)
]

// Date/year tags (inline code, e.g. `2024`) — a quiet label, not competing with titles
#show raw.where(block: false): it => {
  text(fill: accent, weight: "semibold", size: 9pt, tracking: 0.5pt, it)
}

// Titles (bolded in the content) render as plain bold black — the highest-contrast,
// most-skimmable element on the page, since accent color is reserved for headers/dates.
#show strong: it => text(weight: "bold", fill: black, it)
