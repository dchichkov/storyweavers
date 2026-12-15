"A Page for Two Hands"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) book (village.fact "lise-clay-notebook") lise (village.one book.id "owner") home (village.one lise.id "home") acorn (village.one home.id "street") sid (village.fact "sid-clay") page "lise-practice-page" sample "lise-practice-piece")
(assert (= (get (village.initial-placement book.id) 0) home.id))
(assert (in sid.id (lise.targets "housemate")))
(defn result-answer [w] (cond (in "finish-draw" w.story) "Lise kept a drawing in her notebook and gave Sid the practice piece." (in "finish-piece" w.story) "Lise kept the practice piece and gave Sid the drawing." True "Lise and Sid have not decided who will keep the drawing and piece."))
(defn evidence-answer [w] (if (in "compare" w.story) "Lise and Sid compared the drawing with the piece before choosing." "The drawing and piece have not yet been compared."))
(defn owner-answer [w] "Lise owns the notebook; the group asked before writing in it.")
(setv story-type
 (connected-story "A Page for Two Hands" acorn.id
 "Lise has brought her notebook outside on Acorn Row. Sid wants to remember a shape they made together, but Lise needs a record too. There is one loose practice piece and one drawing. They can each keep one, if both agree which is useful."
 "Compare the drawing and piece, then agree who will keep each."
 {"finish-draw" #("finish-draw" "Lise keeps the drawing and Sid takes the piece.") "finish-piece" #("finish-piece" "Lise keeps the piece and Sid takes the drawing.")}
 #((Beat "ask-lise" "ask-lise" lise.id
    "Lise opens her notebook to a clear page. ‘I use this book to record my work,’ she says. ‘Sid and I want to remember the same shape, but I do not want to give away the book. We can make a drawing for one of us and leave the loose piece for the other.’ She asks Sid before marking the page."
    "Lise offered a drawing while retaining her notebook." :pattern "ask ?thing about the notebook")
   (Beat "ask-sid" "ask-sid" sid.id
    "Sid holds the little piece up by its edge. ‘I can feel where the two sides meet, but a drawing is easier to carry flat,’ Sid says. Lise asks whether the drawing needs to show the end as well as the side. Sid turns the piece over and agrees: one view alone would hide the edge they both want to remember."
    "Sid wants to remember the edge and considers both a flat drawing and the piece." :pattern "ask ?thing about the shape" :after #("ask-lise"))
   (Beat "draw" "draw" lise.id
    "Lise draws the side on a loose page, then turns the piece and draws its end beside it. Sid points at the place where the sides meet. Lise adds a short line to show which edge Sid means. She keeps the page loose rather than tearing a page from her notebook."
    "Lise drew two views on a loose page after Sid identified the edge." :pattern "draw the shape with ?thing" :after #("ask-sid") :reveal #(#(page acorn.id) #(sample acorn.id)))
   (Beat "compare" "compare" sid.id
    "Sid sets the piece beside the drawing. The side view shows its length; the end view shows the meeting edge. Lise turns the actual piece in her hand and finds the same edge by touch. The drawing records two views, while the piece can be turned and felt. Neither tells them every use the shape might have."
    "Sid and Lise compared two views with the actual piece." :pattern "compare the two views with ?thing" :after #("draw"))
   (Beat "try-piece" "try-piece" sid.id
    "Sid closes their eyes and runs a finger along the practice piece. At the meeting edge the finger changes direction. Lise asks Sid to turn the piece over and find the same edge from the other side. Sid does so, then asks Lise to try. She finds it too, but has to hold the piece in her hand; the two marks on paper do not move with her fingers. The piece gives useful touch and takes up space."
    "Sid and Lise found the meeting edge by touch on both sides of the piece." :pattern "try the piece by touch with ?thing" :after #("compare"))
   (Beat "try-page" "try-page" lise.id
    "Lise covers the practice piece and gives Sid the drawing. Sid follows the side view and then the end view, but points to the wrong edge on the end. ‘The two views need a way to show which way the piece has turned,’ Sid says. Lise places the actual piece beside them and asks which end Sid can see. Together they add a small matching mark to both views."
    "Sid found an unclear edge in the two views, and Lise added matching marks." :pattern "try the drawing with ?thing" :after #("try-piece"))
   (Beat "test-page" "test-page" sid.id
    "Sid covers the piece again and uses the marks to follow the drawing from side to end. This time Sid points to the edge they intended. Lise uncovers the piece and checks: the end and side match. The marks make the flat record clearer, although the page still cannot be turned and felt like the piece. Both records now carry enough information for the choice."
    "Sid checked the revised drawing against the piece and identified the intended edge." :pattern "test the marks with ?thing" :after #("try-page"))
   (Beat "ask-first" "ask-first" sid.id
    "You ask why Sid tried the piece with eyes closed. ‘The page and the piece both show an edge, but only one lets me follow it with my hand,’ Sid says. Lise adds that sight is useful too: the two views can be compared without turning a piece over. They do not decide which way is better for everyone. Their own needs will determine who takes which record today."
    "Sid used touch to learn something the flat drawing could not give." :pattern "ask ?thing about the touch test" :after #("try-piece"))
   (Beat "ask-mark" "ask-mark" lise.id
    "Lise points to the matching mark on each view. ‘This end of the side is the same end shown here,’ she says. Sid asks whether the mark is part of the piece. Lise says no: it is a sign on the drawing to help a reader connect the views. She has not changed the practice piece, and another drawing might need a different sign."
    "Lise explained that the matching marks connect the views without changing the piece." :pattern "ask ?thing about the marks" :after #("test-page"))
   (Beat "ask-cover" "ask-cover" sid.id
    "Sid covers the end view and tries to describe the piece from the side alone. The length is clear, but the meeting edge could face more than one way. When the end view is uncovered, Sid can match it with the mark. ‘I thought one view was enough until I had to tell you which edge,’ Sid says. The second view answers this particular question, not every question about the piece."
    "Sid found that the side view alone did not establish which way the meeting edge faced." :pattern "ask ?thing about one view" :after #("test-page"))
   (Beat "ask-book" "ask-book" lise.id
    "You ask Lise what else is in her notebook. She closes it over the other pages and says they are her work records. She is happy to show the new drawing but has not offered the whole book for reading or taking. Sid agrees and asks before touching the loose page. Lise opens the notebook again only far enough to show the blank place where a drawing could be kept."
    "Lise offered the new drawing while keeping the rest of her notebook private." :pattern "ask ?thing about the other pages" :after #("test-page"))
   (Beat "ask-carry" "ask-carry" sid.id
    "Sid tries holding the loose page flat against the notebook, then lifts the piece. The page takes little room but needs to stay dry enough to read. The piece can be held without looking at the drawing but could press a mark into paper if shut inside the book. Lise agrees that neither record should be placed on top of the other without asking its keeper."
    "Sid compared carrying the flat page with carrying the thicker piece." :pattern "ask ?thing about carrying the records" :after #("test-page"))
   (Beat "ask-again" "ask-again" lise.id
    "Lise invites Sid to name the edge once more without touching the piece. Sid follows the marks between the two views and points. Lise turns the piece the same way and confirms the choice. They have repeated the check with the revised page; they have not measured the piece or promised that another piece will fit the same place."
    "Lise and Sid repeated the check without claiming a measurement." :pattern "ask ?thing to check again" :after #("test-page"))
   (Beat "ask-trade" "ask-trade" sid.id
    "Sid suggests a trade of records later if a different question comes up. Lise agrees that either can ask, but says giving one away today does not mean the other person must give up it on demand. Sid accepts that the keeper should have time to use their own record. The agreement works with either ending: one person keeps the drawing and the other the piece."
    "Sid and Lise agree to ask before any later trade." :pattern "ask ?thing about a later trade" :after #("test-page"))
   (Beat "ask-fit" "ask-fit" lise.id
    "Lise sets the loose page beside her notebook and checks that the drawing fits without a fold through either view. It does. Sid points out that the practice piece would keep the book from closing flat. Lise says she can keep the piece separately if that is what they choose. This check shows what each option needs; it does not choose for them."
    "The loose drawing fits flat in the notebook; the piece needs a separate place." :pattern "ask ?thing about the fit" :after #("test-page"))
   (Beat "ask-dry" "ask-dry" sid.id
    "You ask how the drawing will stay readable if Sid carries it. Sid places the loose page between two dry pieces of paper and shows Lise that the matching marks remain visible when the page is opened. Lise points to the turn in the paper: it is beside the drawing, not through either view. They can protect the page without changing what it records. If Lise keeps it instead, she can put the page flat in her notebook."
    "Sid found a way to carry the drawing with both views intact." :pattern "ask ?thing about keeping the page dry" :after #("test-page"))
   (Beat "ask-result" "ask-result" sid.id
    "Sid names the two possible plans aloud. Lise can keep the drawing in her notebook while Sid keeps the piece, or Sid can carry the drawing while Lise keeps the piece. Both include Lise keeping her own notebook. Lise agrees and asks you to state the chosen plan to the person receiving the drawing, so the handoff is clear."
    "Sid stated both possible plans and confirmed that Lise keeps her notebook." :pattern "ask ?thing about the two plans" :after #("ask-need"))
   (Beat "ask-need" "ask-need" lise.id
    "Lise says the notebook can keep a flat page with her other records. The piece would let her check the shape by touch, but it cannot sit flat inside the book. Sid says either record could be useful, and asks that they decide together rather than assume who needs the object most."
    "The page fits Lise's notebook; the piece can be checked by touch." :pattern "ask ?thing about keeping a record" :after #("test-page"))
   (Beat "choose-draw" "choose-draw" lise.id
    "Lise offers Sid the piece and places the drawing inside her notebook. Sid turns the piece once more and agrees to keep it. Lise can open the book to the two views, while Sid can feel the edge. They agree to ask each other if either needs the other record later."
    "Lise put the drawing in her notebook and offered Sid the piece." :pattern "choose the drawing for ?thing" :after #("ask-need") :group "plan" :reveal #(#(page book.id) #(sample sid.id)))
   (Beat "finish-draw" "finish-draw" sid.id
    "Sid points to the edge on the piece, and Lise finds the same line in her notebook. They have checked their two records against each other before they leave. Sid takes the piece; Lise closes the notebook with the drawing inside."
    "Sid keeps the piece and Lise keeps the drawing in her notebook." :pattern "finish the drawing plan with ?thing" :after #("choose-draw") :group "ending")
   (Beat "choose-piece" "choose-piece" sid.id
    "Sid asks to take the flat drawing. Lise agrees and keeps the piece so she can turn it in her hands. Sid folds the loose page beside the two views, leaving both visible when it is opened. Lise keeps her notebook and can make another note about the piece later."
    "Sid took the drawing and Lise kept the practice piece." :pattern "give the drawing to ?thing" :after #("ask-need") :group "plan" :reveal #(#(page sid.id) #(sample lise.id)))
   (Beat "finish-piece" "finish-piece" lise.id
    "Lise turns the piece and Sid points to the matching end view. They have checked the two records against each other before they leave. Lise keeps the piece and her notebook; Sid takes the loose drawing. They agree to ask before they trade them again."
    "Lise keeps the piece and Sid keeps the drawing." :pattern "finish the piece plan with ?thing" :after #("choose-piece") :group "ending")
   (Beat "ask-page" "ask-page" lise.id
    "You ask why Lise did not write over an old note. ‘I may need that record again,’ she says. She shows you the clear page she brought outside and keeps her notebook open to a separate blank place. Sid agrees that an old note should not disappear just to make room for this one."
    "Lise used a loose page and preserved her old notes." :pattern "ask ?thing about the loose page" :after #("draw")))
 :rooms [acorn.id home.id] :cast {lise.id acorn.id sid.id acorn.id}
 :props {book.id acorn.id page None sample None}
 :local {page (Entity "item" "the loose drawing" #("drawing" "page") "Two views of the practice piece.") sample (Entity "item" "the practice piece" #("piece") "A loose piece with an edge that can be felt.")}
 :fixtures [book.id page sample] :closed [home.id] :aliases {lise.id #("lise") sid.id #("sid")}
 :answers {"who keeps the records" result-answer "what did they compare" evidence-answer "who owns the notebook" owner-answer} :village village))
(setv entry-room acorn.id anchor-facts #("lise-clay-notebook" "lise-clay" "sid-clay" "acorn-row" "maplefold-25-acorn-row")
 walkthroughs {"finish-draw" #("ask lise about the notebook" "ask sid about the shape" "draw the shape with lise" "compare the two views with sid" "try the piece by touch with sid" "try the drawing with lise" "test the marks with sid" "ask lise about keeping a record" "choose the drawing for lise" "finish the drawing plan with sid") "finish-piece" #("ask lise about the notebook" "ask sid about the shape" "draw the shape with lise" "compare the two views with sid" "try the piece by touch with sid" "try the drawing with lise" "test the marks with sid" "ask lise about keeping a record" "give the drawing to sid" "finish the piece plan with lise")})
(setv optional-walkthroughs {"finish-draw" #("ask lise about the notebook" "ask sid about the shape" "draw the shape with lise" "ask lise about the loose page" "compare the two views with sid" "try the piece by touch with sid" "ask sid about the touch test" "try the drawing with lise" "test the marks with sid" "ask lise about the marks" "ask sid about one view" "ask lise about the other pages" "ask sid about carrying the records" "ask sid about keeping the page dry" "ask lise to check again" "ask sid about a later trade" "ask lise about the fit" "ask lise about keeping a record" "ask sid about the two plans" "choose the drawing for lise" "finish the drawing plan with sid")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
