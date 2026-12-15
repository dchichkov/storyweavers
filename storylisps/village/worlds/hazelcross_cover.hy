"A cover corner checked outside the bookbindery."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shop (village.fact "clock-lane-bookbindery") lena (village.fact "lena-vega")
      huw (village.fact "huw-lang") inez (village.fact "inez-vega") folder (village.fact "huw-lang-bone-folder")
      street (village.one shop.id "street") table "cover-work-table" cover "cover-paper-cover" book "cover-test-book"
      card "cover-test-card" strip "cover-paper-strip" mark "cover-corner-mark")
(assert (= (get shop.fields "access") "staff"))
(assert (shop.allowed? "manage" lena.id))
(assert (in huw.id (shop.targets "workers")))
(assert (= (folder.one "owner") huw.id))
(assert (folder.allowed? "lend" huw.id))
(assert (in lena.id (inez.targets "child")))
(setv entry-room street.id anchor-facts #("clock-lane-bookbindery" "lena-vega" "huw-lang" "inez-vega" "huw-lang-bone-folder" "hazel-crescent"))
(defn outcome [w]
 (cond (in "cut-finished" w.story) "Lena cut the paper edge at the checked mark; the cover fits the book, and the cut piece stays separate."
       (in "fold-finished" w.story) "Huw folded the extra edge inside the cover. The paper stays whole but has a new crease."
       True "The cover has not yet been fitted to the book."))
(defn corner-answer [w]
 (cond (in "used-jemal-guide" w.story) "Inez matched Jemal's corner guide to the paper and marked the meeting edges on the card. It checks that corner only."
       (in "compare-corner" w.story) "Inez checked one paper corner against the book's corner; the other corners have not all been checked."
       True "The group has not yet checked the paper corner."))
(setv story-type
 (connected-story "The Corner on the Cover" street.id
  "Outside Clock Lane Bookbindery on Hazel Crescent, Inez has a paper cover for a small book. One edge hangs past the book. Lena manages the staff workshop and has brought the book outside; Huw works there and offers to help. They can cut the extra paper or fold it inside. Inez wants the corner checked before either change."
  "Check one corner, choose a way to fit the edge, and keep the result honest about what was checked."
  {"cut-finished" #("cut-edge" "The extra paper was cut away.") "fold-finished" #("folded-edge" "The extra paper was folded inside.")}
  #((Beat "heard" "ask-cover" inez.id
      "Inez holds up the paper. ‘The cover reaches past the book here. I want it to fit, but I don't know if the corner is set straight.’ Lena says the shop is for staff, so she brought the book and a table outside. Huw offers his help without moving his own folding tool until asked."
      "Inez wants the corner checked before the cover changes." :pattern "ask ?thing about the cover")
    (Beat "test-edge" "test-edge" book
      "Inez lays the paper over the book and lines up two edges at one corner. The paper reaches past the far side. Huw asks her to lift and replace it, keeping the same corner as the start. She does and finds the same extra strip. Lena marks that strip on a separate card, not on the book."
      "The paper has extra width when aligned at the chosen corner." :after #("heard") :pattern "test the cover on ?thing")
    (Beat "compare-corner" "compare-corner" inez.id
      "Inez checks the meeting edges of the paper against the book at the chosen corner. They meet at the same corner when she holds them flat. Huw asks whether that proves every edge of the cover is square. ‘No,’ Inez says. ‘We checked this one corner.’ Lena writes that limit on the card."
      "Inez checked one corner against the book, not every corner." :after #("test-edge") :reveal #(#(mark card)) :pattern "compare the corner with ?thing")
    (Beat "ask-shop-detail" "ask-shop-detail" lena.id
      "Lena says she manages the bookbindery and Huw works there. The shop is for staff, so she brought the test book outside for Inez. The visitor can help at this table on the public street. Huw will take the book back inside when the group has finished."
      "Lena brought the book outside the staff workshop." :after #("compare-corner") :pattern "ask ?thing about the shop")
    (Beat "ask-tool-detail" "ask-tool-detail" huw.id
      "Huw shows the bone folder he uses to press a fold. It belongs to him. He can lend it, but today he offers to hold it while Inez watches the paper. She asks if her finger can show where she wants the fold. “Yes,” Huw says, “then move your hand before I press.”"
      "Huw keeps his own folder unless he agrees to lend it." :after #("compare-corner") :pattern "ask ?thing about the folder")
    (Beat "ask-corner-detail" "ask-corner-detail" inez.id
      "Inez points to the two edges that meet at the checked corner. “They match this corner of the book. That does not tell me about the far side.” Lena asks if she wants to check all four today. Inez says the near edge is the problem she wants to solve first; she will not call the whole cover checked."
      "Inez identified two meeting edges and the limit of this check." :after #("compare-corner") :pattern "ask ?thing about the corner")
    (Beat "ask-cut-detail" "ask-cut-detail" lena.id
      "Lena says a cut would leave a separate strip. It can be saved, but putting it beside the cover would not make the sheet whole again. Inez asks to see the mark before Lena cuts. Lena agrees and will hold the book away from the cutting place."
      "A cut removes a strip and cannot leave the sheet whole." :after #("compare-corner") :pattern "ask ?thing about cutting")
    (Beat "ask-fold-detail" "ask-fold-detail" huw.id
      "Huw folds a spare strip and opens it again. Inez can see a line where it bent. “The paper is still one piece,” she says, “but it is not quite flat as before.” Huw agrees. The spare test lets her see the cost before touching the actual cover."
      "A fold keeps one piece but leaves a crease." :after #("compare-corner") :pattern "ask ?thing about folding")
    (Beat "ask-words-detail" "ask-words-detail" inez.id
      "Inez turns the cover over to show the words near the edge. A folded edge must not hide them if she wants to read them. Lena offers to check from the other side while Inez holds the paper. They have not yet made the fold; they are finding what a good fit must leave visible."
      "Inez wants the inside words left visible." :after #("compare-corner") :pattern "ask ?thing about the inside words")
    (Beat "ask-place-detail" "ask-place-detail" lena.id
      "Lena clears the public path beside the outside table. Huw moves his bag away from the edge so Inez can reach the book without leaning over it. A neighbor can pass without walking through their work. The staff door remains closed; the lesson uses the materials Lena brought out."
      "The outside table leaves the public path and staff door clear." :after #("compare-corner") :pattern "ask ?thing about the table")
    (Beat "ask-slip-detail" "ask-slip-detail" huw.id
      "Huw shows Inez how the paper can move if one hand lifts while the other edge is being checked. She replaces it using the same starting corner. Lena says they can stop and line it up again before any cut or fold. A test is useful only if the group can act on what it finds."
      "The group can stop and line up the cover again before changing it." :after #("compare-corner") :pattern "ask ?thing what happens if it slips")
    (Beat "ask-book-detail" "ask-book-detail" lena.id
      "Lena brought a small test book outside with permission to use it for this fit. The paper cover can be moved without changing the book. Inez asks whether the same cover would fit every book. Lena says no; this check concerns this book and this edge. They keep the book away from the place where a cut might be made."
      "The fit is for this test book, not every book." :after #("compare-corner") :pattern "ask ?thing about the book")
    (Beat "ask-card-detail" "ask-card-detail" inez.id
      "Inez wants the card to say which corner they checked and what they did next. She does not want the words “cover checked” to suggest all four corners were measured. Huw writes “one corner” and leaves the method blank until she chooses. Lena reads it back to make sure they agree."
      "The card names one checked corner and leaves the method open." :after #("compare-corner") :pattern "ask ?thing what to write")
    (Beat "ask-trade-detail" "ask-trade-detail" inez.id
      "Inez likes the clean edge a cut could give, but the cut piece would be separate. A fold keeps the sheet whole, though the line stays and the folded part takes room inside. She asks for a little time before choosing. Lena and Huw wait rather than treating either preference as a mistake."
      "Inez is choosing between a separate cut piece and a lasting fold." :after #("compare-corner") :pattern "ask ?thing which change she wants")
    (Beat "choice" "ask-choice" inez.id
      "Inez can ask Lena to cut away the extra edge, leaving a separate piece, or ask Huw to fold it inside, keeping the paper whole with a crease. Huw says his own folder can help make a fold, but he will handle it unless he lends it. Lena will make a cut only after Inez agrees where it goes."
      "Inez can cut off the extra paper or keep it folded inside." :after #("test-edge") :pattern "ask ?thing about the two fits")
    (Beat "cut-choice" "choose-cut" inez.id
      "Inez chooses to cut the extra edge. Lena marks the cut on the loose paper, using the corner they checked as the start. Huw holds the book away from the cutting place. Inez checks that the line is outside the book edge and says Lena may cut. The removed paper cannot become one uncut sheet again."
      "Inez chose a cut and checked its mark before Lena acts." :after #("choice") :group "fit" :pattern "choose the cut with ?thing")
    (Beat "cut-test" "check-cut" lena.id
      "Lena checks the line once more against the same book edge. Inez notices the cover has slipped and helps line it up again. Huw keeps the book still while Lena moves the paper. They agree to cut only after the mark matches the edge they intended; one checked corner is not a check of the whole cover."
      "The group corrected a slip before cutting the paper." :after #("cut-choice") :pattern "check the cut with ?thing")
    (Beat "cut-finished" "cut-cover" lena.id
      "Lena cuts the marked strip from the paper cover. Inez places the remaining cover on the book; it no longer hangs past that edge. The cut strip is set beside the card, separate from the cover. Huw says the checked corner still needs the other corners considered before anyone calls the whole cover finished."
      "Lena cut off the extra strip; the checked edge fits the test book." :after #("cut-test") :reveal #(#(strip table) #(cover book)) :pattern "cut the cover with ?thing")
    (Beat "fold-choice" "choose-fold" inez.id
      "Inez chooses to keep the paper whole and fold the extra edge inside. Huw offers to use his own bone folder; the tool belongs to him and he will keep it in his hand. Lena holds the book steady. Inez agrees that the fold will leave a crease even if the cover is opened again."
      "Inez chose a whole cover with a lasting crease; Huw keeps his tool." :after #("choice") :group "fit" :pattern "choose the fold with ?thing")
    (Beat "fold-test" "check-fold" huw.id
      "Huw folds the extra edge inside along the checked book edge. Inez opens it once to see the crease, then lays it back. Lena asks whether the fold covers the words on the inside. Inez checks and moves the paper slightly before Huw presses the fold again. The other corners remain to be checked."
      "The group adjusted the fold so it leaves the inside words visible." :after #("fold-choice") :pattern "check the fold with ?thing")
    (Beat "fold-finished" "fold-cover" huw.id
      "Huw finishes the fold and keeps his bone folder. Inez puts the cover on the book; the extra edge stays inside and the paper remains in one piece. The crease remains when she lifts it. Lena keeps the card saying one corner was checked, so nobody mistakes this fit for a completed check of every corner."
      "The cover stays whole with a folded edge and a lasting crease." :after #("fold-test") :reveal #(#(cover book) #(card lena.id)) :pattern "finish the cover fold with ?thing"))
  :rooms [street.id] :cast {lena.id street.id huw.id street.id inez.id street.id}
  :props {table street.id cover table book table card table strip None mark None}
  :local {table (Entity "feature" "the cover table" #("table") "A clear table outside the staff bookbindery.") cover (Entity "item" "the paper cover" #("cover") "A cover with one edge beyond the book.") book (Entity "feature" "the test book" #("book") "A small book Lena brought out for the fit.") card (Entity "item" "the corner card" #("card") "A card for what was checked.") strip (Entity "item" "the cut paper strip" #("strip") "Paper cut from the cover if Inez chooses a cut.") mark (Entity "feature" "the corner mark" #("mark") "A mark showing the meeting edges of one corner.")}
  :fixtures [table cover book card strip mark] :open-holders {table "on" book "on" card "on"} :aliases {lena.id #("lena") huw.id #("huw") inez.id #("inez")}
  :answers {"how was the cover fitted" outcome "what was checked at the corner" corner-answer "where is the cover" (fn [w] (at-item w cover)) "where is the corner card" (fn [w] (at-item w card))} :village village))
(defclass CoverCorner [story-type]
 (setv import-views {#("gorsewell-jemal-corner" "jemal-corner-guide") (ItemView "borrowed-jemal-corner" (Entity "item" "Jemal's corner guide" #("corner guide" "guide") "A paper guide showing one checked corner and its two meeting edges."))}
       beats (+ story-type.beats #((Beat "used-jemal-guide" "use-jemal-guide" inez.id
         "You show Jemal's corner guide to Inez. She matches its two edges to the paper at the chosen corner. The edges meet the same way. Lena draws a mark on the corner card and writes ‘one corner checked with Jemal's guide’. Huw says this does not check the other corners or give a length. Inez gives you the guide back."
         "Inez used Jemal's guide to check one corner and Lena marked the card." :after #("test-edge") :carry #("borrowed-jemal-corner") :reveal #(#(mark card) #(card inez.id)) :pattern "show the corner guide to ?thing")))
       answers (| story-type.answers {"how did jemal's corner guide help" (fn [w] (if (in "used-jemal-guide" w.story) "Inez matched one corner to Jemal's guide and Lena marked the card; the other corners remain unchecked." "Inez has not used Jemal's corner guide."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "choice") (not (or (in "compare-corner" self.story) (in "used-jemal-guide" self.story))))
        "Compare the corner with Inez or show her Jemal's corner guide first.")))
 (defn toward-beat [self id]
  (if (and (= id "choice") (in "test-edge" self.story) (not (or (in "compare-corner" self.story) (in "used-jemal-guide" self.story))))
    (self.toward-beat (if (self.carried? "borrowed-jemal-corner") "used-jemal-guide" "compare-corner"))
    (.toward-beat (super) id))))
(setv story-type CoverCorner)
(setv walkthroughs {"cut-finished" #("ask inez about the cover" "test the cover on book" "compare the corner with inez" "ask inez about the two fits" "choose the cut with inez" "check the cut with lena" "cut the cover with lena")
 "fold-finished" #("ask inez about the cover" "test the cover on book" "compare the corner with inez" "ask inez about the two fits" "choose the fold with inez" "check the fold with huw" "finish the cover fold with huw")})
(setv optional-walkthroughs {"fold-finished" #("ask inez about the cover" "test the cover on book" "compare the corner with inez" "ask lena about the shop" "ask huw about the folder" "ask inez about the corner" "ask lena about cutting" "ask huw about folding" "ask inez about the inside words" "ask lena about the table" "ask huw what happens if it slips" "ask lena about the book" "ask inez what to write" "ask inez which change she wants" "ask inez about the two fits" "choose the fold with inez" "check the fold with huw" "finish the cover fold with huw")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
