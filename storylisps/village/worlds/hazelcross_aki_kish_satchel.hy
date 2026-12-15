"Two endings and a satchel on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "aki-kish-satchel")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      sheet "ending-play-sheet"
      board "ending-play-board"
      marker "ending-play-marker"
      blue "ending-play-blue-square"
      gold "ending-play-gold-square"
      stand "ending-play-stand")

(assert (and (= (satchel.one "owner") aki.id)
             (satchel.allowed? "shift" aki.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")))
(assert (and (= (get aki.fields "pronouns") "they")
             (= (get hana.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("aki-kish-satchel" "aki-kish" "hana-kish"
                     "hazelcross-25-long-paddock" "long-paddock"))

(defn sheet-place [w]
  (at-item w sheet))

(defn marker-place [w]
  (at-item w marker))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn sheet-history [w]
  (cond
    (in "fold-mistake" w.story)
      "Hana said she folded the sheet to hold it down. The fold caught the wind instead."
    (in "rescue-sheet" w.story)
      "The sheet slipped toward the drain. You moved it onto the board; Hana hasn't yet explained the fold."
    True
      "The sheet has slipped to the edge of the drain. It hasn't been moved yet."))

(defn ending-choice [w]
  (cond
    (in "choose-blue" w.story) "The marker is on blue: the audience chose Aki's quiet ending."
    (in "choose-gold" w.story) "The marker is on gold: the audience chose Hana's running ending."
    (in "audience-plan" w.story) "Blue is for Aki's ending and gold is for Hana's. Neither has been chosen."
    True "Aki and Hana have different endings. They haven't yet made a way to choose."))

(defn satchel-agreement [w]
  (cond
    (in "blue-satchel" w.story)
      "Aki agreed to move their satchel for the story, and set it on the board."
    (in "gold-satchel" w.story)
      "Aki agreed to move their satchel for the story, and set it on the stand."
    (in "satchel-plan" w.story)
      "Aki agreed to set their satchel where the chosen ending needs it. They haven't moved it for that yet."
    True "Aki hasn't yet agreed to move their satchel for an ending."))

(setv story-type
  (connected-story
    "Aki, Hana and the Runaway Loaf"
    street.id
    "A sheet glides across Long Paddock and catches at the edge of a drain. Hana makes a grab and misses. Aki holds their brown satchel close and calls, ‘The story is on that!’ A wooden board, two colored squares and a small marker are set out on the pavement. The sisters have been telling a story together, but each has a different ending."
    "Save the story, then give its audience a way to choose who tells the ending."
    {"blue-end" #("quiet-loaf" "The blue marker stays beside the board while the quiet ending is heard.")
     "gold-end" #("running-loaf" "The gold marker stays beside the board while the running ending is heard.")}
    #((Beat "rescue-sheet" "rescue-sheet" sheet
       "You catch the sheet before another breath of wind can carry it over the edge. The paper is dry, though one corner is bent. You set it on the wooden board, where Aki can hold it with a fingertip. ‘Good catch,’ they say. Hana looks from the drain to the fold in the paper and presses her lips together."
       "The visitor moved the sheet from the pavement onto the board."
       :reveal #(#(sheet board))
       :pattern "rescue ?thing from the drain")

      (Beat "fold-mistake" "hear-fold" hana.id
       "‘I folded the corner to keep the sheet down,’ Hana says. ‘It stood up like a little sail instead.’ She lifts one hand, showing how the wind caught it, and Aki gives a short laugh. Hana laughs too, a little later. ‘Next time I'll hold the flat bit. I thought it was a good idea.’"
       "Hana explained how her fold caught the wind."
       :after #("rescue-sheet")
       :pattern "hear ?thing explain the fold")

      (Beat "story-start" "hear-beginning" aki.id
       "Aki smooths the sheet without moving it from the board. ‘A loaf was cooling by an open window,’ they read softly. ‘A blackbird saw it and came down for a crumb. Then the wind pushed the loaf off the sill.’ Hana makes a low thump with her hand. ‘That's where we stopped agreeing,’ she says."
       "Aki read the shared beginning of the loaf story."
       :after #("rescue-sheet")
       :pattern "hear ?thing read the beginning")

      (Beat "aki-ending" "hear-quiet" aki.id
       "‘In mine, the loaf lands in the grass,’ Aki says. ‘The bird finds one crumb, then another. A child comes out, sees them both, and leaves the loaf where it is for a little while.’ They look at Hana. ‘I like the bit where nobody is in a hurry to pick it up.’ Hana nods, though she already smiles at another idea."
       "Aki offered an ending in which the bird finds crumbs."
       :after #("story-start")
       :pattern "hear ?thing offer the quiet ending")

      (Beat "hana-ending" "hear-running" hana.id
       "Hana holds her hands apart as if a round loaf is rolling between them. ‘Mine goes down the path, past a very surprised cat, and right back to the window. The child catches it in a basket.’ She gives the last word a pleased little lift. ‘A loaf can have a good run before anyone eats it.’"
       "Hana offered an ending in which the loaf rolls back."
       :after #("story-start")
       :pattern "hear ?thing offer the running ending")

      (Beat "overlap" "try-together" hana.id
       "‘We could tell both at once,’ Hana says, and starts with the cat. Aki starts with the bird. The words run together; Hana's cat seems to be eating the grass, and Aki stops to laugh. Hana tries again more slowly, but they still reach different places. ‘All right,’ she says. ‘Someone listening gets to pick one.’"
       "The two endings became mixed up when told together."
       :after #("aki-ending" "hana-ending")
       :pattern "try both voices with ?thing")

      (Beat "audience-plan" "make-audience-plan" aki.id
       "Aki points to the two squares on the pavement. ‘Blue for my bird, gold for Hana's running loaf. Our listener can slide the marker to one.’ Hana taps the gold square with her boot but doesn't touch the marker. ‘You can't vote for yourself,’ Aki says. Hana draws back her foot. ‘I was only pointing.’"
       "Aki proposed using the squares and marker for the audience choice."
       :after #("overlap")
       :pattern "make an audience plan with ?thing")

      (Beat "test-marker" "test-marker" marker
       "You slide the small wooden marker onto the board to see whether it moves easily. It makes a dry little scrape but doesn't catch on the wood. ‘Good,’ Hana says. ‘I thought the rough edge might stop it.’ Aki keeps the sheet flat while you test; the marker rests beside the paper, not on either colored square."
       "The visitor tested the marker and left it on the board."
       :after #("audience-plan")
       :reveal #(#(marker board))
       :pattern "test ?thing on the board")

      (Beat "satchel-plan" "agree-satchel" aki.id
       "Aki lifts their satchel slightly. ‘It can be the loaf, if I move it myself. For the bird ending I'll set it on the board. For the running one I'll set it on that low stand, by the gold square.’ Hana grins. ‘A very brown loaf.’ Aki looks at the satchel. ‘A very good one.’"
       "Aki agreed to move their own satchel for the chosen ending."
       :after #("test-marker")
       :pattern "settle the satchel plan with ?thing")

      (Beat "choose-blue" "choose-blue" marker
       "You slide the marker from the board onto the blue square. It stops with its edge just inside the blue. Aki watches your hand, then looks at Hana. ‘The bird gets its crumb,’ they say. Hana gives a small bow toward the marker. Aki is still holding the satchel; the choice hasn't put it on the board."
       "The audience moved the marker to blue and chose Aki's ending."
       :after #("satchel-plan") :group "ending-choice"
       :reveal #(#(marker blue))
       :pattern "slide ?thing to the blue square")

      (Beat "blue-satchel" "set-quiet-loaf" aki.id
       "Aki sets their satchel on the board beside the sheet. Its plain brown cloth makes a good small loaf, Hana admits, though she wants to turn it on its side. Aki leaves it as it is. They touch the sheet again, keeping the paper clear of the satchel, and wait until you can see both."
       "Aki set their satchel on the board for the quiet ending."
       :after #("choose-blue")
       :reveal #(#(satchel.id board))
       :pattern "set the quiet loaf with ?thing")

      (Beat "blue-story" "tell-quiet" aki.id
       "Aki speaks softly. ‘The loaf lands in the grass. The blackbird finds a crumb, then another, and looks up when the child comes out. The child sits down a little way off. For a while the only sound is the bird's small pecks against the crust.’ Hana holds still beside the board, watching the satchel."
       "Aki told the ending with the bird and the crumbs."
       :after #("blue-satchel")
       :pattern "hear the quiet ending from ?thing")

      (Beat "blue-end" "finish-quiet" hana.id
       "Hana waits a moment before she speaks. ‘I thought it needed a cat,’ she says, ‘but I heard the bird better without one.’ Aki looks at the satchel on the board and adds, very quietly, ‘The loaf is being good, which is unusual.’ Hana makes a sound between a laugh and a cough. The blue marker remains on its square."
       "Hana heard Aki's ending; the satchel remains on the board."
       :after #("blue-story")
       :pattern "finish the quiet telling with ?thing")

      (Beat "choose-gold" "choose-gold" marker
       "You slide the marker from the board onto the gold square. Hana follows it with one finger in the air, careful not to touch it. ‘The loaf gets its run,’ she says. Aki gives her a small nod. They are still holding their satchel; Hana must wait for them to set it in place."
       "The audience moved the marker to gold and chose Hana's ending."
       :after #("satchel-plan") :group "ending-choice"
       :reveal #(#(marker gold))
       :pattern "slide ?thing to the gold square")

      (Beat "gold-satchel" "set-running-loaf" aki.id
       "Aki carries their satchel the short distance to the low stand and sets it on top. Hana crouches beside it, looking along the pavement. ‘That's where it stops,’ she says. Aki steps back to the board. The satchel stays on the stand; neither of them rolls it across the street."
       "Aki set their satchel on the stand for the running ending."
       :after #("choose-gold")
       :reveal #(#(satchel.id stand))
       :pattern "set the running loaf with ?thing")

      (Beat "gold-story" "tell-running" hana.id
       "Hana sweeps a hand through the air. ‘Down the path goes the loaf. A cat jumps back. The loaf misses the cat, turns by the gate and rolls all the way to the window. The child catches it in a basket just as the blackbird lands on the handle.’ She points to the satchel on the stand for the last word."
       "Hana told the ending with the running loaf and the basket."
       :after #("gold-satchel")
       :pattern "hear the running ending from ?thing")

      (Beat "gold-end" "finish-running" aki.id
       "Aki looks from the stand to Hana. ‘The bird still got to come,’ they say. Hana raises her hands. ‘Of course. Someone had to see the catch.’ Aki looks at their satchel and adds, very quietly, ‘I hope the loaf isn't tired.’ Hana laughs aloud. The gold marker remains on its square."
       "Aki heard Hana's ending; the satchel remains on the stand."
       :after #("gold-story")
       :pattern "finish the running telling with ?thing")

      (Beat "satchel-detail" "ask-satchel" aki.id
       "‘It's my satchel,’ Aki says. ‘The cloth is soft, but the grip is firm. I brought it from home because I needed to carry the sheet.’ They rub a thumb over the gray trim. ‘It doesn't really look like bread until Hana says it does. Then I can't stop seeing it that way.’ Hana gives the satchel a look of approval."
       "Aki described their satchel and why they brought it."
       :after #("rescue-sheet")
       :pattern "ask ?thing about the brown satchel")

      (Beat "loaf-detail" "ask-loaf" hana.id
       "‘Why a loaf?’ Hana repeats. ‘A ball would have been too easy. A loaf has to wobble a bit, and everyone knows it shouldn't be out on its own.’ She shows a little wobble with her hands. Aki says the bird came into the story because crumbs were too good to leave out. Hana agrees that the bird can stay."
       "Hana explained why the story began with a loaf."
       :after #("story-start")
       :pattern "ask ?thing why a loaf")

      (Beat "two-endings" "ask-two-endings" aki.id
       "Aki says, ‘I wanted to hear what happened after the loaf stopped. Hana wanted to see how far it could go.’ They smile at her. ‘We both started talking before we knew the other had an ending.’ Hana says she remembers that part: ‘Your bird was already eating while my loaf was still going past the cat.’"
       "Aki recalled how the two endings began."
       :after #("aki-ending" "hana-ending")
       :pattern "ask ?thing how the endings began")

      (Beat "marker-detail" "ask-marker-test" hana.id
       "Hana holds out a finger and shows the rough patch she noticed on the marker. ‘I thought that would catch on the board. It didn't, when you tried it.’ She looks at Aki. ‘I was wrong about the paper and wrong about the wood.’ Aki says, ‘You were right about the loaf being brown.’ Hana accepts that with a smile."
       "Hana recalled what she learned from the marker test."
       :after #("test-marker" "fold-mistake")
       :pattern "ask ?thing about the marker test"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {aki.id street.id hana.id street.id}
    :props {satchel.id aki.id
            sheet street.id board street.id marker street.id
            blue street.id gold street.id stand street.id}
    :local {sheet (Entity "feature" "the story sheet" #("sheet")
                    "A sheet of paper with the beginning of a story written on it.")
            board (Entity "feature" "the wooden board" #("board")
                    "A flat wooden board with room for the sheet and the satchel.")
            marker (Entity "feature" "the wooden marker" #("marker")
                     "A small wooden marker with a slightly rough edge.")
            blue (Entity "feature" "the blue square" #("blue square")
                   "A small blue square set on the pavement.")
            gold (Entity "feature" "the gold square" #("gold square")
                   "A small gold square set on the pavement.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low stand beside the gold square, with a flat top.")}
    :fixtures [satchel.id sheet board marker blue gold stand]
    :open-holders {board "on" blue "on" gold "on" stand "on"}
    :aliases {aki.id #("aki") hana.id #("hana") satchel.id #("satchel")}
    :answers {"where is the story sheet" sheet-place
              "where is the marker" marker-place
              "where is akis satchel" satchel-place
              "what happened to the sheet" sheet-history
              "which ending was chosen" ending-choice
              "what did aki agree about the satchel" satchel-agreement}
    :village v))

(setv common
  #("rescue sheet from the drain"
    "where is the story sheet"
    "hear hana explain the fold"
    "hear aki read the beginning"
    "hear aki offer the quiet ending"
    "hear hana offer the running ending"
    "try both voices with hana"
    "make an audience plan with aki"
    "where is the marker"
    "test marker on the board"
    "where is the marker"
    "settle the satchel plan with aki"
    "what did aki agree about the satchel"))

(setv walkthroughs
  {"blue-end"
     (+ common #("slide marker to the blue square"
                 "which ending was chosen"
                 "where is akis satchel"
                 "set the quiet loaf with aki"
                 "where is akis satchel"
                 "hear the quiet ending from aki"
                 "finish the quiet telling with hana"))
   "gold-end"
     (+ common #("slide marker to the gold square"
                 "which ending was chosen"
                 "where is akis satchel"
                 "set the running loaf with aki"
                 "where is akis satchel"
                 "hear the running ending from hana"
                 "finish the running telling with aki"))})

(setv optional-walkthroughs
  {"blue-end"
     (+ common #("ask aki about the brown satchel"
                 "ask hana why a loaf"
                 "ask aki how the endings began"
                 "ask hana about the marker test"
                 "what happened to the sheet"
                 "slide marker to the blue square"
                 "set the quiet loaf with aki"
                 "hear the quiet ending from aki"
                 "finish the quiet telling with hana"))})
