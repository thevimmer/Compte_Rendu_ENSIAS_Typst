#let rapport(
  module: "Microprocesseur",
  tp: 2,
  student: "RAHMOUNI Amine",
  filiere: "BI&A",
  groupe: "G8 (Section 2)",
  annee: "2026-2027",
  logo-ensias: "assets/ensias.png",
  logo-um5: "assets/um5.png",
  body,
) = {
  let report-title = "Compte rendu : " + module + " TP" + str(tp)

  set document(
    title: report-title,
    author: student,
  )

  set page(
    paper: "a4",
    margin: 2.5cm,
    numbering: "1",
  )

  set text(
    font: "New Computer Modern",
    size: 11pt,
    lang: "fr",
  )

  set par(justify: true)
  set heading(numbering: none)

  show heading.where(level: 1): set text(size: 14pt)
  show heading.where(level: 2): set text(size: 12pt)
  show heading: underline
  show title: set text(size: 20pt, weight: "bold")

  show raw.where(block: false): it => box(
    fill: luma(238),
    radius: 3pt,
    inset: (x: 3pt, y: 1.5pt),
    baseline: 1.5pt,
    text(
      font: "DejaVu Sans Mono",
      size: 9pt,
      fill: rgb("#303030"),
      it,
    ),
  )

  [
    #grid(
      columns: (1fr, 1fr),
      align: (left + horizon, right + horizon),
      if logo-ensias != none { image(logo-ensias, width: 3cm) },
      if logo-um5 != none { image(logo-um5, width: 3cm) },
    )

    #v(1em)

    #align(center)[
      #title()

      #v(0.5em)

      #grid(
        columns: (auto, auto),
        align: left,
        column-gutter: 1em,
        row-gutter: 0.7em,

        [*Module~:*], module,
        [*Filière~:*], filiere,
        [*Étudiant~:*], student,
        [*Groupe~:*], groupe,
        [*Année universitaire~:*], annee,
      )
    ]

    #v(1em)
    #line(length: 100%, stroke: 0.5pt)
    #v(0.5em)

    #body
  ]
}
