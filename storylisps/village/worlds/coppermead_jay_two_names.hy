"Jay and Mika disagree about a name for a shared place."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) jay (v.fact "jay-north") mika (v.one jay.id "parent")
 labels (v.fact "jay-north-plant-labels") home (v.one jay.id "home") street (v.one home.id "street")
 wash (v.fact "nettle-washhouse") rail (v.fact "nettle-washhouse-clothes-rail") clip (v.fact "nettle-washhouse-clothes-rail-spring-clip")
 yard (v.fact "nettle-washhouse-drying-yard") marker (v.fact "nettle-washhouse-drying-yard-location-marker")
 shelf (v.fact "nettle-washhouse-loose-sock-shelf") slip (v.fact "nettle-washhouse-loose-sock-shelf-stock-slip")
 basket (v.fact "nettle-washhouse-kit-peg-basket")
 card "jay-place-card" drawing "jay-place-drawing" fold "jay-place-fold" board "jay-place-board" mat "jay-place-mat")
(assert (= (jay.one "parent") mika.id))
(assert (= (labels.one "owner") jay.id))
(assert (labels.allowed? "shift" jay.id))
(assert (not (labels.allowed? "take" mika.id)))
(assert (= (v.initial-placement labels.id) #(home.id "shelf")))
(assert (= (get wash.fields "access") "public"))
(assert (= (wash.one "street") street.id))
(assert (wash.allowed? "manage" mika.id))
(for [item [clip marker slip basket]]
 (assert (= (item.one "owner") wash.id))
 (assert (item.allowed? "shift" mika.id))
 (assert (not (item.allowed? "take" jay.id))))

(defn name-answer [w]
 (cond (in "both-names" w.story) "The card gives both names: Jay's Wind Corner and Mika's Drying Yard. Neither has to give up a name."
       (in "private-name" w.story) "Jay keeps Wind Corner in their drawing; the washhouse continues to use Drying Yard in public."
       (in "ask-neighbors" w.story) "The card asks visitors what they call the place; Jay and Mika's different names remain beside the question."
       True "Jay and Mika have not settled how to share their different names."))
(defn reason-answer [w]
 (if (in "hear-mika" w.story) "Jay remembers watching the wind turn a sheet there; Mika uses Drying Yard because people need to find the washing." "Mika has not yet explained why the usual name matters."))
(defn access-answer [w]
 (if (in "carry-test" w.story) "A person with a wide sheet needs the clear lane from Clothes Rail to the drying yard; the names card must stay outside it." "The lane has not yet been tested with a sheet."))
(setv story-type
 (connected-story "Two Names for the Wind" street.id
  (+ "Jay has written WIND CORNER on one of their plant labels. They want to put the name beside the place at " (get wash.fields "address") " where a sheet fills with air whenever the door opens. Mika reads it and says, ‘That is the drying yard.’ Jay turns the label over. ‘You can call it that. I wanted you to see what I see.’ Mika looks at the people carrying washing through the door and worries that a new name will make the yard harder to find.")
  "Help Jay and Mika understand what each name does, then decide how to share the place."
  {"both-names" #("two-names-side-by-side" "A visitor reads both lines and asks where Wind Corner is. Jay points to the moving sheet; Mika points to the open lane. The visitor smiles and goes through without needing either name erased.")
   "private-name" #("a-name-in-the-drawing" "Jay folds the drawing around their label and puts it safely in their bag. Mika continues to direct visitors to the drying yard. On the way home Mika asks to see the picture again.")
   "ask-neighbors" #("a-question-with-room" "The first visitor writes ‘the place the shirts fly’ beneath the two names. Jay reads it aloud, and Mika laughs. The question remains open for the next person without settling which name is right.")}
  #((Beat "ask-jay" "ask-about-name" jay.id
     "‘When the door opens, the sheet fills up like a sail,’ Jay says. ‘For a moment you can't see the wall behind it. I used to wait for it after school.’ Mika says they remember Jay counting how many times it moved. Jay nods. ‘I thought if I named the corner, you would remember too.’ Mika answers, ‘I do remember. I was thinking about someone who has never been here before.’"
     "Jay's Wind Corner names a memory of watching a sheet move." :pattern "ask ?thing about the name")
    (Beat "check-label" "ask-about-label" labels.id
     (+ "Jay's " (labels.attribute "hue" "spring-morning") " plant labels belong to Jay and are normally kept on their shelf at home. Jay brought one outside for this idea and set it beside them. Mika asks before touching it; Jay hands it over long enough for Mika to read the back, then takes it again. ‘I wasn't going to stick it to your washing,’ Jay says. Mika admits they had imagined exactly that. They agree to find out what space a notice would need before deciding.")
     "Jay brought their own label; Mika asks before handling it." :after #("ask-jay") :pattern "ask jay about ?thing")
    (Beat "hear-mika" "ask-mika-about-yard" mika.id
     "Mika takes you to the washhouse door. ‘People come in with full baskets, or ask me where the drying yard is. If I tell them Wind Corner, they might think it is a place to play rather than where their clothes are.’ Jay says, ‘I don't want anyone to lose their washing.’ Mika looks at the label again. ‘And I don't want you to lose the name. Perhaps the two things don't have to be the same decision.’"
     "Mika's usual name helps visitors find the washing; Jay does not want to hide that purpose." :after #("check-label") :pattern "ask ?thing about the yard")
    (Beat "check-rail" "check-washing-route" clip.id
     (+ "At Clothes Rail the " (clip.attribute "base" "spring-morning") " spring clip belongs to the washhouse. Mika can shift it, but leaves it on its shelf while the route is tested. A shirt lifts as the door opens. Jay points: ‘There. That is the moment.’ Mika watches the shirt settle. ‘I remember now,’ they say. ‘I still need the route to the yard clear.’ Jay agrees that both observations belong in the plan.")
     "The moving shirt explains Jay's name; the spring clip stays available for washhouse work." :after #("hear-mika") :pattern "check the route by ?thing")
    (Beat "check-socks" "read-sock-slip" slip.id
     (+ "The sock shelf's stock slip lists " (str (get slip.fields "count")) " loose socks. Mika leaves it on the shelf for people looking for a match. Jay reads the count and looks toward the door. ‘So even if nobody is hanging a sheet this minute, someone can still come in to look.’ Mika nods. They decide a name card should not cover the stock slip or occupy the place where a person sets down a basket.")
     "The loose sock list must remain visible and its basket space available." :after #("check-rail") :pattern "read ?thing")
    (Beat "carry-test" "test-sheet-path" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker shows the route into Drying Yard. Mika lifts a folded sheet and you walk beside them as if carrying its other end. Jay holds the label against the wall, outside the marked lane. When Jay steps into the lane to show it, you stop; when they step back, the sheet passes. ‘A sign can be small,’ Jay says, ‘and I can stand out of the way while someone reads it.’")
     "The marked laundry lane must stay clear for a wide sheet." :after #("check-socks") :pattern "test the sheet path by ?thing")
    (Beat "try-two-lines" "try-two-lines" jay.id
     "Jay writes WIND CORNER on a card and adds DRYING YARD beneath it. Mika reads the lower line first. ‘That tells me where to take the sheet. The other line tells me what you remember.’ Jay turns the card around. ‘I don't want mine to be a joke name in tiny writing.’ Mika agrees to make both lines the same size. They hold the card outside the lane and check that the letters can be read without stepping into the path."
     "Two equal lines can show both names without placing either in smaller type." :after #("carry-test") :reveal #(#(card yard.id)) :pattern "try two lines with ?thing")
    (Beat "make-drawing" "draw-the-corner" jay.id
     "Jay makes a quick picture of the door, the sheet, and the square of wall that disappears behind it. They put the label at the edge of the picture, not on the washhouse wall. Mika recognizes the basket in the corner. ‘You drew my old basket,’ they say. ‘The one with the bent handle.’ Jay had forgotten the handle. They add the bend and ask Mika to keep looking while they finish the sheet."
     "Jay's drawing preserves the name and a shared memory without changing the public sign." :after #("carry-test") :reveal #(#(drawing yard.id)) :pattern "draw the corner with ?thing")
    (Beat "ask-basket" "ask-about-basket" basket.id
     (+ "The " (basket.attribute "base" "spring-morning") " peg basket hangs on its hook. Mika lifts it briefly to show Jay the handle on this one; it is straight. ‘The old one broke after that summer,’ they say. Jay asks whether they can put the old basket in the picture anyway. ‘Of course. It was there then.’ Mika returns the current basket to its hook, ready for people using the yard today.")
     "Mika remembers the old basket; the current washhouse basket stays on its hook." :after #("make-drawing") :pattern "ask mika about ?thing")
    (Beat "try-question" "make-open-question" mika.id
     "You suggest a question under the two names: WHAT DO YOU CALL THIS PLACE? Mika asks whether visitors will think they have to vote. Jay draws a line beneath the question. ‘They can write a name without crossing one out.’ Mika adds, ‘And we can say there is no need to choose today.’ They test the question on each other: Jay says Wind Corner; Mika says Drying Yard. Both answers fit on the card."
     "An open question can collect names without requiring a vote or a winner." :after #("try-two-lines") :reveal #(#(fold yard.id)) :pattern "make an open question with ?thing")
    (Beat "discuss-choice" "discuss-the-names" jay.id
     "‘I still like Wind Corner,’ Jay says. Mika replies, ‘And I'll still say Drying Yard when I'm giving directions.’ Neither seems eager to give up the name. You ask whether they want both on one card, the name kept in Jay's drawing, or a question for visitors to add their own names. Jay looks at Mika. ‘Can we choose a way to show the names without deciding which one is better?’ ‘Yes,’ Mika says. ‘That is exactly what I want.’"
     "Jay and Mika retain different preferences while choosing how publicly to share them." :after #("try-two-lines" "make-drawing") :pattern "discuss the names with ?thing")
    (Beat "both-names" "show-both-names" mika.id
     "Mika brings the spring clip from Clothes Rail and fastens the separate card beside the yard marker, outside the sheet lane. Both names are the same size. Jay tests the view from the door and reads each line aloud. A person carrying washing passes without moving the card. Mika says they will use Drying Yard for directions; Jay says they will still call it Wind Corner. They leave both lines in place without asking the other to change their mind."
     "Mika posts both equal names outside the clear laundry lane; each keeps their preference." :after #("discuss-choice") :group "names" :reveal #(#(clip.id marker.id) #(card clip.id) #(labels.id jay.id)) :pattern "show both names with ?thing")
    (Beat "private-name" "keep-the-drawing" jay.id
     "Jay puts the label on the edge of the drawing and folds the paper around it. ‘I want this one to be mine for now,’ they say. Mika agrees to keep giving directions to Drying Yard and asks if Jay will show them the drawing again at home. Jay leaves the washhouse clip and marker exactly where they were. The sheet fills once more as the door opens; both watch until it settles."
     "Jay keeps the personal name in their drawing while the public yard name stays in use." :after #("discuss-choice") :group "names" :reveal #(#(labels.id drawing) #(drawing jay.id)) :pattern "keep the drawing with ?thing")
    (Beat "ask-neighbors" "post-the-question" mika.id
     "Mika clips the question card beside the yard marker, leaving the laundry lane clear. WIND CORNER and DRYING YARD appear in equal letters above blank space for other names. Jay puts a pencil on the little board at the side, where it will not roll into the path. The first visitor reads the card and asks if there is a correct answer. ‘No,’ says Mika. ‘We are collecting what people say.’ Jay adds, ‘You don't have to choose ours.’"
     "The posted question invites more names without a vote; the laundry lane remains clear." :after #("discuss-choice" "try-question") :group "names" :reveal #(#(clip.id marker.id) #(card clip.id) #(board yard.id) #(fold card)) :pattern "post the question with ?thing"))
  :rooms [street.id home.id wash.id rail.id yard.id shelf.id] :closed [home.id] :cast {jay.id street.id mika.id street.id}
  :props {labels.id street.id clip.id None marker.id None slip.id None basket.id None card None drawing None fold None board None mat None}
  :local {card (Entity "item" "the names card" #("card") "Two names can be written in equal letters.") drawing (Entity "item" "Jay's drawing" #("drawing") "The door, the sheet, and the old basket.") fold (Entity "item" "the open question" #("question") "A question with room for more names, without a vote.") board (Entity "feature" "the writing board" #("board") "A place for a pencil outside the laundry lane.") mat (Entity "feature" "the clear lane mat" #("mat") "The mat marks a place to stand aside.")}
  :fixtures [labels.id clip.id marker.id slip.id basket.id card drawing fold] :open-holders {clip.id "on" drawing "on" board "on" card "on"}
  :aliases {jay.id #("jay") mika.id #("mika") labels.id #("plant labels") clip.id #("spring clip") marker.id #("yard marker") slip.id #("sock slip") basket.id #("peg basket")}
  :answers {"what are the names" name-answer "why do the names matter" reason-answer "what must stay clear" access-answer "where are jay's plant labels" (fn [w] (at-item w labels.id)) "where is the peg basket" (fn [w] (at-item w basket.id))}
  :village v))
(setv entry-room street.id anchor-facts #("jay-north" "jay-north-plant-labels" "mika-north" "nettle-washhouse" "nettle-washhouse-clothes-rail-spring-clip" "nettle-washhouse-loose-sock-shelf-stock-slip" "nettle-washhouse-drying-yard-location-marker" "nettle-washhouse-kit-peg-basket"))
(setv walkthroughs {"both-names" #("Ask Jay North about the name." "Ask jay about Jay's plant labels." "Ask Mika North about the yard." "Go to Nettle Washhouse." "Go to Clothes Rail." "Check the route by Clothes Rail spring clip." "Go to Nettle Washhouse." "Go to Loose Sock Shelf." "Read Loose Sock Shelf stock slip." "Go to Nettle Washhouse." "Go to Drying Yard." "Test the sheet path by Drying Yard location marker." "Go to Nettle End." "Try two lines with Jay North." "Draw the corner with Jay North." "Discuss the names with Jay North." "Show both names with Mika North.")
 "private-name" #("Ask Jay North about the name." "Ask jay about Jay's plant labels." "Ask Mika North about the yard." "Go to Nettle Washhouse." "Go to Clothes Rail." "Check the route by Clothes Rail spring clip." "Go to Nettle Washhouse." "Go to Loose Sock Shelf." "Read Loose Sock Shelf stock slip." "Go to Nettle Washhouse." "Go to Drying Yard." "Test the sheet path by Drying Yard location marker." "Go to Nettle End." "Try two lines with Jay North." "Draw the corner with Jay North." "Discuss the names with Jay North." "Keep the drawing with Jay North.")
 "ask-neighbors" #("Ask Jay North about the name." "Ask jay about Jay's plant labels." "Ask Mika North about the yard." "Go to Nettle Washhouse." "Go to Clothes Rail." "Check the route by Clothes Rail spring clip." "Go to Nettle Washhouse." "Go to Loose Sock Shelf." "Read Loose Sock Shelf stock slip." "Go to Nettle Washhouse." "Go to Drying Yard." "Test the sheet path by Drying Yard location marker." "Go to Nettle End." "Try two lines with Jay North." "Draw the corner with Jay North." "Discuss the names with Jay North." "Make an open question with Mika North." "Post the question with Mika North.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
