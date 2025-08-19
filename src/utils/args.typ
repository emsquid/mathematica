#import "translations.typ": *

#let maths-args = state(
  "maths-args",
  (
    A: auto,
    abs: (body: none, delim: auto, size: auto),
    acts: rotate(90deg, $arrow.cw$),
    adj: auto,
    algebra: (name: none, ring: none, plus: auto, dot: auto, prod: auto),
    annihilator: (ring: none, sub: none),
    arccos: auto,
    arccosh: auto,
    arccot: auto,
    arccoth: auto,
    arccsc: auto,
    arcsch: auto,
    arcsec: auto,
    arcsech: auto,
    arcsin: auto,
    arcsinh: auto,
    arctan: auto,
    arctanh: auto,
    arg: auto,
    Aut: auto,
    borel: (space: none),
    boundary: (sub: none),
    ceil: (body: none, size: auto),
    centralizer: (sub: none, group: none),
    closure: (sub: none),
    cofactor: (i: none, j: none),
    com: auto,
    commutator: (x: none, y: none),
    conjugate: (z: none),
    cos: auto,
    cosh: auto,
    cot: auto,
    coth: auto,
    Cov: auto,
    csc: auto,
    csch: auto,
    cycle: (sep: auto),
    deg: auto,
    derivative: (name: none, var: none, order: auto, symbol: auto),
    det: auto,
    diag: auto,
    differential: (name: none, point: none, order: auto, symbol: auto),
    dim: auto,
    dirac: (point: none),
    directionalderivative: (name: none, dir: none, symbol: auto),
    directsum: none,
    disc: auto,
    div: auto,
    dotproduct: (a: none, b: none),
    dual: (name: none),
    E: auto,
    End: auto,
    erf: auto,
    exp: auto,
    Fix: auto,
    floor: (body: none, size: auto),
    func: (name: none, dom: none, cod: none, var: none, img: none),
    Gal: auto,
    gcd: auto,
    genideal: (:),
    gensigma: (:),
    gensubgroup: (:),
    GL: auto,
    gradient: auto,
    group: (name: none, op: auto, id: none),
    Hess: (name: none),
    Hom: auto,
    homsequence: (:),
    idmat: (size: none),
    Im: auto,
    im: auto,
    index: (group: none, sub: none, delim: auto),
    indicator: (sub: none),
    inf: auto,
    interior: (sub: none),
    innerproduct: (a: none, b: none),
    Iso: auto,
    Jac: (name: none),
    jordanblock: (value: none, size: none),
    jordanmat: (:),
    kcycle: (var: none, k: auto, sep: auto),
    ker: auto,
    laplace: auto,
    lcm: auto,
    lim: auto,
    liminf: auto,
    limsup: auto,
    Lin: auto,
    lintegral: (expr: none, dom: none, var: none, measure: none),
    ln: auto,
    log: auto,
    lquotient: (num: none, den: none),
    mat: (
      align: auto,
      delim: auto,
      gap: auto,
      row-gap: auto,
      column-gap: auto,
      augment: none,
    ),
    minor: (i: none, j: none),
    mod: auto,
    ndirectsum: (var: none, n: auto),
    nhomsequence: (obj: none, hom: none, n: none),
    norm: (expr: none, p: none, size: auto),
    normalizer: (sub: none, group: none),
    normalsubgroup: (sub: none, group: none),
    nproductsigma: (var: none, n: auto),
    O: auto,
    ob: auto,
    Orb: auto,
    ord: auto,
    orthogonal: (name: none),
    partialderivative: (name: none, var: none, symbol: auto),
    permutation: (:),
    PGL: auto,
    PO: auto,
    Pr: auto,
    productsigma: (:),
    propersubgroup: (sub: none, group: none),
    PSL: auto,
    PSO: auto,
    PSU: auto,
    PU: auto,
    rank: auto,
    Re: auto,
    res: auto,
    ring: (name: none, add: auto, mult: auto, aid: none, mid: none),
    rintegral: (expr: none, low: none, up: none, var: none),
    rquotient: (num: none, den: none),
    S: auto,
    sec: auto,
    sequence: (name: none, ind: none, dom: none, cond: none),
    sgn: auto,
    sign: auto,
    sin: auto,
    SL: auto,
    SO: auto,
    span: auto,
    spectrum: auto,
    Stab: auto,
    std: auto,
    SU: auto,
    subgroup: (sub: none, group: none),
    sup: auto,
    tan: auto,
    tr: auto,
    transpose: (mat: none),
    U: auto,
    Var: auto,
    Z: auto,
    zeromat: (size: none),
  ),
)


