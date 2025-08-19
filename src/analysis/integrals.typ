#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// Borel set
//
// - space: content
//
// -> content
#let borel(..args) = context {
  let parsed = parse-args(args, get-maths().borel, ("space",))

  let (space,) = parsed.values()

  $cal(B)(#space)$
}

// Dirac measure
//
// - point: content
//
// -> content
#let dirac(..args) = context {
  let parsed = parse-args(args, get-maths().dirac, ("point",))

  let (point,) = parsed.values()

  $delta_#point$
}

// Generated sigma-algebra
//
// -> content
#let gensigma(..args) = context {
  let parsed = parse-args(args, get-maths().gensigma, (), array: true)

  let gen = parsed.array.join(", ")

  $sigma(#gen)$
}

// Indicator function
//
// - sub: content
//
// -> content
#let indicator(..args) = context {
  let parsed = parse-args(args, get-maths().indicator, ("sub",))

  let (sub,) = parsed.values()

  $bb(1)_#sub$
}

// Lebesgue integral
//
// - expr: content
// - dom: none | content
// - var: none | content
// - measure: none | content
//
// -> content
#let lintegral(..args) = context {
  let parsed = parse-args(args, get-maths().lintegral, ("expr",))

  let (expr, dom, var, measure) = parsed.values()
  var = parse-array(var)

  let dif = if (var == none) {
    none
  } else if (measure == none) {
    if (type(var) == array) {
      var.map(it => $dif #it$).join()
    } else {
      $dif #var$
    }
  } else {
    if (type(var) == array) {
      $dif #measure (var.join(", "))$
    } else {
      $dif #measure (#var)$
    }
  }

  if (var == none) {
    $integral_#dom #expr #dif$
  } else {
    $integral_#dom #expr #dif$
  }
}

// Product of sigma-algebras
//
// - ..sigmas: array
//
// -> content
#let productsigma(..args) = context {
  let parsed = parse-args(args, get-maths().productsigma, (), array: true)

  let vars = parsed.array.join($ times.circle $)

  $vars$
}

// Product of n sigma-algebras
//
// - var: content
// - n: auto | int | content
//
// -> content
#let nproductsigma(..args) = context {
  let parsed = parse-args(args, get-maths().nproductsigma, ("var",))

  let (var, n) = parsed.values()

  if (n == auto) { n = $n$ } else { n = parse-int(n) }

  if (type(n) == int and n <= 5) {
    productsigma(..range(1, n + 1).map(i => $#var _#i$))
  } else {
    productsigma($#var _1$, $dots.c$, $#var _#n$)
  }
}

// Riemann integral
//
// - expr: content
// - low: none | content
// - up: none | content
// - var: none | content
//
// -> content
#let rintegral(..args) = context {
  let parsed = parse-args(args, get-maths().rintegral, ("expr",))

  let (expr, low, up, var) = parsed.values()

  let dif = if (var == none) { none } else { $dif #var$ }

  if (low != none and up != none) {
    $integral_#low^#up #expr #dif$
  } else {
    $integral #expr #dif$
  }
}

