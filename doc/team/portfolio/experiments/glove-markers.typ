#import "../template.typ": brand

// Opt-in experiment; ordinary portfolio builds remain logo-free.
#show heading.where(level: 2): it => context {
  let styled-label(body) = text(
    size: 16pt,
    weight: "bold",
    fill: brand.accent,
    top-edge: "bounds",
    bottom-edge: "bounds",
  )[#body]
  let label = styled-label(it.body)
  // Use one reference height; descenders must not change the marker size.
  let marker-height = measure(styled-label[Community]).height
  block(
    above: 14pt,
    below: 6pt,
    breakable: false,
    grid(
      columns: (auto, 1fr),
      gutter: 7pt,
      align: top,
      // The 470 x 561 asset's glove bodies occupy rows 129 through 560.
      box(
        width: marker-height * (470 / 432),
        height: marker-height,
        place(
          top + left,
          dy: -marker-height * (129 / 432),
          image(
            "/assets/punishers-boxing-gloves.png",
            height: marker-height * (561 / 432),
            alt: "",
          ),
        ),
      ),
      label,
    ),
  )
}

#include "../main.typ"
