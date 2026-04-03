#import "@preview/fontawesome:0.1.0": *

#set document(title: "Shingo Nitta - CV", author: "Shingo Nitta")
#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.5cm)
)
#set text(font: ("Montserrat", "M PLUS 1p", "sans-serif"), size: 10pt, lang: "ja", fill: rgb("#111827"))

#show heading.where(level: 1): it => block(below: 1.5em, above: 2em)[
  #text(size: 14pt, weight: "bold", fill: rgb("#111827"))[#it.body]
]

#grid(
  columns: (1fr, auto),
  gutter: 2em,
  [
    #text(size: 24pt, weight: "bold", fill: rgb("#111827"))[Shingo Nitta]
    #v(0.1em)

    #text(size: 11pt, fill: rgb("#4b5563"))[Lecturer, Institute of Urban Innovation, Yokohama National University]
    #v(0.8em)

    #let contact-box(content) = box(
      inset: (x: 0.5em, y: 0.3em),
      radius: 4pt,
      stroke: 1pt + rgb("#e5e7eb"),
      text(size: 9pt, fill: rgb("#374151"))[#content]
    )

    #(
      contact-box(link("mailto:nitta-shingo-sb@ynu.ac.jp")[#fa-envelope() nitta-shingo-sb\@ynu.ac.jp]),
      contact-box(link("https://shingonitta.com")[#fa-globe() shingonitta.com]),
      contact-box(link("https://orcid.org/0009-0003-0643-0271")[#fa-orcid() 0009-0003-0643-0271])
    ).join(h(0.5em))
  ]
)

#v(2.5em)

#let render-entries(yaml_data) = {
  let items = ()
  if type(yaml_data) == dictionary {
    // Collect all dictionary values. In Typst >=0.11 insertion order is preserved.
    // However, if we're on an older version, we can fallback to pairs.
    items = yaml_data.values()
  } else if type(yaml_data) == array {
    items = yaml_data
  }
  
  for item in items {
    block(below: 1.5em)[
      #grid(columns: (1fr, auto), gutter: 1.5em,
        text(weight: "regular", size: 10pt, fill: rgb("#111827"))[#item.at("title", default: "")],
        text(size: 9pt, fill: rgb("#6b7280"))[#item.at("date", default: item.at("year", default: ""))]
      )
      
      #(if item.keys().contains("description") and item.description != "" [
        #v(0.4em)
        #text(size: 9pt, fill: rgb("#4b5563"))[#item.description]
      ])
      
      #(if item.keys().contains("details") and item.details.len() > 0 [
        #v(0.6em)
        #for detail in item.details [
          #list(marker: "•", spacing: 0.5em)[#text(size: 9pt, fill: rgb("#374151"))[#detail]]
        ]
      ])
    ]
  }
}

#let render-skills(yaml_data) = {
  let items = ()
  if type(yaml_data) == dictionary {
    items = yaml_data.values()
  } else if type(yaml_data) == array {
    items = yaml_data
  }
  
  let skills = ()
  for item in items {
    if item.keys().contains("description") and item.description != "" {
      for skill in item.description.split(",").map(str.trim) {
        skills.push(skill)
      }
    }
  }
  
  let pill-array = skills.map(skill => 
    box(inset: (x: 0.6em, y: 0.3em), radius: 10pt, fill: rgb("#f3f4f6"), text(size: 8.5pt, weight: "medium", fill: rgb("#374151"))[#skill])
  )
  
  block(below: 1.5em)[
    #pill-array.join(h(0.5em))
  ]
}

= INTERESTS
#block(below: 1.5em)[
  #(
    box(inset: (x: 0.6em, y: 0.3em), radius: 10pt, fill: rgb("#f3f4f6"), text(size: 8.5pt, weight: "medium", fill: rgb("#374151"))[Social inequality]),
    box(inset: (x: 0.6em, y: 0.3em), radius: 10pt, fill: rgb("#f3f4f6"), text(size: 8.5pt, weight: "medium", fill: rgb("#374151"))[Aging]),
    box(inset: (x: 0.6em, y: 0.3em), radius: 10pt, fill: rgb("#f3f4f6"), text(size: 8.5pt, weight: "medium", fill: rgb("#374151"))[Health]),
    box(inset: (x: 0.6em, y: 0.3em), radius: 10pt, fill: rgb("#f3f4f6"), text(size: 8.5pt, weight: "medium", fill: rgb("#374151"))[Life course]),
    box(inset: (x: 0.6em, y: 0.3em), radius: 10pt, fill: rgb("#f3f4f6"), text(size: 8.5pt, weight: "medium", fill: rgb("#374151"))[Family])
  ).join(h(0.5em))
]

= CAREER
#render-entries(yaml("assets/yml/appointment.yml"))

= EDUCATION
#render-entries(yaml("assets/yml/education.yml"))

= PEER-REVIEWED PUBLICATIONS
#render-entries(yaml("assets/yml/publication.yml"))

= PEER-REVIEWED PUBLICATIONS (in Japanese)
#render-entries(yaml("assets/yml/publication_ja.yml"))

= WORKING PAPERS
#render-entries(yaml("assets/yml/working_paper.yml"))

= WORK IN PROGRESS
#render-entries(yaml("assets/yml/work_in_progress.yml"))

= TEACHING
#render-entries(yaml("assets/yml/teaching.yml"))

= ORAL PRESENTATIONS
#render-entries(yaml("assets/yml/oral.yml"))

= GRANTS
#render-entries(yaml("assets/yml/grant.yml"))

= PROFESSIONAL SERVICE
#render-entries(yaml("assets/yml/office.yml"))

= SKILLS
#render-skills(yaml("assets/yml/skill.yml"))
