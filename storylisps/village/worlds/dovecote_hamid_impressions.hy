"A Pattern in Two Materials"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) hamid (v.fact "hamid-reed") kiln (v.fact "pear-tree-kiln") street (v.one kiln.id "street") jo (v.fact "jo-reed") table (v.fact "pear-tree-kiln-cooling-table") marker (v.fact "pear-tree-kiln-cooling-table-place-marker") block "hamid-pattern-block" cold "hamid-cold-tile" clay "hamid-soft-clay" paper "hamid-rubbing-paper" pencil "hamid-rubbing-pencil" tray "hamid-drying-tray" note "hamid-pattern-note")
(assert (= hamid.id (kiln.one "stewards")))
(assert (in hamid.id (jo.targets "parent")))
(assert (= "staff" (get kiln.fields "access") (get table.fields "access")))
(assert (kiln.allowed? "manage" hamid.id))
(assert (= table.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-clay" w.story) "Jo pressed the pattern into soft clay; Hamid took the tray with the not yet fired piece to the staff Cooling Table." (in "finish-paper" w.story) "Jo drew the raised cross on Hamid's block and kept the paper; Hamid kept the block." True "Jo has not finished a pattern to keep or dry."))
(defn limit-answer [w] "The new clay is not yet fired and must dry; the cold sample is already fired. Neither result is a promise that a new piece has been fired.")
(defn method-answer [w] (cond (in "press-clay" w.story) "Jo pressed Hamid's marked block into soft clay and lifted it to see the marks." (in "draw-paper" w.story) "Jo looked at the raised cross on Hamid's block and drew the two lines on paper." True "Jo has not yet made the chosen pattern."))
(setv story-type (connected-story "A Pattern in Two Materials" street.id
 "Outside the staff Pear Tree Kiln, Jo wants to make a pattern to remember a visit with their father Hamid. He offers two different ways: press his marked block into soft clay for him to dry inside, or draw the same shape on paper by looking at his block. Jo can choose which material and result they want."
 "Compare the materials and choose either a clay press or a paper drawing."
 {"finish-clay" #("finish-clay" "Hamid takes Jo's not yet fired clay pattern inside to dry.") "finish-paper" #("finish-paper" "Jo keeps a drawing of the cross on Hamid's block.")}
 #((Beat "ask-hamid" "ask-hamid" hamid.id
   "Hamid steps outside Pear Tree Kiln to meet Jo. ‘The kiln and Cooling Table are for staff,’ he says. ‘I can bring some separate materials to the public street, and if you make clay I can carry it inside myself.’ He offers a soft piece of clay, his marked block, and an already fired sample that is cool to touch."
   "Hamid offered separate materials outside the staff kiln." :pattern "ask ?thing about the pattern" :reveal #(#(block street.id) #(cold street.id) #(clay street.id) #(paper street.id) #(pencil street.id) #(tray street.id) #(note street.id)))
   (Beat "ask-jo" "ask-jo" jo.id
   "Jo wants a pattern they helped make, but has not decided whether to leave a soft clay piece with Hamid or take paper away today. Hamid says both are possible. The clay will be a piece that has not been fired that needs time to dry, while the paper can show a drawing of the block without changing it."
   "Jo considered leaving clay to dry or taking a paper drawing." :pattern "ask ?thing about making a pattern" :after #("ask-hamid"))
   (Beat "check-cold" "check-cold" hamid.id
   "Hamid points to the cold fired sample and asks Jo to touch its edge gently. The tile is cool, and one small pattern stands up from its surface. He says the sample is his and must return to him after the visit. It is already fired; it is too hard to take a fresh press from the block."
   "Hamid showed Jo a cool fired sample with a raised pattern." :pattern "check the cold sample with ?thing" :after #("ask-jo"))
   (Beat "check-clay" "check-clay" jo.id
   "Jo touches the separate soft clay. A light touch leaves a shallow mark, while the hard cold sample. Hamid gives Jo this piece to work during the visit; he offers to carry it on a separate tray to the staff Cooling Table if Jo chooses the press. He does not promise to fire it today."
   "Jo checked that the separate clay is soft and not yet fired." :pattern "check the soft clay with ?thing" :after #("check-cold"))
   (Beat "compare" "compare" hamid.id
   "Hamid holds his marked block beside the raised pattern on the cold sample. The block has a simple cross of raised lines, while the cold tile is hard. The block can press into soft clay; Jo can instead look at its lines and draw their shape on separate paper. Jo asks to keep the materials apart so no wet clay reaches the sample."
   "Hamid compared pressing a block into clay with drawing its lines on paper." :pattern "compare the two methods with ?thing" :after #("check-clay"))
   (Beat "choose-clay" "choose-clay" jo.id
   "Jo chooses the soft clay. They want to feel the pattern appear in the piece, even though it will need to stay with Hamid to dry. Jo returns the paper and pencil to the side. Hamid keeps his cold tile separate and offers the block for this one press."
   "Jo chose to press the soft clay and leave the piece with Hamid afterward." :pattern "choose the clay with ?thing" :after #("compare") :group "method")
   (Beat "prepare-clay" "prepare-clay" jo.id
   "Jo presses the soft clay into an even flat piece on the separate tray. Hamid asks for room around its edge so the block will not push the piece off the tray. Jo leaves a margin on every side, then places the marked block face down above it without pressing yet."
   "Jo flattened the soft clay on the tray and left a margin for the block." :pattern "prepare the clay with ?thing" :after #("choose-clay") :reveal #(#(clay tray)))
   (Beat "press-clay" "press-clay" jo.id
   "Jo presses Hamid's block steadily into the soft clay, then lifts it straight up. The raised lines on the block leave lines pressed into the clay. Hamid points out that the marks are pressed lines, not a second raised copy. Jo checks that the edge is still on the tray and gives the block back to Hamid."
   "Jo pressed and lifted the block, leaving pressed lines in the soft clay." :pattern "press the pattern with ?thing" :after #("prepare-clay") :reveal #(#(block hamid.id)))
   (Beat "check-clay-result" "check-clay-result" hamid.id
   "Hamid and Jo look across the clay so the pressed lines are clear. Jo traces a line beside the piece without touching the soft mark. Hamid says it has not been fired and can change if handled. Jo writes ‘pressed clay, drying’ on the separate note, not ‘finished tile.’"
   "Jo checked the pressed lines and labeled the piece not yet fired and drying." :pattern "check the clay result with ?thing" :after #("press-clay") :reveal #(#(note jo.id)))
   (Beat "finish-clay" "finish-clay" hamid.id
   "Hamid carries the tray and Jo's soft piece through the staff kiln to the Cooling Table. He leaves the piece on its tray to dry and returns outside to tell Jo where it is. Jo keeps the note; Hamid keeps the block and the cold sample. They have not fired the new piece or promised a finished tile."
   "Hamid placed Jo's not yet fired clay on its tray at the staff Cooling Table." :pattern "finish the clay pattern with ?thing" :after #("check-clay-result") :group "ending" :reveal #(#(tray table.id) #(cold hamid.id)))
   (Beat "choose-paper" "choose-paper" jo.id
   "Jo chooses the paper drawing. They want to take a pattern home today and are happy not to make a clay piece. Hamid puts the soft clay aside and agrees that Jo may look at his block while drawing, then return it to him."
   "Jo chose a paper drawing and will return Hamid's block." :pattern "choose the paper with ?thing" :after #("compare") :group "method")
   (Beat "prepare-paper" "prepare-paper" jo.id
   "Jo puts a blank sheet beside the block, with enough room to draw both lines. Hamid holds the block steady so its raised cross is easy to see. Jo keeps the pencil at the side until the paper is settled. The soft clay remains untouched and the block is not pressed into it."
   "Jo put paper beside the block and Hamid held the block steady." :pattern "prepare the paper with ?thing" :after #("choose-paper") :reveal #(#(paper street.id)))
   (Beat "draw-paper" "draw-paper" jo.id
   "Jo looks at one raised line on the block and draws it on the paper. Then Jo looks at the second line and draws it crossing the first. Hamid keeps the block steady; Jo makes the marks by looking, without tracing the block or pressing it into the page."
   "Jo drew two crossing lines by looking at the block." :pattern "draw the pattern with ?thing" :after #("prepare-paper"))
   (Beat "check-paper-result" "check-paper-result" hamid.id
   "Jo compares the drawn lines with the raised cross on Hamid's block. The two lines meet, although the pencil lines are flatter and narrower than the raised ones. Jo writes ‘drawing of Hamid's block’ on the note. Hamid checks the label and takes the block back."
   "Jo compared and labeled the drawing and returned the block to Hamid." :pattern "check the paper result with ?thing" :after #("draw-paper") :reveal #(#(paper jo.id) #(block hamid.id) #(note jo.id)))
   (Beat "finish-paper" "finish-paper" jo.id
   "Jo keeps the paper drawing and the note. Hamid takes his cold sample and block back inside; he also takes the unused soft clay and the tray inside for another use. Jo has not pressed or fired a new clay piece, and the drawing is not the block itself."
   "Jo keeps the drawing while Hamid keeps the cold sample and unused clay." :pattern "finish the paper pattern with ?thing" :after #("check-paper-result") :group "ending" :reveal #(#(block kiln.id) #(cold kiln.id) #(clay kiln.id) #(tray kiln.id)))
   (Beat "ask-kiln" "ask-kiln" hamid.id
   "Hamid manages the staff Pear Tree Kiln. The visitor and Jo can work outside on the public street, but the Cooling Table is inside for staff. Hamid can take a tray in and report where he placed it. The separate clay, block, paper, and sample are not the table's location marker."
   "Hamid explained the staff boundary and offered to carry a tray himself." :pattern "ask ?thing about the kiln" :after #("ask-hamid"))
   (Beat "ask-table" "ask-table" hamid.id
   "The Cooling Table is a staff place in the kiln. Its own marker remains there. Hamid can manage the workshop and carry Jo's separate drying tray to it, but bringing a tray outside does not make the table public or give the visitor a reason to enter. He will tell Jo if the tray goes in."
   "Hamid kept the staff table marker in place and offered to carry the tray." :pattern "ask ?thing about the cooling table" :after #("ask-hamid"))
   (Beat "ask-hot" "ask-hot" jo.id
   "Jo asks whether the cold sample has just come out of the kiln. Hamid says no: it has already cooled, and he has checked it is cool to touch. They are not going near the hot kiln or handling a hot piece. The new soft clay has not been fired at all."
   "Hamid distinguished the cool fired sample from a hot piece and from clay that has not been fired." :pattern "ask ?thing about the cold tile" :after #("check-cold"))
   (Beat "ask-dry" "ask-dry" hamid.id
   "Hamid says drying is one stage before the clay could be fired. The clay can shrink or change as it dries, so he will not promise that today's soft marks are already a finished tile. If Jo chooses clay, he will label the tray for drying and keep it inside rather than hand a wet piece over to carry."
   "Hamid explained that drying does not mean the clay has been fired or a promise of a finished tile." :pattern "ask ?thing about drying" :after #("check-clay"))
   (Beat "ask-block" "ask-block" jo.id
   "Jo runs a finger beside the raised lines on Hamid's block. Pressing those lines into soft clay makes matching pressed lines. The block belongs to Hamid; Jo may use it for a press or look at it for a drawing, then return it. It is not the cold fired tile."
   "Jo identified the raised block and the direction of the clay marks." :pattern "ask ?thing about the block" :after #("compare"))
   (Beat "ask-paper" "ask-paper" jo.id
   "Jo puts a blank sheet beside the block and points to the two raised lines. Hamid says Jo may look closely and draw them, but the paper will stay separate from the block. Jo has not drawn anything yet; looking at the lines is not the same as making the picture."
   "Jo checked the blank sheet and the block before drawing." :pattern "ask ?thing about the paper" :after #("compare"))
   (Beat "ask-owner" "ask-owner" hamid.id
   "Hamid owns the block and the cold fired sample. He is offering a use during this visit, not giving either away. Jo can keep the separate paper drawing if they make one. If Jo makes a soft clay piece instead, Hamid will take its tray inside and tell Jo where it is drying."
   "Hamid retained the block and sample while offering either material for the visit." :pattern "ask ?thing about the materials" :after #("compare"))
   (Beat "ask-line" "ask-line" jo.id
   "Jo points to the two raised lines on the block. Pressing makes lines in clay, while drawing makes pencil lines on paper. The same shape can be recorded without saying the two surfaces are the same."
   "Jo distinguished a pressed line in clay from a drawn line on paper." :pattern "ask ?thing about the lines" :after #("compare"))
   (Beat "ask-wait" "ask-wait" jo.id
   "Jo says taking paper today would be good, but so would making the clay and waiting for it to dry. Hamid will not choose for them. Jo can ask about either material before deciding, and either choice leaves Hamid's own block and cold tile with him."
   "Jo considered taking paper today or waiting for clay to dry." :pattern "ask ?thing about waiting" :after #("compare")))
 :rooms [street.id kiln.id table.id] :cast {hamid.id street.id jo.id street.id}
 :props {marker.id None block None cold None clay None paper None pencil None tray None note None}
 :local {block (Entity "feature" "Hamid's pattern block" #("block" "pattern block") "Hamid's block has raised lines for a soft clay press.") cold (Entity "feature" "Hamid's cold fired sample" #("cold sample" "tile") "Hamid's cool fired sample has a raised pattern for comparison.") clay (Entity "feature" "the soft clay piece" #("clay" "clay piece") "A separate not yet fired piece of clay for Jo's work.") paper (Entity "feature" "Jo's drawing paper" #("paper" "drawing") "A sheet for drawing the lines on Hamid's block.") pencil (Entity "feature" "the drawing pencil" #("pencil") "A separate pencil for drawing on paper.") tray (Entity "feature" "the separate drying tray" #("drying tray" "tray") "A tray Hamid can carry to the staff Cooling Table.") note (Entity "feature" "Jo's pattern note" #("note" "pattern note") "Jo's note names the method and its limits.")}
 :fixtures [marker.id block cold clay paper pencil tray note] :closed [kiln.id table.id] :open-holders {tray "on" cold "on"} :aliases {hamid.id #("hamid") jo.id #("jo")}
 :answers {"what did jo make" result-answer "how was the pattern made" method-answer "was the new clay fired" limit-answer} :village v))
(defclass HamidImpressions [story-type]
 (setv entities (| story-type.entities {"jo-pattern-copy" (Entity "item" "Jo's pattern copy" #("pattern copy" "jo's copy") "A separate copy Jo made by following the lines of their drawing. Jo permits you to show this copy to Nila and Mira; this says nothing about permission for Mira's own work.")})
       beats (+ story-type.beats #((Beat "received-pattern-copy" "receive-pattern-copy" jo.id
         "You ask Jo whether you may show their pattern elsewhere. Jo lays a fresh sheet over their own drawing, traces the two crossed lines, and lifts the new copy away. They write on it that you may show this separate copy to Nila and Mira, and give it to you to keep. Jo keeps the original drawing. Jo says their permission covers this copy only; it does not give anyone permission to show Mira's own work."
         "Jo made and gave you a separate copy, with permission to show it to Nila and Mira." :after #("check-paper-result") :reveal #(#("jo-pattern-copy" "pack")) :pattern "ask ?thing for a pattern copy")))
       answers (| story-type.answers {"what did jo permit for the copy" (fn [w] (if (in "received-pattern-copy" w.story) "Jo agreed the visitor may show Jo's separate pattern copy to Nila and Mira; this does not give permission for Mira's work." "Jo has not given the visitor a copy or permission to show it."))})))
(setv story-type HamidImpressions)
(setv entry-room street.id anchor-facts #("hamid-reed" "pear-tree-kiln" "pear-tree-kiln-cooling-table" "pear-tree-kiln-cooling-table-place-marker" "church-spinney" "jo-reed")
 walkthroughs {"finish-clay" #("ask hamid about the pattern" "ask jo about making a pattern" "check the cold sample with hamid" "check the soft clay with jo" "compare the two methods with hamid" "choose the clay with jo" "prepare the clay with jo" "press the pattern with jo" "check the clay result with hamid" "finish the clay pattern with hamid") "finish-paper" #("ask hamid about the pattern" "ask jo about making a pattern" "check the cold sample with hamid" "check the soft clay with jo" "compare the two methods with hamid" "choose the paper with jo" "prepare the paper with jo" "draw the pattern with jo" "check the paper result with hamid" "finish the paper pattern with jo")})
(setv optional-walkthroughs {"finish-clay" #("ask hamid about the pattern" "ask hamid about the kiln" "ask hamid about the cooling table" "ask jo about making a pattern" "check the cold sample with hamid" "ask jo about the cold tile" "check the soft clay with jo" "ask hamid about drying" "compare the two methods with hamid" "ask jo about the block" "ask jo about the paper" "ask hamid about the materials" "ask jo about the lines" "ask jo about waiting" "choose the clay with jo" "prepare the clay with jo" "press the pattern with jo" "check the clay result with hamid" "finish the clay pattern with hamid")})
(setv (get optional-walkthroughs "finish-paper") #("ask hamid about the pattern" "ask jo about making a pattern" "check the cold sample with hamid" "check the soft clay with jo" "compare the two methods with hamid" "choose the paper with jo" "prepare the paper with jo" "draw the pattern with jo" "check the paper result with hamid" "ask jo for a pattern copy" "finish the paper pattern with jo"))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
