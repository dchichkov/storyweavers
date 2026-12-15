"Sixty Centimeters of Cloth"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      tape (village.fact "tess-lark-tape-measure") tess (village.one tape.id "owner")
      home (village.one tape.id "kept-at") edna (village.fact "edna-marsh") notebook (village.fact "edna-marsh-notebook")
      walk (village.one home.id "street") rise (village.fact "kite-rise")
      cloth "spare-sixty-cloth" strap "finished-shoulder-strap" loops "finished-hand-loops")
(assert (= "measure" (get tape.fields "use")))
(assert (= (village.initial-placement tape.id) #(home.id "hook")))
(assert (tape.allowed? "lend" tess.id))
(assert (not (tape.allowed? "take" edna.id)))
(assert (in edna.id (tess.targets "neighbor")))
(assert (= edna.id (notebook.one "owner")))
(assert (notebook.allowed? "shift" edna.id))
(assert (in rise.id (walk.targets "joins")))
(defn cloth-answer [w]
  (cond (in "finish-strap" w.story) "The sixty-centimeter strip became one long shoulder strap." (in "finish-loops" w.story) "The sixty-centimeter strip became two thirty-centimeter pieces for hand loops." (in "choose-strap" w.story) "Edna chose the full strip for one shoulder strap." (in "choose-loops" w.story) "Edna chose two thirty-centimeter pieces for hand loops." True "The strip remains whole while Edna compares the carries."))
(defn tape-answer [w]
  (cond (in "measure-strip" w.story) "Tess lent the tape for one measurement and has it back." True "Tess has her own tape measure."))
(defn carry-answer [w]
  (cond (in "finish-strap" w.story) "Edna can carry hands-free and stops at a table to remove the strap." (in "finish-loops" w.story) "Edna uses her hands to carry the loops and can set the cover down easily." (in "test-reach" w.story) "Edna tried a shoulder carry and a short-loop carry on a separate practice cover." True "Edna has not tried the two carries yet."))
(defn notebook-answer [w]
  (cond (in "ask-notebook" w.story) "Edna kept her notebook closed and chose a separate practice cover." True "Edna has her notebook."))

(setv story-type
 (connected-story "Sixty Centimeters of Cloth" walk.id
 "On Birch Walk, Tess has a sixty-centimeter strip of spare cloth and her own tape measure. Edna wants to carry her notebook without holding it under her arm. The strip can make one long shoulder strap or two short hand loops, and the group needs to try both movements before Tess cuts it."
 "Compare the two carries and choose how to use the single strip."
 {"finish-strap" #("finish-strap" "The full strip becomes one shoulder strap.") "finish-loops" #("finish-loops" "The strip becomes two short hand loops.")}
 #(
  (Beat "ask-tess" "ask-tess" tess.id
   "Tess has a strip of spare cloth and her own tape measure on Birch Walk. ‘Edna wants a way to carry her notebook without holding it under her arm,’ she says. ‘I have sixty centimeters of this cloth. We could make one long shoulder strap or two short hand loops, but not both from this piece.’ Tess asks you to find out which carry Edna can use before she cuts anything. She keeps the tape until an agreed measurement is needed."
   "Tess has sixty centimeters of spare cloth and can make one strap or two loops." :pattern "ask ?thing about the cloth")
  (Beat "ask-edna" "ask-edna" edna.id
   "Edna brings her notebook out to the public path. ‘I like my hands free when I walk, but I want to be able to take the book out without asking someone to lift it over my head,’ she says. Tess offers to hold an uncut strip against the book as a trial. Edna agrees, provided no one cuts her notebook cover or ties the cloth to it yet. The group will test reach before choosing how to use the one strip."
   "Edna wants to carry the notebook and remove it herself." :pattern "ask ?thing about carrying the book" :after #("ask-tess"))
  (Beat "test-reach" "test-reach" tess.id
   "Tess holds the uncut strip as a loose shoulder strap around an empty practice cover. Edna can let go with both hands, but she must lift the strap over her shoulder to take the cover off. Next Tess folds the strip into two short loops and holds them in place; Edna can set the cover down without lifting it over her head, though one hand is occupied while she carries it. Nothing has been cut. Edna asks to hear both measurements before choosing."
   "Edna tried hands-free shoulder carrying and an easy-to-set-down hand carry." :pattern "test the carry with ?thing" :after #("ask-edna"))
  (Beat "measure-strip" "measure-strip" tess.id
   "Tess lends you the tape for one measurement and holds the cloth straight on the table. You read sixty centimeters from end to end, then hand her tape back. Tess shows two marks at thirty: cutting there would give two equal lengths for loops, with the ends folded into the cover. Keeping the full length would make one shoulder strap. The measurement is of this spare strip, not a promise that every notebook needs the same size."
   "Tess measured one sixty-centimeter strip and showed the two thirty-centimeter halves." :pattern "measure the strip with ?thing" :after #("test-reach"))
  (Beat "choose-strap" "choose-strap" edna.id
   "Edna chooses the long strap. ‘I want both hands free while I walk. I'll stop and slide it off my shoulder before taking the book out,’ she says. Tess checks that Edna can do the movement with the practice cover. This early choice commits the full sixty-centimeter strip to one strap. There will be no short loops made from this piece, so Edna also chooses where she can set the cover while removing it."
   "Edna chose the full strip as one shoulder strap and a place to set the cover down." :pattern "choose the shoulder strap with ?thing" :after #("measure-strip") :group "cut")
  (Beat "choose-loops" "choose-loops" edna.id
   "Edna chooses two hand loops. ‘I want to put the book down without lifting a strap over my shoulder,’ she says. Tess checks that each loop is reachable on the practice cover. This early choice divides the sixty-centimeter strip into two thirty-centimeter lengths. There will be no long shoulder strap from this piece; Edna will use a hand for carrying but can release both loops at the table."
   "Edna chose two thirty-centimeter hand loops rather than a long strap." :pattern "choose the hand loops with ?thing" :after #("measure-strip") :group "cut")
  (Beat "make-strap" "make-strap" tess.id
   "Tess takes the strip and her own tape inside her workroom to finish the agreed strap. Edna keeps her notebook; the group waits on the public path. Tess returns with a separate practice cover fitted with the full-length strap. Edna puts it on, walks three steps beside the table, and stops. She slides the strap off her shoulder and sets the cover down herself. Tess asks whether the movement is comfortable before calling the fitting complete."
   "Tess made one full-length strap; Edna tried putting it on and taking it off." :pattern "make the shoulder strap with ?thing" :after #("choose-strap") :reveal #(#(cloth strap) #(strap edna.id)))
  (Beat "make-loops" "make-loops" tess.id
   "Tess takes the strip and her own tape inside to finish the agreed loops. Edna keeps her notebook; the group waits on the public path. Tess returns with the separate practice cover and two short loops. Edna takes one in each hand, walks three steps beside the table, and sets the cover down. She opens her hands without lifting anything over her shoulder. Tess asks whether the loops are easy to find before calling the fitting complete."
   "Tess made two short loops; Edna tried carrying and setting down the cover." :pattern "make the hand loops with ?thing" :after #("choose-loops") :reveal #(#(cloth loops) #(loops edna.id)))
  (Beat "finish-strap" "finish-strap" edna.id
   "Edna repeats the removal at the table without help. She asks Tess to fit the same strap to the real notebook cover later, after checking the attachment. The spare strip is now one long strap, and there is no cloth left for the two short loops. Tess records the length in her own notes and keeps the tape measure. Edna has the hands-free carry she chose, with a deliberate stop to remove it."
   "The strip became one long strap; Edna can walk hands-free and remove it at a table." :pattern "finish the strap trial with ?thing" :after #("make-strap") :group "ending")
  (Beat "finish-loops" "finish-loops" edna.id
   "Edna repeats the set-down without help. She asks Tess to fit the same loops to the real notebook cover later, after checking the attachment. The spare strip is now two short loops, and it cannot also make the long shoulder strap. Tess records the two lengths in her own notes and keeps the tape measure. Edna has the easy release she chose, with a hand occupied while she carries the book."
   "The strip became two loops; Edna can set the cover down without lifting a shoulder strap." :pattern "finish the loop trial with ?thing" :after #("make-loops") :group "ending")
  (Beat "ask-tape" "ask-tape" tess.id
   "You ask if you may keep the tape while Edna thinks. Tess says she will lend it for the measurement and wants it returned immediately afterward. It is her tool, normally kept at her home, and she uses it for work. She shows you which end starts at zero and holds the case until the group is ready. Edna says she can describe the carrying motion without needing to hold the tape herself."
   "Tess offered her tape for one measurement and asked for its return." :pattern "ask ?thing about the tape" :after #("ask-tess"))
  (Beat "ask-notebook" "ask-notebook" edna.id
   "Edna opens her notebook only far enough to show its thickness, then closes it again. ‘The pages are mine. We don't need to read them to make a cover,’ she says. Tess agrees to use a separate practice cover until Edna approves the fitting. You ask where Edna wants the book while they work. She holds it under her arm. The group can discuss its size without moving or copying any of its contents."
   "Edna kept her notebook and chose a separate cover for the fitting." :pattern "ask ?thing about the notebook" :after #("ask-edna"))
  (Beat "ask-ends" "ask-ends" tess.id
   "Tess folds the two ends of the strip inward to show where they would be attached. ‘The whole strip is sixty, but the part available for a hand is shorter after the ends are fixed,’ she says. Edna tries slipping her hand through the folded shape without pulling it tight. Tess asks her not to call that opening thirty centimeters: thirty is the length of each piece before folding. They keep the distinction for the final fitting."
   "Tess distinguished the cut length from the smaller opening after the ends are attached." :pattern "ask ?thing about the ends" :after #("measure-strip"))
  (Beat "ask-stop" "ask-stop" edna.id
   "Edna asks to try taking off the practice cover while standing and then beside the table. Standing, the strap catches on her sleeve. At the table she can set the cover down before freeing her arm. ‘I can do it, but I need that place to stop,’ she says. Tess does not make the decision for her. She adds the stop to the shoulder-strap option and leaves the hand loops as the other choice."
   "Edna found that a table makes the shoulder strap easier to remove." :pattern "ask ?thing about taking it off" :after #("test-reach"))
  (Beat "ask-gloves" "ask-gloves" edna.id
   "You ask Edna to try finding a short loop with her gloves on. Tess holds the folded strip where a loop would go, and Edna reaches for it once without looking. She finds the opening when Tess leaves it broad instead of flattening it against the cover. Tess says the final loops must be attached before they can know whether that shape holds. For now the test helps Edna compare reach, not certify a finished fitting."
   "Edna found a broad practice loop through her gloves; the final attachment remains to be checked." :pattern "ask ?thing to try with gloves" :after #("test-reach"))
  (Beat "ask-equal" "ask-equal" tess.id
   "You ask whether both short loops must be exactly the same length. Tess says the two pieces start at thirty centimeters each, but she will check their usable openings after folding and attaching the ends. She places the two uncut halves together at the midpoint and matches their ends. Edna can see how much cloth the fold would take from each. Tess leaves the strip whole until Edna chooses."
   "Tess matched the two possible halves before any cut." :pattern "ask ?thing to compare the halves" :after #("measure-strip"))
  (Beat "ask-spare" "ask-spare" tess.id
   "You ask if Tess has another length of the same cloth if Edna wants to change her mind. ‘Not today,’ she says. ‘We can undo a temporary fold, but after I cut the strip we have chosen what this piece can make.’ Edna asks to repeat the two motions before deciding. Tess agrees and keeps the scissors away. The limit is material as well as time: one full length can become two halves, but the cut will not make a second full length."
   "Tess has no second matching strip today, so the cut determines what this piece can make." :pattern "ask ?thing about spare cloth" :after #("measure-strip"))
  (Beat "ask-walk" "ask-walk" edna.id
   "Edna walks three steps with the empty practice cover held by the folded loops. She notices that one hand brushes her coat. Tess raises the loops a little without attaching them, and Edna tries again. ‘I can carry it like this, but I'll still use a hand,’ she says. The short test lets her name the cost of the loops rather than treating easy removal as the only part of the decision."
   "Edna tested the short-loop carry and recognized that it occupies her hands." :pattern "ask ?thing to try the hand carry" :after #("test-reach")))
 :rooms [walk.id rise.id]
 :cast {tess.id walk.id edna.id walk.id}
 :props {tape.id tess.id notebook.id edna.id cloth tess.id strap None loops None}
 :local {cloth (Entity "feature" "the spare cloth" #("cloth") "One sixty-centimeter strip.") strap (Entity "feature" "the shoulder strap" #("strap") "The full strip, fitted to the practice cover.") loops (Entity "feature" "the hand loops" #("loops") "Two short pieces fitted to the practice cover.")}
 :fixtures [tape.id notebook.id cloth strap loops]
 :aliases {tess.id #("tess") edna.id #("edna")}
 :answers {"cloth" cloth-answer "tape" tape-answer "carry" carry-answer "notebook" notebook-answer}
 :village village))
(setv entry-room walk.id anchor-facts #("tess-lark-tape-measure" "tess-lark" "birchfield-29-birch-walk" "edna-marsh" "edna-marsh-notebook" "birch-walk" "kite-rise")
 walkthroughs {"finish-strap" #("ask tess about the cloth" "ask edna about carrying the book" "test the carry with tess" "measure the strip with tess" "choose the shoulder strap with edna" "make the shoulder strap with tess" "finish the strap trial with edna") "finish-loops" #("ask tess about the cloth" "ask edna about carrying the book" "test the carry with tess" "measure the strip with tess" "choose the hand loops with edna" "make the hand loops with tess" "finish the loop trial with edna")})
(setv optional-walkthroughs {"finish-loops" #("ask tess about the cloth" "ask tess about the tape" "ask edna about carrying the book" "ask edna about the notebook" "test the carry with tess" "ask edna about taking it off" "ask edna to try with gloves" "ask edna to try the hand carry" "measure the strip with tess" "ask tess about the ends" "ask tess to compare the halves" "ask tess about spare cloth" "choose the hand loops with edna" "make the hand loops with tess" "finish the loop trial with edna")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
