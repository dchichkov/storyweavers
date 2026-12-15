"The Width After the Length"
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(import storylisps.village.worlds.birchfield-anwar-ruler-start [reading-strip-detail])
(setv village (Village) road (village.fact "kingfisher-way") home (village.fact "kingfisher-21-kingfisher-way") beni (village.fact "beni-saab") fia (village.fact "fia-saab") rami (village.fact "rami-saab") ruler (village.fact "beni-saab-pocket-ruler") board "beni-fit-board" panel "beni-fit-panel" narrow "beni-fit-narrow-box" wide "beni-fit-wide-box" wrap "beni-fit-wrap" length-mark "beni-fit-length" width-mark "beni-fit-width" box-note "beni-fit-box-note" wrap-note "beni-fit-wrap-note")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= beni.id (ruler.one "owner")))
(assert (= home.id (ruler.one "kept-at")))
(assert (ruler.allowed? "lend" beni.id))
(assert (in fia.id (beni.targets "child")))
(assert (in rami.id (beni.targets "child")))
(setv strip-here "beni-fit-noel-strip" panel-rest "beni-fit-panel-ruler-rest" box-rest "beni-fit-box-ruler-rest"
      first-tab "beni-fit-first-tab" last-tab "beni-fit-last-tab" local-note "beni-fit-two-end-note")
