#let icons_per_row = 3
#let icons_per_col = 3
#let shrink = 0.9

#let page_w = 297mm - 1cm
#let page_h = 210mm - 1cm
#let cell = calc.min(
  page_w * shrink / icons_per_row,
  page_h * shrink / icons_per_col,
)

#set page(
  paper: "a4",
  flipped: true,
  margin: 0.5cm,
)

#set text(size: 12pt)

#let img(file) = box(
  width: cell,
  height: cell,
  align(center + horizon, image(
    file,
    width: cell,
    height: cell,
    fit: "contain",
  )),
)

#let algo(content) = box(
  width: cell,
  height: cell,
  align(center + horizon, text(size: 8pt, content)),
)

#let card-grid(cells) = align(center, grid(
  columns: (cell, cell, cell),
  rows: (cell, cell, cell),
  stroke: 2pt,
  ..cells
))

// Seite 1 – Bilder
#card-grid((
  img("Aa.svg"),
  img("Ab.svg"),
  img("E.svg"),
  img("F.svg"),
  img("Ga.svg"),
  img("Gb.svg"),
  img("Gc.svg"),
  img("Gd.svg"),
  img("H.svg"),
))

#pagebreak()

// Seite 2 – Algorithmen (Rückseite von Seite 1)
#card-grid((
  algo[R2 U R' y (R U' R' U) (R U' R' U) (R U' R' U) y' R U' R2],
  algo[x (R2 D2)(R U R') D2 (R U' R)],
  algo[x (R' U R') D2 (R U' R')(D2 R2)],
  algo[(R' U' R) y (R2 u)(R' U R U')(R u') R2 y' (R' U R)],
  algo[(R2' u)(R' U R' U')(R u') R2 y' (R' U R)],
  algo[(R' U' F')(R U R' U')(R' F)(R2 U')(R' U' R U) R' U R],
  algo[(M2' U' M2') U2 (M2' U' M2')],
  algo[(R U R') y' (R2 u')(R U' R' U)(R' u) R2],
  algo[(R2 u')(R U' R U)(R' u) R2 y (R U' R')],
))

#pagebreak()

// Seite 3 – Bilder
#card-grid((
  img("Ja.svg"),
  img("Jb.svg"),
  img("Na.svg"),
  img("Nb.svg"),
  img("Ra.svg"),
  img("Rb.svg"),
  img("T.svg"),
  img("Ua.svg"),
  img("Ub.svg"),
))

#pagebreak()

// Seite 4 – Algorithmen (Rückseite von Seite 3)
#card-grid((
  algo[z (R' U R') D (R2 U' R) (U D') (R' D R2 U' R D')],
  algo[(R U R' F')(R U R' U')(R' F)(R2 U')(R' U')],
  algo[(R' U L' U2) (R U' R' U2 R) L U'],
  algo[(R' U2)(R U2')(R' F)(R U R' U')(R' F' R2 U')],
  algo[(R U2')(R' U2)(R B')(R' U' R U)(R B R2 U)],
  algo[(R' U R U') (R' F' U') (F R U) (R' F R' F') (R U' R)],
  algo[(R2' U)(R U R' U')(R' U')(R' U R')],
  algo[(R2 U')(R' U' R U)(R U)(R U' R)],
  algo[(R U R' U')(R' F)(R2 U')(R' U' R U) R' F'],
))

#pagebreak()

// Seite 5 – Bilder (mit leeren Zellen)
#card-grid((
  img("V.svg"),
  img("Y.svg"),
  img("Z.svg"),
  [],
  [],
  [],
  [],
  [],
  [],
))

#pagebreak()

// Seite 6 – Algorithmen (Rückseite von Seite 5)
#card-grid((
  algo[(R' U' R U') R U (R U' R' U) R U R2 U' R' (U2)],
  algo[F (R U')(R' U' R U)(R' F')(R U R' U')(R' F R F')],
  algo[(R' U R' U') x2 y' (R' U R' U') l (R U' R' U) R U],
  [],
  [],
  [],
  [],
  [],
  [],
))
