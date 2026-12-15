"Zora's Practice Box"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) place (v.fact "leat-road-lifeguard-shed-throw-line-box") shed (v.one place.id "building") road (v.one shed.id "street") zora (v.one shed.id "stewards") eli (v.fact "eli-fay") vik (v.fact "vik-crow") marker (v.fact "leat-road-lifeguard-shed-throw-line-box-location-marker") table "practice-box-table" box "practice-box-personal-box" inside "practice-box-covered-inside" lid "practice-box-lid" first "practice-box-first-marker" second "practice-box-second-marker" tray "practice-box-tray" label "practice-box-label" cord "practice-box-own-cord" spare "zora-spare-practice-cord" start "practice-box-start" trial "practice-box-trial-place")
(assert (= "staff" (get shed.fields "access"))) (assert (= "staff" (get place.fields "access"))) (assert (shed.allowed? "manage" zora.id)) (assert (= zora.id (eli.one "parent"))) (assert (in vik.id (zora.targets "neighbor"))) (assert (= shed.id (marker.one "owner")))
(defn contents [w] (cond (in "close-box" w.story) "The practice box is closed; Eli's two play markers are under its lid and not visible." (in "open-box" w.story) "The practice box is open and both play markers are visible inside." (in "prepare" w.story) "The practice box is closed; its contents have not yet been shown." True "Zora has not yet set out her practice box."))
(defn label-answer [w] (cond (in "tie-final" w.story) "The PRACTICE card is tied outside Zora's closed box with her own cord." (in "place-card" w.story) "The PRACTICE card is beside Zora's open box." (in "choose-tie" w.story) "The closed plan is chosen, but the card and cord are still on the tray." (in "choose-open" w.story) "The open plan is chosen, but the card is still on the tray." (in "tie-trial" w.story) (if (in "clear-trial" w.story) "The card and cord are back on the tray after the short test; no final arrangement is set." "The card is tied to the open practice box for the short test.") (in "write-card" w.story) "The PRACTICE card is written but remains separate." (in "prepare" w.story) "The practice card is blank." True "The card has not yet been set out."))
(defn scope [w] "The personal box, play markers and cotton cord are for a table game. They do not test or certify the shed's real equipment.")
(setv base (connected-story "Zora's Practice Box" road.id
 "Zora brings her own small box for Eli's counting game to the staff Throw Line Box. They test a cord on the practice card and choose whether to close and label their personal box or leave its markers visible."
 "Keep the personal game clear of real equipment and leave the agreed box arrangement."
 {"finish-tie" #("finish-tie" "The practice box is closed with its card tied outside.") "finish-open" #("finish-open" "The practice box is open with its card beside it.")}
 #(
 (Beat "ask-zora" "ask-zora" zora.id
  "Zora manages the staff lifeguard shed. She has brought her own small empty practice box and two separate play markers for a counting game with Eli. The actual Throw Line Box and its location marker are staff equipment; the personal practice box is not rescue gear. Zora wants Eli to know which box is theirs before they put the game away."
  "Zora manages the staff lifeguard shed." :pattern "ask ?thing about the practice box")
 (Beat "ask-eli" "ask-eli" eli.id
  "Eli says he wants the two play markers to stay together in the practice box, but also wants to see them when he starts the game again. He likes the idea of a PRACTICE card. Zora says they can choose a closed box with the card attached or an open box with the card beside it. Neither plan changes the real equipment."
  "Eli says he wants the two play markers to stay together in the practice box, but also wants to see them when he starts the game again." :pattern "ask ?thing about the two markers" :after #("ask-zora"))
 (Beat "ask-vik" "ask-vik" vik.id
  "Vik says the practice card should name the personal box without being mistaken for the shed location marker. Zora offers to test a short cord of her own for holding the card on the practice box. Vik can watch the actual card and box during a short table movement. Eli can then help choose the arrangement."
  "Vik says the practice card should name the personal box without being mistaken for the shed location marker." :pattern "ask ?thing about the label" :after #("ask-eli"))
 (Beat "invite" "invite" zora.id
  "Zora invites the visitor, Eli and Vik into the staff shed and Throw Line Box for one supervised practice-box visit. Zora will handle the shed location marker if needed, but it stays at its shelf. Leaving ends the visitor's invitation. The separate personal box, card, markers and cord are not rescue equipment."
  "Zora invites the visitor, Eli and Vik into the staff shed and Throw Line Box for one supervised practice-box visit." :pattern "ask ?thing for a box visit" :after #("ask-vik") :reveal #(#(zora.id place.id) #(eli.id place.id) #(vik.id place.id)))
 (Beat "prepare" "prepare" zora.id
  "Zora puts her own closed practice box on a separate table at Throw Line Box. The two play markers are inside under the lid and cannot be seen. A blank practice card, her short cotton cord and a waiting tray are beside it. The shed location marker stays at its own shelf. Nothing has been labeled or tested yet."
  "Zora puts her own closed practice box on a separate table at Throw Line Box." :pattern "set out the practice box with ?thing" :after #("invite") :reveal #(#(table place.id) #(start table) #(trial table) #(box start) #(inside box) #(lid box) #(first inside) #(second inside) #(tray table) #(label tray) #(cord tray)))
 (Beat "open-box" "open-box" zora.id
  "Zora lifts the lid from her own practice box and places it on the tray. She shows the two actual play markers inside. Eli counts them and says they are his game pieces. The box is now open, the markers are visible, and the card remains blank. The staff location marker has not moved."
  "Zora lifts the lid from her own practice box and places it on the tray." :pattern "open the practice box with ?thing" :after #("prepare") :reveal #(#(lid tray) #(first box) #(second box)))
 (Beat "write-card" "write-card" eli.id
  "Eli writes PRACTICE on the separate card and reads it to Vik. The card names their own game box, not a piece of rescue equipment. Both play markers remain visible in the open box. Zora's cord stays separate until they try it."
  "Eli writes PRACTICE on the separate card and reads it to Vik." :pattern "write the practice card with ?thing" :after #("open-box"))
 (Beat "ask-cord" "ask-cord" zora.id
  "Zora says the short cotton cord is her own, not the shed's throw line. She can use it to hold the practice card on her personal box for this test. She also has a separate spare of the same kind, but will offer it only after they have tried the arrangement. The actual shed equipment remains in its place."
  "Zora says the short cotton cord is her own, not the shed's throw line." :pattern "ask ?thing about her short cord" :after #("write-card"))
 (Beat "tie-trial" "tie-trial" zora.id
  "Zora uses her own short cord to attach the PRACTICE card to the outside of her open practice box. Eli can read the card; the two play markers remain visible inside. The cord belongs to Zora and the staff location marker has not moved. Vik will move only this personal practice box for the test."
  "Zora uses her own short cord to attach the PRACTICE card to the outside of her open practice box." :pattern "tie the practice card with ?thing" :after #("ask-cord") :reveal #(#(label box) #(cord label)))
 (Beat "test-tie" "test-tie" vik.id
  "Vik moves the personal practice box a short distance along the table and stops. The tied card stays with the box and Eli reads PRACTICE again. The two markers remain inside the open box. Zora says this is a check of her paper card and box, not a test or instruction for any real line or rescue equipment."
  "Vik moves the personal practice box a short distance along the table and stops." :pattern "move the practice box with ?thing" :after #("tie-trial") :reveal #(#(box trial)))
 (Beat "clear-trial" "clear-trial" zora.id
  "Zora opens the tie in her cord, puts it and the PRACTICE card back on the tray, and returns her practice box to its starting place. The lid remains off and both markers remain visible inside. Eli says the test showed the card stayed with this box for that short move. The group has not chosen the final arrangement."
  "Zora opens the tie in her cord, puts it and the PRACTICE card back on the tray, and returns her practice box to its starting place." :pattern "clear the practice tie with ?thing" :after #("test-tie") :reveal #(#(label tray) #(cord tray) #(box start)))
 (Beat "discuss" "discuss" eli.id
  "Eli compares the plans. They can close the practice box and tie the tested card to its outside, keeping both markers under the lid. Or they can leave the box open so the two markers are visible and set the card beside it. Zora owns the box and agrees to either plan; the shed marker stays separate."
  "Eli compares the plans." :pattern "discuss the practice box plans with ?thing" :after #("clear-trial"))
 (Beat "hear-zora" "hear-zora" zora.id
  "Zora says the lid would cover the two game markers, while the tied card could still name her practice box. She will close it only after Eli confirms both markers are inside. If they leave it open, the markers remain visible and the card can stand beside the box. Neither arrangement says the equipment is ready."
  "Zora says the lid would cover the two game markers, while the tied card could still name her practice box." :pattern "ask ?thing about closing the box" :after #("discuss"))
 (Beat "hear-eli" "hear-eli" eli.id
  "Eli likes being able to see his two markers in the open box. He also likes that a closed box keeps them under its lid. He can choose either after checking where the card will be. Vik agrees to read the final card with him, and Zora will keep ownership of her own practice items."
  "Eli likes being able to see his two markers in the open box." :pattern "ask ?thing about seeing the markers" :after #("hear-zora"))
 (Beat "choose-tie" "choose-tie" eli.id
  "Eli chooses the closed practice box with the tied card. Zora agrees. The box is still open and the markers are visible until she actually closes it; the card and cord remain on the tray for now. Eli checks that both of his play markers are inside before the lid moves."
  "Eli chooses the closed practice box with the tied card." :pattern "choose the closed labeled box with ?thing" :after #("hear-eli") :group "choice")
 (Beat "close-box" "close-box" zora.id
  "Zora puts the lid on her actual practice box. The two play markers remain inside and are no longer visible. The PRACTICE card and her short cord are still on the tray; the outside card has not yet been attached. The staff equipment and its marker remain separate."
  "Zora puts the lid on her actual practice box." :pattern "close the practice box with ?thing" :after #("choose-tie") :reveal #(#(lid box) #(first inside) #(second inside)))
 (Beat "tie-final" "tie-final" zora.id
  "Zora ties the actual PRACTICE card to the outside of her closed practice box with her own short cord. Eli reads it. The two play markers remain hidden under the lid. Vik says the card names this personal game box; it does not describe or certify the shed's real equipment."
  "Zora ties the actual PRACTICE card to the outside of her closed practice box with her own short cord." :pattern "tie the final practice card with ?thing" :after #("close-box") :reveal #(#(label box) #(cord label)))
 (Beat "finish-tie" "finish-tie" vik.id
  "Vik checks the PRACTICE card attached outside Zora's closed box and the lid covering Eli's two play markers. Zora owns the box and tie cord. The staff Throw Line Box and its location marker remain in their own place. No real line was handled or tested."
  "Vik checks the PRACTICE card attached outside Zora's closed box and the lid covering Eli's two play markers." :pattern "finish the closed practice box with ?thing" :after #("tie-final") :group "ending")
 (Beat "choose-open" "choose-open" eli.id
  "Eli chooses to keep his two play markers visible in Zora's open practice box. Zora agrees. The lid stays on the tray and the card remains separate until they place it beside the box. Zora's tested cord remains unused for this final arrangement."
  "Eli chooses to keep his two play markers visible in Zora's open practice box." :pattern "choose the open practice box with ?thing" :after #("hear-eli") :group "choice")
 (Beat "place-card" "place-card" vik.id
  "Vik places the actual PRACTICE card at the table beside the open box. Eli can see both play markers inside and read the card. The lid and Zora's cord remain on the tray. The card names their personal game box and makes no claim about the shed equipment."
  "Vik places the actual PRACTICE card at the table beside the open box." :pattern "place the practice card beside the box with ?thing" :after #("choose-open") :reveal #(#(label table)))
 (Beat "finish-open" "finish-open" zora.id
  "Zora checks the open practice box with Eli's two visible markers and the PRACTICE card beside it. Her lid and cord remain on the tray. The staff Throw Line Box and location marker stay in their own place. No real line was handled or tested."
  "Zora checks the open practice box with Eli's two visible markers and the PRACTICE card beside it." :pattern "finish the open practice box with ?thing" :after #("place-card") :group "ending")
 (Beat "ask-marker" "ask-marker" zora.id
  "Zora says the Throw Line Box location marker belongs to the shed and stays at its staff shelf. She may move or lend it, but has not offered it here. It identifies the real staff place and is separate from the PRACTICE card for her personal game box. The visitor cannot take the marker."
  "Zora says the Throw Line Box location marker belongs to the shed and stays at its staff shelf." :pattern "ask ?thing about the shed marker" :after #("prepare"))
 (Beat "ask-test" "ask-test" vik.id
  "Vik says the tied card stayed with Zora's personal box during one short table movement. Zora then opened the tie and put the card and cord back on the tray. That result concerns this practice box and card; it says nothing about a real line or a rescue."
  "Vik says the tied card stayed with Zora's personal box during one short table movement." :pattern "ask ?thing about the card test" :after #("clear-trial"))
 (Beat "offer-spare" "offer-spare" zora.id
  "Zora takes out a separate 50 cm cotton cord of her own, like the one she used for the practice-box card. She gives the spare to you to keep for a tabletop activity. Her tested cord remains with the practice box. The spare is not shed equipment, not a throw line, and does not establish a rescue method."
  "Zora takes out a separate 50 cm cotton cord of her own, like the one she used for the practice-box card." :pattern "ask ?thing for the spare practice cord" :after #("clear-trial") :reveal #(#(spare "pack")))
 ) :rooms [road.id shed.id place.id] :cast {zora.id road.id eli.id road.id vik.id road.id} :props {marker.id place.id table None box None inside None lid None first None second None tray None label None cord None spare None start None trial None}
 :local {start (Entity "feature" "the starting place" #("starting place") "The first place on the practice table.") trial (Entity "feature" "the table test place" #("test place") "The second place reached in the short table test.") table (Entity "feature" "the practice box table" #("practice table" "table") "A separate table for Zora's personal game.") box (Entity "feature" "Zora's practice box" #("practice box") "Zora's own small game box.") inside (Entity "feature" "the covered box inside" #("covered inside") "The part of the box under its lid.") lid (Entity "feature" "the practice box lid" #("practice lid") "The lid of Zora's own practice box.") first (Entity "feature" "Eli's first play marker" #("first play marker") "One of Eli's two separate game markers.") second (Entity "feature" "Eli's second play marker" #("second play marker") "The other of Eli's two separate game markers.") tray (Entity "feature" "the practice waiting tray" #("waiting tray" "tray") "A separate tray for the lid, card and cord.") label (Entity "feature" "the practice card" #("practice card") "A separate card for the personal game box.") cord (Entity "feature" "Zora's tested short cord" #("tested cord") "Zora's own short cotton cord used on her practice box.") spare (Entity "item" "Zora's spare practice cord" #("spare practice cord" "spare cord") "A separate 50 cm cotton cord Zora gave for a tabletop activity; it is not shed equipment or a throw line.")}
 :fixtures [marker.id table box inside lid first second tray label cord start trial] :open-holders {table "on" start "on" trial "on" box "in" tray "on" label "on"} :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik") marker.id #("shed marker")} :answers {"what is visible in the practice box" contents "where is the practice card" label-answer "what does this test establish" scope "where is the shed marker" (fn [w] (at-item w marker.id))} :village v))
(defclass PracticeBox [base]
 (defn before-travel [self room]
  (when (in room #(shed.id place.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Zora must invite you for the supervised practice-box visit first.")))
   (when (and (= room shed.id) (= self.location road.id) (in place.id self.visited)) (raise (RuleError "The supervised visit has ended; the staff shed is closed.")))
   (when (and (= room place.id) (in place.id self.visited)) (raise (RuleError "The supervised visit has ended; Throw Line Box is closed."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "tie-final") (not (in "close-box" self.story))) "Eli has not chosen the closed plan and Zora has not closed the practice box." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-test") (or (in "tie-final" self.story) (in "place-card" self.story))) (.play-beat (super) (beat._replace :reply (+ "Vik says the earlier tied card stayed on the box during the short table movement. " (label-answer self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item box) (contents self) (= item label) (if (in "write-card" self.story) (+ "The card says PRACTICE. " (label-answer self)) "The practice card is blank.") True (.description (super) item))))
(setv story-type PracticeBox entry-room road.id anchor-facts #("leat-road-lifeguard-shed-throw-line-box" "leat-road-lifeguard-shed-throw-line-box-location-marker" "leat-road-lifeguard-shed" "kingfisher-way" "zora-fay" "eli-fay" "vik-crow")
 walkthroughs {"finish-tie" #("ask zora about the practice box" "ask eli about the two markers" "ask vik about the label" "ask zora for a box visit" "go to leat road lifeguard shed" "go to throw line box" "set out the practice box with zora" "open the practice box with zora" "write the practice card with eli" "ask zora about her short cord" "tie the practice card with zora" "move the practice box with vik" "clear the practice tie with zora" "discuss the practice box plans with eli" "ask zora about closing the box" "ask eli about seeing the markers" "choose the closed labeled box with eli" "close the practice box with zora" "tie the final practice card with zora" "finish the closed practice box with vik") "finish-open" #("ask zora about the practice box" "ask eli about the two markers" "ask vik about the label" "ask zora for a box visit" "go to leat road lifeguard shed" "go to throw line box" "set out the practice box with zora" "open the practice box with zora" "write the practice card with eli" "ask zora about her short cord" "tie the practice card with zora" "move the practice box with vik" "clear the practice tie with zora" "discuss the practice box plans with eli" "ask zora about closing the box" "ask eli about seeing the markers" "choose the open practice box with eli" "place the practice card beside the box with vik" "finish the open practice box with zora")})
(setv optional-walkthroughs {"finish-tie" #("ask zora about the practice box" "ask eli about the two markers" "ask vik about the label" "ask zora for a box visit" "go to leat road lifeguard shed" "go to throw line box" "set out the practice box with zora" "ask zora about the shed marker" "open the practice box with zora" "write the practice card with eli" "ask zora about her short cord" "tie the practice card with zora" "move the practice box with vik" "clear the practice tie with zora" "ask vik about the card test" "ask zora for the spare practice cord" "discuss the practice box plans with eli" "ask zora about closing the box" "ask eli about seeing the markers" "choose the closed labeled box with eli" "close the practice box with zora" "tie the final practice card with zora" "finish the closed practice box with vik")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