#let is-int(arg) = {
  type(arg) == content and arg.func() == text and regex("^\d+$") in arg.text
}

#let parse-int(arg) = {
  if (is-int(arg)) {
    int(arg.text)
  } else {
    arg
  }
}

#let is-array(arg) = {
  if (type(arg) == content and arg.func() == math.lr) {
    let children = arg.body.children
    if (children.first() == [(] and children.last() == [)]) {
      let comma = false
      let count = 0
      for i in range(1, children.len() - 1) {
        let child = children.at(i)
        if (child == [,]) {
          if (comma) {
            comma = false
            count += 1
          } else {
            return false
          }
        } else {
          comma = true
        }
      }
      comma == true or count == 1
    } else { false }
  } else {
    false
  }
}

#let parse-array(arg) = {
  if (is-array(arg)) {
    let parse-all(x) = {
      if (is-int(x)) {
        parse-int(x)
      } else if (is-array(x)) {
        parse-array(x)
      } else {
        x
      }
    }

    let res = ()
    let cur = none
    let children = arg.body.children

    for i in range(1, children.len() - 1) {
      let child = children.at(i)
      if (child == [,]) {
        res.push(parse-all(cur))
        cur = none
      } else if (child != [ ]) {
        cur += child
      }
    }
    if (cur != none) {
      res.push(parse-all(cur))
    }

    res
  } else {
    arg
  }
}

#let check-args(args, default, required) = {
  let pos = args.pos()
  let named = args.named()

  assert(
    pos.len() + named.len() <= default.len(),
    message: "unexpected argument",
  )

  for name in named.keys() {
    assert(
      default.keys().contains(name),
      message: "unexpected argument: " + name,
    )
  }

  // shift named arguments
  let dpos = 0

  for (i, name) in required.enumerate() {
    let temp = named.at(name, default: default.at(name))
    if (temp != none and temp != auto) {
      dpos += 1
    } else {
      assert(i - dpos < pos.len(), message: "missing argument: " + name)
    }
  }
}

#let parse-args(args, default, required, array: false) = {
  if (array) {
    (array: args.pos(), ..default, ..args.named())
  } else {
    check-args(args, default, required)

    let named = args.named()
    let pos = args.pos()
    // shift named arguments
    let dpos = 0

    for (i, name) in default.keys().enumerate() {
      let temp = named.at(name, default: default.at(name))
      if (temp != none and temp != auto) {
        default.at(name) = named.at(name, default: default.at(name))
        dpos += 1
      } else if (i - dpos < pos.len()) {
        default.at(name) = pos.at(i - dpos)
      }
    }

    default
  }
}

#let get-maths() = {
  let maths = maths-args.get()
  let translation = get-translation()

  for (key, value) in maths {
    if (value == auto and key in translation) {
      maths.at(key) = translation.at(key)
    }
  }

  maths
}

#let set-maths(..args) = context {
  let pos = args.pos()
  let named = args.named()

  assert(pos.len() == 0, message: "unexpected positional arguments")

  let state = get-maths()
  check-args(args, state, ())

  for (name, value) in named {
    if (type(value) == dictionary) {
      check-args(arguments(..value), state.at(name), ())
    }
  }

  maths-args.update(state => {
    for (name, value) in named {
      if (type(value) == dictionary) {
        state.at(name) += value
      } else {
        state.at(name) = value
      }
    }
    state
  })
}

