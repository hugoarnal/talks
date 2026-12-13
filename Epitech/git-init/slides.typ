#import "@preview/polylux:0.4.0": *
#import "@preview/h-graph:0.1.0": *

#set page(
  paper: "presentation-16-9",
  numbering: "1",
  number-align: bottom + right,
  footer: context [
    #set align(right)
    #set text(15pt)
    #counter(page).display()
  ]
)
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

#slide[
  == Terminologie

  #set align(horizon)
  #set text(size: 20pt)
  *Dépôt (repository)* = dépôt ou réside le code que l'on écrit \
  // TODO: peut être un peu trop pour un talk de présentation de git
  //
  // Forge = endroit communautaire où l'on pousse notre code (au déla d'un simple serveur git) \
  *Commit* = une modification du code \
  *Remote* = serveur où réside votre dépôt (github.com, gitlab.com...) \
]

#slide[
  == Configuration

  `.gitconfig`

  ```sh
  $ git config --global user.name
  Alice Dupont
  $ git config --global user.email
  alice.dupont@vrai-email.com
  $ git show
  commit <X> (HEAD -> main)
  Author: Alice Dupont <alice.dupont@vrai-email.com>
  ```

  \
  #text("Il existe de nombreuses options, certaines très utiles, renseignez vous!", size: 16pt)
]

#slide[
  == Configuration

  Authentification

  #set align(horizon)
  #set align(center)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #text([*SSH* (recommended)], size: 32pt)

      Usually, easier & safer to setup.
    ],
    [
      #text([*HTTPS*], size: 32pt)
    ]
  )
]

#slide[
  == Initialisation

  Créer son dépôt local

  #set align(horizon)
  ```sh
  $ mkdir my-awesome-project && cd my-awesome-project
  $ git init
  Initialized empty Git repository in /my-awesome-project/.git/
  ```
]

#slide[
  == Initialisation

  Récuperer son dépôt depuis une remote

  #set align(horizon)
  ```sh
  $ git clone git@github.com:hugoarnal/talks.git
  # git@github.com: indicates that this is a clone via SSH
  Cloning into 'talks'...
  remote: ...
  ```
]

#slide[
  == Commit

  C'est quoi?

  #set align(horizon)
  ```sh
  $ git show --summary
  commit f3efb355be62034fd44a2ecf7cf910322c5e0a8c
         ^
         SHA-1 (ou SHA-256)
  ```
]

#slide[
  == Commit

  Il faut en faire souvent...

  #set align(horizon)
  #set text(size: 20pt)
  ```sh
  $ git log --pretty=oneline --format="%h (%ad) %s" --date=relative
  c001beef (1 hour ago) finish project
  deadc0de (14 days ago) start project
  ```
]

#slide[
  == Commit

  ... et qu'ils soient clairs!

  #set align(center)
  #set text(size: 20pt)
  #image("assets/conventional-commits-homepage.webp", width: 300pt)
  Conventional Commits: #link("https://www.conventionalcommits.org/")
]

#slide[
  == Branches

  Toujours une branche principale

  #set align(horizon)
  #set align(center)
  #image("assets/branches-github.webp", width: 300pt)
]

#slide[
  == Branches

  Dérivation!

  ```sh
  $ git branch
  * main
  $ git branch my-new-feature
  $ git branch
  * main
    my-new-feature
  $ git switch my-new-feature
  $ git branch
    main
  * my-new-feature
  ```
]

#slide[
  == Branches

  Dérivation!

  ```sh
  $ git branch
  * main
  $ git branch my-new-feature
  $ git branch
  * main
    my-new-feature
  $ git switch my-new-feature
  $ git branch
    main
  * my-new-feature
  ```
]

#slide[
  == Branches

  Fusion!

  #set align(center)
  #image("assets/merge.webp", width: 200pt)
]

#slide[
  == Problèmes

  #text("Edition du même fichier peut causer des problèmes...", size: 16pt)

  #set align(horizon)
  ```sh
  $ cat README.md
  <<<<<<< HEAD
  Bonjour monde!
  =======
  Bonjour à tout le monde!
  >>>>>>> my-new-feature
  ```
]

#slide[
  == Problèmes

  #text("Commit alors que votre mate a push sur la même branche...", size: 16pt)

  #set align(horizon)
  ```sh
  $ git commit -m "readme"
  $ git push
  To <remote>
  ! [rejected]        main -> main (fetch first)
  $ git pull
  ```

  Il faut maintenant résoudre le conflit, puis push ;)
]

#slide[
  = GitHub

  Pull Requests

  #set align(center)
  #image("assets/pr-new-feature.webp", width: 380pt)
]

#slide[
  = GitHub

  Pull Requests

  #set align(center)
  #set align(horizon)
  #image("assets/pr-suggestion.webp", width: 600pt)
]

#slide[
  = GitHub

  Pull Requests

  #set align(center)
  #set align(horizon)
  #image("assets/pr-review.webp", width: 350pt)
]

#slide[
  = GitHub

  GitHub Actions

  #set align(center)
  #set align(horizon)
  #image("assets/github-actions.webp", width: 600pt)
]

#slide[
  = GitHub

  GitHub Actions \#ad

  #set align(center)
  #set align(horizon)
  #image("assets/cs2-action.webp", width: 500pt)
]

#slide[
  = Résumé

  #set align(horizon)
  - Faites des branches si vous êtes plusieurs (même tout seul, vous pouvez :))
  - Committez souvent!
  - Apprenez à résoudre des conflits
  - #text("Plus vous êtes, plus il est pratique de faire review vos branches par d'autres (PRs)", size: 20pt)
  - Les GitHub Actions sont utiles! (et souvent gratuites)
]

#slide[
  = Plus loin?

  #set text(size: 20pt)
  #set align(horizon)
  - `git rebase`, la meilleure manière de gérer ses commits
  - "Git Cheat Sheet": #link("https://git-scm.com/cheat-sheet")
  - `git blame`: qui a cassé quoi et quand?
  - `git bisect`: quel commit a cassé cela?
  - Footers dans les commits (`Co-authored-by`, `Assisted-by`, `Closes`, `Related`)
  - `git commit --amend`: j'ai oublié quelque chose dans le commit précédent!
  - "Forking": dériver / contribuer sur le dépôt de quelqu'un d'autre
  - Configurer votre git: #link("https://jvns.ca/blog/2024/02/16/popular-git-config-options/")["jvns.ca Popular git config options"]
]

#slide[
  == Slides

  #set align(horizon)
  #set align(center)
  https://github.com/hugoarnal/talks
]
