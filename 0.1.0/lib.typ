#let cell-content(title, content, box-align: horizon + center, justify: false) = {
  box(width: 100%, inset: (y: 3mm))[
    #align(center, text(title, weight: "semibold"))
    #align(box-align)[
      #set par(justify: justify)
      #content
    ]
  ]
}


// The Document Itself
#let pb-ccd(
  patient: [],
  lebensgeschichte: [],
  grundannahmen: [],
  annahmen: [],
  kompensationsstrategien: [],
  sit-1: [],
  ged-1: [],
  bed-1: [],
  gef-1: [],
  ver-1: [],
  sit-2: [],
  ged-2: [],
  bed-2: [],
  gef-2: [],
  ver-2: [],
  sit-3: [],
  ged-3: [],
  bed-3: [],
  gef-3: [],
  ver-3: [],
  body,
) = {
  // Document setup
  set text(font: "Roboto", size: 10pt)
  set page(
    margin: 10mm,
        header: [
      #set align(right)
      #text("Patient: " + patient, weight: "semibold")
    ],
    footer: [
      #set align(center)
      © 2018. In Anlehnung an J. Beck (2021) _Cognitive Behavior Therapy: Basics and Beyond_, 3. Auflage.
    ],
  )


  // Title
  [
    #set text(size: 11pt)
    #set align(center)
    #upper[*(Traditionelles) Kognitives Fallkonzept*]
  ]

  table(
    columns: 3 * (1fr,),
    table.cell(colspan: 3)[
      #cell-content(
        "Relevante Lebensgeschichte und Auslöser",
        box-align: left,
        lebensgeschichte,
        justify: true,
      )
    ],
    table.cell(colspan: 3)[
      #cell-content(
        "Grundannahme(n)  (während der aktuellen Episode)",
        box-align: left,
        grundannahmen,
        justify: true,
      )
    ],
    table.cell(colspan: 3)[
      #cell-content(
        "Annahmen: Bedingte Annahmen/Einstellungen/Regeln (während der aktuellen Episode)",
        box-align: left,
        annahmen,
        justify: true,
      )
    ],
    table.cell(colspan: 3)[
      #cell-content("Bewältigungsstrategien  (während der aktuellen Episode)", box-align: left, kompensationsstrategien)
    ],
    cell-content("Situation 1", sit-1),
    cell-content("Situation 2", sit-2),
    cell-content("Situation 3", sit-3),
    cell-content("Automatische Gedanken", ged-1),
    cell-content("Automatische Gedanken", ged-2),
    cell-content("Automatische Gedanken", ged-3),
    cell-content("Bedeutung des A.G.", bed-1),
    cell-content("Bedeutung des A.G.", bed-2),
    cell-content("Bedeutung des A.G.", bed-3),
    cell-content("Gefühle", gef-1),
    cell-content("Gefühle", gef-2),
    cell-content("Gefühle", gef-3),
    cell-content("Verhalten", ver-1),
    cell-content("Verhalten", ver-2),
    cell-content("Verhalten", ver-3),
  )

  body
}


#let sb-ccd(
  patient: [],
  lebensgeschichte: [],
  grundannahmen: [],
  annahmen: [],
  kompensationsstrategien: [],
  sit-1: [],
  ged-1: [],
  bed-1: [],
  gef-1: [],
  ver-1: [],
  sit-2: [],
  ged-2: [],
  bed-2: [],
  gef-2: [],
  ver-2: [],
  sit-3: [],
  ged-3: [],
  bed-3: [],
  gef-3: [],
  ver-3: [],
  body,
) = {
  // Document setup
  set text(font: "Roboto", size: 10pt)
  set page(
    margin: 10mm,
        header: [
      #set align(right)
      #text("Patient: " + patient, weight: "semibold")
    ],
    footer: [
      #set align(center)
      © 2018. In Anlehnung an J. Beck (2021) _Cognitive Behavior Therapy: Basics and Beyond_, 3. Auflage.
    ],
  )


  // Title
  [
    #set text(size: 11pt)
    #set align(center)
    #upper[*Stärkenbasiertes Kognitives Fallkonzept*]
  ]

  table(
    columns: 3 * (1fr,),
    table.cell(colspan: 3)[
      #cell-content(
        "Relevante Lebensgeschichte (einschließlich Erfolgen, Stärken, persönlichen Eigenschaften und Ressourcen vor den aktuellen Schwierigkeiten)",
        box-align: left,
        lebensgeschichte,
        justify: true,
      )
    ],
    table.cell(colspan: 3)[
      #cell-content(
        "Adaptive Grundannahmen (vor dem Auftreten der aktuellen Schwierigkeiten)",
        box-align: left,
        grundannahmen,
        justify: true,
      )
    ],
    table.cell(colspan: 3)[
      #cell-content(
        "Adaptive Annahmen: Bedingte Annahmen, Regeln, Einstellungen (vor dem Auftreten der aktuellen Schwierigkeiten)",
        box-align: left,
        annahmen,
        justify: true,
      )
    ],
    table.cell(colspan: 3)[
      #cell-content(
        "Adaptive Verhaltensmuster (vor dem Auftreten der aktuellen Schwierigkeiten)",
        box-align: left,
        kompensationsstrategien,
      )
    ],
    cell-content("Situation 1", sit-1),
    cell-content("Situation 2", sit-2),
    cell-content("Situation 3", sit-3),
    cell-content("Automatische Gedanken", ged-1),
    cell-content("Automatische Gedanken", ged-2),
    cell-content("Automatische Gedanken", ged-3),
    cell-content("Bedeutung des A.G.", bed-1),
    cell-content("Bedeutung des A.G.", bed-2),
    cell-content("Bedeutung des A.G.", bed-3),
    cell-content("Gefühle", gef-1),
    cell-content("Gefühle", gef-2),
    cell-content("Gefühle", gef-3),
    cell-content("Verhalten", ver-1),
    cell-content("Verhalten", ver-2),
    cell-content("Verhalten", ver-3),
  )

  body
}
