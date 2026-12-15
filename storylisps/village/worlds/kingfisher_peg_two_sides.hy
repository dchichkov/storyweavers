"A real rack peg supports a reversible practice tag while Niall chooses how to leave it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) rack (v.fact "kingfisher-museum-store-nameplate-rack") store (v.one rack.id "building") road (v.one store.id "street") peg (v.fact "kingfisher-museum-store-nameplate-rack-rack-peg") niall (v.one store.id "stewards") sue (v.fact "sue-hale") zora (v.fact "zora-fay") table "peg-sides-table" board "peg-sides-board" socket "peg-sides-socket" sample "peg-sides-sample" loop "peg-sides-loop" face "peg-sides-face" back "peg-sides-back" tray "peg-sides-tray" rest "peg-sides-rest" card "peg-sides-card" note-a "peg-sides-hang-note" note-b "peg-sides-flat-note")
(assert (= "staff" (get store.fields "access")))
(assert (= "staff" (get rack.fields "access")))
(assert (store.allowed? "manage" niall.id))
(assert (= store.id (peg.one "owner")))
(assert (= rack.id (peg.one "kept-at")))
(assert (peg.allowed? "take" niall.id))
(assert (peg.allowed? "shift" niall.id))
(assert (not (peg.allowed? "take" sue.id)))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in zora.id (niall.targets "neighbor")))
(defn side-answer [w]
 (cond (is-not (.get w.positions back) None) "The red circle side of the practice tag is showing." (is-not (.get w.positions face) None) "The blue line side of the practice tag is showing." True "The practice tag has not yet been set out."))
(defn test-answer [w]
 (cond (in "unhang" w.story) "Niall turned the hanging tag to see each side, then took it down. Sue has also seen each side laid flat." (in "turn-back-hung" w.story) "Niall turned the hanging tag and saw the red circle; the blue line was seen before the turn." (in "hang" w.story) "The tag is hanging with its blue line side showing; its hanging turn remains." (in "turn-flat" w.story) "Sue saw the red circle after turning the flat tag; the hanging test remains." (in "see-face" w.story) "The blue line side was visible; the other side has not yet been checked." True "The group has not yet checked either side of the practice tag."))
(defn plan-answer [w]
 (cond (in "finish-hang" w.story) "The practice tag hangs from the original peg, with the blue line showing. Niall can turn it to see the other side." (in "finish-flat" w.story) "The tag lies blue-line side up on the tray. Sue's separate card records the red circle, and the peg rests beside the tray." (in "set-hang" w.story) "The tag hangs from the peg with its blue line showing; the final note remains." (in "mark-card" w.story) "The flat tag shows the blue line and the separate card records the checked red circle; the final note remains." (in "set-flat" w.story) "The tag is flat in the tray, and the peg is on its rest; the separate card still needs its mark." (in "choose-hang" w.story) "Niall chose the hanging arrangement; the tag is still on the table." (in "choose-flat" w.story) "Niall chose the flat arrangement; the tag is still on the table." True "Niall has not chosen how to leave the practice tag."))
