"The Second Offcut. Mina helps Moss put two pieces of scrap to work."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      stool-tag (village.fact "acorn-woodshop-sanding-stool-location-marker")
      rack (village.fact "acorn-woodshop-short-offcuts-rack")
      peg (village.fact "acorn-woodshop-short-offcuts-rack-rack-peg")
      shavings (village.fact "acorn-woodshop-shavings-box")
      shavings-tag (village.fact "acorn-woodshop-shavings-box-location-marker")
      table (village.fact "acorn-woodshop-marking-table")
      tile (village.fact "acorn-woodshop-marking-table-place-marker")
      key (village.fact "acorn-woodshop-kit-bench-key")
      grocer (village.fact "red-sill-grocer")
      fruit (village.fact "red-sill-grocer-fruit-shelf")
      workshop (village.one key.id "kept-at")
      stool (village.one stool-tag.id "kept-at")
      mina (village.one workshop.id "stewards")
      lise (village.one workshop.id "workers")
      moss (village.one grocer.id "stewards")
      rin (village.fact "rin-dan")
      red (village.one workshop.id "street")
      acorn (village.one grocer.id "street")
      period "spring-afternoon"
      dry-board "offcut-dry-board"
      first "wide-offcut"
      second "narrow-offcut"
      small-tray "grocer-sample-tray"
      near "shelf-near-section"
      far "shelf-far-section"
      ready "the-ready-pear"
      firm "the-firmer-pear"
      row-labels "ready-later-pair"
      cue "ask-about-the-sample")

(assert (= (rin.one "parent") moss.id))
(assert (= (lise.one "works-at") workshop.id))
(assert (workshop.allowed? "manage" mina.id))
(assert (grocer.allowed? "manage" moss.id))
(assert (in acorn.id (red.targets "joins")))
(for [station [stool rack shavings table]]
  (assert (= (station.one "building") workshop.id))
  (assert (= (get station.fields "access") "staff")))
