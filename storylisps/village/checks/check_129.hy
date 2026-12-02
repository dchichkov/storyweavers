"The Date on the Back, a Kingfisher Way story about when a drawing was seen."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      eli (village.fact "eli-fay")
      zora (village.one eli.id "parent")
      eli-home (village.one eli.id "home")
      dock (village.one eli-home.id "street")
      chalk (village.fact "eli-fay-chalk-box")
      eli-hat (village.fact "eli-fay-rain-hat")
      tin (village.fact "eli-fay-pocket-tin")
      pencil (village.fact "eli-fay-pencil")
      panko (village.fact "kingfisher-panko")
      brush (village.fact "kingfisher-panko-brush")
      mat (village.fact "kingfisher-29-kingfisher-way-doormat")
      stamp (village.fact "niall-price-date-stamp")
      niall-hat (village.fact "niall-price-rain-hat")
      satchel (village.fact "niall-price-satchel")
      niall (village.one panko.id "owner")
      niall-home (village.one panko.id "home")
      way (village.one niall-home.id "street")
      old "eli-first-hat-drawing"
      new "eli-second-hat-drawing"
      table "niall-porch-stamp-table"
      board "price-side-by-side-board"
      rug "panko-quiet-rug"
      stamp-record "eli-stamp-test"
      child-stub "eli-kept-stamp-stub"
      niall-stub "niall-kept-stamp-stub")