(setv base (connected-story "Two Sides on One Peg" road.id
 "Niall manages the staff Kingfisher Museum Store. He brings its own small rack peg outside to test a separate two-sided practice tag. Sue wants a surface she can read while writing; Zora wants to turn the same tag without putting it down. The group can inspect both sides before Niall chooses an arrangement."
 "Inspect both sides of a separate tag, test a flat and a hanging view, and help Niall leave a useful arrangement."
 {"finish-hang" #("finish-hang" "The practice tag hangs on the peg, ready to turn.") "finish-flat" #("finish-flat" "The tag lies flat with a separate card recording its other side.")}
 #(
 (Beat "ask-niall" "ask-niall" niall.id
 "Niall manages the staff Museum Store on Leat Road. He has a separate practice tag with a loop, made for a demonstration rather than taken from a museum object. ‘There is something on each side,’ he says. ‘I want the group to look at the actual sides and decide how to leave it while we work.’ He can bring the store's small rack peg outside himself."
 "Niall proposes a two-sided practice tag and the store peg." :pattern "ask ?thing about the practice tag")
 (Beat "ask-sue" "ask-sue" sue.id
 "Sue says she wants to keep one side still while she writes what she can see. ‘If I have to hold the tag, I cannot use that hand on my paper,’ she says. She offers a shallow tray and a separate blank card. She has not seen the hidden side yet, and she will not write its mark from a guess."
 "Sue offers a tray and blank card for a stable view." :after #("ask-niall") :pattern "ask ?thing about writing")
 (Beat "ask-zora" "ask-zora" zora.id
 "Zora wants to show the same tag to someone standing nearby, then turn it to show the other side. She asks whether a hanging tag would let her do this without moving a tray. Niall says they can check the actual loop and peg, then turn the actual tag slowly. ‘We should look first,’ Zora agrees."
 "Zora proposes turning the tag while it hangs." :after #("ask-sue") :pattern "ask ?thing about turning")
 (Beat "ask-access" "ask-access" niall.id
 "Niall explains that the Museum Store and Nameplate Rack are staff places. The small red wooden peg belongs to the store and is normally kept at the rack. Niall may take, shift or lend it; Sue may not take it. He will bring the actual peg out himself and supervise its use. The practice tag and board are separate from any museum nameplate."
 "Niall will bring the original store peg outside under his care." :after #("ask-zora") :pattern "ask ?thing about the rack")
 (Beat "bring" "bring" niall.id
 "Niall brings the actual red peg from its place at the staff rack. Outside, Sue sets out her separate tray and blank card; Zora sets a small board with a socket on the work table. Niall places the peg on its rest and the practice tag flat on the tray, with one side upward. Its loop is attached to the tag. No one has yet turned it to inspect the other side."
 "The original peg, practice tag, board, tray and blank card are outside." :after #("ask-access") :pattern "bring the peg outside with ?thing" :reveal #(#(table road.id) #(board table) #(socket board) #(rest table) #(tray table) #(card table) #(peg.id rest) #(sample tray) #(loop sample) #(face sample)))
 (Beat "see-face" "see-face" sue.id
 "Sue points to the blue line on the upward side of the actual practice tag. She can see it while the tag rests in the tray, and her hands are free to use the separate card. ‘I know this side now,’ she says, ‘but I won't say what is underneath until we turn it.’ Zora agrees and keeps the tag flat for a moment so everyone can inspect the view."
 "The upward side shows a blue line; the other side has not been checked." :after #("bring") :pattern "inspect the first side with ?thing")
 (Beat "turn-flat" "turn-flat" sue.id
 "Sue lifts the same practice tag, turns it over, and puts it back in the tray. A red circle is now visible; the blue line is underneath. She points to the circle rather than writing from memory. ‘I had to pick the tag up to change the flat view,’ she says. Zora can inspect the newly visible side before Sue turns it back."
 "The red circle side is visible after Sue turns the flat tag." :after #("see-face") :pattern "turn the flat tag with ?thing" :reveal #(#(face None) #(back sample)))
 (Beat "return-flat" "return-flat" sue.id
 "Sue turns the tag over again and puts it down with the blue line side up. The red circle is no longer visible, though everyone has now seen it. Niall asks her to leave the separate card blank until they choose what it is needed for. The peg remains on its rest, and the board socket has not yet been tested."
 "The flat tag shows blue again; the other side was seen during the turn." :after #("turn-flat") :pattern "return the flat tag with ?thing" :reveal #(#(back None) #(face sample)))
 (Beat "fit-peg" "fit-peg" niall.id
 "Niall fits the actual red wooden peg into the socket on the separate practice board. He lets go and checks that it stays in place on this board. Sue can see the peg supported by the socket, and the tag still flat in its tray. ‘That only checks this socket,’ Niall says. The tag has not yet been hung from the peg."
 "The original peg stands in the checked practice socket." :after #("return-flat") :pattern "fit the peg with ?thing" :reveal #(#(peg.id socket)))
 (Beat "fit-loop" "fit-loop" niall.id
 "Niall lifts the tag by its loop and lowers that loop onto the actual peg. He keeps a hand underneath until the loop rests on it. The tag hangs with its blue line side toward the group, and the tray is now empty. Zora can inspect the loop, tag and peg in this position before anyone turns the tag."
 "The actual loop on the tag rests on the peg, with blue showing." :after #("fit-peg") :pattern "hang the tag with ?thing" :reveal #(#(sample peg.id)))
 (Beat "hang" "hang" zora.id
 "Zora looks at the hanging tag without touching it. The loop sits on the red peg, and the blue line faces the group. She asks Niall to turn it gently so they can see whether the other side can be shown while it stays supported. Sue watches the loop and agrees to say if the tag comes off. The group leaves the tag still before the turn."
 "The tag is supported by the peg before the hanging turn." :after #("fit-loop") :pattern "check the hanging tag with ?thing")
 (Beat "turn-back-hung" "turn-back-hung" niall.id
 "Niall turns the same hanging tag on its loop. The red circle comes into view while the loop remains on the peg. Sue sees that the tag is still supported; Zora can point to the circle without putting the tag down. They pause with this actual side facing the group. Niall says this is a test of this tag and peg together."
 "The red circle is visible while the tag remains on the peg." :after #("hang") :pattern "turn the hanging tag with ?thing" :reveal #(#(face None) #(back sample)))
 (Beat "return-hung" "return-hung" niall.id
 "Niall turns the tag back on its loop until the blue line faces the group again. The peg remains in the board socket and the tag remains on the peg. Zora says a person can ask for a different view without the group carrying a tray. Sue points out that a hanging tag can move while she writes, so a flat view still has value for her."
 "The hanging tag shows blue again; the peg remains in its socket." :after #("turn-back-hung") :pattern "return the hanging tag with ?thing" :reveal #(#(back None) #(face sample)))
 (Beat "unhang" "unhang" niall.id
 "Niall lifts the loop off the peg and lays the tag blue side up in Sue's tray. He removes the peg from the socket and puts it back on its separate rest. The blank card remains on the table. Sue and Zora can see the original peg, the empty socket and the same practice tag before Niall decides how to leave them."
 "The trial is cleared: tag in tray, peg at rest, and socket empty." :after #("return-hung") :pattern "clear the hanging test with ?thing" :reveal #(#(sample tray) #(peg.id rest)))
 (Beat "compare" "compare" zora.id
 "Zora remembers turning the tag on the peg while its loop stayed supported. Sue remembers lifting and turning it in the tray, then putting it down for a steady view. Both saw the blue line and the red circle on the same practice tag. ‘The peg helps with turning; the tray leaves my hands free to write,’ Sue says. Niall asks what should remain ready for the next part of their work."
 "The group compares the checked hanging and flat views." :after #("unhang") :pattern "compare the two views with ?thing")
 (Beat "choose-hang" "choose-hang" niall.id
 "Niall chooses to leave the tag hanging so Zora can turn it again during this supervised practice. Sue says she can wait to write until the tag is held still. Niall will put the original peg in the practice socket and hang the tag himself; the peg is still on its rest until he does. The blue side remains upward in the tray for now."
 "Niall chose a hanging tag; its final placement remains." :after #("compare") :group "choice" :pattern "choose the hanging view with ?thing")
 (Beat "set-hang" "set-hang" niall.id
 "Niall places the original peg in the checked board socket and hangs the same tag from it by its loop. The blue line faces the group, and the red circle is on the other side. The empty tray and Sue's blank card remain on the table. Zora can inspect the actual tag, peg and socket before a final note is made."
 "The tag is hanging from the original peg with blue showing." :after #("choose-hang") :pattern "set the hanging view with ?thing" :reveal #(#(peg.id socket) #(sample peg.id)))
 (Beat "finish-hang" "finish-hang" zora.id
 "Zora writes HANGING: TURN TO SEE THE OTHER SIDE on a note beside the board. Niall reads it and confirms that the tag is still on the original peg, blue side toward the group. The tag can be turned again with Niall present; the note does not claim both sides are visible at once. Niall will return the peg to its rack after the outside practice."
 "The practice tag remains hanging from the peg during the supervised work." :after #("set-hang") :pattern "finish the hanging view with ?thing" :reveal #(#(note-a table)))
 (Beat "choose-flat" "choose-flat" niall.id
 "Niall chooses to leave the tag flat so Sue can write with both hands free. Zora suggests recording the side they already checked on a separate card, since the red circle will face down. Sue agrees to make that card herself. The peg remains on its rest and the tag remains in the tray until the final steps."
 "Niall chose a flat tag and a separate record of the other side." :after #("compare") :group "choice" :pattern "choose the flat view with ?thing")
 (Beat "set-flat" "set-flat" sue.id
 "Sue places the practice tag blue line side up in the tray and clears a little space beside it for her card. The original peg remains on its rest, away from the tag. She has not yet marked the separate card. Zora can inspect the actual blue side and the empty card before Sue makes the record."
 "The blue side is flat in the tray; the separate card is blank." :after #("choose-flat") :pattern "set the flat view with ?thing")
 (Beat "mark-card" "mark-card" sue.id
 "Sue draws a red circle on her separate card, matching the other side she actually saw when the tag was turned. She puts the card beside the tray. The real practice tag remains blue side up; the original peg remains on its rest. Zora checks the card and says it is a record of the other side, not that the hidden side is currently visible."
 "Sue's separate card records the red circle while the tag stays flat." :after #("set-flat") :pattern "record the other side with ?thing" :reveal #(#(card tray)))
 (Beat "finish-flat" "finish-flat" sue.id
 "Sue writes FLAT TAG: CARD SHOWS THE OTHER SIDE on a note beside the tray. Niall reads it and agrees that the tag itself still shows blue and the separate card records red. The tag remains in the tray, the card remains beside it, and the original peg rests on the table. Niall will return the peg to the staff rack after the outside practice."
 "The flat tag and separate other-side card remain beside each other." :after #("mark-card") :pattern "finish the flat view with ?thing" :reveal #(#(note-b table)))
 (Beat "ask-owner" "ask-owner" niall.id
 "Niall says the red wooden peg belongs to the Museum Store and normally stays at the staff Nameplate Rack. He brought this actual peg outside for the supervised practice and remains responsible for returning it. Although he may lend it, he has not offered it to the visitor. The practice tag and board are separate from the museum rack."
 "Niall retains responsibility for the store's peg." :after #("bring") :pattern "ask ?thing about the peg owner")
 (Beat "ask-first" "ask-first" sue.id
 "Sue recalls seeing the blue line with the tag flat and then lifting it to see the red circle. Later, Niall turned the same tag on its loop while it stayed on the peg. ‘The two views let us do different work,’ she says. She does not claim that the two sides were visible at the same time."
 "Sue recalls both checked views and the separate sides." :after #("compare") :pattern "ask ?thing about the first view")
 (Beat "ask-loop" "ask-loop" zora.id
 "Zora says she watched the actual loop rest on the actual red peg during the turn. The tag stayed supported while Niall turned it from blue to red and back again. That showed a useful movement for this practice tag and this peg; it did not establish how another loop or a museum nameplate would behave."
 "Zora recalls the checked loop and peg during the turn." :after #("compare") :pattern "ask ?thing about the loop check")
 ) :rooms [road.id store.id rack.id] :cast {niall.id road.id sue.id road.id zora.id road.id}
 :props {peg.id rack.id table None board None socket None sample None loop None face None back None tray None rest None card None note-a None note-b None}
 :local {table (Entity "feature" "outside work table" #("table" "work table") "A work table on Leat Road.") board (Entity "feature" "practice board" #("board") "A separate board with a socket for the peg.") socket (Entity "feature" "practice board socket" #("socket") "A socket checked with the actual peg.") sample (Entity "feature" "two-sided practice tag" #("tag" "practice tag") "A separate tag with a loop and a mark on each side.") loop (Entity "feature" "practice tag loop" #("loop") "The loop attached to the separate practice tag.") face (Entity "item" "blue line on the tag" #("blue line" "blue side") "A blue line on this side of the practice tag.") back (Entity "item" "other side of the tag" #("other side" "red circle" "red side") "A red circle on this side of the practice tag.") tray (Entity "feature" "Sue's shallow tray" #("tray") "Sue's tray holds the tag flat for a steady view.") rest (Entity "feature" "peg rest" #("rest" "peg rest") "A separate rest for the original peg.") card (Entity "item" "Sue's separate card" #("card" "separate card") "Sue's separate blank card.") note-a (Entity "item" "hanging view note" #("hanging note") "HANGING: TURN TO SEE THE OTHER SIDE.") note-b (Entity "item" "flat view note" #("flat note") "FLAT TAG: CARD SHOWS THE OTHER SIDE.")}
 :fixtures [peg.id table board socket sample loop face back tray rest card note-a note-b] :open-holders {table "on" board "on" socket "in" sample "on" peg.id "on" tray "on" rest "on"} :aliases {niall.id #("niall") sue.id #("sue") zora.id #("zora") peg.id #("peg" "rack peg")} :answers {"side" side-answer "test" test-answer "plan" plan-answer "where is the peg" (fn [w] (at-item w peg.id))} :village v))
(defclass PegSides [base]
 (defn before-travel [self target]
  (when (in target #(store.id rack.id)) (raise (RuleError "The store and rack are for staff; the group is working outside.")))
  (.before-travel (super) target))
 (defn description [self item]
  (if (and (= item card) (in "mark-card" self.story)) "Sue's separate card shows a red circle, recording the other side she saw." (.description (super) item))))
(setv story-type PegSides entry-room road.id anchor-facts #("kingfisher-museum-store-nameplate-rack-rack-peg" "kingfisher-museum-store-nameplate-rack" "kingfisher-museum-store" "leat-road" "niall-price" "sue-hale" "zora-fay"))
(setv common #("ask niall about the practice tag" "ask sue about writing" "ask zora about turning" "ask niall about the rack" "bring the peg outside with niall" "inspect the first side with sue" "turn the flat tag with sue" "return the flat tag with sue" "fit the peg with niall" "hang the tag with niall" "check the hanging tag with zora" "turn the hanging tag with niall" "return the hanging tag with niall" "clear the hanging test with niall" "compare the two views with zora"))
(setv walkthroughs {"finish-hang" (+ common #("choose the hanging view with niall" "set the hanging view with niall" "finish the hanging view with zora")) "finish-flat" (+ common #("choose the flat view with niall" "set the flat view with sue" "record the other side with sue" "finish the flat view with sue"))})
(setv optional-walkthroughs {"finish-hang" (+ common #("ask niall about the peg owner" "ask sue about the first view" "ask zora about the loop check" "choose the hanging view with niall" "set the hanging view with niall" "finish the hanging view with zora"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
