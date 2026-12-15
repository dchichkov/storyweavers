"A needle case finds two ways to stay still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      case (v.fact "enid-pike-needle-case")
      enid (v.fact "enid-pike")
      jemal (v.fact "jemal-kade")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-31-well-steps")
      street (v.fact "well-steps")
      road (v.fact "gorse-way")
      table "needle-rest-table"
      strip "needle-rest-strip"
      needle "needle-rest-needle"
      thread "needle-rest-thread"
      bag "needle-rest-bag"
      note "needle-rest-note")

(assert (and (= (case.one "owner") enid.id)
             (case.allowed? "shift" enid.id)))
(assert (and (= (case.attribute "base") "wood")
             (= (case.attribute "shape") "oval")))
(assert (and (= (get enid.fields "pronouns") "she")
             (= (get lou.fields "pronouns") "they")
             (= (get jemal.fields "role") "carpenter")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("enid-pike-needle-case" "enid-pike" "jemal-kade"
                     "lou-hart" "gorsewell-31-well-steps" "well-steps"
                     "gorse-way"))

(defn case-place [w]
  (at-item w case.id))

(defn needle-place [w]
  (if (in "steady-case" w.story)
    (at-item w needle)
    (if (in "open-supported" w.story)
      (at-item w needle)
      "The needle is still inside Enid's case.")))

(defn bag-place [w]
  (at-item w bag))

(defn note-place [w]
  (at-item w note))

(defn plan-state [w]
  (cond
    (in "choose-turns" w.story)
      "Enid chose to take turns with a hand holding the case."
    (in "choose-support" w.story)
      "Enid chose to try a folded cloth support."
    (in "compare-plans" w.story)
      "Enid has heard both ideas but hasn't chosen one."
    True
      "Enid hasn't chosen how to steady the case."))

(defn strip-state [w]
  (cond
    (in "fold-strip" w.story)
      "The strip is folded into a low support on the table."
    (in "test-strip" w.story)
      "The strip is flat on the table. Jemal's first test let the case roll off it."
    (in "try-case" w.story)
      "The flat strip is on the table, with the case resting on it."
    True
      "The strip is flat on the table."))

(defn attempt-state [w]
  (cond
    (in "open-supported" w.story)
      "The first attempt failed. Later, Enid opened the case on the folded strip."
    (in "steady-case" w.story)
      "The first attempt failed. Later, Enid opened the case while you steadied it."
    (in "try-case" w.story)
      "Enid couldn't open the case one handed; it slipped onto the strip."
    True
      "Enid is trying to open the case while holding the bag."))

(setv story-type
 (connected-story
  "Enid's Case on a Folded Strip"
  street.id
  "The wooden case slips in Enid Pike's hand just as she pulls at its end. Her other hand is full of Lou Hart's torn bag. A small table stands on the paved walk at Well Steps; a strip of cloth lies across it. Jemal Kade reaches out, then stops. ‘Tell me where you want my hand,’ he says. Enid has to catch the case before anyone can get at the needle inside."
  "Help Enid get the needle out, then help Lou mend the bag."
  {"turns-end" #("case-in-enids-hand"
                  "Lou holds the mended bag, and Enid holds her closed case.")
   "support-end" #("case-on-cloth"
                    "The mended bag is on the table, beside Enid's case on its cloth support.")}
  #(
    (Beat "shelf-story" "ask-shelf" enid.id
     "‘That case usually lives on my shelf,’ Enid says, keeping her eyes on the end she is trying to pull. ‘I brought it out because Lou needs a needle, not the whole shelf.’ Her quick smile returns for a moment. The small brown tube has a plain face and a gray trim. She shifts the bag against her arm and gets ready to try again."
     "Enid explained why she brought her case outside."
     :pattern "ask ?thing about the shelf")

    (Beat "try-case" "try-case" enid.id
     "You watch Enid try to pull the end free with the same hand that holds the case. It doesn't open. The tube slips, taps the table and lands on the flat cloth strip. Lou catches the bag before it follows. ‘Well,’ Enid says, looking at the case, ‘that was nearly two things on the pavement.’ The needle is still inside."
     "Enid's one handed attempt failed; the case fell onto the strip."
     :reveal #(#(case.id strip))
     :pattern "try the case with ?thing")

    (Beat "test-strip" "test-strip" jemal.id
     "Jemal presses the flat strip beside the case. ‘Cloth will hold it,’ he says in a bright voice, and gives the table a small tap to show you. The case rolls off the strip onto the bare table. He catches it before it reaches the edge. ‘No, that was a guess,’ he admits. Enid keeps the bag clear while he leaves her case where it stopped."
     "Jemal's flat cloth test let the case roll onto the table."
     :after #("try-case")
     :reveal #(#(case.id table))
     :pattern "test the strip with ?thing")

    (Beat "offer-hand" "offer-hand" enid.id
     "You offer Enid a second pair of hands. She sets the bag back on the table and studies the case. ‘You may steady it for me,’ she says. ‘I'll open it and take the needle out. I don't want to lend the case today.’ Lou brings the loose thread closer. Jemal lifts his hands away from the table and waits for her decision."
     "Enid agreed to help with the case, but did not lend it."
     :after #("test-strip")
     :pattern "offer a hand to ?thing")

    (Beat "compare-plans" "compare-plans" lou.id
     "Lou points to the split seam. ‘I want the bag mended before I fill it again.’ They suggest taking turns: you could hold the case still while Enid opens it, then Lou could sew. Jemal has another idea. ‘Fold the strip up at both sides. It could stop that little roll.’ Enid looks from your hands to the cloth. The case stays on the table."
     "Lou and Jemal offered different ways to steady the case."
     :after #("offer-hand")
     :pattern "compare the plans with ?thing")

    (Beat "choose-turns" "choose-turns" enid.id
     "‘Let's take turns,’ Enid says. ‘First your hand holds it; then mine can open it. Lou can have the needle after that.’ She turns her palm up to show where she would like your fingers, without touching the case yet. Jemal moves back to give you room. The case is still on the bare table, and the needle is still inside."
     "Enid chose taking turns; the case has not moved."
     :after #("compare-plans") :group "case-plan"
     :pattern "choose turns with ?thing")

    (Beat "steady-case" "steady-case" enid.id
     "You hold the case against the table with your fingertips while Enid pulls at its end. This time the seam gives. She draws out one needle and lays it on the table, then keeps the open case beside her hand. ‘There you are,’ she says, with a pleased little breath. You let go only when she says she has the case."
     "You steadied the case and Enid took out the needle."
     :after #("choose-turns")
     :reveal #(#(needle table))
     :pattern "steady the case for ?thing")

    (Beat "offer-needle" "offer-needle" lou.id
     "You point out the needle on the table. Lou picks it up by the blunt end and holds it against the light. ‘I can see it now,’ they say. Enid keeps her open case beside her. Lou draws the thread toward their free hand but leaves the bag where it is, its split seam turned toward them and away from the edge."
     "Lou picked up the needle; the bag remains on the table."
     :after #("steady-case")
     :reveal #(#(needle lou.id))
     :pattern "offer the needle to ?thing")

    (Beat "stitch-held" "stitch-held" lou.id
     "Lou takes the thread and lifts the bag from the table. Holding the seam against their knee, they make a line of small stitches. The cloth gathers once; they pull a little thread back and try that part again. ‘Better,’ they say, turning the bag so you can see the closed seam. They keep the bag and needle in their hands."
     "Lou stitched the bag while holding it."
     :after #("offer-needle")
     :reveal #(#(thread lou.id) #(bag lou.id))
     :pattern "stitch the held seam with ?thing")

    (Beat "close-case" "close-case" enid.id
     "Enid brings the ends of the case together and picks it up. She turns it once in her hand, feeling the seam with her thumb. Jemal offers the flat strip, but she shakes her head. ‘I'm keeping the case with me for now.’ The table is clear where it lay. Lou is still holding the bag while they finish with the thread."
     "Enid closed the case and picked it up."
     :after #("stitch-held")
     :reveal #(#(case.id enid.id))
     :pattern "close the case with ?thing")

    (Beat "turns-end" "finish-turns" lou.id
     "Lou runs a finger along the new stitches and gives the bag a small shake. The seam stays together. ‘I'll fill it later,’ they say. Enid has her case in one hand, and Lou keeps the bag in theirs. Jemal smiles at the flat strip. ‘My first idea didn't hold much. Your hand did a better job.’ Enid laughs."
     "Lou kept the mended bag and Enid kept the case."
     :after #("close-case")
     :pattern "finish the hand turn with ?thing")

    (Beat "choose-support" "choose-support" enid.id
     "Enid considers the strip, then nods at Jemal. ‘Let's make a rest for it. I'd like both hands free at the seam.’ She points to the cloth, not the case. ‘The flat strip didn't stop it, so make the sides higher this time.’ Nothing has been moved yet. Lou holds the bag steady at the far end of the table."
     "Enid chose a folded support; the case has not moved."
     :after #("compare-plans") :group "case-plan"
     :pattern "choose a support with ?thing")

    (Beat "fold-strip" "fold-strip" jemal.id
     "You fold the strip lengthwise, then turn both long edges inward. Jemal presses the folds with the side of his hand, leaving a low hollow between them. ‘There. Not a flat road this time.’ He nudges one edge; the fold holds its shape. Enid watches without placing the case on it yet. Lou keeps the bag away from your hands."
     "You and Jemal folded the strip into a low support."
     :after #("choose-support")
     :pattern "fold the strip with ?thing")

    (Beat "settle-case" "settle-case" enid.id
     "Enid lifts her case from the bare table and settles it into the hollow you made. The raised folds touch its sides. She gives the table a light tap like Jemal's earlier one. This time the tube stays between the folds. ‘I can use that,’ she says. The needle is still inside; she hasn't pulled at the end yet."
     "Enid placed the case on the folded strip."
     :after #("fold-strip")
     :reveal #(#(case.id strip))
     :pattern "settle the case with ?thing")

    (Beat "open-supported" "open-supported" enid.id
     "With the strip holding the tube, Enid has both hands at the seam. She eases the end free and draws out a needle. A soft wooden click follows as she sets the end beside the tube. She lays the needle on the table for Lou. ‘That's the place I wanted my hands,’ she says. The case remains on the folded cloth."
     "Enid opened the supported case and laid out the needle."
     :after #("settle-case")
     :reveal #(#(needle table))
     :pattern "open the supported case with ?thing")

    (Beat "stitch-table" "stitch-table" lou.id
     "Lou picks up the needle and thread, but leaves the bag spread on the table. They draw the split edges together and sew along them, turning the bag a little as they work. Jemal holds the far corner of the bag clear of the case. ‘I can see the whole seam here,’ Lou says. The last stitch pulls the edges neatly together."
     "Lou stitched the bag on the table beside the support."
     :after #("open-supported")
     :reveal #(#(needle lou.id) #(thread lou.id))
     :pattern "stitch beside the support with ?thing")

    (Beat "support-end" "finish-support" enid.id
     "Enid closes the case while it rests between the folds. She leaves it there and looks at Lou's work. Lou spreads the mended bag flat, and Jemal points to the place where the seam had opened. ‘I nearly made that rest too flat,’ he says. Enid taps the folded edge. ‘You had another try.’ The case stays on the cloth."
     "The closed case remains on the folded strip beside the mended bag."
     :after #("stitch-table")
     :pattern "finish the cloth rest with ?thing")

    (Beat "wood-story" "ask-wood" enid.id
     "Enid tells you she likes the feel of the wooden case. ‘It fits my hand, and I can find the seam without turning it over and over.’ She points out the gray trim and the plain brown face she showed you earlier. ‘I keep it for needles. Today Lou needs one, and I want to know where the rest of the case is.’"
     "Enid described the case she keeps for needles."
     :after #("try-case")
     :pattern "ask ?thing about the wood")

    (Beat "roll-story" "ask-roll" jemal.id
     "Jemal makes a small round shape with his hands. ‘I saw cloth and thought it would be enough. I forgot the case could roll across it.’ He gives a short laugh at himself. ‘At the joinery I look at the shape before I decide what will hold a piece. I should have done that here too.’ Enid says she saw the roll as well."
     "Jemal explained his mistake with the flat strip."
     :after #("test-strip")
     :pattern "ask ?thing about the roll")

    (Beat "bag-story" "ask-bag" lou.id
     "Lou shows you the length of the bag with their hands. ‘The seam opened when I filled it. I stopped before anything fell out.’ They would like to use the bag again, but they don't want a great lump of thread where the cloth has to fold. ‘Small stitches, please,’ they add, with a smile at their own careful plan."
     "Lou explained how the bag seam opened."
     :after #("compare-plans")
     :pattern "ask ?thing about the seam")

    (Beat "show-note" "show-note" lou.id
     "A little note lies at the corner of the table. Lou says you may pass it to them. You do, and they read the two words written on it: ‘blue thread’. ‘I wrote that before I found this thread,’ they say. They fold the note and keep it. Jemal asks whether the colour matters; Lou says it will make the stitches easy to see."
     "You passed Lou's note to them."
     :after #("compare-plans")
     :reveal #(#(note lou.id))
     :pattern "show the note to ?thing")

    (Beat "hands-story" "ask-hands" enid.id
     "Enid holds her hands apart to show how she tried to open the case before you helped. ‘One hand was busy with the bag, and the other had too much to do.’ She curls her fingers as if around the small tube, then opens them again. ‘I don't mind asking for a hand. I do like deciding where my case goes.’"
     "Enid described her earlier attempt and her wish to direct the case."
     :after #("test-strip")
     :pattern "ask ?thing about her hands")
    )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {enid.id street.id jemal.id street.id lou.id street.id}
  :props {case.id enid.id table street.id strip table needle case.id
          thread table bag table note table}
  :local {table (Entity "feature" "the small table" #("table")
                        "A small table on the paved walk.")
          strip (Entity "feature" "the cloth strip" #("strip" "cloth")
                        "A soft strip of cloth with two long edges.")
          needle (Entity "feature" "the needle" #("needle")
                         "A small sewing needle.")
          thread (Entity "feature" "the blue thread" #("thread")
                         "A length of blue thread.")
          bag (Entity "feature" "Lou's bag" #("bag" "cloth bag")
                      "A cloth bag with a seam along one side.")
          note (Entity "feature" "the small note" #("note")
                       "A small folded piece of paper.")}
  :fixtures [case.id table strip needle thread bag note]
  :open-holders {table "on" strip "on"}
  :aliases {enid.id #("enid") jemal.id #("jemal") lou.id #("lou")
            case.id #("case" "needle case")}
  :answers {"where is enids needle case" case-place
            "where is the needle" needle-place
            "where is lous bag" bag-place
            "where is the note" note-place
            "what has enid chosen" plan-state
            "what is the strip doing" strip-state
            "did enid open the case" attempt-state}
  :village v))

