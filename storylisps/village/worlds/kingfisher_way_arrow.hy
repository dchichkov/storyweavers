"One Join, Two Directions"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) way (village.fact "kingfisher-way") cross (village.fact "cross-piece") leat (village.fact "leat-road") niall (village.fact "niall-price") fia (village.fact "fia-saab") sue (village.fact "sue-hale") board "way-arrow-board" arrow "way-arrow-piece" cross-card "way-cross-card" way-card "way-kingfisher-card" join-mark "way-cross-join-mark" toward-cross "way-arrow-to-cross" toward-way "way-arrow-to-way")
(assert (= "paved" (get way.fields "surface")))
(assert (= "straight" (way.attribute "curve" "baseline")))
(assert (in cross.id (way.targets "joins")))
(assert (in way.id (cross.targets "joins")))
(assert (in leat.id (way.targets "joins")))
(assert (in sue.id (niall.targets "neighbor")))
(defn plan-answer [w] (cond (in "finish-cross" w.story) "The board is at Kingfisher Way and points toward the Cross Piece join." (in "finish-way" w.story) "The board is at Cross Piece and points toward Kingfisher Way." True "The group has not chosen which end will hold the arrow."))
(defn join-answer [w] (cond (in "used-hana-note" w.story) "Hana's note confirmed the Cross Piece and Kingfisher Way join; it did not establish a farther route." (in "check-join" w.story) "Niall and Fia checked that Cross Piece joins Kingfisher Way." True "The Cross Piece join has not yet been checked."))
(defn direction-answer [w] (cond (in "try-reverse" w.story) "The same join can be followed in either direction, but the arrow must point toward the named destination." True "The group has not yet tried both directions on the board."))
(setv story-type (connected-story "One Join, Two Directions" way.id
 "On Kingfisher Way, Fia is making a direction board for the join with Cross Piece. Niall says an arrow is useful only if its position and destination are clear. Sue asks whether the same arrow can serve someone starting at either end."
 "Check the join, try the arrow in both directions, and place the guide at one end."
 {"finish-cross" #("finish-cross" "The board stays on Kingfisher Way and points toward Cross Piece.") "finish-way" #("finish-way" "The board goes to Cross Piece and points toward Kingfisher Way.")}
 #(
 (Beat "ask-fia" "ask-fia" fia.id
 "Fia places a small board beside the paved Kingfisher Way, clear of the public path. ‘I want to show the way to Cross Piece,’ she says. Sue asks what the arrow would say if it were at the other end instead. Niall says the two street names must be checked before they turn the arrow. Fia agrees that a line on a board is not proof of where a road leads."
 "Fia wants a direction board and agrees to check the join first." :pattern "ask ?thing about the board")
 (Beat "ask-niall" "ask-niall" niall.id
 "Niall points along the straight street and names Kingfisher Way. Cross Piece is one joining road, while Leat Road is another. ‘A checked join tells us these two roads meet,’ he says. ‘It does not tell us where someone is on either road, or where they need to go after the join.’ Sue asks to try the arrow both ways before choosing where it stays."
 "Niall separates the checked join from a destination farther along either road." :pattern "ask ?thing about the join" :after #("ask-fia"))
 (Beat "check-join" "check-join" niall.id
 "Niall and Fia check the two road names at the Cross Piece join. Both can see that Cross Piece meets Kingfisher Way. Niall marks the two names on a separate practice strip and returns to the board. Sue asks whether that identifies a house beyond the join. ‘No,’ Fia says. ‘It tells us these two roads meet. We would need another check for a particular house.’"
 "Niall checked that Cross Piece and Kingfisher Way meet, without claiming a farther destination." :pattern "check the join with ?thing" :after #("ask-niall") :reveal #(#(join-mark board)))
 (Beat "set-arrow" "set-arrow" fia.id
 "Fia places a loose arrow on the board and names its starting place as Kingfisher Way. She points it toward Cross Piece. Sue follows it with a finger and reads the destination aloud. Niall asks if the arrow could be left facing the same way after moving the board to Cross Piece. Fia says they should test that instead of assuming the reader will face the same way."
 "Fia points the loose arrow from Kingfisher Way toward Cross Piece." :pattern "set the arrow with ?thing" :after #("ask-niall") :reveal #(#(arrow board) #(toward-cross arrow)))
 (Beat "try-reverse" "try-reverse" sue.id
 "Sue turns the practice board around to stand for its other end. Fia moves the arrow so it points from Cross Piece toward Kingfisher Way. Sue follows the new direction and says the destination aloud. Niall points out that the checked join is the same, while the starting place and arrow direction have changed. The arrow is loose so the group can set it for the end they choose."
 "The same join works in both directions, with the arrow set toward the destination." :pattern "try the reverse with ?thing" :after #("set-arrow") :reveal #(#(toward-cross board) #(toward-way arrow)))
 (Beat "ask-choice" "ask-choice" fia.id
 "Fia compares the two uses. If the board stays on Kingfisher Way, it can point toward Cross Piece. If they take it to Cross Piece, it can point toward Kingfisher Way. Sue asks that the card name the starting place as well as the destination, since a loose board can be moved. Niall agrees to walk with Fia to the chosen end and check that the arrow is set there."
 "The board can be placed at either end, with a card naming its start and destination." :pattern "ask ?thing about the two places" :after #("try-reverse"))
 (Beat "choose-cross" "choose-cross" fia.id
 "Fia chooses to keep the board on Kingfisher Way. She sets the arrow toward Cross Piece and adds a card naming both the starting road and destination. Sue reads it from beside the board and points toward the join. Niall asks whether the card says anything about a house on Cross Piece. ‘No,’ Fia says. ‘That would need another check.’"
 "The board stays on Kingfisher Way and points toward Cross Piece." :pattern "choose the way end with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(cross-card board) #(toward-cross arrow) #(toward-way board)))
 (Beat "choose-way" "choose-way" fia.id
 "Fia chooses to take the board to Cross Piece. She and Niall carry it to the join, turn the arrow toward Kingfisher Way, and add a card naming both roads. Sue comes with them to read it at the place where it will stand. Niall asks whether the card gives a destination farther along Kingfisher Way. ‘No,’ Fia says. ‘That would need another check.’"
 "The board goes to Cross Piece and points toward Kingfisher Way." :pattern "choose the cross end with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(board cross.id) #(fia.id cross.id) #(niall.id cross.id) #(sue.id cross.id) #(way-card board)))
 (Beat "walk-cross" "walk-cross" sue.id
 "Sue follows the arrow from Kingfisher Way to the Cross Piece join. She reads the road names where they meet, then waits there for you. The board stays with Fia at the start, so the destination card can be compared with what Sue actually found. Niall asks Sue not to claim a house beyond the join from this one check."
 "Sue reaches the Cross Piece join from the Kingfisher Way board." :pattern "walk to cross piece with ?thing" :after #("choose-cross") :reveal #(#(sue.id cross.id)))
 (Beat "return-cross" "return-cross" sue.id
 "At Cross Piece, Sue names both roads and walks back to Fia's board on Kingfisher Way. She says the arrow led to the named join and did not describe any farther address. Fia checks that the card still names Kingfisher Way as the starting place. The two can now leave the checked board at that end."
 "Sue returns from the join and reports the two road names." :pattern "return to the way with ?thing" :after #("walk-cross") :reveal #(#(sue.id way.id)))
 (Beat "walk-way" "walk-way" sue.id
 "Sue follows the arrow from the board on Cross Piece to the Kingfisher Way join. She reads both road names where they meet and waits there for you. The board stays with Fia at the start, so the destination card can be compared with what Sue actually found. Niall asks Sue not to claim a house farther along Kingfisher Way from this one check."
 "Sue reaches the Kingfisher Way join from the Cross Piece board." :pattern "walk to kingfisher way with ?thing" :after #("choose-way") :reveal #(#(sue.id way.id)))
 (Beat "return-way" "return-way" sue.id
 "On Kingfisher Way, Sue names both roads and walks back to Fia's board at Cross Piece. She says the arrow led to the named join and did not describe any farther address. Fia checks that the card still names Cross Piece as the starting place. The two can now leave the checked board at that end."
 "Sue returns from the join and reports the two road names." :pattern "return to cross piece with ?thing" :after #("walk-way") :reveal #(#(sue.id cross.id)))
 (Beat "finish-cross" "finish-cross" sue.id
 "Sue reads the card at Kingfisher Way, follows the arrow to the Cross Piece join, and returns to Fia. She says the board named where she started and the road she reached, but did not give a house. Niall leaves the board at the Kingfisher Way end with its arrow and card together. Fia says another reader can check the same join without mistaking the arrow for a full journey."
 "Sue checked the arrow from Kingfisher Way to the Cross Piece join." :pattern "finish the way guide with ?thing" :after #("return-cross") :group "ending")
 (Beat "finish-way" "finish-way" sue.id
 "Sue reads the card at Cross Piece, follows the arrow to the Kingfisher Way join, and returns to Fia. She says the board named where she started and the road she reached, but did not give a house. Niall leaves the board at the Cross Piece end with its arrow and card together. Fia says another reader can check the same join without mistaking the arrow for a full journey."
 "Sue checked the arrow from Cross Piece to the Kingfisher Way join." :pattern "finish the cross guide with ?thing" :after #("return-way") :group "ending")
 (Beat "ask-limit" "ask-limit" sue.id
 "Sue asks if the join proves that a particular person is waiting on the other road. Niall says no: a street connection says where roads meet, not who is there or where a house stands. Fia adds that a person traveling still needs a named destination and a plan to find the person. The practice board will show only the checked connection and its chosen direction."
 "The join does not establish a house, person, or farther route." :pattern "ask ?thing about the limit" :after #("ask-niall"))
 (Beat "ask-leat" "ask-leat" niall.id
 "Niall points out the Leat Road join as a different connection on Kingfisher Way. Fia asks whether an arrow to Cross Piece also names Leat Road. ‘No,’ he says. ‘We must write the road we plan to reach.’ Sue agrees to read the destination on the card, not simply follow an arrow without checking where it points."
 "Leat Road is another join and is not the Cross Piece destination." :pattern "ask ?thing about leat road" :after #("ask-niall"))
 (Beat "ask-start" "ask-start" sue.id
 "Sue asks why the board needs to name the starting road. Fia turns the loose board around: the same arrow shape can point somewhere different when the board moves. Naming both start and destination lets a reader see what the arrow is meant to show. Niall says they still need to check its position at the chosen end, because words on a card cannot hold the board in place."
 "The card names start and destination, and the board must be placed at that start." :pattern "ask ?thing about the starting place" :after #("try-reverse"))
 (Beat "ask-return" "ask-return" niall.id
 "Niall says Sue will return to the board after following the arrow so Fia can hear what she found. They will keep the public path clear while carrying or reading it. Sue asks whether she must go farther down the destination road. ‘No,’ Niall says. ‘For this test the join is the destination; anything beyond it is another question.’ Fia agrees to leave the final card with the board."
 "Sue will test the join and return without claiming a farther destination." :pattern "ask ?thing about returning" :after #("ask-choice")))
 :rooms [way.id cross.id] :cast {fia.id way.id niall.id way.id sue.id way.id} :props {board way.id arrow None cross-card None way-card None join-mark None toward-cross None toward-way None}
 :local {toward-cross (Entity "item" "arrow toward Cross Piece" #("cross direction") "The arrow is set from Kingfisher Way toward Cross Piece.") toward-way (Entity "item" "arrow toward Kingfisher Way" #("way direction") "The arrow is set from Cross Piece toward Kingfisher Way.") board (Entity "feature" "direction board" #("board") "A loose board for a checked direction at one end of the join.") arrow (Entity "item" "loose arrow" #("arrow") "An arrow that can be set toward the chosen destination.") cross-card (Entity "item" "Cross Piece direction card" #("card") "Start on Kingfisher Way; follow the arrow to the Cross Piece join.") way-card (Entity "item" "Kingfisher Way direction card" #("card") "Start on Cross Piece; follow the arrow to the Kingfisher Way join.") join-mark (Entity "item" "join check strip" #("join strip") "Cross Piece and Kingfisher Way meet; the strip says nothing about a farther destination.")}
 :fixtures [board arrow cross-card way-card join-mark] :open-holders {board "on" arrow "on"} :aliases {fia.id #("fia") niall.id #("niall") sue.id #("sue")}
 :answers {"plan" plan-answer "join" join-answer "direction" direction-answer} :village village))
(defclass WayArrow [story-type]
 (setv import-views {#("hazelcross-cross-piece" "hana-kingfisher-join-note") (ItemView "hana-join-note-here" (Entity "item" "Hana's join note" #("join note") "Hana checked that Cross Piece joins Kingfisher Way; this note does not describe a farther route."))}
       beats (+ story-type.beats #((Beat "used-hana-note" "use-hana-note" niall.id
        "You show Niall Hana's join note. It names Cross Piece and Kingfisher Way as roads that meet. Fia copies those two names onto the practice strip and returns the note to you. Niall says it confirms this join, not any house or journey beyond it. The group can use the strip to set the arrow from either end."
        "Hana's note confirmed the one road join and supplied the practice strip." :pattern "show the join note to ?thing" :after #("ask-niall") :carry #("hana-join-note-here") :reveal #(#(join-mark board))))))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "set-arrow") (not (or (in "check-join" self.story) (in "used-hana-note" self.story)))) "Check the join locally or show Niall Hana's note before setting the arrow.")))
 (defn toward-beat [self id] (if (and (= id "set-arrow") (in "ask-niall" self.story) (not (or (in "check-join" self.story) (in "used-hana-note" self.story)))) (self.toward-beat (if (self.carried? "hana-join-note-here") "used-hana-note" "check-join")) (.toward-beat (super) id))))
(setv story-type WayArrow entry-room way.id anchor-facts #("kingfisher-way" "cross-piece" "leat-road" "fia-saab" "niall-price" "sue-hale") walkthroughs {"finish-cross" #("ask fia about the board" "ask niall about the join" "check the join with niall" "set the arrow with fia" "try the reverse with sue" "ask fia about the two places" "choose the way end with fia" "walk to cross piece with sue" "go to cross piece" "return to the way with sue" "go to kingfisher way" "finish the way guide with sue") "finish-way" #("ask fia about the board" "ask niall about the join" "check the join with niall" "set the arrow with fia" "try the reverse with sue" "ask fia about the two places" "choose the cross end with fia" "go to cross piece" "walk to kingfisher way with sue" "go to kingfisher way" "return to cross piece with sue" "go to cross piece" "finish the cross guide with sue")})
(setv optional-walkthroughs {"finish-way" #("ask fia about the board" "ask niall about the join" "ask sue about the limit" "ask niall about leat road" "check the join with niall" "set the arrow with fia" "try the reverse with sue" "ask sue about the starting place" "ask fia about the two places" "ask niall about returning" "choose the cross end with fia" "go to cross piece" "walk to kingfisher way with sue" "go to kingfisher way" "return to cross piece with sue" "go to cross piece" "finish the cross guide with sue")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
