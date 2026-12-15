"Where the Six Units Begin"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv reading-strip "anwar-reading-strip"
      reading-strip-detail "LIME FOLD. NEAR 2; FAR 8; DIFFERENCE 6. ZERO AT NEAR; FAR 6. Noel copied the readings for Fia.")
(setv v (Village) ruler (v.fact "anwar-hess-pocket-ruler") anwar (v.one ruler.id "owner") home (v.one ruler.id "kept-at") road (v.one home.id "street") naji (v.fact "naji-hess") noel (v.fact "noel-kim") table "anwar-start-table" board "anwar-start-board" near "anwar-start-near" far "anwar-start-far" shifted "anwar-start-shifted" aligned "anwar-start-aligned" zero "anwar-start-zero" two "anwar-start-two" six "anwar-start-six" eight "anwar-start-eight" tab "anwar-start-tab" note "anwar-start-card")
(assert (= "family" (get home.fields "access"))) (assert (= #(home.id "hook") (v.initial-placement ruler.id))) (assert (ruler.allowed? "shift" anwar.id)) (assert (not (ruler.allowed? "take" naji.id))) (assert (in naji.id (anwar.targets "child"))) (assert (in noel.id (anwar.targets "neighbor")))
(defn result-answer [w] (cond (in "read-aligned" w.story) "The same marked section is six units: first read from 2 to 8, then from 0 to 6." (in "check-near" w.story) "With near at 2 and far at 8, the difference is six units; the zero-aligned check remains." (in "read-far" w.story) "Noel read 8 at the far mark, then noticed the near mark is at 2; the difference has not yet been checked." (in "place-shifted" w.story) "The near mark is at 2 and the far mark at 8; the section length has not yet been checked." True "The marked section has not yet been measured."))
(defn ruler-answer [w] (cond (= (.get w.positions ruler.id) anwar.id) "Anwar holds his own pocket ruler." (= (.get w.positions ruler.id) shifted) "Anwar's ruler is in the shifted position: near at 2 and far at 8." (= (.get w.positions ruler.id) aligned) "Anwar's ruler is aligned with zero at the near mark." True "Anwar's ruler is at his family home."))
(defn tab-answer [w] (cond (= (.get w.positions tab) near) "The removable tab is at the board's near mark." (= (.get w.positions tab) table) "The removable tab is on the public table." True "The removable tab has not been set out."))
(defn card-answer [w] (cond (in "write-card" w.story) "The card says NEAR 2; FAR 8; DIFFERENCE 6 and ZERO AT NEAR; FAR 6." (in "prepare" w.story) "The result card is blank." True "The result card has not been set out."))
(setv base (connected-story "Where the Six Units Begin" road.id
 "Anwar, Naji and Noel measure one marked section of a board with Anwar's pocket ruler. Noel first reads the far mark without allowing for the near reading. The group checks both ends, moves the ruler to put zero at the same start, and agrees how to help the next reader."
 "Compare the two ruler positions and record or mark the start of the same checked section."
 {"finish-tab" #("finish-tab" "A removable tab marks the near end for the next reader.") "finish-card" #("finish-card" "Noel keeps a card explaining both readings.")}
 #(
 (Beat "ask-anwar" "ask-anwar" anwar.id
  "Anwar has a small pocket ruler of his own, normally kept on a hook at his family home. He offers to measure a marked section on a practice board with Naji and Noel. He will handle the ruler himself and has not lent it to the visitor. The board is a separate practice object, not a measurement of a person."
  "Anwar has a small pocket ruler of his own, normally kept on a hook at his family home." :pattern "ask ?thing about his ruler")
 (Beat "ask-naji" "ask-naji" naji.id
  "Naji points to two marks on the same edge of the practice board. He wants the distance between them, not the distance from the end of the table to the farther mark. He asks Anwar to keep both marks visible while they compare their readings. Noel offers to write the answer only after the group agrees where it starts."
  "Naji points to two marks on the same edge of the practice board." :pattern "ask ?thing about the section" :after #("ask-anwar"))
 (Beat "ask-noel" "ask-noel" noel.id
  "Noel says he once read a number at a far mark and forgot to check what was at the near mark. He will watch the two ends of this section while Anwar places the ruler. A number on its own does not say which stretch was measured, so he wants the group to name both ends."
  "Noel says he once read a number at a far mark and forgot to check what was at the near mark." :pattern "ask ?thing about the reading" :after #("ask-naji"))
 (Beat "prepare" "prepare" anwar.id
  "Anwar brings his own ruler from its home hook to a public table on Lime Fold. Naji lays down the actual practice board with separate near and far marks. Noel sets out a blank result card and a small removable starting tab. The ruler is still in Anwar’s hand, and no measurement has been read."
  "Anwar brings his own ruler from its home hook to a public table on Lime Fold." :pattern "set out the ruler and board with ?thing" :after #("ask-noel") :reveal #(#(table road.id) #(board table) #(near board) #(far board) #(shifted table) #(aligned table) #(tab table) #(note table) #(ruler.id anwar.id) #(zero ruler.id) #(two ruler.id) #(six ruler.id) #(eight ruler.id)))
 (Beat "place-shifted" "place-shifted" anwar.id
  "Anwar places his ruler so its zero is two equal units before the board’s near mark. The near mark lies at 2 on the ruler and the far mark lies at 8. Naji points to both actual board marks while Noel looks at the far reading. The ruler is in the shifted position; they have not yet agreed on the section length."
  "Anwar places his ruler so its zero is two equal units before the board’s near mark." :pattern "place the ruler before the near mark with ?thing" :after #("prepare") :reveal #(#(ruler.id shifted)))
 (Beat "read-far" "read-far" noel.id
  "Noel reads 8 at the far mark and first says the section is eight units long. Naji asks what number is at the near mark. Noel sees that it is 2, not zero, and agrees that reading the far number alone included the two units before the section. No one has moved the board."
  "Noel reads 8 at the far mark and first says the section is eight units long." :pattern "read the far mark with ?thing" :after #("place-shifted"))
 (Beat "check-near" "check-near" naji.id
  "Naji points to the near board mark at 2 and the far board mark at 8 on the same ruler placement. He counts the ruler units between those readings: 8 less 2 is 6. Noel repeats that six describes this marked section, while eight described the reading from the earlier zero on the ruler."
  "Naji points to the near board mark at 2 and the far board mark at 8 on the same ruler placement." :pattern "check the near mark with ?thing" :after #("read-far"))
 (Beat "move-ruler" "move-ruler" anwar.id
  "Anwar moves his actual ruler to the aligned position so its zero meets the same near board mark. The board and both marks do not move. The far mark has not yet been read in this new placement. Naji checks the zero before Noel looks at the other end."
  "Anwar moves his actual ruler to the aligned position so its zero meets the same near board mark." :pattern "align zero with the near mark with ?thing" :after #("check-near") :reveal #(#(ruler.id aligned)))
 (Beat "read-aligned" "read-aligned" noel.id
  "Noel reads 6 at the same far board mark with zero now at the near mark. Naji compares it with the earlier 2-to-8 reading: the ends changed their ruler numbers, but the marked section stayed the same. Both checks give six units for that section, not eight."
  "Noel reads 6 at the same far board mark with zero now at the near mark." :pattern "read the aligned far mark with ?thing" :after #("move-ruler"))
 (Beat "return-ruler" "return-ruler" anwar.id
  "Anwar lifts his actual pocket ruler from the board and keeps it in his hand. The marked board stays on the public table. Noel says the two checks agree on six units, but the result is for this section between these marks. Anwar has not lent the ruler to the visitor."
  "Anwar lifts his actual pocket ruler from the board and keeps it in his hand." :pattern "collect the ruler with ?thing" :after #("read-aligned") :reveal #(#(ruler.id anwar.id)))
 (Beat "discuss" "discuss" naji.id
  "Naji wants the next reader to find the near mark easily. Noel wants to explain why his first far reading of eight was not the section length. They can put a removable starting tab at the near mark, or give Noel a result card showing the 2-to-8 reading and the six-unit difference. Both plans keep the board intact and the ruler with Anwar."
  "Naji wants the next reader to find the near mark easily." :pattern "discuss the next reader with ?thing" :after #("return-ruler"))
 (Beat "choose-tab" "choose-tab" naji.id
  "Naji chooses to place the removable tab at the near board mark for a later reader. Noel agrees to leave the result card blank rather than claim he has received an explanation card. The tab is still on the table until Naji actually moves it."
  "Naji chooses to place the removable tab at the near board mark for a later reader." :pattern "choose the starting tab with ?thing" :after #("discuss") :group "choice")
 (Beat "place-tab" "place-tab" naji.id
  "Naji moves the actual removable tab from the table to the near board mark. He points from the tab to the far mark and says the checked section is six units. The tab marks where to begin; it is not a second ruler or a guarantee about another board. Anwar still holds his ruler."
  "Naji moves the actual removable tab from the table to the near board mark." :pattern "put the tab at the near mark with ?thing" :after #("choose-tab") :reveal #(#(tab near)))
 (Beat "check-tab" "check-tab" noel.id
  "Noel points first to the tab at the near mark and then to the far board mark. He recalls the 2-to-8 and 0-to-6 checks and says the same section was six units in each. The result card remains blank on the table, and the board remains whole."
  "Noel points first to the tab at the near mark and then to the far board mark." :pattern "check the starting tab with ?thing" :after #("place-tab"))
 (Beat "finish-tab" "finish-tab" naji.id
  "The removable tab stays at the near board mark for a later reader; the result card remains blank. Anwar holds his own ruler. The group checked one six-unit section, and anyone measuring another stretch must choose its own ends."
  "The removable tab stays at the near board mark for a later reader; the result card remains blank." :pattern "finish the starting tab with ?thing" :after #("check-tab") :group "ending")
 (Beat "choose-card" "choose-card" noel.id
  "Noel chooses a written explanation of the two readings. Naji agrees that the removable tab can remain on the table rather than be placed on the board. The result card is still blank until Noel actually writes on it."
  "Noel chooses a written explanation of the two readings." :pattern "choose the reading card with ?thing" :after #("discuss") :group "choice")
 (Beat "write-card" "write-card" noel.id
  "Noel writes NEAR 2; FAR 8; DIFFERENCE 6 on the actual result card. He also adds ZERO AT NEAR; FAR 6 below it. Naji reads both lines against the same board marks. The tab remains on the table, and Anwar holds his ruler."
  "Noel writes NEAR 2; FAR 8; DIFFERENCE 6 on the actual result card." :pattern "write the two readings with ?thing" :after #("choose-card"))
 (Beat "take-card" "take-card" noel.id
  "Noel picks up his completed result card. It records both ruler positions and their shared six-unit section. The board remains intact on the table with no starting tab attached; the separate tab stays on the table. Anwar keeps his own ruler."
  "Noel picks up his completed result card." :pattern "collect the reading card with ?thing" :after #("write-card") :reveal #(#(note noel.id)))
 (Beat "share-reading" "share-reading" noel.id
  "Noel copies the two readings onto a separate strip. ‘If you see Fia on Kingfisher Way, she can try the two ends on a box,’ he says. ‘This is what happened on our board.’ He gives you the strip and keeps his own result card. Anwar puts his ruler into his pocket."
  "Noel gave a separate reading strip for Fia." :pattern "ask ?thing for a reading strip" :after #("take-card") :reveal #(#(reading-strip "pack")))
 (Beat "finish-card" "finish-card" noel.id
  "Noel holds the card explaining the shifted and aligned readings. The removable tab stays unused on the table, and the marked board stays whole. Anwar holds his pocket ruler. The card reports this particular six-unit section, not the length of every board."
  "Noel holds the card explaining the shifted and aligned readings." :pattern "finish the reading card with ?thing" :after #("take-card") :group "ending")
 (Beat "ask-ruler" "ask-ruler" anwar.id
  "Anwar says he holds his own ruler."
  "Anwar says he holds his own ruler.." :pattern "ask ?thing where the ruler is" :after #("prepare"))
 (Beat "ask-result" "ask-result" noel.id
  "Noel says they have not checked the section yet."
  "Noel says they have not checked the section yet.." :pattern "ask ?thing what the section measures" :after #("prepare"))
 (Beat "ask-tab" "ask-tab" naji.id
  "Naji says the tab is on the table."
  "Naji says the tab is on the table.." :pattern "ask ?thing where the starting tab is" :after #("prepare"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {anwar.id road.id naji.id road.id noel.id road.id} :props {ruler.id home.id table None board None near None far None shifted None aligned None zero None two None six None eight None tab None note None reading-strip None}
 :local {reading-strip (Entity "item" "Noel's reading strip" #("reading strip") reading-strip-detail)
         table (Entity "feature" "the section work table" #("work table" "table") "A public table for the practice board.") board (Entity "feature" "the marked practice board" #("practice board" "board") "A whole board with a marked section.") near (Entity "feature" "the near board mark" #("near mark") "The beginning of the marked section.") far (Entity "feature" "the far board mark" #("far mark") "The end of the marked section.") shifted (Entity "feature" "the shifted ruler position" #("shifted position") "A placement with the near mark at two and far mark at eight.") aligned (Entity "feature" "the aligned ruler position" #("aligned position") "A placement with zero at the near mark.") zero (Entity "feature" "the ruler zero" #("zero mark") "The zero on Anwar's ruler.") two (Entity "feature" "the ruler two" #("two mark") "The two-unit mark on Anwar's ruler.") six (Entity "feature" "the ruler six" #("six mark") "The six-unit mark on Anwar's ruler.") eight (Entity "feature" "the ruler eight" #("eight mark") "The eight-unit mark on Anwar's ruler.") tab (Entity "feature" "the removable starting tab" #("starting tab" "tab") "A separate tab for marking an end.") note (Entity "feature" "the section result card" #("result card") "A separate card for the readings.")}
 :fixtures [ruler.id table board near far shifted aligned zero two six eight tab note] :open-holders {table "on" board "on" near "on" shifted "on" aligned "on" ruler.id "on"} :aliases {anwar.id #("anwar") naji.id #("naji") noel.id #("noel") ruler.id #("pocket ruler" "ruler")} :answers {"what does the section measure" result-answer "where is anwars ruler" ruler-answer "where is the starting tab" tab-answer "what does the result card say" card-answer} :village v))
(defclass AnwarStart [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "read-aligned") (not (in "move-ruler" self.story))) "Anwar has not aligned zero with the near mark yet.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-ruler") (.play-beat (super) (beat._replace :reply (ruler-answer self))) (= beat.id "ask-result") (.play-beat (super) (beat._replace :reply (result-answer self))) (= beat.id "ask-tab") (.play-beat (super) (beat._replace :reply (tab-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item ruler.id) (ruler-answer self) (= item board) (result-answer self) (= item tab) (tab-answer self) (= item note) (card-answer self) True (.description (super) item))))
(setv story-type AnwarStart entry-room road.id anchor-facts #("anwar-hess-pocket-ruler" "anwar-hess" "naji-hess" "noel-kim" "birchfield-25-lime-fold" "lime-fold") walkthroughs {"finish-tab" #("ask anwar about his ruler" "ask naji about the section" "ask noel about the reading" "set out the ruler and board with anwar" "place the ruler before the near mark with anwar" "read the far mark with noel" "check the near mark with naji" "align zero with the near mark with anwar" "read the aligned far mark with noel" "collect the ruler with anwar" "discuss the next reader with naji" "choose the starting tab with naji" "put the tab at the near mark with naji" "check the starting tab with noel" "finish the starting tab with naji") "finish-card" #("ask anwar about his ruler" "ask naji about the section" "ask noel about the reading" "set out the ruler and board with anwar" "place the ruler before the near mark with anwar" "read the far mark with noel" "check the near mark with naji" "align zero with the near mark with anwar" "read the aligned far mark with noel" "collect the ruler with anwar" "discuss the next reader with naji" "choose the reading card with noel" "write the two readings with noel" "collect the reading card with noel" "finish the reading card with noel")})
(setv optional-walkthroughs {"finish-tab" #("ask anwar about his ruler" "ask naji about the section" "ask noel about the reading" "set out the ruler and board with anwar" "ask anwar where the ruler is" "ask noel what the section measures" "ask naji where the starting tab is" "place the ruler before the near mark with anwar" "read the far mark with noel" "check the near mark with naji" "align zero with the near mark with anwar" "read the aligned far mark with noel" "collect the ruler with anwar" "discuss the next reader with naji" "choose the starting tab with naji" "put the tab at the near mark with naji" "check the starting tab with noel" "finish the starting tab with naji")})
(setv reading-walkthrough (get walkthroughs "finish-card")
      (get optional-walkthroughs "finish-card") (+ (cut reading-walkthrough None -1) #("ask noel for a reading strip" (get reading-walkthrough -1))))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
