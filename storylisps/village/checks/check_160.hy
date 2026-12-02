"The Turn with the Little One. Arno helps Suri give the game one of its clues."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      arno (village.fact "arno-noel")
      suri (village.fact "suri-noel")
      meadow-home (village.fact "primrose-23-low-meadow")
      farah (village.fact "farah-bakr")
      tariq (village.fact "tariq-bakr")
      violet-home (village.fact "primrose-25-violet-row")
      dian (village.fact "dian-webb")
      ella (village.fact "ella-webb")
      zo (village.fact "zo-webb")
      rose-home (village.fact "primrose-27-rose-bend")
      sacha (village.one arno.id "parent")
      tari (village.fact "tari-day")
      home (village.one arno.id "home")
      prim (village.one home.id "street")
      meadow (village.one meadow-home.id "street")
      violet (village.one violet-home.id "street")
      rose (village.one rose-home.id "street")
      period "spring-afternoon"
      blank "arno-folded-game-paper"
      last-corner "primrose-return-corner"
      pictures "the-loop-picture-strip"
      step-picture "suris-drawing-of-step"
      words "the-loop-word-strip"
      first-word "suris-word-up"
      reply-word "zos-reply-to-suri")

(assert (= (suri.one "parent") sacha.id))
(assert (in suri.id (arno.targets "sibling")))
(assert (= (get suri.fields "age") 3))
(assert (= (tariq.one "parent") farah.id))
(assert (= (zo.one "parent") dian.id))
(assert (= (dian.one "parent") ella.id))
(for [[person address] [[arno home] [suri home] [farah meadow-home] [tariq meadow-home]
                        [dian violet-home] [ella violet-home] [zo violet-home] [tari rose-home]]]
  (assert (= (person.one "home") address.id)))
(for [[street next-street] [[prim meadow] [meadow violet] [violet rose] [rose prim]]]
  (assert (in next-street.id (street.targets "joins"))))

(defn contribution-answer [world]
  (cond
    (and (= (.get world.positions step-picture) pictures) (= (.get world.positions pictures) last-corner)
         (in "try-the-picture-game" world.story))
      "Suri chose the high step for a picture clue. Zo followed her picture to finish the loop."
    (and (= (.get world.positions first-word) (.get world.positions reply-word) words)
         (= (.get world.positions words) suri.id) (in "try-the-two-word-game" world.story))
      "Suri called Up. Zo answered Bend. Suri kept the words to start another round."
    True "Suri hasn't given the game its last clue yet."))

(defn route-answer [world]
  (if (or (in "try-the-picture-game" world.story) (in "try-the-two-word-game" world.story))
    "Primrose Road, Low Meadow, Violet Row, Rose Bend and back to Primrose Road."
    "The group hasn't finished the loop yet."))