(defn fit-answer [w] (cond (in "finish-offset-board" w.story) "The panel is flat on the board for Rami's next check." (or (in "finish-wrap" w.story) (in "finish-offset-wrap" w.story)) "The panel is wrapped flat; the narrow box remains unused." (in "finish-box" w.story) "The panel is in the wider box; its length and width were checked." (in "measure-width" w.story) "The panel and narrow box match in length, but the panel is wider than the opening." (in "measure-length" w.story) "The panel and narrow box match in length; their widths have not yet been checked." True "The panel and box have not yet been measured."))
(defn ruler-answer [w] (cond (= (.get w.positions ruler.id) fia.id) "Fia has Beni's ruler on loan for the checks." (= (.get w.positions ruler.id) panel-rest) "Fia set Beni's ruler across the panel with two at the near edge." (= (.get w.positions ruler.id) box-rest) "Fia set Beni's ruler across the inside of the narrow box with two at the near edge." (in "ask-beni" w.story) "Beni has his ruler back after the loan." True "Beni has his pocket ruler and has not yet lent it."))
(defn result-answer [w] (cond (in "finish-offset-board" w.story) "Fia left the panel and both edge tabs on the board for Rami to show again." (in "finish-offset-wrap" w.story) "Fia wrapped the panel flat and kept the local width note with it." (in "finish-box" w.story) "Fia chose the wider box after checking both directions." (in "finish-wrap" w.story) "Fia chose a flat wrap rather than force the panel into the narrow box." True "Fia has not finished choosing how to keep the panel."))
(setv base (connected-story "The Width After the Length" road.id
 "Outside their home on Kingfisher Way, Fia wants to keep a flat practice panel for another day. A box looks long enough, but Rami asks whether that proves the panel will fit. Beni lends Fia his pocket ruler so she can check both directions before choosing a box or a flat wrap."
 "Measure the panel and opening in two directions, then choose how to keep the panel."
 {"finish-box" #("finish-box" "The panel fits in the wider box.") "finish-wrap" #("finish-wrap" "The panel is kept in a flat wrap.")}
 #(
 (Beat "ask-beni" "ask-beni" beni.id
 "Beni lends his pocket ruler to Fia outside the family home. ‘The practice panel is yours to put away,’ he says. ‘We can check the opening of this box before trying to put the panel inside.’ Rami points out that the panel and box look the same length. Fia says she wants to measure rather than force them together. Beni agrees and will leave the choice of storage to her."
 "Beni lends his ruler so Fia can check the panel and box opening." :pattern "ask ?thing about the ruler" :reveal #(#(ruler.id fia.id)))
 (Beat "ask-fia" "ask-fia" fia.id
 "Fia lays the flat practice panel beside the narrow box on a board. She wants to keep the panel whole for another day. Rami asks whether matching the long edges is enough. ‘Maybe, but I want to check the other direction too,’ Fia says. Beni offers a wider empty box and a flat wrap as other choices if the first box is not a good fit. There is no actual boat part here."
 "Fia wants to keep the practice panel whole and check both directions." :pattern "ask ?thing about the panel" :after #("ask-beni"))
 (Beat "measure-length" "measure-length" fia.id
 "Fia lines the start of the ruler with the end of the panel and reads its length. She then measures the inside length of the narrow box from the same kind of starting edge. Both are twelve units long. Rami says that sounds promising. Beni agrees about the length but asks what they have not measured. Fia points across the panel and says the width still needs a check."
 "The panel and narrow box opening both measure twelve units in length." :pattern "measure the length with ?thing" :after #("ask-fia") :reveal #(#(length-mark board)))
 (Beat "measure-width" "measure-width" fia.id
 "Fia turns the ruler across the panel: six units wide. She measures across the narrow box opening: five units. Rami looks at the matching length mark, then at the new width mark. ‘The length matched, but the opening is too narrow in the other direction,’ he says. Fia agrees not to bend or force the panel into it. Beni asks her to compare the other choices before choosing."
 "The panel is six units wide; the narrow box opening is five." :pattern "measure the width with ?thing" :after #("measure-length") :reveal #(#(width-mark board)))
 (Beat "ask-options" "ask-options" rami.id
 "Rami points to Beni's wider box and the flat wrap. The wider box can hold the panel if Fia checks both inside directions; the wrap can cover it without a box opening. Fia asks to try the wider box with the ruler first. Beni says the wrap stays available even if the box fits. Both plans keep the panel whole, but only the box puts it inside a box."
 "Fia can test a wider box or keep the panel flat in a wrap." :pattern "ask ?thing about the other choices" :after #("measure-width"))
 (Beat "test-wide" "test-wide" fia.id
 "Fia measures the wider box opening. Its inside length is twelve units and its width is seven. The twelve-by-six panel has room in both directions. She lowers the panel into the empty box without bending it, and leaves it there for a moment. Rami says a measured fit still needs a gentle actual test. Beni agrees. Fia will lift it out before choosing."
 "The wider opening measures twelve by seven; Fia gently tests the twelve-by-six panel." :pattern "test the wider box with ?thing" :after #("ask-options") :reveal #(#(panel wide)))
 (Beat "lift-panel" "lift-panel" fia.id
 "Fia lifts the panel from the wider box and lays it flat on the board beside the wrap. She says the trial showed that this empty box has room, but she has not committed the panel to it. Rami keeps both hands away while she chooses. Beni offers to hold the wrap if she wants it; either way the ruler goes back to him after the choice."
 "Fia lifts the panel out after the fit test and keeps both choices open." :pattern "lift the panel with ?thing" :after #("test-wide") :reveal #(#(panel board)))
 (Beat "choose-box" "choose-box" fia.id
 "Fia chooses the wider box. She puts the panel back inside without bending it and adds a note with the two directions checked. Rami closes the box only after Fia says the panel lies flat. Fia returns the borrowed ruler to Beni. The narrow box stays empty, and the wrap remains available for another job."
 "Fia keeps the panel in the wider box and returns Beni's ruler." :pattern "choose the wider box with ?thing" :after #("lift-panel") :group "choice" :reveal #(#(panel wide) #(box-note board) #(ruler.id beni.id)))
 (Beat "choose-wrap" "choose-wrap" fia.id
 "Fia chooses the flat wrap. She moves the panel from the board to the wrap and folds the wrap around it without bending the panel. Rami adds a note that the narrow box was too narrow and the panel is kept flat. Fia returns the borrowed ruler to Beni. Both boxes remain empty for another use."
 "Fia keeps the panel flat in the wrap and returns Beni's ruler." :pattern "choose the flat wrap with ?thing" :after #("lift-panel") :group "choice" :reveal #(#(panel wrap) #(wrap-note board) #(ruler.id beni.id)))
 (Beat "finish-box" "finish-box" rami.id
 "Rami reads the box note: the panel measured twelve by six, and the wider opening measured twelve by seven. Fia points to the panel lying flat in that box. Beni has his ruler back. Rami says a matching length alone did not prove the first box would fit; the width check changed their plan. The narrow box remains empty and the wrap stays on the board."
 "The panel is flat in the wider box; the narrow box is unused." :pattern "finish the box plan with ?thing" :after #("choose-box") :group "ending")
 (Beat "finish-wrap" "finish-wrap" rami.id
 "Rami reads the wrap note and points to the panel kept flat inside. Fia says the wider box did fit, but she preferred the wrap for this task. Beni has his ruler back. Rami says the width check showed why the first box was not a fit; it did not force Fia to use the second box. Both boxes remain empty for another job."
 "The panel is flat in the wrap; both boxes remain empty." :pattern "finish the wrap plan with ?thing" :after #("choose-wrap") :group "ending")
 (Beat "ask-home" "ask-home" beni.id
 "You ask whether another box is inside the home. Beni says the family home is private and he has already brought the two empty boxes and wrap outside. He owns the ruler and has lent it to Fia for these checks. Rami can watch and ask questions, while Fia handles the panel. They can complete the comparison on the board without entering the house."
 "Beni lends his ruler outside while the family home stays private." :pattern "ask ?thing about the home" :after #("ask-beni"))
 (Beat "ask-inside" "ask-inside" beni.id
 "Beni asks Fia to measure the inside of each box opening, not the outside wall. A thick edge can make the outside look larger than the space available to the panel. Fia points to the two inner edges where the ruler will start and end. Rami agrees to watch that placement before reading the number. They have not yet changed the panel or put it in either box."
 "Fia will measure the space inside the box opening, not its outside wall." :pattern "ask ?thing about the opening" :after #("ask-fia"))
 (Beat "ask-turn" "ask-turn" rami.id
 "Rami asks whether turning the panel will make it fit the narrow box. Fia turns a paper outline on the board: the twelve-unit side would then face the five-unit width of the opening, so it still cannot fit flat. Beni says turning is worth trying, but they should check both directions rather than assume it fixes the problem. The actual panel stays whole and outside the narrow box."
 "Turning the outline does not make the twelve-by-six panel fit a twelve-by-five opening." :pattern "ask ?thing about turning the panel" :after #("measure-width"))
 (Beat "ask-start" "ask-start" fia.id
 "Fia places the start of the ruler at the end of the panel, not beyond it. Beni asks her to keep the ruler straight along the edge while she reads the other end. Rami watches where the measurement begins. Fia then uses the inside edge of the box opening as its start. They agree that a number is useful only if everyone knows which space and direction was measured."
 "Fia identifies the start and end of each length check." :pattern "ask ?thing about starting the measure" :after #("ask-fia"))
 (Beat "ask-length" "ask-length" rami.id
 "Rami points to the twelve-unit length mark. He says the panel and the narrow opening match in that direction. Fia asks whether he can now say the panel fits. Rami looks across the panel and says no: the other direction has not been measured. Beni thanks him for keeping the checked result and the unanswered question separate."
 "The length matches, but the width is still an open question." :pattern "ask ?thing about the length" :after #("measure-length"))
 (Beat "ask-width" "ask-width" beni.id
 "Beni points to the two width readings: six for the panel, five for the narrow opening. Fia can see the difference on the card as well as on the ruler. Rami asks whether the panel can be squeezed through. Fia says she wants it whole and flat, so she will not use force. Beni says the narrower opening is a reason to find another storage choice."
 "The one-unit width difference rules out forcing the panel into the narrow opening." :pattern "ask ?thing about the width" :after #("measure-width"))
 (Beat "ask-wide" "ask-wide" rami.id
 "Rami looks at the wider box before the trial. It looks wide, but he asks Fia to check both inside directions rather than guess. Fia agrees: twelve units of inside length and seven of inside width will be enough for the twelve-by-six panel if the measurements hold. Beni says to lower the panel gently for a real fit test and stop if it catches."
 "The wider box must be checked in both directions and tried gently." :pattern "ask ?thing about the wider box" :after #("ask-options"))
 (Beat "ask-record" "ask-record" beni.id
 "Beni asks Fia what the note should say. If she chooses the box, she can record the two checked sizes and where the panel is. If she chooses the wrap, she can record that the narrow box was too narrow and the panel is flat in the wrap. Rami asks to read the note afterward. Fia agrees and keeps the ruler until the choice is made."
 "The result note will name the chosen place and the check that matters." :pattern "ask ?thing about the note" :after #("lift-panel"))
 (Beat "ask-wrap" "ask-wrap" fia.id
 "Fia spreads the flat wrap on the board and checks that the panel can lie on it without bending. She asks Rami to hold one edge while she folds the wrap, if she chooses that plan. Rami agrees. Beni says the wrap need not be used simply because it is available; the wider box is still a real option after the test."
 "The wrap can cover the panel flat and remains an alternative to the box." :pattern "ask ?thing about the wrap" :after #("ask-options")))
 :rooms [road.id] :cast {beni.id road.id fia.id road.id rami.id road.id} :props {ruler.id beni.id board road.id panel board narrow board wide board wrap board length-mark None width-mark None box-note None wrap-note None}
 :local {board (Entity "feature" "fit board" #("board") "A board for the panel, boxes, and measurement notes.") panel (Entity "item" "practice panel" #("panel") "A flat twelve-by-six practice panel, not a boat part.") narrow (Entity "feature" "narrow box" #("narrow box") "An empty box with a twelve-by-five opening.") wide (Entity "feature" "wider box" #("wider box") "An empty box with a twelve-by-seven opening.") wrap (Entity "feature" "flat wrap" #("wrap") "A wrap that can cover the practice panel without bending it.") length-mark (Entity "item" "length check" #("length check") "The panel and narrow opening are both twelve units long.") width-mark (Entity "item" "width check" #("width check") "The panel is six units wide; the narrow opening is five.") box-note (Entity "item" "box plan note" #("note") "The twelve-by-six panel is flat in the twelve-by-seven box.") wrap-note (Entity "item" "wrap plan note" #("note") "The narrow opening was five units wide; the panel is kept flat in the wrap.")}
 :fixtures [board panel narrow wide wrap length-mark width-mark box-note wrap-note] :open-holders {board "on" narrow "in" wide "in" wrap "in"} :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami") ruler.id #("ruler")}
 :answers {"fit" fit-answer "ruler" ruler-answer "result" result-answer} :village village))
(defn two-ends [w]
 (cond (in "finish-offset-board" w.story) "Rami checked both ends. The panel and its two tabs stay on the board; Beni has his ruler back."
       (in "finish-offset-wrap" w.story) "Rami checked both ends. The panel is in the wrap with a note of the readings; the tabs are on the board."
       (in "measure-offset-box" w.story) "Rami checked both ends. The panel reads two to eight across, and the narrow box reads two to seven inside."
       (in "measure-offset-panel" w.story) "Rami saw both ends on the panel. Eight less two gives six. The narrow opening still needs its own check from two."
       (in "use-reading-strip" w.story) "Noel's strip is on the board. Fia and Rami can check both ends of each width with the ruler set back."
       True "Fia and Rami have yet to use Noel's reading strip."))
(defclass TwoEnds [base]
 (setv import-views {#("birchfield-anwar-ruler-start" "anwar-reading-strip")
                     (ItemView strip-here (Entity "item" "Noel's reading strip" #("reading strip") reading-strip-detail))}
       entities (| base.entities
                   {panel-rest (Entity "feature" "ruler place across the panel" #("panel ruler place") "The ruler starts at two on the near edge of the panel and reaches eight at the far edge.")
                    box-rest (Entity "feature" "ruler place across the narrow opening" #("box ruler place") "The ruler reads two and seven at the inside edges.")
                    first-tab (Entity "feature" "first edge tab" #("first edge tab") "Fia's loose tab for one edge of the panel.")
                    last-tab (Entity "feature" "far edge tab" #("far edge tab") "Fia's loose tab for the other edge.")
                    local-note (Entity "feature" "Fia's width note" #("width note") "PANEL 2 TO 8: WIDTH 6. INSIDE NARROW BOX 2 TO 7: WIDTH 5.")})
       starting-positions (| base.starting-positions {panel-rest None box-rest None first-tab None last-tab None local-note None})
       open-holders (| base.open-holders {panel "on" panel-rest "on" box-rest "on"})
       answers (| base.answers {"what did the two ends show" two-ends})
       linked-outcomes {"story" {"finish-offset-board" #("panel-ready-for-a-second-reader" "Fia leaves the marked panel for Rami to show again.")
                                 "finish-offset-wrap" #("width-note-with-the-wrap" "Fia keeps the panel flat in its wrap with the checked note.")}}
       beats (+ base.beats #(
        (Beat "use-reading-strip" "use-reading-strip" fia.id
         "Fia takes Noel's strip and sets it on the board. Rami reads two, eight and six. ‘Why three numbers for one width?’ he asks. Fia offers to show him the same way of reading both ends before putting the panel away. The strip stays beside the panel."
         "Fia accepted Noel's strip for a check of both ends." :after #("lift-panel") :carry #(strip-here) :group "choice"
         :pattern "read the two ends strip with ?thing" :reveal #(#(strip-here board)))
        (Beat "measure-offset-panel" "measure-offset-panel" fia.id
         "Fia lays Beni's ruler across her panel so two meets the near edge. She puts a loose tab at each panel edge. Rami sees eight at the far tab. Fia points back to two. ‘Eight less two gives the width,’ she says. Rami follows the six units between the tabs with his finger."
         "Fia placed the ruler across the panel and Rami read both edges." :after #("use-reading-strip")
         :pattern "check both panel edges with ?thing"
         :reveal #(#(panel-rest panel) #(ruler.id panel-rest) #(first-tab panel) #(last-tab panel)))
        (Beat "measure-offset-box" "measure-offset-box" fia.id
         "Fia moves the same ruler to the inside edges of the narrow box. The ends read two and seven, giving five units inside. Rami writes both checked widths on a new note for this panel and box. He asks whether Fia will leave the panel where he can show the check again or put it away with the note."
         "Fia measured the narrow opening from two to seven. Rami recorded both widths." :after #("measure-offset-panel")
         :pattern "check both inside edges with ?thing" :reveal #(#(box-rest narrow) #(ruler.id box-rest) #(local-note board)))
        (Beat "finish-offset-board" "finish-offset-board" fia.id
         "‘Keep it out for one more reader,’ says Fia. She leaves the panel on the board with both loose tabs, and leaves the note beside it. Rami takes Noel's strip for his next showing. Fia lifts the ruler from the box and returns it to Beni."
         "Fia left both tabs on the panel for Rami to show again." :after #("measure-offset-box") :group "offset-ending"
         :pattern "leave the panel for another reader with ?thing" :reveal #(#(strip-here rami.id) #(ruler.id beni.id)))
        (Beat "finish-offset-wrap" "finish-offset-wrap" fia.id
         "‘I want it flat and covered while I wait,’ says Fia. She takes off both loose tabs, folds the wrap around the panel and slips the width note alongside it. Rami takes Noel's strip, and Fia returns Beni's ruler. The tabs stay apart on the board for another check."
         "Fia wrapped the panel with the local width note." :after #("measure-offset-box") :group "offset-ending"
         :pattern "wrap the panel with the width note with ?thing"
         :reveal #(#(first-tab board) #(last-tab board) #(panel wrap) #(local-note wrap) #(strip-here rami.id) #(ruler.id beni.id))))))
 (defn take [self item]
  (when (and (= item strip-here) (= (.get self.positions item) board))
   (raise (RuleError "Fia is using Noel's strip for the check.")))
  (.take (super) item))
 (defn play-beat [self beat]
  (.play-beat (super)
    (if (and (= beat.id "ask-length") (in "measure-width" self.story))
        (beat._replace :reply "Rami recalls that both lengths were twelve. Fia later checked six across the panel and five inside the narrow box.")
        beat))))
(setv story-type TwoEnds)
(setv entry-room road.id anchor-facts #("kingfisher-way" "kingfisher-21-kingfisher-way" "beni-saab" "fia-saab" "rami-saab" "beni-saab-pocket-ruler") walkthroughs {"finish-box" #("ask beni about the ruler" "ask fia about the panel" "measure the length with fia" "measure the width with fia" "ask rami about the other choices" "test the wider box with fia" "lift the panel with fia" "choose the wider box with fia" "finish the box plan with rami") "finish-wrap" #("ask beni about the ruler" "ask fia about the panel" "measure the length with fia" "measure the width with fia" "ask rami about the other choices" "test the wider box with fia" "lift the panel with fia" "ask beni about the note" "choose the flat wrap with fia" "finish the wrap plan with rami")})
(setv optional-walkthroughs {"finish-wrap" #("ask beni about the ruler" "ask beni about the home" "ask fia about the panel" "ask beni about the opening" "ask fia about starting the measure" "measure the length with fia" "ask rami about the length" "measure the width with fia" "ask beni about the width" "ask rami about turning the panel" "ask rami about the other choices" "ask fia about the wrap" "ask rami about the wider box" "test the wider box with fia" "lift the panel with fia" "ask beni about the note" "choose the flat wrap with fia" "finish the wrap plan with rami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
