"The Page That Opens, a Clock Lane Bookbindery episode about a two-person tapping game."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      bindery (village.fact "clock-lane-bookbindery")
      glue (village.fact "clock-lane-bookbindery-glue-desk")
      marker (village.fact "clock-lane-bookbindery-glue-desk-location-marker")
      press (village.fact "clock-lane-bookbindery-press-shelf")
      slip (village.fact "clock-lane-bookbindery-press-shelf-stock-slip")
      drawer (village.fact "clock-lane-bookbindery-cloth-drawer")
      tab (village.fact "clock-lane-bookbindery-cloth-drawer-index-tab")
      delivery (village.fact "clock-lane-bookbindery-delivery-bench")
      brush (village.fact "clock-lane-bookbindery-delivery-bench-bench-brush")
      key (village.fact "clock-lane-bookbindery-kit-bench-key")
      lena (village.one bindery.id "stewards")
      huw (village.one bindery.id "workers")
      ruth (village.fact "ruth-lang")
      santi (village.fact "santi-vega")
      hazel (village.one bindery.id "street")
      clock (village.one (ruth.one "home") "street")
      book "ruth-tapping-book"
      hinge "cloth-hinge-repair"
      first-card "tapping-first-part"
      second-card "tapping-second-part"
      outside "bindery-outside-book-stand")