(setv common
 #("ask enid about the shelf"
   "where is enids needle case"
   "try the case with enid"
   "where is enids needle case"
   "test the strip with jemal"
   "where is enids needle case"
   "offer a hand to enid"
   "compare the plans with lou"
   "what has enid chosen"))

(setv turns
 #("choose turns with enid"
   "what has enid chosen"
   "where is the needle"
   "where is enids needle case"
   "steady the case for enid"
   "where is the needle"
   "where is enids needle case"
   "offer the needle to lou"
   "where is the needle"
   "where is lous bag"
   "stitch the held seam with lou"
   "where is lous bag"
   "where is enids needle case"
   "close the case with enid"
   "where is enids needle case"
   "finish the hand turn with lou"))

(setv support
 #("choose a support with enid"
   "what has enid chosen"
   "what is the strip doing"
   "fold the strip with jemal"
   "what is the strip doing"
   "where is enids needle case"
   "settle the case with enid"
   "where is enids needle case"
   "where is the needle"
   "open the supported case with enid"
   "where is the needle"
   "where is lous bag"
   "stitch beside the support with lou"
   "where is lous bag"
   "where is enids needle case"
   "finish the cloth rest with enid"))

(setv walkthroughs
 {"turns-end" (+ common turns)
  "support-end" (+ common support)})

(setv optional-walkthroughs
 {"turns-end"
  (+ common
     #("ask enid about the wood"
       "ask jemal about the roll"
       "ask lou about the seam"
       "ask enid about her hands"
       "where is the note"
       "show the note to lou"
       "where is the note"
       "go to gorse way"
       "go to well steps")
     turns)
  "support-end"
  (+ common
     #("ask enid about the wood"
       "ask jemal about the roll"
       "ask lou about the seam"
       "ask enid about her hands"
       "where is the note"
       "show the note to lou"
       "where is the note"
       "go to gorse way"
       "go to well steps")
     support)})
