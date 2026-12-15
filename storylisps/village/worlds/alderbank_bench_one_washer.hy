"One Washer Under the Sweep"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bay (v.fact "brook-cycle-shed-bench-bay") shed (v.one bay.id "building") road (v.one shed.id "street") jules (v.one shed.id "stewards") rafi (v.fact "rafi-penn") elin (v.fact "elin-venn") brush (v.fact "brook-cycle-shed-bench-bay-bench-brush") bench "bay-washer-workbench" sweep "bay-washer-dust-cover" washer "bay-one-washer" pan "bay-sweep-pan" peg "bay-practice-peg" tray "bay-washer-tray" note "bay-count-note")
(assert (= "staff" (get bay.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (shed.allowed? "manage" jules.id))
(assert (brush.allowed? "shift" jules.id))
(assert (= bay.id (get (v.initial-placement brush.id) 0)))
(assert (= jules.id (rafi.one "parent")))
(defn count-answer [w] (cond (in "check-pan" w.story) "Jules found one washer in the checked sweep and no second washer in the pan. That does not establish whether a second is elsewhere." (in "sweep-bench" w.story) "Jules uncovered one washer on this bench. The sweep pan has not yet been checked for another." (in "ask-rafi" w.story) "Rafi guessed there might be two washers in the sweep, but the bench has not yet been cleared." True "Rafi has not yet described his prediction, and the bench has not been cleared.") )
(defn washer-answer [w] (cond (in "fit-washer" w.story) "The one found washer sits on the separate wooden practice peg; no bicycle repair has been made." (in "save-washer" w.story) "The one found washer sits in the separate marked tray for Jules to keep." (in "sweep-bench" w.story) "The one found washer is on the cleared bench; its final place has not yet been chosen." True "No washer has yet been uncovered in the checked sweep.") )
(defn scope-answer [w] (if (in "check-pan" w.story) "The group checked one bench sweep and one pan. It cannot tell whether another washer is elsewhere, and the practice peg does not test a bicycle repair." "The bench and pan have not both been checked; the practice peg does not test a bicycle repair."))
(setv story-type (connected-story "One Washer Under the Sweep" road.id
 "Rafi heard two small taps while Jules was clearing the staff Bench Bay and thinks two washers may be under the loose sweep. Jules asks him to treat two as a prediction until they check. Elin can help record what they actually find. After the sweep, Jules can place any found washer on a separate practice peg or save it in a marked tray."
 "Enter with Jules, check the actual sweep and pan, and use or save the found piece without guessing about another."
 {"finish-fit" #("finish-fit" "The one found washer is placed on a separate practice peg.") "finish-save" #("finish-save" "The one found washer is saved in a marked tray.")}
 #((Beat "ask-jules" "ask-jules" jules.id
  "Jules meets the visitor on public Brook Turn. ‘The cycle shed and Bench Bay are staff spaces,’ he says. ‘I can invite you for one supervised check. I will handle the shed brush and any small piece we find. After the visit, the same invitation does not open the staff room again.’"
  "Jules offered one supervised check of the staff bench sweep." :pattern "ask ?thing about the bench")
 (Beat "ask-rafi" "ask-rafi" rafi.id
  "Rafi says he heard two little taps near the bench and thinks there might be two washers under the loose sweep. He did not see either one. Jules says two taps could have other things and asks Rafi to keep two as a prediction rather than a count. Rafi wants to see what is actually there."
  "Rafi predicted two washers from two taps but did not see them." :pattern "ask ?thing about the taps" :after #("ask-jules"))
 (Beat "ask-elin" "ask-elin" elin.id
  "Elin offers a separate pan for the loose sweep, a small wooden practice peg and a marked tray. She says the group can check the pan as well as the cleared bench. If only one washer turns up in this check, they should not write that a second has been found or that it was never there elsewhere."
  "Elin offered a pan and two possible places for any found piece." :pattern "ask ?thing about the check" :after #("ask-rafi"))
 (Beat "invite" "invite" jules.id
  "Jules invites the visitor, Rafi and Elin into the staff cycle shed for one supervised visit to Bench Bay. He will use the bench brush and handle the small pieces. The children can watch and help write a note. Leaving the bay ends this invitation; no general access to other staff rooms is given."
  "Jules invited the group for one supervised bench visit." :pattern "ask ?thing to invite us inside" :after #("ask-elin") :reveal #(#(jules.id bay.id) #(rafi.id bay.id) #(elin.id bay.id)))
 (Beat "prepare" "prepare" jules.id
  "At Bench Bay, Jules shows a small patch of loose sweep on the workbench and puts Elin's empty pan beside it. A separate practice peg and marked tray wait on the same bench. The shed's bench brush remains at its bay until he uses it. Rafi cannot see what, if anything, lies under the loose material."
  "Jules prepared the covered patch, pan, practice peg and tray." :pattern "prepare the sweep check with ?thing" :after #("invite") :reveal #(#(bench bay.id) #(sweep bench) #(washer sweep) #(pan bench) #(peg bench) #(tray bench) #(note bench) #(brush.id bay.id)))
 (Beat "check-prediction" "check-prediction" rafi.id
  "Rafi repeats his prediction: two taps made him think there may be two washers. Elin points to the still-covered bench patch and empty pan. She asks whether they have counted any washers yet. Rafi says no; a sound can prompt a check, but it is not the result of that check."
  "Rafi distinguished his prediction from a count not yet made." :pattern "check the tap prediction with ?thing" :after #("prepare"))
 (Beat "check-brush" "check-brush" jules.id
  "Jules points to the Bench Bay brush. It belongs to the shed and he may shift it; the visitor is not offered it. He will sweep only the small marked patch into the pan, then return the brush to its bay. He will not claim the check covered the whole workshop."
  "Jules prepared to use and return the staff bench brush." :pattern "check the bench brush with ?thing" :after #("check-prediction"))
 (Beat "sweep-bench" "sweep-bench" jules.id
  "Jules uses the shed brush to sweep the loose material from the marked patch into Elin's pan. One small washer is uncovered on the cleared bench. He puts the brush back at Bench Bay. Rafi points to the one visible piece; the pan still needs checking before anyone reports what the sweep contained."
  "Jules swept the patch into the pan and uncovered one washer." :pattern "sweep the marked patch with ?thing" :after #("check-brush") :reveal #(#(sweep pan) #(washer bench) #(brush.id bay.id)))
 (Beat "check-pan" "check-pan" elin.id
  "Elin checks the actual sweep in the pan while Jules watches. She finds no second washer in this checked pan. Together with the one on the bench, that is one washer found in this limited check. Jules says they cannot infer from this that another washer was never there or could not be elsewhere."
  "Elin found no second washer in the checked pan." :pattern "check the sweep pan with ?thing" :after #("sweep-bench"))
 (Beat "compare-count" "compare-count" rafi.id
  "Rafi compares his prediction with the visible result. He predicted two; the bench and pan check found one. He changes the count for this check to one while leaving other places not checked. Jules thanks him for making a prediction the group could test rather than treating the first guess as a fact."
  "Rafi revised the checked count from his prediction of two to one found." :pattern "compare the found count with ?thing" :after #("check-pan"))
 (Beat "check-piece" "check-piece" jules.id
  "Jules points to the one found washer on the cleared bench. It is a small ring with an opening. He can place it over Elin's separate wooden practice peg to show how a ring sits, or save it in the marked tray for a later work decision. Neither action repairs a bicycle or identifies an unseen second piece."
  "Jules identified the found washer and two practice and storage choices for it." :pattern "check the found washer with ?thing" :after #("compare-count"))
 (Beat "compare-plans" "compare-plans" elin.id
  "Elin compares the two choices. Jules can put the washer on the practice peg and let Rafi see the opening around it, or he can keep the washer in the marked tray for later. The note can report the same limited count in either case. Elin leaves the decision to Jules, who is responsible for the shed pieces."
  "Elin compared a practice placement with a saved washer." :pattern "compare the washer plans with ?thing" :after #("check-piece"))
 (Beat "choose-fit" "choose-fit" jules.id
  "Jules chooses one practice placement on Elin's wooden peg. Rafi agrees to watch without picking up the small piece. Jules says this will show the ring and peg together, not test a bicycle part. The washer is still on the bench until he places it."
  "Jules chose the separate practice peg for the found washer." :pattern "choose the practice peg with ?thing" :after #("compare-plans") :group "choice")
 (Beat "fit-washer" "fit-washer" jules.id
  "Jules lifts the one found washer from the cleared bench and places it around the separate wooden practice peg. Rafi sees the peg through the ring. Elin writes on the note that one washer was found and placed on the practice peg; the checked pan had no second washer. No cycle part has been repaired."
  "Jules placed the one found washer on the practice peg." :pattern "place the washer on the peg with ?thing" :after #("choose-fit") :reveal #(#(washer peg)))
 (Beat "finish-fit" "finish-fit" elin.id
  "Elin checks the washer on the wooden peg and reads her note: one found in the checked sweep, no second in the checked pan, other places not checked. The marked tray remains empty. Jules keeps the staff brush at Bench Bay and the group has not worked on a bicycle."
  "The single found washer remains on the separate practice peg." :pattern "finish the practice washer with ?thing" :after #("fit-washer") :group "ending")
 (Beat "choose-save" "choose-save" jules.id
  "Jules chooses to save the found washer in Elin's marked tray for a later work decision. Rafi agrees not to call it a complete pair. The wooden practice peg will remain empty. The washer is still on the bench until Jules actually moves it."
  "Jules chose the marked tray for the found washer." :pattern "choose the marked tray with ?thing" :after #("compare-plans") :group "choice")
 (Beat "save-washer" "save-washer" jules.id
  "Jules lifts the one found washer from the cleared bench and places it in Elin's marked tray. Rafi can see the single piece there. Elin writes on the note that one washer was found and saved, and the checked pan had no second washer. The wooden practice peg remains empty."
  "Jules placed the one found washer in the marked tray." :pattern "save the washer in the tray with ?thing" :after #("choose-save") :reveal #(#(washer tray)))
 (Beat "finish-save" "finish-save" elin.id
  "Elin checks the single washer in the marked tray and reads her note: one found in the checked sweep, no second in the checked pan, other places not checked. The practice peg remains empty. Jules keeps the staff brush at Bench Bay and will decide separately what work to do later."
  "The single found washer remains in the marked tray." :pattern "finish the saved washer with ?thing" :after #("save-washer") :group "ending")
 (Beat "ask-brush" "ask-brush" jules.id
  "Jules says the bench brush belongs to the cycle shed and is kept at Bench Bay. He is allowed to shift it, but the visitor is not offered it. Sweeping the marked patch can reveal what is there; it does not search the whole shed or prove what made the earlier taps."
  "Jules retained the staff brush and limited the sweep to the marked patch." :pattern "ask ?thing about the brush" :after #("prepare"))
 (Beat "ask-two" "ask-two" rafi.id
  "Rafi says two was his prediction from the taps, not a count he saw. He is ready to compare it with the result after Jules checks the patch and Elin checks the pan. He will not mark an unseen second washer as found merely to make his prediction right."
  "Rafi kept his prediction separate from a checked count." :pattern "ask ?thing about the number two" :after #("check-prediction"))
 (Beat "ask-pan" "ask-pan" elin.id
  "Elin shows the empty pan beside the bench. It is a separate exercise pan, not a shed part to be taken away. Jules can sweep the marked material into it so Elin can inspect that material before the group reports how many washers were found."
  "Elin explained the separate pan before the sweep." :pattern "ask ?thing about the pan" :after #("prepare"))
 (Beat "ask-peg" "ask-peg" jules.id
  "Jules says the wooden peg is a separate practice piece. A washer can fit over it without being fixed to a bicycle. Seeing a ring around this peg does not tell the group whether a real repair is safe or complete. The marked tray is available if he prefers to save the piece."
  "Jules limited the peg demonstration to a separate practice piece." :pattern "ask ?thing about the practice peg" :after #("check-piece"))
 (Beat "ask-note" "ask-note" elin.id
  "Elin says the note should state one washer found in the checked bench sweep and no second in the checked pan. It should say what Jules actually does with the found piece after he moves it. It cannot report an inventory of the whole workshop."
  "Elin will record the limited count and actual final placement." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [road.id shed.id bay.id] :cast {jules.id road.id rafi.id road.id elin.id road.id}
 :props {brush.id None bench None sweep None washer None pan None peg None tray None note None}
 :local {bench (Entity "feature" "the marked workbench" #("workbench" "bench") "The small marked patch of workbench for this sweep.") sweep (Entity "feature" "the loose sweep" #("loose sweep" "dust") "Loose material covering the marked bench patch.") washer (Entity "feature" "the found washer" #("washer") "A small ring found in the marked bench sweep.") pan (Entity "feature" "Elin's sweep pan" #("sweep pan" "pan") "A separate pan for the checked loose material.") peg (Entity "feature" "the wooden practice peg" #("practice peg" "peg") "A separate wooden peg, not a bicycle part.") tray (Entity "feature" "the marked washer tray" #("washer tray" "tray") "A separate tray for the found piece if Jules saves it.") note (Entity "feature" "Elin's count note" #("note") "A note for the checked count and the final place of the found washer.")}
 :fixtures [brush.id bench sweep washer pan peg tray note] :open-holders {bench "on" pan "in" peg "on" tray "in"} :aliases {jules.id #("jules") rafi.id #("rafi") elin.id #("elin") brush.id #("bench brush")}
 :answers {"how many washers were found" count-answer "where is the found washer" washer-answer "what does the check prove" scope-answer} :village v))
(defclass BenchWasher [story-type]
 (defn before-travel [self room]
  (when (in room #(shed.id bay.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Jules must invite you for the supervised bench check first.")))
   (when (and (= room shed.id) (= self.location road.id) (in bay.id self.visited)) (raise (RuleError "That supervised shed visit has ended; the staff room is closed to this visitor.")))
   (when (and (= room bay.id) (in bay.id self.visited)) (raise (RuleError "That supervised bench visit has ended; the staff room is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-pan") (not (in "sweep-bench" self.story))) "First let Jules sweep the marked patch into the pan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-two") (in "check-pan" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says he predicted two from the taps. The checked patch and pan showed one washer; other places were not checked." :reason "Rafi described his prediction and the actual limited result."))
        (and (= beat.id "ask-pan") (in "sweep-bench" self.story) (not (in "check-pan" self.story))) (.play-beat (super) (beat._replace :reply "Elin says the pan now holds the swept material. She has not yet checked it for a second washer." :reason "Elin identified the unexamined sweep now in the pan."))
        (and (= beat.id "ask-pan") (in "check-pan" self.story)) (.play-beat (super) (beat._replace :reply "Elin says the pan now holds the checked sweep, in which she found no second washer. The one found piece is separate." :reason "Elin described the pan after checking the sweep."))
        (and (= beat.id "ask-note") (in "fit-washer" self.story)) (.play-beat (super) (beat._replace :reply "Elin reads her note: one washer found, no second in the checked pan, and the found piece is now on the practice peg." :reason "Elin described the completed practice note."))
        (and (= beat.id "ask-note") (in "save-washer" self.story)) (.play-beat (super) (beat._replace :reply "Elin reads her note: one washer found, no second in the checked pan, and the found piece is now in the marked tray." :reason "Elin described the completed saved-piece note."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item washer) (cond (= (.get self.positions washer) peg) "The one found washer sits around the separate wooden practice peg." (= (.get self.positions washer) tray) "The one found washer sits in the marked tray." (in "sweep-bench" self.story) "The one found washer rests on the cleared bench." True "The covered bench patch has not yet been checked.")
        (= item peg) (if (= (.get self.positions washer) peg) "The separate wooden practice peg holds the one found washer." "The separate wooden practice peg is empty.")
        (= item tray) (if (= (.get self.positions washer) tray) "The marked tray holds the one found washer." "The marked washer tray is empty.")
        (= item pan) (if (in "check-pan" self.story) "Elin's pan holds the checked loose sweep, with no second washer found in it." "Elin's separate sweep pan has not yet been checked after a sweep.")
        (= item note) (cond (in "fit-washer" self.story) "Elin's note says one washer was found, no second in the checked pan, and the piece is on the practice peg." (in "save-washer" self.story) "Elin's note says one washer was found, no second in the checked pan, and the piece is in the marked tray." True "Elin's note is ready for the checked count and placement.")
        True (.description (super) item))))
(setv story-type BenchWasher entry-room road.id anchor-facts #("brook-cycle-shed-bench-bay" "brook-cycle-shed-bench-bay-bench-brush" "brook-cycle-shed" "brook-turn" "jules-penn" "rafi-penn" "elin-venn")
 walkthroughs {"finish-fit" #("ask jules about the bench" "ask rafi about the taps" "ask elin about the check" "ask jules to invite us inside" "go to brook cycle shed" "go to bench bay" "prepare the sweep check with jules" "check the tap prediction with rafi" "check the bench brush with jules" "sweep the marked patch with jules" "check the sweep pan with elin" "compare the found count with rafi" "check the found washer with jules" "compare the washer plans with elin" "choose the practice peg with jules" "place the washer on the peg with jules" "finish the practice washer with elin")
 "finish-save" #("ask jules about the bench" "ask rafi about the taps" "ask elin about the check" "ask jules to invite us inside" "go to brook cycle shed" "go to bench bay" "prepare the sweep check with jules" "check the tap prediction with rafi" "check the bench brush with jules" "sweep the marked patch with jules" "check the sweep pan with elin" "compare the found count with rafi" "check the found washer with jules" "compare the washer plans with elin" "choose the marked tray with jules" "save the washer in the tray with jules" "finish the saved washer with elin")})
(setv optional-walkthroughs {"finish-fit" #("ask jules about the bench" "ask rafi about the taps" "ask elin about the check" "ask jules to invite us inside" "go to brook cycle shed" "go to bench bay" "prepare the sweep check with jules" "ask jules about the brush" "ask elin about the pan" "check the tap prediction with rafi" "ask rafi about the number two" "check the bench brush with jules" "sweep the marked patch with jules" "check the sweep pan with elin" "compare the found count with rafi" "check the found washer with jules" "ask jules about the practice peg" "compare the washer plans with elin" "ask elin about the note" "choose the practice peg with jules" "place the washer on the peg with jules" "finish the practice washer with elin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
