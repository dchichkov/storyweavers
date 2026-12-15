"An oval, a crease, and Em's way in."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "dove-parish-hall-side-vestibule-location-marker")
      hall (v.fact "dove-parish-hall")
      vestibule (v.fact "dove-parish-hall-side-vestibule")
      street (v.fact "dove-street")
      nell (v.fact "nell-reed")
      em (v.fact "em-daw")
      patch "crease-street-patch"
      shelf "crease-high-shelf"
      table "crease-street-table"
      stand "crease-card-stand"
      page "crease-folded-page")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") hall.id)
             (= (marker.one "kept-at") vestibule.id)))
(assert (and (marker.allowed? "shift" nell.id)
             (not (marker.allowed? "take" nell.id))))
(assert (and (= (get (get vestibule.slots "shelf") "access") "keeper")
             (= (get vestibule.fields "access") "public")))
(assert (and (in em.id (nell.targets "neighbor"))
             (= (get nell.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (hall.one "street") street.id)
             (= (vestibule.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("dove-parish-hall-side-vestibule-location-marker"
                     "dove-parish-hall"
                     "dove-parish-hall-side-vestibule"
                     "dove-street"
                     "nell-reed"
                     "em-daw"))

(defn marker-place [w]
  (at-item w marker.id))

(defn page-place [w]
  (at-item w page))

(defn page-state [w]
  (cond
    (in "seat-page" w.story)
      "The page is folded in the card stand. Its first arrow shows; the other directions are inside the fold."
    (in "press-page" w.story)
      "The page is open on the table. The marker holds a corner over the word nook, but the first arrow shows."
    (in "spring-test" w.story)
      "The page jumped up at the crease during the test. It is still on the table."
    (in "open-page" w.story)
      "Em opened the page on the table, but its crease has not been tested yet."
    (in "catch-page" w.story)
      "Em has the folded page. They have not opened it on the table yet."
    True
      "The folded page is on the street, beside Em's boot."))

(defn marker-plan [w]
  (cond
    (in "set-landmark" w.story)
      "Nell set the marker beside the stand as a landmark for the first arrow."
    (in "press-page" w.story)
      "Nell set the marker on the page to hold it open."
    (in "choose-landmark" w.story)
      "Em chose the stand and the marker as a landmark. Nell has not set the marker beside it yet."
    (in "choose-weight" w.story)
      "Em chose to use the marker as a weight. Nell has not set it on the page yet."
    (in "fetch-marker" w.story)
      "Nell has the marker. Em has not chosen a use for it yet."
    (in "offer-marker" w.story)
      "Nell offered to shift the marker herself. It is still on the high shelf."
    True
      "Nell has not offered to shift the marker."))

(defn first-test [w]
  (cond
    (in "spring-test" w.story)
      "When you moved air over the open page, its crease lifted the corner and the first arrow disappeared under the fold."
    (in "open-page" w.story)
      "The page is open, but you have not tried the fan test."
    True
      "The page has not yet been opened for a test."))

(defn em-wish [w]
  (cond
    (in "landmark-end" w.story)
      "Em wants people to find the first arrow beside the oval; the other directions remain inside the fold."
    (in "weight-end" w.story)
      "Em wants people to see the open page and its first arrow, even though the marker covers one word."
    (in "hear-em" w.story)
      "Em wants a visitor to find the first arrow without the page closing on it."
    (in "catch-page" w.story)
      "Em has caught the page and wants to tell you about the arrow."
    True
      "Em is trying to keep their folded page out of the gutter."))

(setv story-type
 (connected-story
  "Em and the Oval at the Fold"
  street.id
  "A folded page slides across Dove Street toward the gutter. Em catches one corner under a boot, but the other corner lifts. Nell is close enough to help, beside a small table outside the hall. Em calls, ‘Please, the arrow is on the inside!’"
  "Help Em make the first arrow on their page usable for someone coming to the Side Vestibule."
  {"weight-end" #("page-held-open" "The open page stays under the oval while Em waits beside the table.")
   "landmark-end" #("arrow-at-the-oval" "The folded page stays in the stand, with the oval beside its first arrow.")}
  #(
   (Beat "catch-page" "catch-page" em.id
    "You catch the lifting corner before it reaches the gutter. Em bends, gathers the folded page, and holds it against their coat. ‘Thank you! I thought I had a good grip.’ Nell picks a little grit from the edge with one finger. The paper gives a dry crackle, but the fold has not torn. Em lets out a long breath."
    "Em recovered the page from the street."
    :reveal #(#(page em.id))
    :pattern "help ?thing catch the page")

   (Beat "hear-em" "hear-em" em.id
    "Em taps the fold. ‘I made a little way in for someone coming to the hall. The first arrow should send them from the Side Vestibule toward the Tea Nook. If the page shuts, that arrow shuts inside it.’ Their bright voice drops. ‘I need it to stay where a person can actually see it, not merely know it is there.’"
    "Em explained the first arrow."
    :after #("catch-page")
    :pattern "hear the arrow from ?thing")

   (Beat "invite-inside" "invite-inside" nell.id
    "Nell points to the small table she has set outside the hall. ‘Let's try it here, where someone coming in can see it.’ Em brings the page across to the table, still holding it against their coat. Nell shifts aside to give you room. A little card stand waits at one end, its slot facing the street."
    "Nell suggested using the street table."
    :after #("hear-em")
    :pattern "follow the idea with ?thing")

   (Beat "open-page" "open-page" em.id
    "Em spreads the page on the table. A large arrow sits near the first fold; the words Tea Nook are close to the edge. More directions fill the rest of the page. ‘I wanted all of it open at once,’ they say. They smooth the crease with a palm and lift their hand, looking pleased for one short moment."
    "Em opened the page on the table."
    :after #("invite-inside")
    :reveal #(#(page table))
    :pattern "open the page with ?thing")

   (Beat "spring-test" "spring-test" em.id
    "At Em's request you fan the page once with your hand, as if a coat had passed it. The crease jumps up and folds the first arrow out of sight. Em gives a long stare. ‘Oh. I thought smoothing it would be enough.’ Nell holds back a laugh until Em grins too. The page remains on the table, its corner curled over."
    "The first test hid the arrow under the fold."
    :after #("open-page")
    :pattern "fan the page for ?thing")

   (Beat "offer-marker" "offer-marker" nell.id
    "Nell glances toward the hall. ‘The Side Vestibule marker might help. It's a small wooden oval, and I can shift it from the shelf inside.’ Em looks doubtful. ‘A place marker on my page?’ ‘Or beside it,’ Nell says quietly. ‘Let's see what you want it to do before I put it anywhere.’ Em follows her glance to the doorway."
    "Nell offered to shift the marker herself."
    :after #("spring-test")
    :pattern "ask ?thing for an oval")

   (Beat "fetch-marker" "fetch-marker" nell.id
    "Nell goes inside, reaches the keeper's shelf and brings the marker out herself. The cream wood has a gray trim; both faces are plain. She holds it in her left hand for Em to see. ‘No arrow on this one,’ she says. Em turns the page so the first arrow faces them, then waits while you look at the oval."
    "Nell brought the marker from its shelf and holds it."
    :after #("offer-marker")
    :reveal #(#(marker.id nell.id))
    :pattern "ask ?thing to fetch the oval")

   (Beat "compare-uses" "compare-uses" em.id
    "Em tries two shapes in the air without moving the page or the marker. ‘We could hold the page open with the oval. It would cover a word near the edge. Or I could fold the page into that stand and put the oval beside it, so a visitor has a place to start looking.’ Nell lets Em consider both."
    "Em compared the weight and landmark uses."
    :after #("fetch-marker")
    :pattern "compare the uses with ?thing")

   (Beat "choose-weight" "choose-weight" em.id
    "‘Open, please,’ Em says. ‘I want the rest of the directions there to read, even if we lose a word at the edge.’ They point to the corner beside the first arrow. Nell holds the marker ready, but does not put it down yet. Em waits for you to help make the corner lie flat."
    "Em chose the open page and a weight."
    :after #("compare-uses") :group "page-choice"
    :pattern "choose the open page with ?thing")

   (Beat "press-page" "press-page" nell.id
    "You smooth the corner. Nell sets the actual marker on it, and the paper stops lifting. The oval covers the word nook, just as Em expected, but the arrow and the word Tea remain visible. Em runs a finger along the open page. ‘That's a worse bit of reading, but a much better bit of paper,’ they say."
    "Nell put the marker on the page."
    :after #("choose-weight")
    :reveal #(#(marker.id page))
    :pattern "press the page with ?thing")

   (Beat "read-open" "read-open" em.id
    "Em stands back and reads from the first arrow across the page. They have to guess the covered word from the rest, but the other directions are open. ‘I can tell someone where to begin without holding this down,’ they say. You fan the free edge gently. It lifts a little, then settles; the weighted corner stays in place."
    "Em read the open page and tested the weighted corner."
    :after #("press-page")
    :pattern "read the open route with ?thing")

   (Beat "trace-open" "trace-open" nell.id
    "Nell follows the first arrow with a finger, stopping short of the marker. ‘The oval is doing a different job from the one on its shelf,’ she says. Em points out the covered word. Nell nods. ‘Someone can ask us about that part. Still, the arrow isn't inside the fold now.’ She leaves the marker where it is."
    "Nell followed the visible first arrow with a finger."
    :after #("read-open")
    :pattern "trace the open arrow with ?thing")

   (Beat "weight-end" "weight-end" em.id
    "Em takes their hand away from the table. The page stays open beneath the small oval. ‘I can stand over here and welcome people instead of holding the corner all afternoon.’ Nell makes room beside them. The covered word is still covered, and Em is ready to say it aloud if someone needs it. The first arrow points into the hall."
    "The marker holds Em's page open."
    :after #("trace-open")
    :pattern "welcome beside the open page with ?thing")

   (Beat "choose-landmark" "choose-landmark" em.id
    "Em folds their hands, not the page. ‘Let's use the stand. I lose the other directions for now, but the first arrow will have a place of its own.’ They indicate the small stand on the table and then the oval in Nell's hand. ‘Beside it, not on the words, please.’ Nothing has been moved yet."
    "Em chose the stand and an oval landmark."
    :after #("compare-uses") :group "page-choice"
    :pattern "choose the folded arrow with ?thing")

   (Beat "seat-page" "seat-page" em.id
    "You fold the page along its old crease while Em holds the stand steady. Together you slip the lower edge into its slot. The first arrow faces out; the other directions are hidden inside the fold. Em lets go. The page remains upright. Nell still holds the marker and watches the space beside the stand."
    "The folded page stands with its first arrow visible."
    :after #("choose-landmark")
    :reveal #(#(page stand))
    :pattern "seat the folded page with ?thing")

   (Beat "set-landmark" "set-landmark" nell.id
    "Nell lays the marker flat on the table beside the stand, close to the first arrow without covering the ink. ‘Start at the oval,’ Em says, trying the words aloud. A person can see the cream shape or feel its round edge, then find the page beside it. Nell takes her hand away; the oval stays on the table."
    "Nell placed the marker beside the standing page."
    :after #("seat-page")
    :reveal #(#(marker.id table))
    :pattern "set the oval beside the stand with ?thing")

   (Beat "try-landmark" "try-landmark" em.id
    "Em turns away, then comes back to the table as if seeing it for the first time. They find the oval with a finger and look beside it. ‘There! The arrow has a beginning I can point to.’ They fan the page once. It moves in the stand but does not fold over the arrow. The rest remains inside."
    "Em found the first arrow beside the oval."
    :after #("set-landmark")
    :pattern "try the oval landmark with ?thing")

   (Beat "landmark-end" "landmark-end" em.id
    "‘I'll need to open the page if anyone wants the rest,’ Em says. ‘But the first thing they need is easy to find.’ They stand beside the table and point from the oval to the arrow. Nell smiles at the little gap between wood and paper. The marker is beside the stand, not on the writing."
    "The marker is a landmark beside the folded page."
    :after #("try-landmark")
    :pattern "welcome beside the oval with ?thing")

   (Beat "page-story" "page-story" em.id
    "‘I drew that first arrow bigger than the others,’ Em tells you. ‘I thought the first turn would be the one a visitor needed most.’ They laugh at how sure they were. ‘Then I folded the paper right through it. I was in a great hurry to bring it over and didn't see what the fold did.’"
    "Em described drawing and folding the page."
    :after #("catch-page")
    :pattern "ask ?thing about drawing")

   (Beat "shelf-story" "shelf-story" nell.id
    "Nell points toward the hall. ‘The marker is kept on a high shelf in the Side Vestibule. I can reach it and shift it myself.’ She makes an oval in the air with her finger. ‘It marks that place, but the wood can be useful in another way for a little while. I won't write on it or change its plain faces.’"
    "Nell described the shelf and plain faces of the marker."
    :after #("invite-inside")
    :pattern "ask ?thing about the shelf")

   (Beat "crease-story" "crease-story" em.id
    "Em presses a thumb and finger together to show the old crease. ‘I thought a smooth hand would settle that. Then you moved air over it and the arrow went away.’ They give a small shake of the head. ‘A coat could have done the same thing. I'm glad we found out while I was here to see it.’"
    "Em recalled the failed fan test."
    :after #("spring-test")
    :pattern "ask ?thing about the crease")

   (Beat "oval-story" "oval-story" nell.id
    "‘The marker is light, but the edge is round and the grip is firm,’ Nell says. ‘It doesn't need a word on it to be noticed.’ Em draws an oval in the air with a finger. ‘It could be a beginning beside the page,’ they say. Nell smiles. ‘Or a weight on top. That's what we had to choose between.’"
    "Nell described the possible uses of the oval."
    :after #("compare-uses")
    :pattern "ask ?thing about the oval")
   )
  :rooms [street.id vestibule.id]
  :cast {nell.id street.id em.id street.id}
  :props {marker.id shelf
          patch street.id
          shelf vestibule.id
          table street.id
          stand table
          page patch}
  :local {patch (Entity "feature" "the street patch" #("patch")
                   "A paved patch beside the gutter.")
          shelf (Entity "feature" "the high shelf" #("shelf")
                   "A high keeper's shelf in the Side Vestibule.")
          table (Entity "feature" "the street table" #("table")
                   "A small table outside the hall, with space for a page.")
          stand (Entity "feature" "the card stand" #("stand")
                   "A small stand with a slot for a folded page.")
          page (Entity "feature" "the folded page" #("page")
                  "Em's paper has an old crease and a large first arrow.")}
  :fixtures [marker.id patch shelf table stand page]
  :open-holders {patch "on" shelf "on" table "on" stand "in" page "on"}
  :aliases {nell.id #("nell") em.id #("em") marker.id #("marker" "oval")}
  :answers {"where is the marker" marker-place
            "where is the page" page-place
            "what can em read" page-state
            "what is the marker for" marker-plan
            "what happened in the first test" first-test
            "what does em want" em-wish}
  :village v))

(setv common
 #("help em catch the page"
   "where is the page"
   "hear the arrow from em"
   "follow the idea with nell"
   "where is the page"
   "open the page with em"
   "where is the page"
   "fan the page for em"
   "ask nell for an oval"
   "where is the marker"
   "ask nell to fetch the oval"
   "where is the marker"
   "compare the uses with em"))

(setv walkthroughs
 {"weight-end"
   (+ common
      #("what is the marker for"
        "choose the open page with em"
        "what is the marker for"
        "where is the marker"
        "press the page with nell"
        "where is the marker"
        "what can em read"
        "read the open route with em"
        "trace the open arrow with nell"
        "welcome beside the open page with em"))
  "landmark-end"
   (+ common
      #("what is the marker for"
        "choose the folded arrow with em"
        "what is the marker for"
        "where is the page"
        "seat the folded page with em"
        "where is the page"
        "where is the marker"
        "set the oval beside the stand with nell"
        "where is the marker"
        "what can em read"
        "try the oval landmark with em"
        "welcome beside the oval with em"))})

(setv optional-walkthroughs
 {"weight-end"
   (+ common
      #("ask em about drawing"
        "ask nell about the shelf"
        "ask em about the crease"
        "ask nell about the oval"
        "choose the open page with em"
        "where is the marker"
        "press the page with nell"
        "where is the marker"
        "read the open route with em"
        "trace the open arrow with nell"
        "welcome beside the open page with em"))
  "landmark-end"
   (+ common
      #("ask em about drawing"
        "ask nell about the shelf"
        "ask em about the crease"
        "ask nell about the oval"
        "choose the folded arrow with em"
        "where is the page"
        "seat the folded page with em"
        "where is the page"
        "where is the marker"
        "set the oval beside the stand with nell"
        "where is the marker"
        "try the oval landmark with em"
        "welcome beside the oval with em"))})
