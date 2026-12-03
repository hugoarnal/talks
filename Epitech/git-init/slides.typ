#import "@preview/polylux:0.4.0": *
#import "@preview/h-graph:0.1.0": *

#set page(paper: "presentation-16-9")
#set text(size: 25pt, font: "JetBrains Mono")

#slide[
  #set align(horizon)

  #grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
      == git init

      "git good", dès le début.

      Hugo ARNAL
    ],
    // TODO: add a logo here
    //
    // figure(
      // image("./assets/.webp", height: 320pt)
    // )
  )
]

#slide[
  == Histoire

  Crée pour le Kernel Linux

  #set align(horizon)
  #grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
      #image("./assets/Tux.svg.webp", height: 250pt)
    ],
    [
      #image("./assets/bitkeeper-logo.webp", width: 400pt)
    ],
  )
]

#slide[
  == Histoire

  Diffs & Patches

  #set align(horizon)
  #grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
      ```diff
      --- a/README.md
      +++ b/README.md
      @@ -1 +1 @@
      -# Hello world!
      +# Bonjour, monde!
      ```
    ],
    figure(
      image("./assets/email.webp", height: 240pt)
    )
  )
]

#slide[
  == Histoire

  Arrivée des "Forges"

  #set align(horizon)
  #grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
      #image("./assets/github.svg", height: 200pt)
    ],
    [
      #image("./assets/gitlab.svg", height: 200pt)
    ]
  )
]
