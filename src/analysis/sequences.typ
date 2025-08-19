#import "../utils/args.typ": parse-int, parse-array, parse-args, get-maths

// Sequence notation
//
// - name: content
// - ind: content
// - dom: none | content = none
// - cond: none | content = none
//
// -> content
#let sequence(..args) = context {
  let parsed = parse-args(args, get-maths().sequence, ("name",))

  let (name, ind, dom, cond) = parsed.values()

  if (ind != none and dom != none and cond != none) {
    $(#name)_(#ind in #dom \ #cond)$
  } else if (ind != none and dom != none) {
    $(#name)_(#ind in #dom)$
  } else if (cond != $$) {
    $(#name)_(#cond)$
  } else {
    $(#name)$
  }
}

// Limit of a sequence
#let lim = math.op(context get-maths().lim, limits: true)

// Limit inferior of a sequence
#let liminf = math.op(context get-maths().liminf, limits: true)

// Limit superior of a sequence
#let limsup = math.op(context get-maths().limsup, limits: true)


