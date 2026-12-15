"Before or After the Throw"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) peg (v.fact "bell-play-shed-corner-peg") shed (v.one peg.id "building") road (v.one shed.id "street") ren (v.one shed.id "stewards") jay (v.fact "jay-north") mika (v.fact "mika-north") marker (v.fact "bell-play-shed-corner-peg-location-marker") tray "corner-weight-bag-tray" blue "corner-blue-target" red "corner-red-target" card-place "corner-call-place" gamebag "corner-jay-game-bag" spare "jay-spare-weight-bag" call-card "corner-call-card" note "corner-throw-note")
(assert (= "staff" (get peg.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (shed.allowed? "manage" ren.id))
(assert (marker.allowed? "shift" ren.id))
(assert (= peg.id (get (v.initial-placement marker.id) 0)))
(assert (= mika.id (jay.one "parent")))
(assert (in mika.id (ren.targets "neighbor")))
(defn practice-answer [w] (cond (in "practice-return" w.story) "Jay made a practice throw to blue in practice and then returned it to the starting tray. That practice did not include a prior target call." (in "practice-throw" w.story) "Jay's game bag reached blue during practice and has not yet been returned to the tray." True "Jay has not yet made the practice throw."))
(defn result-answer [w] (cond (in "call-throw" w.story) "Jay called blue before the throw and the game bag landed on blue. The card records the call made before that throw." (in "describe-throw" w.story) "Jay made a throw without a target call; the game bag landed on red, and Jay described red afterward." True "Jay has not yet played the chosen final rule."))
(defn gift-answer [w] (if (in "give-spare" w.story) "Jay gave the visitor a separate spare weighted bag to keep. The game bag remains Jay's; a later use of the spare needs its own test." "Jay has not given the visitor the separate spare weighted bag."))
(setv story-type (connected-story "Before or After the Throw" road.id
 "At the staff Bell Play Shed, Jay has a soft weighted bag and wants a game at Corner Peg. Ren can invite the group inside for one supervised visit. Mika suggests calling a target before a throw; Jay also likes making a throw first and describing where the bag lands afterward. The two rules make different claims, and Jay will choose which to play."
 "Make one practice throw, compare the two rules, and play the chosen turn."
 {"finish-call" #("finish-call" "Jay names blue before the throw and the game bag lands there.") "finish-describe" #("finish-describe" "Jay throws without a call and describes the red landing afterward.")}
 #((Beat "ask-ren" "ask-ren" ren.id
  "Ren manages the staff Bell Play Shed. On Copper Way he tells the visitor, ‘Corner Peg is staff space. I can invite you, Jay and Mika in for one supervised game. The location marker at the corner belongs to the shed and stays at its place. The game pieces Jay brought are separate.’"
  "Ren offered one supervised game at the staff Corner Peg." :pattern "ask ?thing about the corner")
 (Beat "ask-jay" "ask-jay" jay.id
  "Jay shows a small soft weighted bag they brought for the game. ‘I want to throw it onto one of two marked places,’ Jay says. ‘I could name a target first, or just see where it lands and describe it. Please don't call the second kind a prediction I made before the throw.’"
  "Jay offered a throw with either a prior call or a later description." :pattern "ask ?thing about the game bag" :after #("ask-ren"))
 (Beat "ask-mika" "ask-mika" mika.id
  "Mika says both rules can be fun if everyone knows which one is being played. A correct description after a throw is not the same event as a target named beforehand. Mika will watch the bag land and let Jay choose the final rule. Ren says he can keep the small play space clear."
  "Mika distinguished a target call from a description after landing." :pattern "ask ?thing about the rules" :after #("ask-jay"))
 (Beat "invite" "invite" ren.id
  "Ren invites Jay, Mika and the visitor into the staff shed for one supervised visit to Corner Peg. He will keep the shed marker at its place while Jay uses their own game bag. When the visitors leave the corner, this invitation ends; it does not give general access to the staff shed."
  "Ren invited the group for one supervised Corner Peg game." :pattern "ask ?thing to invite us inside" :after #("ask-mika") :reveal #(#(ren.id peg.id) #(jay.id peg.id) #(mika.id peg.id)))
 (Beat "prepare" "prepare" ren.id
  "At Corner Peg, Ren sets out separate blue and red floor target places with a clear starting tray. Jay places their game bag on the tray; Mika puts a blank call card and note beside it. The shed's location marker remains at its own place. There is room to watch without blocking the staff way."
  "Ren prepared two target places and Jay's separate game bag." :pattern "prepare the throw game with ?thing" :after #("invite") :reveal #(#(tray peg.id) #(blue peg.id) #(red peg.id) #(card-place peg.id) #(gamebag tray) #(call-card tray) #(note peg.id) #(marker.id peg.id)))
 (Beat "check-targets" "check-targets" mika.id
  "Mika points to the blue and red target places and to the starting tray. Jay can throw from the same marked place for the practice and the chosen turn. The game bag is soft and separate from the shed marker. Neither target is a promise about where the next throw will land."
  "Mika identified the two actual target places and the starting tray." :pattern "check the two target places with ?thing" :after #("prepare"))
 (Beat "practice-throw" "practice-throw" jay.id
  "Jay throws their game bag from the starting place. It lands on the blue target. Mika says they can name this as a practice landing, but Jay did not call a target before it, so it is not a successful prior prediction. Ren asks Jay to return their bag before choosing the final rule."
  "Jay's game bag landed on blue during a practice throw without a prior call." :pattern "throw the practice bag with ?thing" :after #("check-targets") :reveal #(#(gamebag blue)))
 (Beat "practice-return" "practice-return" jay.id
  "Jay picks up their own game bag from the blue target and puts it back on the starting tray. The practice landing really happened, but both target places are now empty of the bag. Ren asks which rule Jay wants for the next turn. The shed marker remains at the corner."
  "Jay returned their game bag to the tray after the practice throw." :pattern "return the game bag to the tray with ?thing" :after #("practice-throw") :reveal #(#(gamebag tray)))
 (Beat "compare" "compare" mika.id
  "Mika compares two rules. Jay can name blue or red before the next throw and then check the landing against that recorded call. Or Jay can throw without naming a target and describe the actual landing afterward. Both rules use the same bag, but only the first makes a checkable prior call."
  "Mika compared a prior target call with a description after landing." :pattern "compare the throw rules with ?thing" :after #("practice-return"))
 (Beat "choose-call" "choose-call" jay.id
  "Jay chooses a prior call for the next turn. They choose blue and ask Mika to put the word on the separate call card before the bag moves. Ren agrees to watch the landing rather than move the bag for Jay. The game bag stays on the starting tray for now."
  "Jay chose to call blue before the final throw." :pattern "choose the prior call with ?thing" :after #("compare") :group "rule")
 (Beat "write-call" "write-call" mika.id
  "Mika writes ‘blue before the throw’ on the call card and places it at the call place. Jay checks the word before touching the game bag. The bag is still on the starting tray. This card preserves the actual prior call rather than letting someone fill it in after seeing the result."
  "Mika placed the blue call card before Jay's final throw." :pattern "write the blue call with ?thing" :after #("choose-call") :reveal #(#(call-card card-place)))
 (Beat "call-throw" "call-throw" jay.id
  "Jay throws the game bag after the blue call is on the card. It lands on the blue target in this turn. Mika points to the earlier card and then to the actual bag; they match. Ren writes the checked sequence on the note. This one throw does not predict a later landing."
  "Jay's final bag landed on blue after a recorded blue call." :pattern "throw after the call with ?thing" :after #("write-call") :reveal #(#(gamebag blue)))
 (Beat "finish-call" "finish-call" ren.id
  "Ren checks the game bag on blue and the prior blue call card at its place. Jay keeps ownership of their game bag and may take it afterward. The note says the call came before the matching landing; the shed marker stays at Corner Peg. The group has not claimed another throw will have the same result."
  "The recorded blue call came before a matching blue landing." :pattern "finish the called throw with ?thing" :after #("call-throw") :group "ending")
 (Beat "choose-describe" "choose-describe" jay.id
  "Jay chooses to throw first and describe the result afterward. Mika agrees to leave the call card blank before the throw. Ren says he will watch the actual landing; nobody should write a prior target after seeing where the bag went. The game bag stays on the starting tray for now."
  "Jay chose a description after landing with no prior target call." :pattern "choose the later description with ?thing" :after #("compare") :group "rule")
 (Beat "describe-throw" "describe-throw" jay.id
  "Jay throws the game bag without calling a target first. It lands on the red target in this turn. Jay points to red and describes the landing. Mika writes ‘red after the throw’ on the card and places it at the call place; Ren records that there was no prior target. The earlier blue practice does not predict this turn."
  "Jay described a red landing after a throw with no prior call." :pattern "throw then describe with ?thing" :after #("choose-describe") :reveal #(#(gamebag red) #(call-card card-place)))
 (Beat "finish-describe" "finish-describe" ren.id
  "Ren checks the game bag on red and the later-description card at its place. Jay keeps ownership of their game bag and may take it afterward. The note says red was described after landing; it does not report a successful prior call. The shed marker stays at Corner Peg."
  "The card records red after the landing, with no prior call." :pattern "finish the described throw with ?thing" :after #("describe-throw") :group "ending")
 (Beat "give-spare" "give-spare" jay.id
  "Jay offers a separate spare soft weighted bag filled with dry sand. It belongs to Jay, not the play shed. After the practice throw, Jay gives it to you to keep, with Mika's agreement. ‘It has some weight,’ Jay says. ‘If you try it for another job on Copper Way, check it with the actual thing there.’ The game bag remains separate on the starting tray."
  "Jay gave the visitor a separate spare weighted bag after the practice throw." :pattern "ask ?thing for the spare weighted bag" :after #("practice-return") :reveal #(#(spare "pack")))
 (Beat "ask-marker" "ask-marker" ren.id
  "Ren points to the shed's Corner Peg location marker. He may shift it as steward, but the game does not need it moved. The two floor target places and Jay's weighted bags are separate from this marker. The visitor is not offered the staff marker."
  "Ren kept the staff location marker at Corner Peg." :pattern "ask ?thing about the marker" :after #("prepare"))
 (Beat "ask-practice" "ask-practice" jay.id
  "Jay says the practice bag landed on blue, but there was no call before that practice. Describing a landing afterward can be correct without being a prediction. Jay will return the bag before starting the chosen final turn."
  "Jay distinguished the practice landing from a prior call." :pattern "ask ?thing about the practice" :after #("practice-throw"))
 (Beat "ask-rule" "ask-rule" mika.id
  "Mika says a prior-call rule needs the named target recorded before the bag moves. A later-description rule starts without that call and asks only where the bag actually landed. Neither rule makes a player promise to hit a target; the note should name which rule was used."
  "Mika described the timing difference between the two rules." :pattern "ask ?thing about the rule timing" :after #("compare"))
 (Beat "ask-bags" "ask-bags" jay.id
  "Jay says the game bag is the one used for the throw. Their spare is a separate small weighted bag, not the shed marker or the game bag. Jay can decide whether to give the spare after the practice; accepting it would not give the visitor ownership of the game bag."
  "Jay distinguished their game bag from their separate spare." :pattern "ask ?thing about the spare" :after #("practice-return"))
 (Beat "ask-note" "ask-note" ren.id
  "Ren says the note should record both the actual landing and whether a target was named before it. A description made afterward should not be written as a prior prediction. Jay will decide the rule and throw their own bag; Ren will record what happened."
  "Ren will distinguish a prior call from an after-landing description." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id shed.id peg.id] :cast {ren.id road.id jay.id road.id mika.id road.id}
 :props {marker.id None tray None blue None red None card-place None gamebag None spare None call-card None note None}
 :local {tray (Entity "feature" "the starting tray" #("starting tray" "tray") "The starting place for Jay's game bag.") blue (Entity "feature" "the blue floor target" #("blue target") "The blue marked landing place.") red (Entity "feature" "the red floor target" #("red target") "The red marked landing place.") card-place (Entity "feature" "the call card place" #("call place") "The place for a prior call or later description card.") gamebag (Entity "feature" "Jay's game weighted bag" #("game bag" "game weighted bag") "Jay's own soft bag for the throw.") spare (Entity "item" "Jay's spare weighted bag" #("spare weighted bag" "spare bag") "A separate small soft bag of dry sand, given by Jay after the practice throw; try it with any later use.") call-card (Entity "feature" "Mika's call card" #("call card") "A card for the timing and words of Jay's chosen rule.") note (Entity "feature" "Ren's throw note" #("note") "A note for the landing and whether a call came first.")}
 :fixtures [marker.id tray blue red card-place gamebag call-card note] :open-holders {tray "on" blue "on" red "on" card-place "on"} :aliases {ren.id #("ren") jay.id #("jay") mika.id #("mika")}
 :answers {"what happened in practice" practice-answer "what happened in the final throw" result-answer "who gave the spare weighted bag" gift-answer "where is jays spare weighted bag" (fn [w] (at-item w spare))} :village v))
(defclass CornerThrow [story-type]
 (defn before-travel [self room]
  (when (in room #(shed.id peg.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Ren must invite you for the supervised corner game first.")))
   (when (and (= room shed.id) (= self.location road.id) (in peg.id self.visited)) (raise (RuleError "That supervised shed visit has ended; the staff room is closed to this visitor.")))
   (when (and (= room peg.id) (in peg.id self.visited)) (raise (RuleError "That supervised corner visit has ended; the staff room is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "call-throw") (not (in "write-call" self.story))) "First let Jay choose a prior call and Mika write it before the throw.")
      (when (and (= beat.id "give-spare") (or (in "choose-call" self.story) (in "choose-describe" self.story))) "Ask for Jay's separate spare after practice and before choosing the final rule.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-bags") (in "give-spare" self.story)) (.play-beat (super) (beat._replace :reply "Jay says they gave you the separate spare weighted bag to keep after the practice. Their own game bag is a different object." :reason "Jay distinguished the given spare from their own game bag."))
        (and (= beat.id "ask-practice") (in "practice-return" self.story)) (.play-beat (super) (beat._replace :reply "Jay says their bag landed on blue during practice without a prior call, and they then returned it to the starting tray." :reason "Jay described the completed practice and return."))
        (and (= beat.id "ask-rule") (in "call-throw" self.story)) (.play-beat (super) (beat._replace :reply "Mika says Jay named blue before the final throw and the bag then landed on blue. The earlier card records a prior call." :reason "Mika described the completed called throw."))
        (and (= beat.id "ask-rule") (in "describe-throw" self.story)) (.play-beat (super) (beat._replace :reply "Mika says Jay made no prior call and described the red landing afterward. The card records a later description." :reason "Mika described the completed no-call throw."))
        (and (= beat.id "ask-note") (in "call-throw" self.story)) (.play-beat (super) (beat._replace :reply "Ren says the note now records the blue call before the matching blue landing." :reason "Ren described the completed called-throw note."))
        (and (= beat.id "ask-note") (in "describe-throw" self.story)) (.play-beat (super) (beat._replace :reply "Ren says the note now records the red landing described afterward, with no prior target." :reason "Ren described the completed later-description note."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item gamebag) (cond (= (.get self.positions gamebag) blue) "Jay's game bag rests on the blue target." (= (.get self.positions gamebag) red) "Jay's game bag rests on the red target." True "Jay's game bag rests on the starting tray.")
        (= item blue) (if (= (.get self.positions gamebag) blue) "The blue target holds Jay's game bag." "The blue target is empty of Jay's game bag.")
        (= item red) (if (= (.get self.positions gamebag) red) "The red target holds Jay's game bag." "The red target is empty of Jay's game bag.")
        (= item call-card) (cond (in "call-throw" self.story) "The card says blue was called before the throw." (in "describe-throw" self.story) "The card says red was described after the throw, with no prior call." (in "write-call" self.story) "The card says blue before the throw; the final throw has not happened yet." True "Mika's call card is blank.")
        (= item note) (cond (in "call-throw" self.story) "Ren's note says Jay called blue first, then the bag landed on blue." (in "describe-throw" self.story) "Ren's note says Jay named red after the landing and made no prior call." True "Ren's note is ready for the chosen rule and actual landing.")
        True (.description (super) item))))
(setv story-type CornerThrow entry-room road.id anchor-facts #("bell-play-shed-corner-peg" "bell-play-shed-corner-peg-location-marker" "bell-play-shed" "copper-way" "ren-tan" "jay-north" "mika-north")
 walkthroughs {"finish-call" #("ask ren about the corner" "ask jay about the game bag" "ask mika about the rules" "ask ren to invite us inside" "go to bell play shed" "go to corner peg" "prepare the throw game with ren" "check the two target places with mika" "throw the practice bag with jay" "return the game bag to the tray with jay" "compare the throw rules with mika" "choose the prior call with jay" "write the blue call with mika" "throw after the call with jay" "finish the called throw with ren")
 "finish-describe" #("ask ren about the corner" "ask jay about the game bag" "ask mika about the rules" "ask ren to invite us inside" "go to bell play shed" "go to corner peg" "prepare the throw game with ren" "check the two target places with mika" "throw the practice bag with jay" "return the game bag to the tray with jay" "compare the throw rules with mika" "choose the later description with jay" "throw then describe with jay" "finish the described throw with ren")})
(setv optional-walkthroughs {"finish-call" #("ask ren about the corner" "ask jay about the game bag" "ask mika about the rules" "ask ren to invite us inside" "go to bell play shed" "go to corner peg" "prepare the throw game with ren" "ask ren about the marker" "check the two target places with mika" "throw the practice bag with jay" "ask jay about the practice" "return the game bag to the tray with jay" "ask jay about the spare" "ask jay for the spare weighted bag" "compare the throw rules with mika" "ask mika about the rule timing" "ask ren about the note" "choose the prior call with jay" "write the blue call with mika" "throw after the call with jay" "finish the called throw with ren")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
