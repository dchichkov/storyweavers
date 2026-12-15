"A family makes sure a hand cue can actually be seen."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) lead (v.fact "bramble-lead") bramble (v.fact "bramble") nora (v.fact "nora-vale") kit (v.fact "kit-vale") ida (v.fact "ida-vale") home (v.fact "four-wren-lane") street (v.one home.id "street") road (v.fact "rose-bend") table "bramble-view-table" screen "bramble-view-screen" gap "bramble-view-gap" first "bramble-view-first-place" second "bramble-view-second-place" cue "bramble-view-cue" clip "bramble-view-clip" note "bramble-view-note")
(assert (= (get home.fields "access") "family"))
(assert (= (lead.one "owner") nora.id))
(assert (= (lead.one "used-with") bramble.id))
(assert (lead.allowed? "attach" kit.id))
(assert (lead.allowed? "lend" nora.id))
(assert (in nora.id (kit.targets "parent")))
(assert (in ida.id (nora.targets "parent")))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("bramble-lead" "bramble" "nora-vale" "kit-vale" "ida-vale" "four-wren-lane" "wren-lane" "rose-bend"))
(defn lead-place [w] (at-item w lead.id))
(defn agreement [w] (cond (in "lend" w.story) "Nora lent Kit the red lead for this short practice; he holds it and will return it." (in "permission" w.story) "Nora agreed that Kit may attach and hold her lead for this practice; she has not handed it over yet." True "Nora has not agreed to lend her lead for this practice."))
(defn plan [w] (cond (in "ida-move" w.story) "Ida chose to move and is now at the clear place." (in "kit-move" w.story) "Kit chose to move and he and Bramble are now at the clear place." (in "choose-ida" w.story) "Ida chose to move; she has not moved yet." (in "choose-kit" w.story) "Kit chose to move with Bramble; they have not moved yet." True "The family has not chosen who will change place."))
(defn view-state [w] (cond (in "ida-move" w.story) "Ida is at the clear place. Kit and Bramble remain at the first place; Ida has a clear view when Kit raises his hand." (in "kit-move" w.story) "Kit and Bramble are at the clear place. Ida remains at her garden-side place and can see Kit's hand." (in "show-blocked" w.story) "Ida saw that the screen hid Kit's hand from the garden-side place; nobody has tested a new place yet." True "The group has not tested whether Ida has a clear view when Kit raises his hand."))
(defn return-plan [w] (cond (in "end-ida" w.story) "Ida stays at the clear place for this practice; Kit holds the lead and will return it to Nora afterward." (in "end-kit" w.story) "Kit and Bramble stay at the clear place for this practice; Kit holds the lead and will return it to Nora afterward." True "The family has not yet settled a practice place."))
(setv story-type (connected-story "A Hand Beyond the Screen" street.id
 "Kit wants to show Ida the hand he uses when he asks Bramble to wait. A screen by the garden hides part of the view. Nora owns Bramble's red lead and can lend it to Kit; only she or Kit may attach it. Ida wants to stay near her garden work if she can, while Kit wants a place where Bramble can see him too. They will test the view before deciding who should move."
 "Ask Nora about the lead, test the blocked view, and arrange a place where Ida has a clear view when Kit raises his hand."
 {"end-ida" #("ida-at-the-opening" "Ida joins Kit at the clear place to watch.") "end-kit" #("kit-at-the-opening" "Kit and Bramble move to the clear place while Ida stays by the garden.")}
 #((Beat "ask-kit" "ask-kit" kit.id
 "Kit raises an open hand, then lowers it before Bramble has to do anything. ‘I want to show Ida how I ask him to wait before we go out,’ he says. ‘But I don't know what she can see from her side of the screen.’ Nora has Bramble's red lead beside her. Ida calls from the garden side that she would like to watch without leaving her work if possible."
 "Kit wants Ida to see a hand cue before the walk." :pattern "ask ?thing about the hand cue")
 (Beat "ask-ida" "ask-ida" ida.id
 "Ida steps to the edge of her garden work. ‘I can hear Kit from here,’ she says, ‘but that does not mean I can see his hand. Please don't ask me to pretend I saw it.’ She offers to point to the last place she can actually see. Kit agrees to leave his hand down until they are ready to test."
 "Ida will report what she can actually see." :after #("ask-kit") :pattern "ask ?thing about her view")
 (Beat "permission" "permission" nora.id
 "Nora says the lead belongs to her and is for Bramble. She agrees that Kit may attach it and hold it for this short practice, then return it to her. ‘You may watch with Ida,’ she tells you, ‘but please don't take the lead or try to attach it yourself.’ Kit asks her to hand it over only when everyone is ready."
 "Nora agreed to Kit attaching and holding her lead for the practice." :after #("ask-ida") :pattern "ask ?thing about the lead")
 (Beat "lend" "lend" nora.id
 "Nora hands Kit the red lead. Kit checks the brass clip and, with Nora beside him, attaches it to Bramble's collar. Bramble stands near his leg; the lead hangs loose. ‘I have the end,’ Kit says. ‘Please tell me before you move so I can give him room.’ Ida is still on the garden side, and no view has been tested yet."
 "Kit took the permitted lead and attached it to Bramble." :after #("permission") :reveal #(#(lead.id kit.id) #(clip bramble.id) #(table street.id) #(screen table) #(first street.id) #(gap street.id) #(second street.id) #(cue None) #(note table)) :pattern "ask ?thing to lend the lead")
 (Beat "set-places" "set-places" kit.id
 "Kit takes Bramble to a marked place on the public side of the screen. Ida stands at her garden-side place, where the screen is between her and his hand. Nora stays close enough to see Kit and Bramble. You stand beside Ida and ask her to describe her view, not what she thinks must be happening."
 "The family took the first places for a view test." :after #("lend") :reveal #(#(kit.id first) #(bramble.id first) #(ida.id second)) :pattern "set the first places with ?thing")
 (Beat "show-blocked" "show-blocked" kit.id
 "Kit lifts his hand once on his side of the screen. Nora can see it from beside him. Ida says, ‘I can see your shoulder, but the screen hides your hand.’ You can see the same from her place. Kit lowers his hand. Bramble looks toward Kit, but nobody says that a hidden gesture was seen by Ida."
 "Ida saw that the screen hid Kit's raised hand." :after #("set-places") :reveal #(#(cue first)) :pattern "show the first hand cue with ?thing")
 (Beat "compare" "compare" ida.id
 "Ida points to the clear place at the end of the screen. ‘If I go there, I can stand by Kit and watch him. If Kit comes there with Bramble instead, I can stay by my work and look through the opening.’ Nora asks them to choose before anyone moves, and to leave enough room for Bramble. Kit says either can work, but he wants to test rather than assume."
 "The family compared two ways to see past the screen." :after #("show-blocked") :pattern "compare the clear places with ?thing")
 (Beat "choose-ida" "choose-ida" ida.id
 "Ida chooses to come to the clear place. ‘I can leave the garden work for one short practice,’ she says. Kit will keep Bramble where he is. Nora checks that Ida wants to make the move herself. Ida says yes, but she has not stepped away yet; the first view is still blocked."
 "Ida chose to move; she has not moved yet." :after #("compare") :group "place" :pattern "choose ida to move with ?thing")
 (Beat "ida-move" "ida-move" ida.id
 "Ida walks to the clear place at the end of the screen. Kit and Bramble stay where they are. Kit raises the same hand again, then lowers it. ‘Now I can see your fingers,’ Ida says. She points to her new place. Nora watches the lead stay loose and asks Bramble to have a quiet moment before any further cue."
 "Ida moved and saw Kit's hand from the clear place." :after #("choose-ida") :reveal #(#(ida.id gap)) :pattern "move ida to the opening with ?thing")
 (Beat "ida-check" "ida-check" kit.id
 "Kit asks Bramble to wait and shows his open hand. Bramble pauses beside him; Kit praises the pause and lowers his hand. Ida says she saw the hand before she saw Bramble stop. ‘I couldn't see it from my old place,’ she adds. Nora says a single pause today does not mean Bramble will always wait, and Kit agrees to watch him each time."
 "Ida saw the hand cue and Bramble paused beside Kit." :after #("ida-move") :pattern "try the hand cue with ?thing")
 (Beat "end-ida" "end-ida" ida.id
 "Ida stays at the opening to watch one more quiet practice. Her garden work waits for a moment. Kit keeps the lead in his hand with Bramble beside him, and Nora remains close. ‘When we finish, bring my lead back to me,’ she says. Kit agrees. Ida can describe what she saw without claiming she saw the first hidden gesture."
 "Ida watches from the opening; Kit keeps the lead for this practice." :after #("ida-check") :reveal #(#(note gap)) :pattern "finish with ida at the opening with ?thing")
 (Beat "choose-kit" "choose-kit" kit.id
 "Kit chooses to bring Bramble to the clear place. Ida can stay beside her garden work. Nora asks Kit to move slowly and watch the lead while he changes position. He agrees. He and Bramble are still at the first place; Ida cannot yet see around the screen."
 "Kit chose to move with Bramble; they have not moved yet." :after #("compare") :group "place" :pattern "choose kit to move with ?thing")
 (Beat "kit-move" "kit-move" kit.id
 "Kit invites Bramble to the clear place. Bramble follows beside him; the lead remains in Kit's hand. Ida stays at her garden-side place. Kit raises the same hand and lowers it. ‘I can see your fingers through the opening now,’ Ida says. Nora watches that Bramble has room and asks Kit to pause before the next cue."
 "Kit and Bramble moved; Ida saw the hand from her garden-side place." :after #("choose-kit") :reveal #(#(kit.id gap) #(bramble.id gap)) :pattern "move kit to the opening with ?thing")
 (Beat "kit-check" "kit-check" kit.id
 "Kit asks Bramble to wait and shows his open hand. Bramble pauses beside him; Kit praises the pause and lowers his hand. From her garden-side place Ida says she saw the hand first and then Bramble stop. Nora reminds them that this is one pause, not a promise about every future walk. Kit agrees to check Bramble rather than assume."
 "Ida saw the hand cue from her place and Bramble paused." :after #("kit-move") :pattern "try the waiting cue with ?thing")
 (Beat "end-kit" "end-kit" ida.id
 "Ida stays by her garden work while Kit and Bramble remain at the opening for one more quiet practice. Nora stays close and asks Kit to return the lead when they finish. Kit agrees. Ida can say what she saw through the opening and still admit that the first raised hand was hidden by the screen."
 "Kit and Bramble remain at the opening; Ida stays by her work." :after #("kit-check") :reveal #(#(note second)) :pattern "finish with kit at the opening with ?thing")
 (Beat "detail-lead" "detail-lead" nora.id "Nora says the red lead is hers, and she has lent it to Kit for this practice. He may attach it; a visitor may not take it." "Nora explained the lead agreement." :after #("lend") :pattern "ask ?thing who holds the lead")
 (Beat "detail-hidden" "detail-hidden" ida.id "Ida says she saw Kit's shoulder during the first test, but the screen hid his hand. She will not say she saw the hand merely because she could hear him." "Ida recalled the first blocked view." :after #("show-blocked") :pattern "ask ?thing about the first view")
 (Beat "detail-dog" "detail-dog" nora.id "Nora says Bramble is a dog, not a mark on a plan. If he turns away, pulls, or needs to rest, they can stop and make room rather than insist that a cue must work." "Nora described watching Bramble during practice." :after #("lend") :pattern "ask ?thing about watching bramble")
 (Beat "detail-choice" "detail-choice" kit.id "Kit says both places can be tested. One asks Ida to leave her work briefly; the other asks him to move with Bramble. The person holding the lead must still watch the dog." "Kit compared the two changes of place." :after #("compare") :pattern "ask ?thing what the choice changes")
 (Beat "detail-work" "detail-work" ida.id "Ida says her work can wait briefly, but she likes being asked before anyone decides for her. If she stays, she can continue it while watching through the opening." "Ida described her own garden work." :after #("ask-ida") :pattern "ask ?thing about her work")
 (Beat "detail-hand" "detail-hand" kit.id "Kit says the raised hand is a cue he gives Bramble. He does not need to keep it raised after the pause. Ida wants to see the gesture itself, not just its result." "Kit explained why the hand matters." :after #("ask-kit") :pattern "ask ?thing why the hand matters")
 ) :rooms [street.id road.id home.id] :closed [home.id] :cast {nora.id street.id kit.id street.id ida.id street.id bramble.id street.id} :props {lead.id nora.id table None screen None first None second None gap None cue None clip None note None}
 :local {table (Entity "feature" "the garden view table" #("table") "A small table clear of the public path.") screen (Entity "feature" "the garden screen" #("screen") "A screen stands between the first places; its end leaves a clear opening.") first (Entity "feature" "Kit's first place" #("first place") "Kit's starting place on the public side of the screen.") second (Entity "feature" "Ida's garden-side place" #("garden side place") "Ida's place beside her garden work.") gap (Entity "feature" "the clear opening" #("opening") "A clear place at the end of the screen.") cue (Entity "feature" "the hand cue" #("hand cue") "Kit raises and lowers an open hand.") clip (Entity "feature" "the brass lead clip" #("clip") "Kit attached the brass clip to Bramble's collar.") note (Entity "feature" "the practice note" #("note") "A note of where the family is practicing.")}
 :fixtures [lead.id table screen first second gap cue clip note] :open-holders {table "on" first "on" second "on" gap "on"} :aliases {nora.id #("nora") kit.id #("kit") ida.id #("ida") bramble.id #("bramble") lead.id #("lead")}
 :answers {"where is brambles lead" lead-place "what did nora agree" agreement "who will move" plan "what can ida see" view-state "what is the practice plan" return-plan} :village v))
(defclass BrambleGardenView [story-type]
 (defn play-beat [self beat]
  (cond (= beat.id "detail-lead") (.play-beat (super) (beat._replace :reply (+ (agreement self) " " (lead-place self))))
        (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (plan self) " " (view-state self))))
        True (.play-beat (super) beat))))
(setv story-type BrambleGardenView)
(setv walkthroughs {"end-ida" #("ask kit about the hand cue" "ask ida about her view" "ask nora about the lead" "ask nora to lend the lead" "set the first places with kit" "show the first hand cue with kit" "compare the clear places with ida" "choose ida to move with ida" "move ida to the opening with ida" "try the hand cue with kit" "finish with ida at the opening with ida")
 "end-kit" #("ask kit about the hand cue" "ask ida about her view" "ask nora about the lead" "ask nora to lend the lead" "set the first places with kit" "show the first hand cue with kit" "compare the clear places with ida" "choose kit to move with kit" "move kit to the opening with kit" "try the waiting cue with kit" "finish with kit at the opening with ida")})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
