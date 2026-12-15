"Jay and Mika agree on support before releasing Jay's bag from the room clip."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) rail (v.fact "nettle-washhouse-clothes-rail") house (v.one rail.id "building") road (v.one house.id "street") clip (v.fact "nettle-washhouse-clothes-rail-spring-clip") mika (v.one house.id "stewards") jay (v.fact "jay-north") ren (v.fact "ren-tan") bag (v.fact "jay-north-cloth-bag") home (v.one jay.id "home") shelf "clip-release-shelf" closed "clip-release-closed" opened "clip-release-open" jaw "clip-release-jaw" hand "clip-release-hand" tray "clip-release-tray" tray-place "clip-release-tray-place" hand-contact "clip-release-hand-contact" tray-contact "clip-release-tray-contact" exit-place "clip-release-exit" note-rest "clip-release-note-rest" reading "clip-release-reading" note "clip-release-jay-note" block-a "clip-release-first-block" block-b "clip-release-second-block" result-a "clip-release-hand-note" result-b "clip-release-tray-note")
(assert (= "public" (get house.fields "access")))
(assert (= "public" (get rail.fields "access")))
(assert (house.allowed? "manage" mika.id))
(assert (= house.id (clip.one "owner")))
(assert (= rail.id (clip.one "kept-at")))
(assert (= #(rail.id "shelf") (v.initial-placement clip.id)))
(assert (clip.allowed? "shift" mika.id))
(assert (clip.allowed? "lend" mika.id))
(assert (not (clip.allowed? "take" ren.id)))
(assert (= jay.id (bag.one "owner")))
(assert (bag.allowed? "shift" jay.id))
(assert (not (bag.allowed? "take" ren.id)))
(assert (in jay.id (mika.targets "child")))
(assert (in ren.id (mika.targets "neighbor")))
(defn bag-answer [w]
 (cond (= (.get w.positions bag.id) clip.id) "Jay's bag remains hanging by its handle in the closed clip." (= (.get w.positions bag.id) hand) "Jay has their bag supported in their hand." (= (.get w.positions bag.id) tray) "Jay's bag is supported upright on the separate tray." True "Jay's bag has not yet been set at the rail."))
(defn clip-answer [w]
 (cond (= (.get w.positions jaw) opened) "Mika has opened the clip; Jay's bag is supported elsewhere." (= (.get w.positions jaw) closed) "The washhouse clip is closed at its rail shelf." True "The clip has not yet been set out for the release."))
(defn contents-answer [w]
 (if (and (= (.get w.positions block-a) bag.id) (= (.get w.positions block-b) bag.id)) "Jay's two separate blocks remain inside their bag." "The two blocks have not yet been set inside Jay's bag."))
(defn support-answer [w]
 (cond (in "release-hand" w.story) "Jay supported the bag by hand before Mika opened the clip; the bag is now in Jay's hand." (in "release-tray" w.story) "Ren's tray supported the bag before Mika opened the clip; the bag is now on the tray." (in "support-hand" w.story) "Jay's hand is under the bag, which is still held by the closed clip." (in "support-tray" w.story) "Ren's tray is under the bag, which is still held by the closed clip." (in "refuse-release" w.story) "Mika declined to open the clip before the bag had support." True "No support has yet been placed under the hanging bag."))
(defn plan-answer [w]
 (cond (in "finish-hand" w.story) "Jay carries the supported bag toward the exit; the clip is closed at its rail shelf." (in "finish-tray" w.story) "Jay's bag waits on Ren's tray while Jay reads their separate note; the clip is closed at its rail shelf." (in "carry-hand" w.story) "Jay moved with the bag toward the exit; the final note remains." (in "read-note" w.story) "Jay's bag rests on the tray and the note is at the reading place; the final note remains." (in "return-hand" w.story) "Jay has the bag and Mika returned the closed clip; Jay has not yet moved toward the exit." (in "return-tray" w.story) "The bag is on the tray and Mika returned the closed clip; Jay has not yet read the note." (in "release-hand" w.story) "Jay has the bag by hand; the clip is open and still needs to be closed and returned." (in "release-tray" w.story) "The bag is on the tray; the clip is open and still needs to be closed and returned." (in "choose-hand" w.story) "Jay chose to support the bag by hand; the clip remains closed." (in "choose-tray" w.story) "Jay chose Ren's tray as support; the clip remains closed." True "Jay has not chosen how to support the bag."))
(setv base (connected-story "Support Before the Clip" road.id
 "At the public Nettle Washhouse, Jay's own bag hangs by its handle in the washhouse's spring clip. Jay wants the bag back with its contents inside. Mika will handle the clip, and will ask how to support it before opening the clip. Jay can take the bag by hand or ask Ren to place a tray underneath."
 "Try the release request, arrange support Jay accepts, and return the actual clip after the bag is free."
 {"finish-hand" #("finish-hand" "Jay supports and carries the bag by hand.") "finish-tray" #("finish-tray" "Ren's tray supports the bag while Jay reads a note.")}
 #(
 (Beat "ask-mika" "ask-mika" mika.id
 "Mika manages the public Nettle Washhouse on Nettle End. Their child Jay brought a small cloth bag and asked Mika to hold its handle temporarily in the washhouse spring clip. ‘Now Jay wants it back,’ Mika says. ‘The bag has two small things inside, so I won't simply open the clip before we know how the bottom will be supported.’"
 "Mika wants support arranged before releasing Jay's bag." :pattern "ask ?thing about the clipped bag")
 (Beat "ask-jay" "ask-jay" jay.id
 "Jay says the cloth bag is theirs and they brought two small wooden blocks in it. They asked Mika to use the washhouse clip for the handle while they looked for a separate note. ‘Please don’t pull the handle or tip the bag,’ Jay says. Mika agrees. Jay can decide how they want the bag supported before Mika opens the clip."
 "Jay owns the bag and asks that it stay upright." :after #("ask-mika") :pattern "ask ?thing about the bag")
 (Beat "ask-ren" "ask-ren" ren.id
 "Ren, Mika's neighbor, offers a shallow tray if Jay wants a place to support the bag from below. ‘I will not move your bag without asking,’ he tells Jay. Jay says they might instead hold the bottom themselves. Mika says both ideas need the bag actually supported before the clip opens, and the choice belongs to Jay."
 "Ren offers a tray and Jay may instead support the bag by hand." :after #("ask-jay") :pattern "ask ?thing about support")
 (Beat "ask-owner" "ask-owner" mika.id
 "Mika identifies the small steel spring clip as washhouse equipment normally kept at the public Clothes Rail. They may shift or lend it, but have not offered it to Ren or the visitor to take. Mika will open and close the actual clip, while Jay decides who handles Jay's bag. The room's clip does not give anyone Jay's bag."
 "Mika will handle the room clip and Jay retains the bag." :after #("ask-ren") :pattern "ask ?thing about clip ownership")
 (Beat "visit" "visit" mika.id
 "Mika leads Jay and Ren to the public Clothes Rail. The actual spring clip holds the handle of Jay's own bag at its rail shelf. Jay's two separate blocks remain inside the bag. Ren sets his tray beneath the rail but not yet under the bag, and Jay's folded note stays at a separate rest. The clip is closed; no support is touching the bottom of the bag."
 "The actual bag is hanging in the closed room clip; its contents remain inside." :after #("ask-owner") :pattern "visit the clothes rail with ?thing" :reveal #(#(mika.id rail.id) #(jay.id rail.id) #(ren.id rail.id) #(shelf rail.id) #(closed rail.id) #(opened rail.id) #(jaw closed) #(hand rail.id) #(tray rail.id) #(tray-place rail.id) #(exit-place rail.id) #(note-rest rail.id) #(reading rail.id) #(note note-rest) #(clip.id shelf) #(bag.id clip.id) #(block-a bag.id) #(block-b bag.id)))
 (Beat "inspect-bag" "inspect-bag" jay.id
 "Jay points to the bag handle held by the closed clip and then to the two blocks inside. They can inspect the bag without anyone pulling on it. Ren sees that his tray is nearby but not underneath. Mika says a closed clip is supporting the bag now; opening it before another support is ready would not carry out Jay's request."
 "The clip supports the bag, and neither offered support is in place." :after #("visit") :pattern "inspect the hanging bag with ?thing")
 (Beat "refuse-release" "refuse-release" mika.id
 "You ask Mika to open the clip immediately. Mika says no: Jay asked for the bag to stay upright, and nothing is underneath it yet. The clip stays closed, the bag remains hanging and both blocks stay inside. Jay thanks Mika for stopping before a move rather than assuming they were ready."
 "Mika declined the unsupported release; nothing was moved." :after #("inspect-bag") :pattern "open the unsupported clip with ?thing")
 (Beat "ask-signal" "ask-signal" jay.id
 "Jay asks to say ‘ready’ only after the chosen support is actually under the bag. Mika agrees to wait for that signal before opening the clip. Ren agrees not to move the bag or put his tray underneath without Jay's choice. The closed clip and hanging bag stay as they are while they talk."
 "Jay and Mika agree on a ready signal after support is in place." :after #("refuse-release") :pattern "ask ?thing about the ready signal")
 (Beat "check-hand" "check-hand" jay.id
 "Jay shows where one hand can go under the bottom of the bag while Mika reaches the clip. They do not put their hand there yet; the bag remains on the closed clip. ‘If I choose my hand, I can carry it away afterward,’ Jay says. Mika confirms they will wait for Jay's ready signal rather than opening early."
 "Jay describes a hand support without placing it yet." :after #("ask-signal") :pattern "check the hand plan with ?thing")
 (Beat "check-tray" "check-tray" ren.id
 "Ren shows the shallow tray beside the rail. He can place it under the bag only if Jay asks. Jay says a tray would leave their hands free to read the note after the bag is released. Mika points out that the tray is not yet underneath and the clip must stay closed for now."
 "Ren offers a tray support that has not yet been placed." :after #("check-hand") :pattern "check the tray plan with ?thing")
 (Beat "discuss" "discuss" jay.id
 "Jay repeats the choice. They can put a hand beneath their bag and take it toward the exit after Mika opens the clip. Or they can ask Ren to place the tray underneath, let the bag rest there, and read their separate note at the rail. Ren accepts either request; Mika says they will return the clip after the agreed release."
 "Jay can choose a hand release and carry or a tray release and reading." :after #("check-tray") :pattern "discuss the support choice with ?thing")
 (Beat "choose-hand" "choose-hand" jay.id
 "Jay chooses to support their own bag by hand and carry it toward the exit. Ren leaves his tray where it is. Mika repeats that they will wait for Jay to say ready before opening the clip. Jay has not yet placed their hand underneath; the bag is still hanging and both blocks are still inside."
 "Jay chose the hand plan; no support has been placed yet." :after #("discuss") :group "choice" :pattern "choose hand support with ?thing")
 (Beat "support-hand" "support-hand" jay.id
 "Jay puts one hand under the actual bag and says ‘ready.’ Mika sees the hand support and leaves the clip closed for one more moment so everyone can inspect the position. Jay's bag is still held by its handle; the two blocks remain inside. Ren keeps his tray away from the bag as Jay requested."
 "Jay's hand supports the bag while the clip remains closed." :after #("choose-hand") :pattern "support the bag by hand with ?thing" :reveal #(#(hand-contact bag.id)))
 (Beat "release-hand" "release-hand" mika.id
 "After Jay's ready signal, Mika opens the actual spring clip. Jay takes the upright bag in their supporting hand as its handle comes free. Both blocks remain inside. Mika leaves the jaws open for a moment so the group can inspect the empty clip and Jay's supported bag before it is closed and returned."
 "Mika opened the clip only after Jay supported the bag by hand." :after #("support-hand") :pattern "release the bag to the hand with ?thing" :reveal #(#(jaw opened) #(bag.id hand) #(hand-contact None)))
 (Beat "return-hand" "return-hand" mika.id
 "Mika closes the empty spring clip and leaves the original at its washhouse rail shelf. Jay continues to hold their own upright bag with both blocks inside. Ren's tray was not used. Jay has not yet moved toward the exit, so the returned clip and supported bag can be checked separately."
 "The clip is closed at its shelf and Jay holds the bag." :after #("release-hand") :pattern "close the clip after the hand release with ?thing" :reveal #(#(jaw closed) #(clip.id shelf)))
 (Beat "carry-hand" "carry-hand" jay.id
 "Jay carries their bag in hand to the marked exit place near the rail. The two blocks stay inside. Ren leaves his tray beside the rail, and Jay's separate note remains at its rest. Mika checks that the original clip is still closed at its shelf. Jay has carried the actual bag, not merely agreed to do so."
 "Jay carried the bag to the exit place with both blocks inside." :after #("return-hand") :pattern "carry the bag toward the exit with ?thing" :reveal #(#(jay.id exit-place) #(hand exit-place)))
 (Beat "finish-hand" "finish-hand" ren.id
 "Ren writes HAND SUPPORT; BAG CARRIED TO EXIT on a note at the rail. Jay agrees that Mika waited until they said ready. The original washhouse clip stays closed at its shelf; Jay has their own bag at the exit place, with both blocks inside. The tray was not used to support this release."
 "Jay carried the bag and the room clip is returned." :after #("carry-hand") :pattern "finish the hand release with ?thing" :reveal #(#(result-a rail.id)))
 (Beat "choose-tray" "choose-tray" jay.id
 "Jay asks Ren to place his tray beneath the bag so they can read their separate note after the release. Ren agrees to move the tray, not Jay's bag. Mika says they will wait for Jay's ready signal before opening the clip. The tray is still beside the rail, and the bag is still hanging."
 "Jay chose the tray plan; it has not yet been placed beneath the bag." :after #("discuss") :group "choice" :pattern "choose tray support with ?thing")
 (Beat "support-tray" "support-tray" ren.id
 "At Jay's request, Ren slides his tray under the actual bag until its bottom is supported. He does not pull the handle or open the clip. Jay checks the tray and says ‘ready.’ The bag remains attached to the closed clip for this inspection, with both blocks inside and the tray directly underneath."
 "Ren's tray supports the bag while the clip remains closed." :after #("choose-tray") :pattern "support the bag with the tray with ?thing" :reveal #(#(tray tray-place) #(tray-contact bag.id)))
 (Beat "release-tray" "release-tray" mika.id
 "After Jay's ready signal, Mika opens the actual spring clip. The handle comes free and Jay's upright bag rests on Ren's tray. Both blocks stay inside. Mika leaves the empty jaws open for a moment so Jay can inspect the bag and tray before the clip is closed and returned."
 "Mika opened the clip only after the tray supported the bag." :after #("support-tray") :pattern "release the bag to the tray with ?thing" :reveal #(#(jaw opened) #(bag.id tray) #(tray-contact None)))
 (Beat "return-tray" "return-tray" mika.id
 "Mika closes the empty spring clip and leaves the original at its washhouse rail shelf. Jay's bag remains upright on Ren's tray with both blocks inside. Ren has moved only his own tray, and Jay has not yet taken their note to the reading place. The returned clip and supported bag can be checked separately."
 "The clip is closed at its shelf and the bag is on the tray." :after #("release-tray") :pattern "close the clip after the tray release with ?thing" :reveal #(#(jaw closed) #(clip.id shelf)))
 (Beat "read-note" "read-note" jay.id
 "With the bag resting on the tray, Jay takes their separate folded note from its rest to the reading place and reads it. Ren keeps the tray steady without taking the bag. The two blocks stay inside the bag, and Mika's original room clip stays at its shelf. Jay says the tray made it possible to read before carrying the bag away."
 "Jay reads the separate note while the bag remains supported on the tray." :after #("return-tray") :pattern "read the note while the bag waits with ?thing" :reveal #(#(note reading)))
 (Beat "finish-tray" "finish-tray" ren.id
 "Ren writes TRAY SUPPORT; JAY READS WHILE BAG WAITS on a note at the rail. Jay agrees that the bag stayed supported before the clip opened. The original washhouse clip stays closed at its shelf; Jay's bag remains on the tray with both blocks inside, and Jay's separate note remains at the reading place."
 "Jay reads while the supported bag waits and the room clip is returned." :after #("read-note") :pattern "finish the tray release with ?thing" :reveal #(#(result-b rail.id)))
 (Beat "ask-refusal-late" "ask-refusal-late" mika.id
 "Mika recalls being asked to open the clip before anything supported Jay's bag. They said no because Jay had asked to keep the bag upright. The clip stayed closed and the bag stayed hanging during that refusal. ‘We could arrange support first,’ Mika says. Mika agreed to wait for Jay's ready signal."
 "Mika recalls saying no to the unsupported release." :after #("discuss") :pattern "ask ?thing about the first refusal")
 (Beat "ask-owner-late" "ask-owner-late" mika.id
 "Mika says the steel clip belongs to the washhouse and is normally kept at the public Clothes Rail. They may shift or lend it, but have not offered it to Ren or the visitor to take. Jay's cloth bag belongs to Jay. The room clip and Jay's bag have separate owners."
 "Mika distinguishes the room clip from Jay's own bag." :after #("discuss") :pattern "ask ?thing about who owns each item")
 (Beat "ask-tray-late" "ask-tray-late" ren.id
 "Ren recalls offering his tray only if Jay wanted it beneath the bag. He did not assume that offering a tray let him move Jay's bag. Jay could instead support the bottom by hand. ‘The actual support needed to be in place before Mika opened the clip,’ he says."
 "Ren recalls his offer and Jay's separate choice." :after #("discuss") :pattern "ask ?thing about the tray offer")
 ) :rooms [road.id house.id rail.id home.id] :closed [home.id] :cast {mika.id road.id jay.id road.id ren.id road.id}
 :props {clip.id rail.id bag.id None shelf None closed None opened None jaw None hand None tray None tray-place None hand-contact None tray-contact None exit-place None note-rest None reading None note None block-a None block-b None result-a None result-b None}
 :local {shelf (Entity "feature" "clip rail shelf" #("clip shelf" "shelf") "The washhouse place for its spring clip.") closed (Entity "feature" "closed clip position" #("closed position") "The position of the clip jaws while closed.") opened (Entity "feature" "open clip position" #("open position") "The position of the clip jaws while Mika holds them open.") jaw (Entity "feature" "spring clip jaws" #("jaws" "clip jaws") "The moving jaws of the actual spring clip.") hand (Entity "feature" "Jay's supporting hand" #("supporting hand" "hand") "The hand Jay uses to hold their own bag.") tray (Entity "feature" "Ren's support tray" #("support tray" "tray") "Ren's separate shallow tray.") tray-place (Entity "feature" "place under the bag" #("under place") "The place beneath the hanging bag where the tray can be set.") hand-contact (Entity "feature" "hand beneath the bag" #("hand support") "Jay's hand is under the bag while the clip still holds its handle.") tray-contact (Entity "feature" "tray beneath the bag" #("tray support") "Ren's tray is under the bag while the clip still holds its handle.") exit-place (Entity "feature" "marked exit place" #("exit place") "A marked place near the rail exit.") note-rest (Entity "feature" "Jay's note rest" #("note rest") "A separate rest for Jay's folded note.") reading (Entity "feature" "note reading place" #("reading place") "A place where Jay can read their own note.") note (Entity "item" "Jay's folded note" #("folded note" "jay note") "Jay's own separate note.") block-a (Entity "item" "first wooden block" #("first block") "One of Jay's two small blocks.") block-b (Entity "item" "second wooden block" #("second block") "The other of Jay's two small blocks.") result-a (Entity "item" "hand release note" #("hand note") "HAND SUPPORT; BAG CARRIED TO EXIT.") result-b (Entity "item" "tray release note" #("tray note") "TRAY SUPPORT; JAY READS WHILE BAG WAITS.")}
 :fixtures [clip.id bag.id shelf closed opened jaw hand tray tray-place hand-contact tray-contact exit-place note-rest reading note block-a block-b result-a result-b] :open-holders {shelf "on" closed "on" opened "on" hand "on" tray "on" tray-place "on" hand-contact "on" tray-contact "on" exit-place "on" note-rest "on" reading "on" clip.id "on" bag.id "in"} :aliases {mika.id #("mika") jay.id #("jay") ren.id #("ren") clip.id #("clip" "spring clip") bag.id #("bag" "jay bag")} :answers {"bag" bag-answer "clip" clip-answer "contents" contents-answer "support" support-answer "plan" plan-answer "where is the bag" (fn [w] (at-item w bag.id)) "where is the clip" (fn [w] (at-item w clip.id))} :village v))
(setv story-type base entry-room road.id anchor-facts #("nettle-washhouse-clothes-rail-spring-clip" "nettle-washhouse-clothes-rail" "nettle-washhouse" "nettle-end" "mika-north" "jay-north" "ren-tan" "jay-north-cloth-bag"))
(setv common #("ask mika about the clipped bag" "ask jay about the bag" "ask ren about support" "ask mika about clip ownership" "visit the clothes rail with mika" "go to nettle washhouse" "go to clothes rail" "inspect the hanging bag with jay" "open the unsupported clip with mika" "ask jay about the ready signal" "check the hand plan with jay" "check the tray plan with ren" "discuss the support choice with jay"))
(setv walkthroughs {"finish-hand" (+ common #("choose hand support with jay" "support the bag by hand with jay" "release the bag to the hand with mika" "close the clip after the hand release with mika" "carry the bag toward the exit with jay" "finish the hand release with ren")) "finish-tray" (+ common #("choose tray support with jay" "support the bag with the tray with ren" "release the bag to the tray with mika" "close the clip after the tray release with mika" "read the note while the bag waits with jay" "finish the tray release with ren"))})
(setv optional-walkthroughs {"finish-hand" (+ common #("ask mika about the first refusal" "ask mika about who owns each item" "ask ren about the tray offer" "choose hand support with jay" "support the bag by hand with jay" "release the bag to the hand with mika" "close the clip after the hand release with mika" "carry the bag toward the exit with jay" "finish the hand release with ren"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
