#import "@preview/shadowed:0.2.0": shadowed
#import "@preview/oasis-align:0.2.0": *

#let function-name-color = rgb("#4b69c6")
#let rainbow-map = (
  (rgb("#7cd5ff"), 0%),
  (rgb("#a6fbca"), 33%),
  (rgb("#fff37c"), 66%),
  (rgb("#ffa49d"), 100%),
)
#let gradient-for-color-types = gradient.linear(angle: 7deg, ..rainbow-map)
#let gradient-for-tiling = (
  gradient
    .linear(angle: -45deg, rgb("#ffd2ec"), rgb("#c6feff"))
    .sharp(2)
    .repeat(5)
)

#let default-type-color = rgb("#eff0f3")

#let colors = (
  "default": default-type-color,
  "content": rgb("#a6ebe6"),
  "string": rgb("#d1ffe2"),
  "str": rgb("#d1ffe2"),
  "none": rgb("#ffcbc4"),
  "auto": rgb("#ffcbc4"),
  "bool": rgb("#ffedc1"),
  "boolean": rgb("#ffedc1"),
  "integer": rgb("#e7d9ff"),
  "int": rgb("#e7d9ff"),
  "float": rgb("#e7d9ff"),
  "ratio": rgb("#e7d9ff"),
  "length": rgb("#e7d9ff"),
  "angle": rgb("#e7d9ff"),
  "relative length": rgb("#e7d9ff"),
  "relative": rgb("#e7d9ff"),
  "fraction": rgb("#e7d9ff"),
  "symbol": default-type-color,
  "array": default-type-color,
  "dictionary": default-type-color,
  "arguments": default-type-color,
  "selector": default-type-color,
  "module": default-type-color,
  "stroke": default-type-color,
  "function": rgb("#f9dfff"),
  "color": gradient-for-color-types,
  "gradient": gradient-for-color-types,
  "tiling": gradient-for-tiling,
  "signature-func-name": rgb("#4b69c6"),
)

#let show-example(func) = {
  let pre = "import \"@local/mathematica:0.1.0\": *\n"
  let code = raw(func.example, lang: "typst")
  let preview = eval(pre + func.example)

  layout(size => context {
    let code-width = 1 / 2 * size.width - 16pt
    let preview-width = 1 / 2 * size.width - 16pt
    let preview-size = measure(preview)
    let scale-preview = (
      calc.min(1, (preview-width - 16pt) / preview-size.width) * 100%
    )

    let arrangement(width: 100%, height: auto) = block(
      width: width,
      inset: 0pt,
      stack(
        dir: ltr,
        shadowed(
          block(
            width: code-width,
            height: height,
            inset: 10pt,
            code,
          ),
          radius: 4pt,
        ),
        shadowed(
          block(
            width: preview-width,
            height: height,
            inset: 10pt,
            box(
              width: 100%,
              height: auto,
              fill: white,
              box(
                inset: 0pt,
                width: preview-size.width * (scale-preview / 100%),
                height: preview-size.height * (scale-preview / 100%),
                place(
                  scale(
                    scale-preview,
                    origin: top + left,
                    block(
                      preview,
                      height: preview-size.height,
                      width: preview-size.width,
                    ),
                  ),
                ),
              ),
            ),
          ),
          radius: 4pt,
        ),
      ),
    )

    let height = measure(arrangement(width: size.width)).height - 16pt
    move(dx: -8pt, arrangement(width: size.width, height: height))
  })
}

#let show-type(type) = {
  h(2pt)
  let color = colors.at(
    str(type),
    default: colors.at("default", default: default-type-color),
  )
  box(outset: 3pt, fill: color, radius: 2pt, raw(str(type), lang: none))
  h(2pt)
}

#let show-signature(func) = {
  let inline-args = func.params.len() < 2

  move(
    dx: -8pt,
    shadowed(
      block(
        width: 100%,
        inset: 10pt,
        {
          text(
            raw(func.name),
            fill: colors.at("signature-func-name"),
          )

          raw("(" + if not inline-args { "\n\t" })

          let items = ()
          for (name, types) in func.params {
            items.push(
              raw(name + ": ") + types.map(x => show-type(x)).join(" "),
            )
          }
          items.join(raw(if inline-args { ", " } else { ",\n\t" }))

          raw(if not inline-args { ",\n" } + ")")
        },
      ),
      radius: 4pt,
    ),
  )
}

#let show-doc(func) = {
  block(
    breakable: false,
    {
      heading(func.name, level: 3)
      func.description
      v(-8pt)
      show-signature(func)
      v(-8pt)
      v(-8pt)
      show-example(func)
      v(-8pt)
    },
  )
}
