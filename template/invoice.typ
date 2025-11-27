#let data = json(bytes(sys.inputs.data))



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