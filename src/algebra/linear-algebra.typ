#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// Matrix: FIXME
//
// - ..rows: array
// - align: auto | alignment
// - delim: auto | none | str | array
// - gap: auto | relative
// - row-gap: auto | relative
// - column-gap: auto | relative
// - augment: none | int | dictionary
//
// -> content
#let mat(
  ..args,
) = context {
  let parsed = parse-args(args, get-maths().mat, (), array: true)

  let (rows, align, delim, gap, row-gap, column-gap, augment) = parsed.values()

  if (align == auto) { align = center }
  if (delim == auto) { delim = ("(", ")") } else { delim = parse-array(delim) }
  if (gap == auto) { gap = 0% + 0pt }
  if (row-gap == auto) { row-gap = 0% + 0.2em }
  if (column-gap == auto) { column-gap = 0% + 0.5em }

  math.mat(
    ..rows,
    align: align,
    delim: delim,
    gap: gap,
    row-gap: row-gap,
    column-gap: column-gap,
    augment: augment,
  )
}

// Adjugate matrix
#let adj = context get-maths().adj

// Anti-diagonal matrix
//
// - ..elements: array
//
// -> content
#let antidiagmat(..args) = context {
  let parsed = parse-args(args, (:), (), array: true)

  let (elem,) = parsed.values()
  let n = elem.len()

  let rows = elem
    .enumerate()
    .map(((i, e)) => range(n).map(j => if (n - 1 - i == j) { e } else { 0 }))

  mat(..rows)
}

// Cofactor of a matrix
#let cofactor(..args) = context {
  let parsed = parse-args(args, get-maths().cofactor, ("i", "j"))

  let (i, j) = parsed.values()

  $C_(#i, #j)$
}

// Set of all automorphisms
#let Aut = context get-maths().Aut

// Cofactor matrix
#let com = context get-maths().com

// Determinant
#let det = context get-maths().det

// Diagonal matrix
#let diag = context get-maths().diag

// Diagonal matrix
//
// - ..elements: array
//
// -> content
#let diagmat(..args) = context {
  let parsed = parse-args(args, (:), (), array: true)

  let (elem,) = parsed.values()
  let n = elem.len()

  let rows = elem
    .enumerate()
    .map(((i, e)) => range(n).map(j => if (i == j) { e } else { 0 }))

  mat(..rows)
}

// Dimension
#let dim = context get-maths().dim

// Direct sum of vector spaces
//
// - ..spaces: array
//
// -> content
#let directsum(..args) = context {
  let parsed = parse-args(args, get-maths().directsum, (), array: true)

  let vars = parsed.array.join($ plus.circle $)

  $vars$
}

// Discriminant of a polynomial
#let disc = context get-maths().disc

// Dot product of two elements
//
// - a: content
// - b: content
//
// -> content
#let dotproduct(..args) = context {
  let parsed = parse-args(args, get-maths().dotproduct, ("a", "b"))

  let (a, b) = parsed.values()

  $#a dot #b$
}

// Dual
//
// - name: content
//
// -> content
#let dual(..args) = context {
  let parsed = parse-args(args, get-maths().dual, ("name",))

  let (name,) = parsed.values()

  $#name^(ast)$
}

// Set of all endomorphisms
#let End = context get-maths().End

// Set of all (homo)morphisms
#let Hom = context get-maths().Hom

// Identity matrix
//
// - size: none | int
//
// -> content
#let idmat(..args) = context {
  let parsed = parse-args(args, get-maths().idmat, ())

  let (size,) = parsed.values()
  size = parse-int(size)

  if (size == none) {
    $mat(
      1, 0, dots.c, 0;
      0, 1, dots.down, dots.v;
      dots.v, dots.down, dots.down, 0;
      0, dots.c, 0, 1
    )$
  } else {
    diagmat(..range(size).map(_ => 1))
  }
}

// image of an application
#let im = context get-maths().im

// Inner product of two elements
//
// - a: content
// - b: content
//
// -> content
#let innerproduct(..args) = context {
  let parsed = parse-args(args, get-maths().innerproduct, ("a", "b"))

  let (a, b) = parsed.values()

  $lr(angle.l #a, #b angle.r)$
}

// Set of all isomorphisms
#let Iso = context get-maths().Iso

// Jordan block
//
// - value: content
// - size: int
//
// -> content
#let jordanblock(..args) = context {
  let parsed = parse-args(args, get-maths().jordanblock, ("value", "size"))

  let (value, size) = parsed.values()
  size = parse-int(size)

  let rows = ()

  for i in range(size) {
    let row = ()
    for j in range(size) {
      if (i == j) { row.push(value) } else if (
        i + 1 == j
      ) {
        row.push(1)
      } else { row.push(0) }
    }
    rows.push(row)
  }

  mat(..rows)
}

