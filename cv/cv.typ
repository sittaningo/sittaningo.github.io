#let cv(
  name: "",
  about: "",
  contact: (),
  body
) = {
  set document(title: name + " - CV", author: name)
  set page(
    paper: "a4",
    margin: (x: 2cm, y: 2.5cm)
  )
  set text(font: ("Inter", "Hiragino Kaku Gothic ProN", "Noto Sans JP", "sans-serif"), size: 10pt, lang: "ja")
  
  show heading.where(level: 1): it => block(below: 1em, above: 1.5em)[
    #set text(size: 14pt, weight: "bold", fill: rgb("#111827"))
    #it.body
  ]
  
  show heading.where(level: 2): it => block(below: 0.5em, above: 1.2em)[
    #set text(size: 11pt, weight: "bold", fill: rgb("#111827"))
    #it.body
  ]

  // Name
  text(size: 24pt, weight: "bold", fill: rgb("#111827"))[#name]
  v(0.1em)

  // About 
  if about != "" {
    text(size: 10pt, fill: rgb("#4b5563"))[#about]
    v(0.5em)
  }

  // Contact info
  let contact-items = contact.map(c => {
    let text-content = if type(c) == "string" { c } else if "text" in c { c.text } else { "" }
    let link-url = if type(c) == "dictionary" and "link" in c { c.link } else { "" }
    
    let content = if link-url != "" { link(link-url)[#text-content] } else { text-content }
    
    box(
      inset: (x: 0.5em, y: 0.3em),
      radius: 4pt,
      stroke: 1pt + rgb("#e5e7eb"),
      text(size: 9pt, fill: rgb("#374151"))[#content]
    )
  })
  
  contact-items.join(h(0.5em))
  v(2em)
  
  body
}

#let cv-entry(
  title: "",
  subtitle: "",
  date: "",
  description: []
) = block(below: 1em)[
  #grid(
    columns: (1fr, auto),
    text(weight: "bold", size: 10pt, fill: rgb("#111827"))[#title],
    text(size: 9pt, fill: rgb("#6b7280"))[#date]
  )
  #if subtitle != "" [
    #text(size: 9pt, fill: rgb("#374151"))[#subtitle]
    #v(0.2em)
  ]
  #if description != [] [
    #text(size: 9pt, fill: rgb("#4b5563"))[#description]
  ]
]

#let cv-paper(
  title: "",
  journal: "",
  date: "",
  authors: ""
) = block(below: 1em, breakable: false)[
  #grid(
    columns: (1fr, auto),
    text(weight: "bold", size: 10pt, fill: rgb("#111827"))[#title],
    text(size: 9pt, fill: rgb("#6b7280"))[#date]
  )
  #if authors != "" { text(size: 9pt, fill: rgb("#4b5563"))[#authors \ ] }
  #if journal != "" { text(size: 9pt, fill: rgb("#374151"), style: "italic")[#journal] }
]

#let cv-tags(tags: ()) = {
  let items = tags.map(t => box(
    inset: (x: 0.5em, y: 0.2em),
    radius: 4pt,
    fill: rgb("#f3f4f6"),
    text(size: 8pt, fill: rgb("#374151"))[#t]
  ))
  items.join(h(0.5em))
}