(setv TurnWithTheLittleOne
  (connected-story
    "The Turn with the Little One" home.id
    "You're Arno Noel. You've told Suri the game goes round four streets. She points at the door and says that's a street. You start to tell her the door doesn't count. Sacha asks if the game has a place for somebody who already found the door. You have folded paper to collect one clue from each stop."
    "Walk the short loop and find a game in which Suri can give a clue of her own."
    {"try-the-picture-game" #("a-step-on-the-picture-strip" "Suri puts a finger down on her own drawing again. Zo waits until she takes it away before trying the last turn. The mark is still there for the next person.")
     "try-the-two-word-game" #("a-call-and-a-reply-to-keep" "Suri says Up again, much later than you expect. Zo gets halfway through a different word and stops to give her the right answer. You leave space after it on the strip.")}
    #((Beat "explain-your-first-game" "say-what-counts" sacha.id
        "Sacha asks you to show where the first clue goes. You tap one fold of the paper and say a clue tells you where to stop. Suri taps the next fold. “My one,” she says. Sacha asks you to hold that place open."
        "Arno agreed to leave one of the walking game's clues for Suri."
        :reveal #(#(blank "pack") #(suri.id meadow-home.id) #(sacha.id meadow-home.id))
        :pattern "explain the first clue to ?thing")
      (Beat "ask-farah-what-you-can-see" "try-the-first-doorstep" farah.id
        (+ "From beside Farah's gate you can see the "
           (meadow.attribute "sign" period) " sign for Low Meadow. Farah reads the two words before you decide to use the color. "
           "Suri points lower, at the edge of the gate where she put her hand. “She had a clue before you asked me,” Farah says.")
        "Farah showed the street name and noticed Suri had chosen a detail lower down."
        :after #("explain-your-first-game") :pattern "ask ?thing what a clue could be")
      (Beat "let-tariq-order-the-streets" "keep-the-places-in-order" tariq.id
        "Tariq gives you the longer names in order. He puts one finger on the fold you left for Suri. “Leave it blank till she tells you something,” he says. Suri doesn't look up till he moves his finger. Then she puts hers in the same place."
        "Tariq helped order the route without filling Suri's place."
        :after #("ask-farah-what-you-can-see")
        :reveal #(#(suri.id violet-home.id) #(sacha.id violet-home.id))
        :pattern "ask ?thing to read off the street order")
      (Beat "hear-the-webbs-try-it" "find-a-clue-without-reading" zo.id
        "At Violet Row, Dian asks whether a stranger would know which way you meant at the bend. Ella puts a finger down on the paper where a picture could go. Zo says there could be a listening game instead. Suri says Zo's name twice, the second time only after they look straight at her."
        "Dian, Ella and Zo suggested a picture clue or a short call that could be answered."
        :after #("let-tariq-order-the-streets") :pattern "try explaining the game to ?thing")
      (Beat "choose-the-picture-clues" "make-a-place-for-a-picture" zo.id
        "You unfold four places and draw the bends so the next person won't have to read all the street names first. You give the strip to Zo to try. Suri walks beside Sacha to Rose Bend and looks down every time she sees a step she might want."
        "Arno made a picture strip and let Suri choose what would finish it."
        :after #("hear-the-webbs-try-it") :group "kind-of-clue"
        :reveal #(#(pictures zo.id) #(blank pictures) #(zo.id rose-home.id) #(suri.id rose-home.id) #(sacha.id rose-home.id))
        :pattern "try one picture clue with ?thing")
      (Beat "give-suri-the-high-step" "draw-what-suri-points-to" tari.id
        "Tari stands inside his gate so you can see the high step from the path. Suri points at it with her whole hand. You draw two little strokes. She takes your pencil and pushes its point up the second one. Zo looks from the paper to the step, then tells you which way Tari's road goes next."
        "Suri contributed the high-step drawing and Zo used it to find the last turn."
        :after #("choose-the-picture-clues")
        :reveal #(#(step-picture pictures) #(zo.id prim.id) #(suri.id prim.id) #(sacha.id prim.id))
        :pattern "draw the step with ?thing")
      (Beat "try-the-picture-game" "end-with-a-picture-clue" last-corner
        "Back on Primrose Road you let Zo finish from the picture instead of telling them the name. They put the strip on the ledge where someone can stop to look at it. Suri reaches up and puts her own finger on the step she drew. You tell her that's the clue that brought Zo back here."
        "The group tested and left a complete picture route with Suri's mark."
        :after #("give-suri-the-high-step") :reveal #(#(pictures last-corner))
        :pattern "finish the picture game at ?thing")
      (Beat "choose-the-call-and-reply" "make-a-place-for-two-words" zo.id
        "You ask Zo to wait until Suri has said the first word, then say one of their own. Suri asks to try at the next door. Ella reads both names so you remember who goes first. You and Sacha take Suri round to Rose Bend with Zo."
        "Arno chose a spoken game with Suri responsible for the call and Zo for the answer."
        :after #("hear-the-webbs-try-it") :group "kind-of-clue"
        :reveal #(#(words "pack") #(blank words) #(zo.id rose-home.id) #(suri.id rose-home.id) #(sacha.id rose-home.id))
        :pattern "try two words with ?thing")
      (Beat "listen-for-the-two-words" "record-a-call-and-an-answer" tari.id
        "Tari puts one foot up on the doorstep. Suri says Up before anyone asks for the clue. Zo looks down the street and says Bend. You leave a space between the words on the strip. Suri asks you to do them again and this time she gives Zo a look when she's ready."
        "Suri and Zo made and repeated the last two-word clue."
        :after #("choose-the-call-and-reply") :carry #(words)
        :reveal #(#(first-word words) #(reply-word words) #(zo.id prim.id) #(suri.id prim.id) #(sacha.id prim.id))
        :pattern "listen for the two words at ?thing")
      (Beat "try-the-two-word-game" "come-back-with-the-two-words" last-corner
        "You wait for Suri to say Up again at the corner. Zo says Bend, then points back along Rose Bend to show which step she meant. You write their names under the words and fold the strip for Suri. She holds it still until you ask whether it's your turn."
        "Suri completed the returning call and kept the strip for another round."
        :after #("listen-for-the-two-words") :carry #(words)
        :reveal #(#(words suri.id)) :pattern "finish the spoken game at ?thing"))
    :rooms [home.id prim.id meadow.id violet.id rose.id meadow-home.id violet-home.id rose-home.id]
    :cast {sacha.id home.id suri.id home.id farah.id meadow-home.id tariq.id meadow-home.id
           dian.id violet-home.id ella.id violet-home.id zo.id violet-home.id tari.id rose-home.id}
    :props {blank None last-corner prim.id pictures None step-picture None words None first-word None reply-word None}
    :local {blank (Entity "item" "the folded game paper" #("paper") "The last place is blank for Suri.")
            last-corner (Entity "feature" "the ledge at the return corner" #("corner") "There is room here to stop and look before going home.")
            pictures (Entity "item" "the picture strip" #("pictures") "Pictures mark places on the walking loop.")
            step-picture (Entity "item" "Suri's high-step picture" #() "One of Suri's lines rises right up to the step.")
            words (Entity "item" "the word strip" #("words") "There is a place for a first word and an answer.")
            first-word (Entity "item" "Suri's first word" #() "Up.")
            reply-word (Entity "item" "Zo's reply" #() "Bend.")}
    :aliases {suri.id #("suri") sacha.id #("sacha") farah.id #("farah") tariq.id #("tariq")
              tari.id #("tari") zo.id #("zo")}
    :details {meadow-home.id "Farah and Tariq have invited you to the gate at 23 Low Meadow."
              violet-home.id "Dian, Ella and Zo are at their own front door at 25 Violet Row."
              rose-home.id "You can see Tari's high doorstep at 27 Rose Bend from the path."}
    :fixtures [blank pictures step-picture words first-word reply-word]
    :open-holders {last-corner "on" pictures "on" words "on"}
    :answers {"what did suri add to the game" contribution-answer
              "which streets did we walk" route-answer}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TurnWithTheLittleOne
    {"try-the-picture-game" [["What did Suri add to the game?" "Suri chose the high step for a picture clue"]
                              ["Which streets did we walk?" "Rose Bend and back to Primrose Road"]]
     "try-the-two-word-game" [["What did Suri add to the game?" "Suri called Up. Zo answered Bend"]
                               ["Which streets did we walk?" "Low Meadow, Violet Row, Rose Bend"]]}))
