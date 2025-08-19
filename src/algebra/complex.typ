#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// Argument of a complex number
#let arg = context get-maths().arg

// Conjugate of a complex number
//
// - z: content
//
// -> content
#let conjugate(..args) = context {
  let parsed = parse-args(args, get-maths().conjugate, ("z",))

  let (z,) = parsed.values()

  $overline(#z)$
}

// Imaginary part of a complex number
#let Im = context get-maths().Im

// Real part of a complex number
#let Re = context get-maths().Re