(assert (= (fruit.one "building") grocer.id))
(assert (= (get fruit.fields "access") "public"))
(for [[item place slot] [[stool-tag stool "shelf"] [peg rack "shelf"]
                         [shavings-tag shavings "shelf"] [tile table "shelf"] [key workshop "hook"]]]
  (assert (= (item.one "owner") workshop.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" mina.id))
  (assert (not (item.allowed? "take" lise.id))))

(defn display-answer [world]
  (cond
    (and (= (.get world.positions row-labels) fruit.id)
         (= (.get world.positions second) fruit.id)
         (= (.get world.positions ready) rin.id)
         (= (.get world.positions firm) far))
      "The offcuts divide the fruit shelf into two labeled sections. Rin chose from the near section."
    (and (= (.get world.positions second) small-tray)
         (= (.get world.positions cue) fruit.id)
         (= (.get world.positions ready) small-tray))
      "The second offcut makes a stop on the sample tray. Moss uses it to show one pear when someone asks."
    True "The two offcuts haven't been set up at the fruit shelf yet."))

(setv SecondOffcut
  (connected-story
    "The Second Offcut" workshop.id
    "You're Mina Soto. Moss asked for something to stop the pears getting mixed up after people lift one. Lise has left you two useful offcuts in the woodshop. One is wide. The other is too narrow for the job as you first pictured it. You told Moss you'd bring both before you said which one they ought to use."
    "Prepare the two offcuts and test how one person can choose a pear at the grocer."
    {"let-rin-choose-off-the-shelf" #("two-rows-to-choose-from" "Rin looks back along the near row to check where their pear sat. Moss gives them a moment to point to the place.")
     "ask-moss-to-show-a-pear" #("one-pear-to-ask-about" "Rin starts a second question just as Moss puts the pear back on the little tray. The pear stops before either of them has to put a hand out.")}
    #((Beat "choose-a-level-offcut" "check-the-stool-height" stool-tag.id
        (+ "At the stool below the " (stool-tag.attribute "hue" period) " marker, Lise lays the short pieces level with her knees. "
           "You press each one down to see which face lies flat. “That one's got a long edge,” she says. “The little one has a better end.” "
           "Lise slides both scraps back against the rack peg and leaves you to take them down.")
        "Mina and Lise identified two flat parts that could be used in different ways."
        :pattern "check the spare wood below ?thing")
      (Beat "free-both-offcuts" "use-the-rack-peg" peg.id
        (+ "You lift the " (peg.attribute "hue" period) " rack peg and take the wide offcut first. "
           "The narrow piece comes after it. Lise holds the front of the rack steady while you put the peg back and check that the remaining pieces will stay on the support.")
        "Mina took two scrap pieces from the rack and returned its peg."
        :after #("choose-a-level-offcut") :reveal #(#(first "pack") #(second "pack"))
        :pattern "free the two offcuts at ?thing")
      (Beat "clear-away-the-dust" "use-the-shavings-box" shavings-tag.id
        (+ "You knock the loose shavings into the box under the " (shavings-tag.attribute "hue" period)
           " marker and wipe the faces. Lise spots one loose edge under your thumb. You leave both pieces on the dry board until you can bring them over to the marking table.")
        "Mina cleaned the two pieces and checked their edges."
        :after #("free-both-offcuts") :carry #(first second)
        :reveal #(#(first dry-board) #(second dry-board)) :pattern "clear the scraps beside ?thing")
      (Beat "check-the-bench-setting" "use-the-woodshop-key" key.id
        "You get the bench key off the hook so you can check that the work stop will hold the small piece. Lise reads the second mark with you. When the stop is back in its place, you hang up the key before you move the two pieces."
        "Mina used and returned the restricted bench key."
        :after #("clear-away-the-dust") :pattern "check the work stop with ?thing")
      (Beat "mark-the-two-choices" "use-the-marking-table" tile.id
        (+ "The " (tile.attribute "base" period) " tile stays on the corner of the table. You use it to keep both paper shapes flat while you mark the edges of the two pieces. "
           "One can stand across a shelf and one can close off a little tray. You wrap them with both possibilities still open.")
        "Mina marked the two usable faces and packed both pieces for the grocer."
        :after #("check-the-bench-setting") :reveal #(#(first "pack") #(second "pack"))
        :pattern "mark both shapes beside ?thing")
      (Beat "look-at-how-rin-chooses" "ask-what-the-shelf-needs" moss.id
        "At the grocer, Rin puts a pear down far enough back that they can see the next one. Moss shows them the pair they sorted earlier. “This one I would eat now. That one can wait,” they say. Rin asks how they'd know if Moss had to go out to the step to help somebody."
        "Moss showed Rin the ready pear and the firmer pear, prompting a choice about how to guide people."
        :after #("mark-the-two-choices") :carry #(first second)
        :pattern "ask ?thing how people choose a pear")
      (Beat "divide-the-fruit-shelf" "make-two-choices-visible" fruit.id
        "You put the wide offcut between the two groups and use the narrow piece to keep it from sliding. Moss puts the ready fruit nearest the edge. Rin chooses the word now for that side and lets you write later on the other. You ask Moss to look away for the first test."
        "The offcuts made two labeled sections that a shopper could use without a spoken explanation."
        :after #("look-at-how-rin-chooses") :group "fruit-display" :carry #(first second)
        :reveal #(#(first fruit.id) #(second fruit.id) #(row-labels fruit.id) #(ready near) #(firm far))
        :pattern "make two labeled groups on ?thing")
      (Beat "let-rin-choose-off-the-shelf" "try-the-choice-alone" rin.id
        "You ask Rin which pear they'd eat on the way home. They move one finger down the edge without reaching over the back row. Moss lets them look and waits until they have lifted the one they want. Rin holds it where you can see the place they picked it from."
        "Rin used the new labels and took the ready pear independently."
        :after #("divide-the-fruit-shelf")
        :reveal #(#(ready rin.id)) :pattern "let ?thing choose from the two groups")
      (Beat "make-a-sample-stop" "keep-the-main-shelf-clear" moss.id
        "Moss asks what would happen when a pear is between the two choices. You set the wide piece under a little sample tray and fit the narrow one along its end. Anybody can ask about one pear there, even while a helper is still sorting the shelf."
        "Mina made a separate sample tray with a stop from the smaller offcut."
        :after #("look-at-how-rin-chooses") :group "fruit-display" :carry #(first second)
        :reveal #(#(first small-tray) #(second small-tray) #(cue fruit.id))
        :pattern "make a separate sample tray with ?thing")
      (Beat "ask-moss-to-show-a-pear" "try-one-pear-at-a-time" rin.id
        "Rin asks Moss what they would do with the pear nearest the edge. Moss puts it on the tray, where it rolls a little and stops against the narrow piece. They turn it so Rin can see the side they mean. Rin asks the next question without moving either pear on the shelf."
        "Rin used the question cue, and Moss demonstrated the ready pear on the stopped tray."
        :after #("make-a-sample-stop")
        :reveal #(#(ready small-tray)) :pattern "let ?thing ask about one pear"))
    :rooms [workshop.id stool.id rack.id shavings.id table.id red.id acorn.id grocer.id fruit.id]
    :cast {lise.id stool.id moss.id fruit.id rin.id fruit.id}
    :props {stool-tag.id None peg.id None shavings-tag.id None tile.id None key.id None dry-board shavings.id
            first rack.id second rack.id small-tray fruit.id near fruit.id far fruit.id ready fruit.id firm fruit.id
            row-labels None cue None}
    :local {dry-board (Entity "feature" "the dry offcut board" #("board") "The two wiped scraps can wait here away from the box.")
            first (Entity "item" "the wide offcut" #() "It sits flat along a shelf or beneath a tray.")
            second (Entity "item" "the narrow offcut" #() "The square end can keep something from rolling.")
            small-tray (Entity "feature" "the little sample tray" #("sample tray") "One pear can sit here while Moss points something out.")
            near (Entity "feature" "the near section" #() "Fruit that Moss has marked ready now.")
            far (Entity "feature" "the far section" #() "Fruit that Moss has marked for later.")
            ready (Entity "item" "the ready pear" #("ready pear") "Moss chose this one for somebody who wants to eat it soon.")
            firm (Entity "item" "the firmer pear" #("firmer pear") "Moss chose this one for somebody who plans to wait.")
            row-labels (Entity "item" "the two shelf labels" #("labels") "Now and later.")
            cue (Entity "item" "the sample question sign" #("sign") "Ask Moss about one pear.")}
    :aliases {moss.id #("moss") rin.id #("rin") key.id #("bench key")}
    :details {workshop.id "Mina can enter the staff space at 42 Red Sill."
              grocer.id "The public grocer is round the corner at 44 Acorn Row."}
    :fixtures [stool-tag.id peg.id shavings-tag.id tile.id key.id first second ready firm row-labels cue]
    :open-holders {dry-board "on" small-tray "on" near "in" far "in"}
    :answers {"what did the offcuts change" display-answer
              "where is the ready pear" (fn [world] (at-item world ready))
              "where is the bench key" (fn [world] (at-item world key.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SecondOffcut
    {"let-rin-choose-off-the-shelf" [["What did the offcuts change?" "two labeled sections"]
                                    ["Where is the ready pear?" "Rin Dan has"]
                                    ["Where is the bench key?" "at Acorn Woodshop"]]
     "ask-moss-to-show-a-pear" [["What did the offcuts change?" "Moss uses it to show one pear"]
                               ["Where is the ready pear?" "on the little sample tray"]
                               ["Where is the bench key?" "at Acorn Woodshop"]]}))
