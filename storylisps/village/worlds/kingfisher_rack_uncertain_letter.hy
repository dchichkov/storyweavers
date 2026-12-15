"The Missing Part of the Letter"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rack (v.fact "kingfisher-museum-store-nameplate-rack") store (v.one rack.id "building") road (v.one store.id "street") niall (v.one store.id "stewards") sue (v.fact "sue-hale") zora (v.fact "zora-fay") peg (v.fact "kingfisher-museum-store-nameplate-rack-rack-peg") plate "rack-worn-practice-plate" e-card "rack-letter-e" f-card "rack-letter-f" tray "rack-check-tray" display "rack-open-place" wait "rack-wait-place" label "rack-uncertain-label" note "rack-comparison-note")
(assert (= "staff" (get rack.fields "access")))
(assert (= "staff" (get store.fields "access")))
(assert (store.allowed? "manage" niall.id))
(assert (peg.allowed? "shift" niall.id))
(assert (= rack.id (get (v.initial-placement peg.id) 0)))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in zora.id (niall.targets "neighbor")))
(defn evidence-answer [w] (cond (in "compare-letters" w.story) "The remaining strokes match parts of both E and F; the missing lower part prevents a choice between them." (in "check-f" w.story) "The visible strokes match parts of both E and F; the group has not yet compared what the missing lower part means." (in "check-e" w.story) "The visible strokes match part of E. F has not yet been compared." True "Neither reference letter has been compared with the worn plate.") )
(defn result-answer [w] (cond (in "hang-label" w.story) "Niall placed the worn practice plate at the rack with a label saying E or F; the full name remains unknown." (in "save-plate" w.story) "Niall kept the worn practice plate at the waiting place with a note; no letter was assigned to the rack." True "Niall has not yet placed the worn plate in its final position."))
(defn scope-answer [w] "The comparison is about this separate practice plate and two paper reference letters. It does not establish a person's name or a history for an object.")
(setv story-type (connected-story "The Missing Part of the Letter" road.id
 "Niall manages the staff Kingfisher Museum Store. Sue has found a separate worn practice nameplate with only part of its first letter visible. Zora thinks the mark might be E; Sue thinks it could be F. Niall can invite them to the Nameplate Rack for one supervised comparison. They can leave the plate with an honest E-or-F label or keep it aside while the name remains unknown."
 "Compare the remaining strokes with both references and choose how to leave the plate."
 {"finish-label" #("finish-label" "The worn plate is displayed with an E-or-F label and no claimed name.") "finish-wait" #("finish-wait" "The worn plate remains aside with a note while its name is unknown.")}
 #((Beat "ask-niall" "ask-niall" niall.id
  "Niall meets the visitor on public Leat Road. ‘The museum store and its Nameplate Rack are staff spaces,’ he says. ‘This is a separate practice plate, not a claim about a museum object. I can invite you in for one supervised comparison. After you leave, the staff room is not open for another entry on that invitation.’"
  "Niall offered one supervised practice comparison at the staff rack." :pattern "ask ?thing about the nameplate")
 (Beat "ask-sue" "ask-sue" sue.id
  "Sue shows the small practice plate she found among separate teaching pieces. The first letter is worn away at the bottom; only a vertical stroke and two upper bars remain. She thinks it could be F, but says she has not checked E against the same remaining marks. No full name is readable on the plate."
  "Sue described the worn practice plate and her possible F reading." :pattern "ask ?thing about the worn letter" :after #("ask-niall"))
 (Beat "ask-zora" "ask-zora" zora.id
  "Zora says the same visible strokes remind her of E. ‘I might be supplying the missing part from memory,’ she says. She wants to put a clear E beside the plate, then compare F too. Niall agrees that neither person's first guess should become a name before both checks."
  "Zora proposed E but wants both reference letters compared." :pattern "ask ?thing about the first guess" :after #("ask-sue"))
 (Beat "invite" "invite" niall.id
  "Niall invites the visitor, Sue and Zora inside for one supervised visit to the staff Nameplate Rack. He will handle the rack and its peg; they will work only with the separate practice plate and paper references. After leaving the staff room, a visitor must not re-enter on this same invitation."
  "Niall invited the group for one supervised rack comparison." :pattern "ask ?thing to invite us inside" :after #("ask-zora") :reveal #(#(niall.id rack.id) #(sue.id rack.id) #(zora.id rack.id)))
 (Beat "prepare" "prepare" niall.id
  "At Nameplate Rack, Niall sets the worn practice plate on a check tray. He puts separate paper E and F references beside it, plus a blank label and note. An open display place and a waiting place are available. The rack peg of the museum stays at its place; no actual museum nameplate is changed."
  "Niall prepared the worn practice plate and separate E and F references." :pattern "prepare the letter check with ?thing" :after #("invite") :reveal #(#(tray rack.id) #(plate tray) #(e-card tray) #(f-card tray) #(display rack.id) #(wait rack.id) #(label tray) #(note rack.id) #(peg.id rack.id)))
 (Beat "check-e" "check-e" zora.id
  "Zora puts the paper E beside the worn plate. Its vertical stroke and two upper bars match what remains visible. The lower part of the plate is missing, so the comparison does not show whether the lower bar on E was there. Sue asks to compare F before anyone writes a name."
  "The visible worn strokes match the upper part of E." :pattern "compare the e with ?thing" :after #("prepare"))
 (Beat "check-f" "check-f" sue.id
  "Sue puts the paper F beside the same worn plate. It has the same visible vertical stroke and two upper bars, without the lower bar on E. Because the lower part of the plate is missing, this view also fits. The group has now compared both references with the same actual marks."
  "The visible worn strokes also match the upper part of F." :pattern "compare the f with ?thing" :after #("check-e"))
 (Beat "compare-letters" "compare-letters" niall.id
  "Niall points to the part that could distinguish the reference letters: E has a lower bar and F does not. That part of the practice plate is missing. Both references fit the remaining strokes; neither comparison establishes which letter was there before, and no full name follows from either possibility."
  "Both E and F fit the remaining strokes, so the first letter remains unknown." :pattern "compare both readings with ?thing" :after #("check-f"))
 (Beat "check-rack" "check-rack" sue.id
  "Sue checks the open place at the rack and the separate waiting place. The plate can be shown with a clear E-or-F label, or kept aside while the letter is unknown. Niall keeps the rack peg of the museum in place and uses a separate support for the practice piece."
  "Sue checked a display place and a separate waiting place." :pattern "check the rack places with ?thing" :after #("compare-letters"))
 (Beat "compare-plans" "compare-plans" zora.id
  "Zora compares the two plans. The group can place the practice plate at the open rack place with a label saying ‘first letter E or F; rest unknown’, or put it at the waiting place with a note until more evidence turns up. Neither plan names an owner or changes an actual museum record."
  "Zora compared an uncertain display label with keeping the plate aside." :pattern "compare the plate plans with ?thing" :after #("check-rack"))
 (Beat "choose-label" "choose-label" niall.id
  "Niall chooses to show the practice plate with its uncertainty. Sue agrees to the wording ‘first letter E or F; rest unknown’. Zora checks that the label has not silently become one letter or a person's name. The plate is still on the tray until Niall places it."
  "Niall chose an E-or-F label for the practice plate." :pattern "choose the uncertain label with ?thing" :after #("compare-plans") :group "choice")
 (Beat "hang-label" "hang-label" niall.id
  "Niall places the worn practice plate at the open rack place and puts the separate E-or-F label beside it. Sue reads the label: ‘first letter E or F; rest unknown’. Zora confirms the full name has not been guessed. The rack peg of the museum stays where it was; the group uses the separate support."
  "Niall placed the plate and its uncertain label at the open rack place." :pattern "place the labelled plate with ?thing" :after #("choose-label") :reveal #(#(plate display) #(label display)))
 (Beat "finish-label" "finish-label" sue.id
  "Sue reads the E-or-F label beside the worn plate at the rack. The two paper reference letters stay on the tray, and the note records why the missing lower part prevents a choice. Niall keeps the staff rack under his care. Nobody claims a name or a history for an object from the incomplete mark."
  "The practice plate is displayed with a limited E-or-F label." :pattern "finish the labelled plate with ?thing" :after #("hang-label") :group "ending")
 (Beat "choose-wait" "choose-wait" niall.id
  "Niall chooses to keep the practice plate aside until there is more evidence. Sue agrees the note should say why neither E nor F can be selected yet. Zora leaves the E-or-F display label blank. The plate is still on the check tray until Niall moves it."
  "Niall chose to keep the plate aside while the letter remains open." :pattern "choose the waiting plate with ?thing" :after #("compare-plans") :group "choice")
 (Beat "save-plate" "save-plate" niall.id
  "Niall moves the practice plate from the check tray to the separate waiting place. Sue writes on the note that both E and F fit the remaining strokes and the lower part is missing. The display label stays blank on the tray. No single letter is assigned to the rack."
  "Niall moved the plate aside with a note of both possible readings." :pattern "set the plate aside with ?thing" :after #("choose-wait") :reveal #(#(plate wait)))
 (Beat "finish-wait" "finish-wait" sue.id
  "Sue reads the note beside the waiting plate. The two reference letters and blank display label remain on the check tray, and the open rack place has no assigned letter. Niall keeps the staff rack under his care. The group has preserved the uncertainty for a later check rather than inventing a full name."
  "The plate waits aside with both possible readings recorded." :pattern "finish the waiting plate with ?thing" :after #("save-plate") :group "ending")
 (Beat "ask-peg" "ask-peg" niall.id
  "Niall points to the rack peg of the museum. It is kept at Nameplate Rack and he may shift it, but the group has no reason to move it for this separate practice plate. The visitor is not offered the peg; Niall uses a separate support for the uncertain display."
  "Niall retained the staff rack peg at its place." :pattern "ask ?thing about the peg" :after #("prepare"))
 (Beat "ask-missing" "ask-missing" sue.id
  "Sue points to the missing lower part of the plate. It is not a faint lower bar that someone can read by looking harder; that part is not available in this exercise. The remaining two upper bars are real, but they cannot settle whether a lower bar once was there."
  "Sue distinguished visible upper strokes from the missing lower part." :pattern "ask ?thing about the missing part" :after #("check-e"))
 (Beat "ask-name" "ask-name" zora.id
  "Zora says even a certain first letter would not identify a whole person from this separate practice plate. Here the first letter is uncertain too. She prefers to state both possible letters and the missing part rather than supply a full name from a guess."
  "Zora declined to invent a full name for the practice plate." :pattern "ask ?thing about the name" :after #("compare-letters"))
 (Beat "ask-display" "ask-display" sue.id
  "Sue says an E-or-F label can be useful if it is beside the plate and clearly says the rest is unknown. It does not turn the practice piece into evidence of a real person's name. She can also accept putting the plate aside if Niall prefers."
  "Sue described the limits of an uncertain label." :pattern "ask ?thing about the label" :after #("check-rack"))
 (Beat "ask-later" "ask-later" niall.id
  "Niall says a later check would need new evidence; repeating the same two reference cards cannot restore the missing lower part. He will record what the group did today without promising a future answer. The visitor's one supervised visit remains limited to this comparison."
  "Niall limited the record to the evidence actually available today." :pattern "ask ?thing about later evidence" :after #("compare-plans")))
 :rooms [road.id store.id rack.id] :cast {niall.id road.id sue.id road.id zora.id road.id}
 :props {peg.id None plate None e-card None f-card None tray None display None wait None label None note None}
 :local {plate (Entity "feature" "the worn practice nameplate" #("practice plate" "plate") "A separate practice plate whose first letter is missing at the bottom.") e-card (Entity "feature" "the paper E reference" #("e reference" "e card") "A clear paper E with three bars.") f-card (Entity "feature" "the paper F reference" #("f reference" "f card") "A clear paper F with two upper bars.") tray (Entity "feature" "the letter check tray" #("check tray" "tray") "A tray for the practice plate and paper references.") display (Entity "feature" "the open rack place" #("open place") "A separate place to display the practice plate.") wait (Entity "feature" "the plate waiting place" #("waiting place") "A place to keep the plate aside while its letter remains open.") label (Entity "feature" "the separate letter label" #("letter label" "label") "A paper label for a limited reading if chosen.") note (Entity "feature" "Sue's letter note" #("note") "A note for the visible strokes and missing lower part.")}
 :fixtures [peg.id plate e-card f-card tray display wait label note] :open-holders {tray "on" display "on" wait "on"} :aliases {niall.id #("niall") sue.id #("sue") zora.id #("zora")}
 :answers {"what did the letters show" evidence-answer "where is the practice plate" result-answer "what name was proved" scope-answer} :village v))
(defclass RackLetter [story-type]
 (defn before-travel [self room]
  (when (in room #(store.id rack.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Niall must invite you for the supervised rack comparison first.")))
   (when (and (= room store.id) (= self.location road.id) (in rack.id self.visited)) (raise (RuleError "That supervised store visit has ended; the staff room is closed to this visitor.")))
   (when (and (= room rack.id) (in rack.id self.visited)) (raise (RuleError "That supervised rack visit has ended; the staff room is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-f") (not (in "check-e" self.story))) "First compare the E reference with Zora, then compare F with Sue.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-missing") (in "compare-letters" self.story)) (.play-beat (super) (beat._replace :reply "Sue says the lower part is still missing. Both E and F matched the remaining strokes, so the group has not proved which letter was on the plate." :reason "Sue described the missing part after both reference checks."))
        (and (= beat.id "ask-display") (in "hang-label" self.story)) (.play-beat (super) (beat._replace :reply "Sue reads the label now beside the plate: first letter E or F, rest unknown. It is a limited practice display, not a person's name." :reason "Sue read the displayed uncertainty label."))
        (and (= beat.id "ask-display") (in "save-plate" self.story)) (.play-beat (super) (beat._replace :reply "Sue says the display label remains blank and the practice plate is now at the waiting place. The note preserves both possible readings." :reason "Sue described the saved plate and blank label."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item plate) (cond (in "hang-label" self.story) "The worn practice plate is at the open rack place beside its E-or-F label." (in "save-plate" self.story) "The worn practice plate is at the waiting place while the first letter remains unknown." True "The worn practice plate is on the check tray, with its lower first-letter strokes missing.")
        (= item display) (if (in "hang-label" self.story) "The open rack place holds the worn practice plate and its E-or-F label." "The open rack place has no practice plate assigned.")
        (= item wait) (if (in "save-plate" self.story) "The waiting place holds the worn practice plate; neither first letter is assigned." "The waiting place is empty.")
        (= item label) (if (in "hang-label" self.story) "The label says first letter E or F; the rest is unknown." "The separate display label is blank.")
        (= item note) (if (or (in "hang-label" self.story) (in "save-plate" self.story)) "Sue's note says E and F both fit the remaining strokes because the lower part is missing." "Sue's note is ready for the comparison.")
        True (.description (super) item))))
(setv story-type RackLetter entry-room road.id anchor-facts #("kingfisher-museum-store-nameplate-rack" "kingfisher-museum-store-nameplate-rack-rack-peg" "kingfisher-museum-store" "leat-road" "niall-price" "sue-hale" "zora-fay")
 walkthroughs {"finish-label" #("ask niall about the nameplate" "ask sue about the worn letter" "ask zora about the first guess" "ask niall to invite us inside" "go to kingfisher museum store" "go to nameplate rack" "prepare the letter check with niall" "compare the e with zora" "compare the f with sue" "compare both readings with niall" "check the rack places with sue" "compare the plate plans with zora" "choose the uncertain label with niall" "place the labelled plate with niall" "finish the labelled plate with sue")
 "finish-wait" #("ask niall about the nameplate" "ask sue about the worn letter" "ask zora about the first guess" "ask niall to invite us inside" "go to kingfisher museum store" "go to nameplate rack" "prepare the letter check with niall" "compare the e with zora" "compare the f with sue" "compare both readings with niall" "check the rack places with sue" "compare the plate plans with zora" "choose the waiting plate with niall" "set the plate aside with niall" "finish the waiting plate with sue")})
(setv optional-walkthroughs {"finish-label" #("ask niall about the nameplate" "ask sue about the worn letter" "ask zora about the first guess" "ask niall to invite us inside" "go to kingfisher museum store" "go to nameplate rack" "prepare the letter check with niall" "ask niall about the peg" "compare the e with zora" "ask sue about the missing part" "compare the f with sue" "compare both readings with niall" "ask zora about the name" "check the rack places with sue" "ask sue about the label" "compare the plate plans with zora" "ask niall about later evidence" "choose the uncertain label with niall" "place the labelled plate with niall" "finish the labelled plate with sue")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
