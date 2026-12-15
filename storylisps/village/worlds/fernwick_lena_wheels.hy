"Two Wheels, One Turn"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) lena (v.fact "lena-amin") ivy (v.fact "ivy-amin") hal (v.fact "hal-amin") home (v.one lena.id "home") street (v.one home.id "street") first "lena-wheel-first" second "lena-wheel-second" mat "lena-wheel-mat" joined "lena-wheel-joined-place" apart "lena-wheel-apart-place" first-arrow "lena-wheel-first-arrow" second-arrow "lena-wheel-second-arrow" right "lena-wheel-right" left "lena-wheel-left" still "lena-wheel-still" note "lena-wheel-note")
(assert (= hal.id (lena.one "parent")))
(assert (= ivy.id (lena.one "sibling")))
(assert (= home.id (ivy.one "home")))
(assert (= "family" (get home.fields "access")))
(defn result-answer [w] (cond (in "finish-joined" w.story) "Lena left the two practice wheels together after showing Ivy that a turn of the first turned the second the other way." (in "finish-apart" w.story) "Lena left the wheels apart after Ivy turned the second by itself while the first stayed still." True "Lena and Ivy have not chosen a final wheel game."))
(defn joined-answer [w] (if (in "test-joined" w.story) "When the practice wheels were touching at their teeth, turning the first with its top moving right turned the second the other way in this test." "The touching wheels have not yet been tested."))
(defn apart-answer [w] (if (in "test-apart" w.story) "With the practice wheels apart, turning the first did not move the second in this test." "The separated wheels have not yet been tested."))
(setv story-type (connected-story "Two Wheels, One Turn" street.id
 "Lena has made two small paper wheels with teeth for a game outside her family home. Ivy wonders whether turning one can turn the other without a hand touching it. Hal helps them test the wheels together and apart, then Ivy chooses which game to show a visitor."
 "Try the two wheels together and apart, then play the game Ivy chooses."
 {"finish-joined" #("finish-joined" "The touching wheels turn in opposite directions.") "finish-apart" #("finish-apart" "The separate wheels can be turned one at a time.")}
 #((Beat "ask-lena" "ask-lena" lena.id
   "Lena brings out two small paper wheels on a low mat. Each wheel can turn on a peg, and the edges have teeth cut to meet. The second peg can be set in either of two holes in the mat. ‘These are my play pieces, not parts from a machine,’ she says. She wants to find out what happens to the second wheel when she turns the first."
   "Lena offered two separate turning paper wheels for a game." :pattern "ask ?thing about the wheels" :reveal #(#(mat street.id) #(first mat) #(second apart) #(joined mat) #(apart mat) #(right mat) #(left mat) #(still mat) #(first-arrow still) #(second-arrow still) #(note lena.id)))
   (Beat "ask-ivy" "ask-ivy" ivy.id
   "Ivy asks whether the second wheel will move if nobody touches it. Lena thinks it might when the teeth meet, but is less sure what happens when the wheels are apart. Ivy wants to try both and show a visitor the game she likes; she does not need Lena to guess in advance."
   "Ivy wants to compare touching wheels with wheels apart." :pattern "ask ?thing about the game" :after #("ask-lena"))
   (Beat "ask-hal" "ask-hal" hal.id
   "Hal is Lena and Ivy's father. He helps set the low mat outside their family home, clear of the public path. He offers three paper arrow places: right, left, and still. After each turn the children can place their two arrow cards to record what they saw, then check the actual wheels again."
   "Hal prepared a clear outdoor game and paper cues for the observed turns." :pattern "ask ?thing about the wheel test" :after #("ask-ivy"))
   (Beat "check-wheels" "check-wheels" lena.id
   "Lena points to the peg through each wheel and turns each gently by hand. She can lift the second peg and put it into either marked hole. Both can turn on the mat. Their paper teeth can meet at the near edges when the second wheel is moved into the joined place; at the separate place the teeth do not touch. The paper arrows are records, not parts of either wheel."
   "Lena checked that each practice wheel can turn and the teeth can meet." :pattern "check the two wheels with ?thing" :after #("ask-hal"))
   (Beat "set-joined" "set-joined" lena.id
   "Lena moves the second wheel to the joined place so its teeth meet the teeth of the first wheel. Hal holds the mat still. Ivy points to the meeting edges; no hand is on the second wheel. Lena places both record arrows at ‘still’ before beginning the turn."
   "Lena set the second wheel where its teeth meet the first." :pattern "set the wheels together with ?thing" :after #("check-wheels") :reveal #(#(second joined) #(first-arrow still) #(second-arrow still)))
   (Beat "test-joined" "test-joined" lena.id
   "Lena turns the first wheel so its top moves to the right. The teeth carry the second wheel around the other way, so its top moves to the left even though nobody touches it. Ivy places the first arrow at right and the second at left. They stop after the small turn and check the two tooth edges remain together."
   "Turning the first wheel moved the touching second wheel the other way." :pattern "turn the joined wheels with ?thing" :after #("set-joined") :reveal #(#(first-arrow right) #(second-arrow left)))
   (Beat "set-apart" "set-apart" lena.id
   "Lena moves the second wheel to the separate place, leaving a visible gap between the teeth. Hal keeps the first wheel and mat in place. Ivy resets both paper arrows to ‘still’ so the next record will describe the new test, not the turn they just watched."
   "Lena moved the second wheel away and reset the record arrows." :pattern "set the wheels apart with ?thing" :after #("test-joined") :reveal #(#(second apart) #(first-arrow still) #(second-arrow still)))
   (Beat "test-apart" "test-apart" lena.id
   "Lena turns the first wheel again with its top moving right. The second wheel is apart from it and stays still. Ivy puts the first arrow at right and leaves the second at still. The group checks the gap remains open; this test concerns these paper wheels, not every possible way two things can move."
   "The second wheel stayed still when the first turned with the teeth apart." :pattern "turn the apart wheels with ?thing" :after #("set-apart") :reveal #(#(first-arrow right) #(second-arrow still)))
   (Beat "compare" "compare" hal.id
   "Hal asks Ivy what changed. She points to the teeth: together, the first wheel made the second turn the other way; apart, the second stayed still during Lena's turn. Lena says the paper arrows describe the observed top edges, not a rule that every pair of wheels is always connected."
   "Ivy compared the observed joined and apart turns." :pattern "compare the two wheel tests with ?thing" :after #("test-apart"))
   (Beat "choose-joined" "choose-joined" ivy.id
   "Ivy chooses to show the visitor the touching-wheel game. Lena agrees to set the teeth together again and make one small turn while Ivy watches the second wheel. Hal says they will record the actual directions after this new turn, not merely point to the earlier note."
   "Ivy chose the touching-wheel game for the visitor." :pattern "choose the joined game with ?thing" :after #("compare") :group "game")
   (Beat "prepare-joined" "prepare-joined" lena.id
   "Lena moves the second wheel back to the joined place and checks the teeth meet. Ivy puts both record arrows at still. Hal holds the mat while Lena gets ready to turn the first wheel; the second has no hand on it."
   "Lena prepared the touching wheels and reset both record arrows." :pattern "prepare the joined game with ?thing" :after #("choose-joined") :reveal #(#(second joined) #(first-arrow still) #(second-arrow still)))
   (Beat "play-joined" "play-joined" lena.id
   "Lena turns the first wheel with its top moving right. Ivy sees it and the untouched second wheel turn with its top moving left. She places the paper arrows at right and left again, then writes ‘together: opposite turns’ on the separate note. Hal checks the visitor can see both wheels."
   "Lena and Ivy showed opposite turns with the teeth touching." :pattern "play the joined game with ?thing" :after #("prepare-joined") :reveal #(#(first-arrow right) #(second-arrow left) #(note ivy.id)))
   (Beat "finish-joined" "finish-joined" ivy.id
   "Ivy leaves Lena's wheels together on the mat and keeps the note. The record arrows show right for the first top edge and left for the second in the checked turn. Lena keeps her play pieces; the visitor has seen an actual small turn, not a claim about a full machine."
   "The joined wheels and opposite-turn record remain ready for the visitor." :pattern "finish the joined game with ?thing" :after #("play-joined") :group "ending")
   (Beat "choose-apart" "choose-apart" ivy.id
   "Ivy chooses the apart game. She wants to turn the second wheel herself while the first stays still. Lena agrees to leave a visible gap between their teeth, and Hal asks Ivy to reset the record arrows before this different turn."
   "Ivy chose to turn the separate second wheel herself." :pattern "choose the apart game with ?thing" :after #("compare") :group "game")
   (Beat "prepare-apart" "prepare-apart" lena.id
   "Lena checks that the second wheel is still at the separate place with a gap at the teeth. Ivy puts both paper record arrows at still. Hal holds the mat steady while Ivy gets ready to turn only the second wheel."
   "Lena checked the gap and Ivy reset both record arrows." :pattern "prepare the apart game with ?thing" :after #("choose-apart") :reveal #(#(second apart) #(first-arrow still) #(second-arrow still)))
   (Beat "play-apart" "play-apart" ivy.id
   "Ivy turns the second wheel herself so its top moves right. The first wheel stays still across the gap. She leaves the first record arrow at still and puts the second at right, then writes ‘apart: my turn on the second’ on the note. Lena checks the first wheel did not move."
   "Ivy turned the separate second wheel while the first stayed still." :pattern "play the apart game with ?thing" :after #("prepare-apart") :reveal #(#(first-arrow still) #(second-arrow right) #(note ivy.id)))
   (Beat "finish-apart" "finish-apart" ivy.id
   "Ivy leaves the wheels apart on Lena's mat and keeps the note. The record arrows show the first stayed still and the second top moved right in her turn. Lena keeps both play pieces; the joined-wheel result has not been erased, but this final game used the wheels separately."
   "The separate wheels and Ivy's one-wheel turn record remain for the visitor." :pattern "finish the apart game with ?thing" :after #("play-apart") :group "ending")
   (Beat "ask-home" "ask-home" hal.id
   "Hal and the children live at the nearby family home. They have brought the separate paper-wheel game outside; the visitor is on the public street and is not invited into the home. Hal keeps the small mat clear of the path so someone else can pass."
   "Hal kept the wheel game outside the family home and away from the path." :pattern "ask ?thing about the home" :after #("ask-hal"))
   (Beat "ask-owner" "ask-owner" lena.id
   "Lena made and owns the paper wheels. She invites Ivy to turn the second one for this game and asks her to leave the wheels on their pegs. The wheels are a separate small model; Lena is not offering someone else's tools or a real machine part."
   "Lena offered Ivy a turn with her own paper wheels." :pattern "ask ?thing about the wheel owner" :after #("check-wheels"))
   (Beat "ask-teeth" "ask-teeth" lena.id
   "Lena points where the two sets of paper teeth can meet. She says to turn the first wheel gently so the teeth carry the second without bending. With a visible gap, the teeth do not touch. Ivy will look at the actual second wheel in each test rather than assume it moves."
   "Lena identified the touching teeth and the separate gap." :pattern "ask ?thing about the teeth" :after #("check-wheels"))
   (Beat "ask-arrows" "ask-arrows" hal.id
   "Hal points to the separate paper arrows and their right, left, and still places. They are notes about the top edge of each wheel after a small turn; they do not push or attach the wheels. Ivy can reset them before a new test and place them only after watching."
   "Hal explained the paper cues as records rather than moving parts." :pattern "ask ?thing about the record arrows" :after #("check-wheels"))
   (Beat "ask-first" "ask-first" ivy.id
   "Ivy says the first wheel is the one Lena turns in both comparison tests. She will watch the second wheel rather than touch it. In the later apart game, she may choose to turn the second herself, but that will be a different action and will need a new record."
   "Ivy distinguished the first wheel in the comparison from her possible later turn." :pattern "ask ?thing about the first wheel" :after #("check-wheels"))
   (Beat "ask-together" "ask-together" ivy.id
   "Ivy points to the record from the touching-wheel test: the first top edge went right and the second went left. Hal asks whether she turned the second by hand. Ivy says no; its teeth met the teeth of the first wheel. She still wants to see what changes with a gap."
   "Ivy described the observed opposite turns before the gap test." :pattern "ask ?thing about the joined turn" :after #("test-joined"))
   (Beat "ask-gap" "ask-gap" lena.id
   "Lena points to the visible gap in the apart test. Turning the first wheel did not move the second in that trial. She does not claim a wheel can never move by itself or that every pair of wheels must touch; she is describing these two paper pieces on this mat."
   "Lena limited the still-wheel observation to this paper setup." :pattern "ask ?thing about the gap" :after #("test-apart"))
   (Beat "ask-choice" "ask-choice" ivy.id
   "Ivy compares her choices. Together, Lena can turn one wheel and show the other turning the other way. Apart, Ivy can make her own turn on the second while the first stays still. Both games use Lena's same paper wheels, but Ivy will do a different action in each."
   "Ivy compared watching a joined turn with making her own separate turn." :pattern "ask ?thing about the game choice" :after #("compare")))
 :rooms [street.id home.id] :cast {lena.id street.id ivy.id street.id hal.id street.id}
 :props {first None second None mat None joined None apart None first-arrow None second-arrow None right None left None still None note None}
 :local {first (Entity "feature" "Lena's first paper wheel" #("first wheel") "A small turning paper wheel with teeth.") second (Entity "feature" "Lena's second paper wheel" #("second wheel") "A small turning paper wheel that can be set by or away from the first.") mat (Entity "feature" "the wheel game mat" #("mat") "A low mat for Lena's two paper wheels.") joined (Entity "feature" "the touching-wheel place" #("joined place") "The place where the teeth of the second wheel meet the first.") apart (Entity "feature" "the separate-wheel place" #("apart place") "The place with a gap between the two sets of teeth.") first-arrow (Entity "feature" "the first wheel record arrow" #("first arrow") "A paper record of the top edge of the first wheel in a checked turn.") second-arrow (Entity "feature" "the second wheel record arrow" #("second arrow") "A paper record of the top edge of the second wheel in a checked turn.") right (Entity "feature" "the right record place" #("right place") "The record place for a top edge moving right.") left (Entity "feature" "the left record place" #("left place") "The record place for a top edge moving left.") still (Entity "feature" "the still record place" #("still place") "The record place for a wheel that stayed still.") note (Entity "feature" "Ivy's wheel note" #("note") "A note of the final wheel game and the observed turns.")}
 :fixtures [first second mat joined apart first-arrow second-arrow right left still note] :closed [home.id] :open-holders {mat "on" joined "on" apart "on" right "on" left "on" still "on"} :aliases {lena.id #("lena") ivy.id #("ivy") hal.id #("hal")}
 :answers {"which wheel game did ivy choose" result-answer "what happened with the wheels together" joined-answer "what happened with the wheels apart" apart-answer} :village v))
(setv entry-room street.id anchor-facts #("lena-amin" "ivy-amin" "hal-amin" "fernwick-21-fern-road" "fern-road")
 walkthroughs {"finish-joined" #("ask lena about the wheels" "ask ivy about the game" "ask hal about the wheel test" "check the two wheels with lena" "set the wheels together with lena" "turn the joined wheels with lena" "set the wheels apart with lena" "turn the apart wheels with lena" "compare the two wheel tests with hal" "choose the joined game with ivy" "prepare the joined game with lena" "play the joined game with lena" "finish the joined game with ivy") "finish-apart" #("ask lena about the wheels" "ask ivy about the game" "ask hal about the wheel test" "check the two wheels with lena" "set the wheels together with lena" "turn the joined wheels with lena" "set the wheels apart with lena" "turn the apart wheels with lena" "compare the two wheel tests with hal" "choose the apart game with ivy" "prepare the apart game with lena" "play the apart game with ivy" "finish the apart game with ivy")})
(setv optional-walkthroughs {"finish-joined" #("ask lena about the wheels" "ask ivy about the game" "ask hal about the wheel test" "ask hal about the home" "check the two wheels with lena" "ask lena about the wheel owner" "ask lena about the teeth" "ask hal about the record arrows" "ask ivy about the first wheel" "set the wheels together with lena" "turn the joined wheels with lena" "ask ivy about the joined turn" "set the wheels apart with lena" "turn the apart wheels with lena" "ask lena about the gap" "compare the two wheel tests with hal" "ask ivy about the game choice" "choose the joined game with ivy" "prepare the joined game with lena" "play the joined game with lena" "finish the joined game with ivy")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
