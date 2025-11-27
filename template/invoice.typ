#let data = json(bytes(sys.inputs.data))

// --- Page Setup ---
#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 0cm, left: 2cm, right: 2cm),
)
#set text(font: "Roboto", size: 10pt, lang: "en")

// --- Design Constants ---
#let primary-color = rgb("#2c3e50") // Dark Slate
#let accent-color = rgb("#2980b9")  // Nice Blue
#let gray-color = rgb("#7f8c8d")

// --- Header Section ---
#grid(
  columns: (1fr, 1fr),
  align: (left, right),
  [
    #text(fill: primary-color, size: 24pt, weight: "bold")[Acme Corp.]\
    #v(0.5em)
    #text(fill: gray-color)[
      Bahnhofstrasse 100\
      8001 Zurich\
      Switzerland\
      contact\@acme.ch
    ]
  ],
  [
    #text(fill: primary-color, size: 36pt, weight: "black")[INVOICE]\
    #v(1em)
    #grid(
      columns: (auto, auto),
      gutter: 1em,
      align: (right, left),
      [*Invoice Date:*], [27 November 2025],
      [*Invoice \#:*], [#data.Id],
      [*Customer ID:*], [#("CUST-" + str(data.Id))]
    )
  ]
)

#line(length: 100%, stroke: 2pt + primary-color)
#v(1cm)


// --- Billing Details ---
#grid(
  columns: (1fr, 1fr),
  gutter: 2cm,
  [
    #text(fill: accent-color, weight: "bold", size: 12pt)[BILL TO]\
    #v(0.5em)
    #block(
      fill: luma(245),
      inset: 12pt,
      radius: 4pt,
      width: 100%
    )[
      *#data.FirstName #data.LastName*\
      #data.Email\
      Musterstrasse 1\
      8000 Seldwyla\
      Switzerland
    ]
  ],
  [
    // Optional Payment Details or Notes
    #include "components/terms.typ"
  ]
)

#v(1.5cm)

// --- Line Items ---
#table(
  columns: (3fr, 1fr, 1fr, 1fr),
  inset: 12pt,
  align: (left, center, right, right),
  stroke: none,
  fill: (col, row) => if row == 0 { primary-color } else if calc.odd(row) { luma(250) } else { white },
  
  // Header
  table.header(
    [#text(fill: white, weight: "bold")[Description]],
    [#text(fill: white, weight: "bold")[Qty]],
    [#text(fill: white, weight: "bold")[Unit Price]],
    [#text(fill: white, weight: "bold")[Total (CHF)]],
  ),

  // Rows
  [Professional Services / Consulting], [1], [#data.Balance], [#data.Balance],
  [Service Charge], [1], [0.00], [0.00],
)

#line(length: 100%, stroke: 0.5pt + gray-color)

// --- Totals ---
#v(0.5cm)
#align(right)[
  #grid(
    columns: (auto, auto),
    gutter: 1.5em,
    align: (left, right),
    [Subtotal], [#data.Balance CHF],
    [Tax (7.7%)], [0.00 CHF],
    text(weight: "bold", size: 14pt)[Total Amount], text(weight: "bold", size: 14pt, fill: primary-color)[#data.Balance CHF]
  )
]

// --- Spacer to push footer down ---
#v(1fr)

#import "@preview/payqr-swiss:0.4.1": swiss-qr-bill
#swiss-qr-bill(
  account: "CH4431999123000889012",
  creditor-name: "Typst Authors",
  creditor-street: "Musterstrasse",
  creditor-building: "123",
  creditor-postal-code: "8000",
  creditor-city: "Seldwyla",
  creditor-country: "CH",
  amount: data.Balance,
  currency: "CHF",
  debtor-name: data.FirstName + " " + data.LastName,
  debtor-street: "Musterstrasse",
  debtor-building: "1",
  debtor-postal-code: "8000",
  debtor-city: "Seldwyla",
  debtor-country: "CH",
  reference-type: "QRR",  // QRR, SCOR, or NON
  reference: "210000000003139471430009017",
  additional-info: "Bestellung vom 15.10.2020 " + data.Email,
)