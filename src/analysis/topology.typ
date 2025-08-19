#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// Boundary of a subset
//
// - sub: content
//
// -> content
#let boundary(..args) = context {
  let parsed = parse-args(args, get-maths().boundary, ("sub",))

  let (sub,) = parsed.values()

  $partial #sub$
}

// Closure of a subset
//
// - sub: content
//
// -> content
#let closure(..args) = context {
  let parsed = parse-args(args, get-maths().closure, ("sub",))

  let (sub,) = parsed.values()

  $"cl"(#sub)$
}

// Closure of a subset (shorcut)
//
// - sub: content
//
// -> content
#let cl = closure

#let inf = math.op(context get-maths().inf, limits: true)

// Interior of a subset
//
// - sub: content
//
// -> content
#let interior(..args) = context {
  let parsed = parse-args(args, get-maths().interior, ("sub",))

  let (sub,) = parsed.values()

  $"int"(#sub)$
}

// Interior of a subset (shortcut)
//
// - sub: content
//
// -> content
#let int = interior

// Norm of an expression
//
// - expr: content
// - p: none | content
// - size: auto | relative
//
// -> content
#let norm(..args) = context {
  let parsed = parse-args(args, get-maths().norm, ("expr",))

  let (expr, p, size) = parsed.values()

  if (size == auto) {
    $lr(||#expr||)_#p$
  } else {
    $lr(||#expr||, size: #size)_#p$
  }
}

#let sup = math.op(context get-maths().sup, limits: true)