(assert (= huw.id (ruth.one "parent")))
(assert (= lena.id (santi.one "parent")))
(assert (= bindery.id (huw.one "works-at")))
(assert (bindery.allowed? "manage" lena.id))
(assert (in hazel.id (clock.targets "joins")))
(for [room [glue press drawer delivery]] (assert (= bindery.id (room.one "building"))))
(for [room [bindery glue press drawer delivery]] (assert (= "staff" (get room.fields "access"))))
(for [[thing room slot] [[marker glue "shelf"] [slip press "shelf"] [tab drawer "shelf"] [brush delivery "shelf"] [key bindery "hook"]]]
  (assert (= bindery.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" lena.id))
  (assert (not (thing.allowed? "shift" huw.id))))
(assert (= 9 (get slip.fields "count")))

(defn page-answer [world]
  (cond
    (= (.get world.positions hinge) book)
      "The repaired hinge keeps both parts open on one page. Ruth and Santi can read them together."
    (= (.get world.positions second-card) santi.id)
      "The original still has a stiff fold. Ruth and Santi played from two loose cards, one part to a player."
    True "Huw is still finding out what stops the page opening."))

(setv PageThatOpens
  (connected-story
    "The Page That Opens" clock.id
    "You are Ruth Lang. Your book of playground games has a page for a tapping game played by two people. There's one set of marks you can see and another that only shows if you pull at the fold. You want to play it with Santi. You tried holding the book flat with your elbows, but then you didn't have hands to tap with. Huw said to meet him out front at the bookbindery."
    "Find out what's holding the page shut and make a way for both players to read the marks."
    {"read-original" #("both-parts-on-one-page" "You can see the silent marks, too. Santi looks at the one in their part and waits without your having to say a word.")
     "play-from-cards" #("a-part-for-each-player" "Santi taps when your hand is still in the air. You both stop, then see where the four little marks are meant to fit together.")}
    #((Beat "brought-game" "bring-game" book
         "You put one finger under the stiff bit, then take it out. The paper lifts there without coming all the way open. You close the book and carry it flat to Hazel Crescent. The address above the work door says 40 even though the name says Clock Lane."
         "Ruth brought the book to Huw's actual workplace without forcing the fold."
         :pattern "get ready with ?thing")
      (Beat "checked-old-fold" "show-the-page" huw.id
         "Huw looks along the fold from the outer stand. He tells you where a piece of old cloth crosses the corner on the inside. “The foldout is sound. It's stuck to that old mend on the other side. I could free it there. See the second line of marks through the gap? I could copy it without making the opening wider, too.”"
         "Huw identified an old cloth mend that holds the foldout down and offered to copy the two parts."
         :after #("brought-game") :carry #(book) :pattern "show the sticking fold to ?thing")
      (Beat "got-clean-bench" "prepare-bench" lena.id
         "Lena goes through to the Delivery Bench and brushes the grit off before Huw lays anything there. She uses the bench key to adjust the stop, then puts the key back on its hook. “You can wait at the stand. Huw can work inside and bring out what you need to read.”"
         "Lena prepared the indoor Delivery Bench and returned the bench brush and key."
         :after #("checked-old-fold") :pattern "ask ?thing how they will lay it flat")
      (Beat "selected-cloth" "find-cloth" lena.id
         "Lena uses the Cloth Drawer index tab to find the thin binding cloth. She checks the nine pieces of stock on the Press Shelf slip. At the Glue Desk she turns the location marker toward the empty part of the surface. “This one's free for a repair. If you need the game right away, I can clear space for two dry copies.”"
         "Lena found cloth and press stock, and marked a clear Glue Desk space. The copies would be available sooner."
         :after #("got-clean-bench") :pattern "ask ?thing about cloth and the press")
      (Beat "saw-two-parts" "hear-partner" santi.id
         "Santi taps twice on the stand and asks you to wait. You heard the second tap and nearly tapped back at once. They hold their finger at the gap in the book. “If mine can lie in front of me, I won't have to look over your arm. If we're both looking at the page, can I sit beside you?”"
         "Santi wants to see their own timing marks, either on a shared open page or on a separate card."
         :after #("selected-cloth") :pattern "ask ?thing how to read the parts")
      (Beat "left-for-repair" "choose-repair" huw.id
         "You tell Huw you'd like the page to open. He takes it in to the Glue Desk and frees the corner from the old patch. Lena brings him the thin cloth and clears a place at the Press Shelf. When he comes back, he says the repaired fold needs time under the boards. You and Santi agree to meet here after it has rested."
         "Huw repaired the original fold and left it under boards to set."
         :after #("saw-two-parts") :group "page-job" :carry #(book)
         :reveal #(#(book press.id) #(hinge book)) :pattern "ask ?thing to free the original page")
      (Beat "read-original" "read-two-parts" outside
         "Later Huw brings the book back to the outside stand. The fold opens with its own weight. You put your finger on the first two taps and Santi finds the little gap before their answer. You share the same page, shoulder to shoulder, so the two lines start together. Huw props the book where both of you can keep looking."
         "Both readers played from the repaired book on the outside stand."
         :after #("left-for-repair")
         :reveal #(#(book outside)) :pattern "read the open page at ?thing")
      (Beat "copied-parts" "choose-copies" huw.id
         "Huw asks you to hold the book where the light comes into the gap. He copies the marks onto two loose cards, leaving the fold where it is. Lena writes FIRST and ANSWER at the top. Huw closes the book and sets it on the clean Delivery Bench for you to collect after the game."
         "Huw copied each part onto its own card. The book waited unaltered on the clean Delivery Bench."
         :after #("saw-two-parts") :group "page-job" :carry #(book)
         :reveal #(#(book delivery.id) #(first-card "pack") #(second-card "pack"))
         :pattern "ask ?thing for two separate parts")
      (Beat "play-from-cards" "play-parts" santi.id
         "You hand Santi the ANSWER card and take two steps back to the other end of the stand. Tap, tap, then you wait through the space you can see on your own card. The answer comes back from across the stand. You say you could play it from farther away next time. Santi says to try that when they know the gap by heart."
         "Ruth and Santi played from their own copies with the original safely inside."
         :after #("copied-parts") :carry #(first-card second-card)
         :reveal #(#(second-card santi.id)) :pattern "play the separate parts with ?thing"))
    :rooms [clock.id hazel.id bindery.id glue.id press.id drawer.id delivery.id]
    :cast {huw.id hazel.id lena.id hazel.id santi.id hazel.id}
    :props {marker.id None slip.id None tab.id None brush.id None key.id None book "pack" hinge None
            first-card None second-card None outside hazel.id}
    :local {book (Entity "item" "Ruth's tapping book" #("book") "One foldout shows two parts for the same game.")
            hinge (Entity "feature" "the cloth repair" #("repair") "A repaired hinge where an old patch held the page closed.")
            first-card (Entity "item" "the first part card" #("first part") "Two taps and a pause, copied from Ruth's page.")
            second-card (Entity "item" "the answer card" #("answer") "One pause and then the answer, copied from the hidden part.")
            outside (Entity "feature" "the outside book stand" #("stand") "Huw can bring clean work here without taking visitors through the shop.")}
    :aliases {huw.id #("huw") lena.id #("lena") santi.id #("santi")}
    :fixtures [marker.id slip.id tab.id brush.id key.id]
    :closed [bindery.id glue.id press.id drawer.id delivery.id]
    :open-holders {book "on" outside "on"}
    :answers {"how can you read both parts" page-answer
              "where is the book" (fn [world] (at-item world book))
              "where is the answer card" (fn [world] (at-item world second-card))
              "where is the bench key" (fn [world] (at-item world key.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PageThatOpens
    {"read-original" [["How can you read both parts?" "repaired hinge keeps both parts open"]
                      ["Where is the book?" "on the outside book stand"]
                      ["Where is the answer card?" "haven't found"]
                      ["Where is the bench key?" "at Clock Lane Bookbindery"]]
     "play-from-cards" [["How can you read both parts?" "played from two loose cards"]
                        ["Where is the book?" "at Delivery Bench"]
                        ["Where is the answer card?" "Santi Vega has"]
                        ["Where is the bench key?" "at Clock Lane Bookbindery"]]}))