(assert (= niall-home.id (niall.one "home")))
(assert (= "librarian" (get niall.fields "role")))
(assert (= "shy" (panko.attribute "mood" "baseline")))
(assert (= panko.id (brush.one "used-with")))
(assert (= niall-home.id (mat.one "owner")))
(assert (= (village.initial-placement mat.id) #(niall-home.id "floor")))
(assert (not (mat.allowed? "shift" niall.id)))
(assert (in way.id (dock.targets "joins")))
(for [[owner thing home slot] [[eli chalk eli-home "shelf"] [eli eli-hat eli-home "hook"]
                               [eli tin eli-home "shelf"] [eli pencil eli-home "desk"]
                               [niall brush niall-home "hook"] [niall stamp niall-home "hook"]
                               [niall niall-hat niall-home "hook"] [niall satchel niall-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn evidence-answer [world]
  (cond
    (= (.get world.positions stamp-record) board)
      "Each back reads 8 October. Niall stamped both drawings today. Eli's note records when Zora saw the older one and when he made the one with the dot."
    (= (.get world.positions child-stub) tin.id)
      "Eli kept one half of the stamped strip and Niall kept the other with the drawings. Matching the halves checks the record of the stamping."
    True "Eli is finding out what today's stamp can show."))

(setv DateOnBack
  (connected-story
    "The Date on the Back" eli-home.id
    "You are Eli Fay. You drew Niall's hat yesterday. Today you want the date on it, because the corner where you wrote the day got smudged. Zora saw the drawing when you brought it home. She asks whether a stamp put on by Niall today would tell the same story as the day you drew it."
    "Try the date stamp with two drawings made on different days. Make it possible for somebody else to check what happened."
    {"display-pair" #("two-drawings-one-stamp-date" "Zora reads the date twice, then asks which picture she saw yesterday. You can point to it without turning anything over.")
     "match-stubs" #("two-halves-of-when" "Niall lets you pull the pieces apart a second time after the ink matches. The daylight runs down the crooked tear.")}
    #((Beat "found-yesterday-drawing" "check-older-chalk" zora.id
         "Zora turns the drawing round. “I saw this before the hat was dry yesterday. You made the brim turn up at the side.” You put it in your chalk box with a clean scrap of card so they won't rub together. You take your pencil and pocket tin, and pull your own rain hat on at the door."
         "Zora saw the earlier drawing yesterday. Eli packed it with his supplies and put his hat on."
         :reveal #(#(old chalk.id) #(chalk.id "pack") #(eli-hat.id "pack") #(pencil.id "pack") #(tin.id "pack"))
         :pattern "check the older drawing with ?thing")
      (Beat "saw-panko-settle" "ask-before-door" niall.id
         "At 29 Kingfisher Way, Niall wipes his shoes on the doormat and asks you to wait at the side. He takes Panko's brush off the hook. The cat watches your hat from the rug, then leans against his hand. After brushing it, he puts the brush away and closes the inner door so Panko can stay where it is."
         "Niall brushed Panko and kept it safe inside. The mat stayed clear."
         :after #("found-yesterday-drawing")
         :reveal #(#(panko.id rug) #(brush.id niall-home.id))
         :pattern "ask ?thing where to wait")
      (Beat "drew-todays-hat" "make-new-drawing" table
         "Niall lays his own hat on the table beside you. The brim folds down on one side now. You take a fresh card and draw that edge with chalk. With your pencil you make a small dot in the corner so you can tell the drawing you just made from the one you brought."
         "Eli made a new chalk drawing and marked it with a pencil dot."
         :after #("saw-panko-settle") :carry #(chalk.id pencil.id)
         :reveal #(#(old table) #(new table) #(niall-hat.id table)) :pattern "draw the hat again at ?thing")
      (Beat "watched-two-stamps" "try-one-date" niall.id
         "Niall takes the date stamp off its hook and stamps both backs. You see 8 OCT on the older drawing and 8 OCT on the new one. “That date tells you I had both on the table today,” he says. “For when they were made, we've got what Zora saw yesterday and what you and I saw happen now.” He sets his satchel beside the table and hangs the stamp up again."
         "Niall stamped both drawings today. Eli saw that the same stamped date can be on work made on different days."
         :after #("drew-todays-hat")
         :reveal #(#(satchel.id table) #(stamp.id niall-home.id)) :pattern "ask ?thing to stamp both backs")
      (Beat "chose-check" "plan-test-record" niall.id
         "Niall asks what a third person could check. You turn both pictures so the chalk faces up. “They could see the two brims and look at the dates under them. Or you could stamp a strip and tear it through the date. You leave one half with the drawings. I'll keep the other half so we can put the mark back together.”"
         "Eli can show both original backs together or split a stamped record into two pieces for a later comparison."
         :after #("watched-two-stamps") :pattern "ask ?thing how someone else can check")

      (Beat "mounted-pair" "choose-side-by-side" niall.id
         "You ask for the side-by-side display. Niall slips the two cards into loose clips below your note. You pencil 'Zora saw this yesterday' beside the turned-up brim and 'drawn here today' beside the one with the dot. He gives each clip enough play for somebody to turn a drawing without dropping it."
         "The original drawings are clipped with pencil notes distinguishing the day they were seen and made."
         :after #("chose-check") :group "evidence-format" :carry #(pencil.id)
         :reveal #(#(old board) #(new board) #(stamp-record board) #(niall-hat.id niall.id) #(zora.id way.id))
         :pattern "make the side by side display with ?thing")
      (Beat "display-pair" "read-paired-dates" board
         "Zora turns the two cards over at the porch board. The dates are exactly the same. Then you point to the different rims and she reads the pencil note out loud for the next person who comes up the path. Niall keeps the two cards clipped together so both sides can be checked again."
         "People can compare two originals and their backs. Both remain on the display with the witness note."
         :after #("mounted-pair") :pattern "compare the stamped backs at ?thing")
      (Beat "tore-matching-strip" "choose-strip" niall.id
         "You ask Niall to stamp a narrow strip as you watch. You pencil 'two drawings seen today' along one edge, then tear across the middle of the ink. Niall slips one half and both drawings into his satchel. You put the other half in your tin. The original date stamp goes back on its hook."
         "The two halves of the stamped strip have separate keepers. The drawings went into Niall's satchel."
         :after #("chose-check") :group "evidence-format" :carry #(pencil.id tin.id)
         :reveal #(#(child-stub tin.id) #(niall-stub satchel.id) #(old satchel.id) #(new satchel.id)
                   #(niall-hat.id niall.id) #(satchel.id niall.id))
         :pattern "make a matching strip with ?thing")
      (Beat "match-stubs" "check-tear" table
         "You take your half out again. Niall lays his by it. The torn edge and the unfinished numbers line up. You ask him whether that tells him who made yesterday's hat. “It tells me we're looking at the same stamped strip,” he says. “The drawing still has its own story.” You each put your half back."
         "Eli tested that the pieces join and kept the matching evidence separate for someone else to check."
         :after #("tore-matching-strip") :pattern "match the torn date at ?thing"))
    :rooms [eli-home.id dock.id way.id niall-home.id]
    :cast {zora.id eli-home.id niall.id way.id}
    :props {chalk.id None eli-hat.id None tin.id None pencil.id None panko.id niall-home.id brush.id None mat.id None
            stamp.id None niall-hat.id None satchel.id None old None new None table way.id board way.id rug niall-home.id
            stamp-record None child-stub None niall-stub None}
    :local {old (Entity "item" "the first hat drawing" #("old drawing") "The brim turns up at one side.")
            new (Entity "item" "the second hat drawing" #("new drawing") "The brim turns down. A pencil dot marks the corner.")
            table (Entity "feature" "the porch table" #("table") "A clean surface off the mat at number 29.")
            board (Entity "feature" "the two drawing clips" #("clips") "The clips leave both backs easy to examine.")
            rug (Entity "feature" "Panko's quiet rug" #("rug") "A place inside where Panko can settle.")
            stamp-record (Entity "item" "the pencil note" #("note") "It records seeing one drawing yesterday and making the other today.")
            child-stub (Entity "item" "Eli's half of the strip" #("eli stub") "Half of the stamped date ends at a crooked tear.")
            niall-stub (Entity "item" "Niall's half of the strip" #("niall stub") "The other half can be compared against the tear.")}
    :aliases {zora.id #("zora") niall.id #("niall")}
    :fixtures [chalk.id eli-hat.id tin.id pencil.id brush.id mat.id stamp.id niall-hat.id satchel.id old new niall-stub]
    :closed [niall-home.id]
    :open-holders {chalk.id "in" tin.id "in" satchel.id "in" rug "on" table "on" board "on"}
    :answers {"what does the date on the back prove" evidence-answer
              "where is the first drawing" (fn [world] (at-item world old))
              "where is eli's half" (fn [world] (at-item world child-stub))
              "where is niall's half" (fn [world] (at-item world niall-stub))
              "where is the date stamp" (fn [world] (at-item world stamp.id))
              "where is panko" (fn [world] (at-item world panko.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check DateOnBack
    {"display-pair" [["What does the date on the back prove?" "Niall stamped both drawings today"]
                     ["Where is the first drawing?" "on the two drawing clips"]
                     ["Where is Eli's half?" "haven't found"]
                     ["Where is Niall's half?" "haven't found"]
                     ["Where is the date stamp?" "at 29 Kingfisher Way"]
                     ["Where is Panko?" "on Panko's quiet rug"]]
     "match-stubs" [["What does the date on the back prove?" "Matching the halves checks the record"]
                    ["Where is the first drawing?" "in Niall's satchel"]
                    ["Where is Eli's half?" "in Eli's pocket tin"]
                    ["Where is Niall's half?" "in Niall's satchel"]
                    ["Where is the date stamp?" "at 29 Kingfisher Way"]
                    ["Where is Panko?" "on Panko's quiet rug"]]}))
