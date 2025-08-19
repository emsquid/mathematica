#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// TODO: mixed orders algorithm

// Derivative of a single-variable function
//
// - name: content
// - variable: content
// - order: auto | int | content
// - symbol: auto | content
//
// -> content
#let derivative(..args) = context {
  let parsed = parse-args(args, get-maths().derivative, ("name", "var"))

  let (name, var, order, symbol) = parsed.values()

  if (order == auto) { order = 1 } else { order = parse-int(order) }
  if (symbol == auto) { symbol = $dif$ }
  if (order == 1) { order = none }

  $(#symbol^#order #name) / (#symbol #var^#order)$
}

// Derivative of a single-variable function (shortcut)
//
// - name: content
// - var: content
// - order: auto | int | content
// - symbol: auto | content
//
// -> content
#let dv = derivative

// Directional derivative of a function
//
// - name: content
// - dir: content
// - symbol: auto | content
//
// -> content
#let directionalderivative(..args) = context {
  let parsed = parse-args(
    args,
    get-maths().directionalderivative,
    ("name", "dir"),
  )

  let (name, dir, symbol) = parsed.values()

  if (symbol == auto) { symbol = $partial$ }

  $#symbol _#(dir) #name$
}

// Directional derivative of a function
//
// - name: content
// - dir: content
// - symbol: auto | content
//
// -> content
#let ddv = directionalderivative

// Differential of a function at a point
//
// - name: content
// - point: none | content
// - order: auto | int | content
// - symbol: auto | content
//
// -> content
#let differential(..args) = context {
  let parsed = parse-args(args, get-maths().differential, ("name",))

  let (name, point, order, symbol) = parsed.values()

  if (order == auto) { order = 1 } else { order = parse-int(order) }
  if (symbol == auto) { symbol = $dif$ }
  if (order != 1) { symbol = $symbol^#order$ }

  if (point != none) {
    $#symbol _#point #name$
  } else {
    $#symbol #name$
  }
}

// Differential of a function at a point
//
// - name: content
// - point: none | content
// - order: auto | int | content
// - symbol: auto | content
//
// -> content
#let dd = differential

// Gradient
#let gradient = context get-maths().gradient

// Hessian matrix
//
// - name: content
//
// -> content
#let Hess(..args) = context {
  let parsed = parse-args(args, get-maths().Hess, ("name",))

  let (name,) = parsed.values()

  $upright(H)_#name$
}

// Jacobian matrix
//
// - name: content
//
// -> content
#let Jac(..args) = context {
  let parsed = parse-args(args, get-maths().Jac, ("name",))

  let (name,) = parsed.values()

  $upright(J)_#name$
}

// Laplace operator
#let laplace = context get-maths().laplace

// Partial derivative of a function
//
// - name: content
// - var: content | array
// - symbol: auto | content
//
// -> content
#let partialderivative(..args) = context {
  let parsed = parse-args(
    args,
    get-maths().partialderivative,
    ("name", "var"),
  )

  let (name, var, symbol) = parsed.values()

  if (symbol == auto) { symbol = $partial$ }
  var = parse-array(var)

  let num = []
  let den = []

  if (type(var) == array) {
    let ordervar = none
    let ordernum = 0

    for var in var {
      if (type(var) == array) {
        let ord = var.at(1)
        den += $#symbol #var.at(0)^#ord$
        if (type(ord) == int) {
          ordernum += ord
        } else {
          if (ordervar == none) {
            ordervar += ord
          } else {
            ordervar += [\+ #ord]
          }
        }
      } else {
        ordernum += 1
        den += $#symbol #var$
      }
    }

    let order = if (ordervar != none and ordernum != 0) {
      $#ordervar + #ordernum$
    } else if (ordervar != none) {
      $#ordervar$
    } else if (ordernum > 1) {
      $#ordernum$
    } else {
      none
    }

    num = $#symbol^#order #name$
  } else {
    num = $#symbol #name$
    den = $#symbol #var$
  }

  $#num/#den$
}

// Partial derivative of a function
//
// - name: content
// - variables: content | array
// - symbol: auto | content
//
// -> content
#let pdv = partialderivative