// Jordan matrix
//
// - ..blocks: array
//
// -> content
#let jordanmat(..args) = context {
  let parsed = parse-args(args, get-maths().jordanmat, (), array: true)

  let (blocks,) = parsed.values()
  blocks = blocks.map(parse-array)

  let rows = ()
  let size = blocks.fold(0, (acc, block) => acc + block.at(1))
  let shift = 0

  for block in blocks {
    for i in range(block.at(1)) {
      let row = ()
      for j in range(size) {
        if (i + shift == j) { row.push(block.at(0)) } else if (
          i + shift + 1 == j
        ) {
          row.push(1)
        } else { row.push(0) }
      }
      rows.push(row)
    }
    shift += block.at(1)
  }

  mat(..rows)
}

// kernel of an application
#let ker = context get-maths().ker

// Set of all linear maps
#let Lin = context get-maths().Lin

// Matrix determinant
//
// - ..rows: array
// - align: auto | alignment
// - gap: auto | relative
// - row-gap: auto | relative
// - column-gap: auto | relative
// - augment: none | int | dictionary
//
// -> content
#let matdet = mat.with(delim: "|")

// Minor of a matrix
#let minor(..args) = context {
  let parsed = parse-args(args, get-maths().minor, ("i", "j"))

  let (i, j) = parsed.values()

  $M_(#i, #j)$
}

// Direct sum of n vector spaces
//
// - var: content
// - n: auto | int | content
//
// -> content
#let ndirectsum(..args) = context {
  let parsed = parse-args(args, get-maths().ndirectsum, ("var",))

  let (var, n) = parsed.values()

  if (n == auto) { n = $n$ } else { n = parse-int(n) }

  if (type(n) == int and n <= 5) {
    directsum(..range(1, n + 1).map(i => $#var _#i$))
  } else {
    directsum($#var _1$, $dots.c$, $#var _#n$)
  }
}

// Orthogonal complement
//
// - name: content
//
// -> content
#let orthogonal(..args) = context {
  let parsed = parse-args(args, get-maths().orthogonal, ("name",))

  let (name,) = parsed.values()

  $#name^(perp)$
}

// Rank
#let rank = context get-maths().rank

// Resultant of two polynomials
#let res = context get-maths().res

// Signature of a quadratic/bilinear form
#let sign = context get-maths().sign

// Linear span of a set
#let span = context get-maths().span

// Spectrum of a linear map
#let spectrum = context get-maths().spectrum

// Trace of a matrix
#let tr = context get-maths().tr

// Transpose of a matrix
//
// - mat: content
//
// -> content
#let transpose(..args) = context {
  let parsed = parse-args(args, get-maths().transpose, ("mat",))

  let (mat,) = parsed.values()

  $#mat^upright(T)$
}

// Zero matrix
//
// - size: none | int | array
//
// -> content
#let zeromat(..args) = context {
  let parsed = parse-args(args, get-maths().zeromat, ())

  let (size,) = parsed.values()
  size = parse-int(size)
  size = parse-array(size)

  if (size == none) {
    $mat(
      0, 0, dots.c, 0;
      0, 0, dots.down, dots.v;
      dots.v, dots.down, dots.down, 0;
      0, dots.c, 0, 0
    )$
  } else if (type(size) == array) {
    let rows = range(size.at(0)).map(_ => range(size.at(1)).map(_ => 0))
    mat(..rows)
  } else {
    let rows = range(size).map(_ => range(size).map(_ => 0))
    mat(..rows)
  }
}

// Sequence of objects and homomorphisms
//
// - ..sequence: array
//
// -> content
#let homsequence(..args) = context {
  let parsed = parse-args(args, get-maths().homsequence, (), array: true)

  let (array,) = parsed.values()
  let seq = array
    .enumerate()
    .map(((i, obj)) => {
      if (calc.rem(i, 2) == 0) {
        $obj$
      } else {
        $attach(-->, t: #obj)$
      }
    })
    .join($med$)

  $#seq$
}

// Sequence of n objects and homomorphisms
//
// - obj: content
// - hom: content
// - n: none | int | content
//
// -> content
#let nhomsequence(..args) = context {
  let parsed = parse-args(args, get-maths().nhomsequence, ("obj", "hom"))

  let (obj, hom, n) = parsed.values()
  n = parse-int(n)

  if (n != none) {
    if (type(n) == int and n <= 5) {
      let seq = range(1, n)
        .map(n => $#obj _#n #attach($-->$, t: $#hom _#n$)$)
        .join($med$)
      $#seq #obj _#n$
    } else {
      $#obj _1 attach(-->, t: #hom _1) #obj _2 attach(-->, t: #hom _2) dots.c attach(-->, t: #hom _(#n - 1)) #obj _#n$
    }
  } else {
    $#obj _1 attach(-->, t: #hom _1) #obj _2 attach(-->, t: #hom _2) dots.c$
  }
}
