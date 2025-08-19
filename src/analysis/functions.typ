#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// Function arrow notation
//
// - name: content
// - dom: none | content = none
// - cod: none | content = none
// - var: none | content = none
// - img: none | content = none
//
// -> content
#let func(..args) = context {
  let parsed = parse-args(args, get-maths().func, ("name",))

  let (name, dom, cod, var, img) = parsed.values()

  if (dom != none and cod != none and var != none and img != none) {
    $#name: #dom -> #cod\; #var |-> #img$
  } else if (dom != none and cod != none) {
    $#name: #dom -> #cod$
  } else if (var != none and img != none) {
    $#name: #var |-> #img$
  } else {
    $#name$
  }
}

// Takes the absolute value of an expression
//
// - body: content
// - delim: auto | content = auto
// - size: auto | relative = auto
//
// -> content
#let abs(..args) = context {
  let parsed = parse-args(args, get-maths().abs, ("body",))

  let (body, delim, size) = parsed.values()

  if (delim == auto) { delim = $|$ }

  if (size == auto) {
    $lr(#delim #body #delim)$
  } else {
    $lr(#delim #body #delim, size: #size)$
  }
}

// Arccosine
#let arccos = context get-maths().arccos

// Inverse hyperbolic cosine
#let arccosh = context get-maths().arccosh

// Arccotangent
#let arccot = context get-maths().arccot

// Inverse hyperbolic cotangent
#let arccoth = context get-maths().arccoth

// Arccosecant
#let arccsc = context get-maths().arccsc

// Inverse hyperbolic cosecant
#let arccsch = context get-maths().arccsch

// Arcsecant
#let arcsec = context get-maths().arcsec

// Inverse hyperbolic secant
#let arcsech = context get-maths().arcsech

// Arcsine
#let arcsin = context get-maths().arcsin

// Inverse hyperbolic sine
#let arcsinh = context get-maths().arcsinh

// Arctangent
#let arctan = context get-maths().arctan

// Inverse hyperbolic tangent
#let arctanh = context get-maths().arctanh

// Takes the ceiling of an expression: FIXME (ceil.l ceil.r conflict)
//
// - body: content
// - size: auto | relative = auto
//
// -> content
#let ceil(..args) = context {
  let parsed = parse-args(args, get-maths().ceil, ("body",))

  let (body, size) = parsed.values()

  if (size == auto) {
    math.lr(sym.ceil.l + body + sym.ceil.r)
  } else {
    math.lr(sym.ceil.l + body + sym.ceil.r, size: size)
  }
}

// Cosine
#let cos = context get-maths().cos

// Hyperbolic cosine
#let cosh = context get-maths().cosh

// Cotangent
#let cot = context get-maths().cot

// Hyperbolic cotangent
#let coth = context get-maths().coth

// Cosecant
#let csc = context get-maths().csc

// Hyperbolic cosecant
#let csch = context get-maths().csch

// Error function
#let erf = context get-maths().erf

// Exponential
#let exp = context get-maths().exp

// Takes the floor of an expression: FIXME (floor.l floor.r conflict)
//
// - body: content
// - size: auto | relative = auto
//
// -> content
#let floor(..args) = context {
  let parsed = parse-args(args, get-maths().floor, ("body",))

  let (body, size) = parsed.values()

  if (size == auto) {
    math.lr(sym.floor.l + body + sym.floor.r)
  } else {
    math.lr(sym.floor.l + body + sym.floor.r, size: size)
  }
}

// Logarithm
#let log = context get-maths().log

// Natural logarithm
#let ln = context get-maths().ln

// Secant
#let sec = context get-maths().sec

// Hyperbolic secant
#let sech = context get-maths().sech

// Sine
#let sin = context get-maths().sin

// Hyperbolic sine
#let sinh = context get-maths().sinh

// Tangent
#let tan = context get-maths().tan

// Hyperbolic tangent
#let tanh = context get-maths().tanh
