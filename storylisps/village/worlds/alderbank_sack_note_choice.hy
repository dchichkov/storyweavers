"The Note in Salim's Sack"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) step (v.fact "wren-weigh-house-sack-step") house (v.one step.id "building") road (v.one house.id "street") ada (v.one house.id "stewards") salim (v.fact "salim-dari") morgan (v.fact "morgan-dill") mat (v.fact "wren-weigh-house-sack-step-grip-mat") sack "sack-note-salims-sack" note "sack-note-private-note" spare "sack-note-house-spare" tray "sack-note-tray" waiting "sack-note-house-place" board "sack-note-board" view "sack-note-visible-sack")
(assert (= "public" (get step.fields "access"))) (assert (= "outside" (get step.fields "setting"))) (assert (= "staff" (get house.fields "access"))) (assert (house.allowed? "manage" ada.id)) (assert (= house.id (mat.one "owner"))) (assert (= step.id (get (v.initial-placement mat.id) 0))) (assert (in morgan.id (ada.targets "neighbor")))
(defn note-answer [w] (cond (in "remove-note" w.story) "Salim removed his folded note and holds it; nobody has read or borrowed it." (in "choose-spare" w.story) "Salim holds his own sack with his folded note still inside; nobody has read it." (in "check-sack" w.story) "Salim found his folded note inside his sack on the tray; it has not been read." True "Salim has not yet checked the inside of his sack."))
(defn loan-answer [w] (cond (in "return-sack" w.story) "Ada returned the folded sack to Salim, ending the short loan; his note remains separate with him." (in "fold-salim" w.story) "Ada folded Salim's borrowed sack on the work board and has not yet returned it." (in "lend-sack" w.story) "Salim lent his empty sack to Ada for one fold; he keeps his note." (in "fold-spare" w.story) "Salim kept his own sack and note; Ada folded the house spare." (in "choose-spare" w.story) "Salim kept his own sack and note; Ada has not yet folded the house spare." True "Salim has not yet lent his sack."))
(defn fold-answer [w] (cond (in "fold-salim" w.story) "Ada folded Salim's empty sack; the house spare remains unfolded." (in "fold-spare" w.story) "Ada folded the house spare; Salim kept his own sack with the note inside." True "Neither sack has yet been folded for the lesson."))
(setv base (connected-story "The Note in Salim's Sack" road.id
 "Salim offers his sack for Ada's folding lesson, but finds a folded private note inside. He can remove the note and lend his empty sack for one fold, or keep both while Ada uses the house spare."
 "Let Salim decide what to do with his note and use only the sack whose owner agrees."
 {"finish-loan" #("finish-loan" "Ada folds and returns Salim's sack; he holds his note separately.") "finish-spare" #("finish-spare" "Ada folds the house spare while Salim keeps his sack and note together.")}
 #(
 (Beat "ask-ada" "ask-ada" ada.id
  "Ada manages the Wren Weigh House and wants to show a simple way to fold an empty sack at the public Sack Step. Salim has brought his own sack and offered to lend it if it is empty. Ada also has a separate house practice sack. The house grip mat remains at the step."
  "Ada manages the Wren Weigh House and wants to show a simple way to fold an empty sack at the public Sack Step." :pattern "ask ?thing about the sack step")
 (Beat "ask-salim" "ask-salim" salim.id
  "Salim says he thinks his own sack is empty, but wants to check before deciding whether to lend it. He can allow Ada to fold it for this practice and expect it back, or keep it and let Ada use the house spare. Ada agrees that Salim controls his own sack and that a possible offer is not yet a loan."
  "Salim says he thinks his own sack is empty, but wants to check before deciding whether to lend it." :pattern "ask ?thing about his sack" :after #("ask-ada"))
 (Beat "ask-morgan" "ask-morgan" morgan.id
  "Morgan says a folded empty sack is easier for the group to put away after this demonstration. The practice is only a folding lesson, not a test of how much a sack can carry. Morgan will watch the actual sack used and help keep the public step clear. Ada says either available sack can be folded."
  "Morgan says a folded empty sack is easier for the group to put away after this demonstration." :pattern "ask ?thing about the practice" :after #("ask-salim"))
 (Beat "visit" "visit" ada.id
  "Ada invites the group to the public Sack Step outside the staff weigh house. The house grip mat stays in its normal place; the visitor is not invited into the staff building. Salim carries his own sack. Ada brings a separate house practice sack and a work board for the brief lesson."
  "Ada invites the group to the public Sack Step outside the staff weigh house." :pattern "visit the sack step with ?thing" :after #("ask-morgan") :reveal #(#(ada.id step.id) #(salim.id step.id) #(morgan.id step.id)))
 (Beat "prepare" "prepare" ada.id
  "Salim sets his own closed sack on a separate waiting tray. Ada places the house spare at its own waiting place and the work board beside it. The actual grip mat remains at the Sack Step. Salim's sack has not yet been checked, and neither sack has been folded or lent."
  "Salim sets his own closed sack on a separate waiting tray." :pattern "set out the sack places with ?thing" :after #("visit") :reveal #(#(tray step.id) #(waiting step.id) #(board step.id) #(sack tray) #(spare waiting) #(view step.id)))
 (Beat "check-sack" "check-sack" salim.id
  "Salim opens his own sack and finds a folded note inside. He says it is his private note. Nobody opens or reads it. Ada agrees that the sack is not empty yet and will not take it for practice until Salim decides what to do. The note remains inside his sack on the tray."
  "Salim opens his own sack and finds a folded note inside." :pattern "check salims sack with ?thing" :after #("prepare"))
 (Beat "hear-note" "hear-note" salim.id
  "Salim says he had forgotten the folded note was in his sack. He can take it out himself before lending the empty sack, or keep both together and ask Ada to use the house spare. He does not want anyone to read the note. Ada agrees that the note is Salim's, whether or not the sack is lent."
  "Salim says he had forgotten the folded note was in his sack." :pattern "ask ?thing about the note" :after #("check-sack"))
 (Beat "check-spare" "check-spare" ada.id
  "Ada opens the separate house practice sack and checks that it is empty. She owns the decision to use it for this lesson on behalf of the weigh house. Morgan confirms that it is a different object from Salim's sack. Salim's folded note remains inside his own sack; nobody has made a loan yet."
  "Ada opens the separate house practice sack and checks that it is empty." :pattern "check the house practice sack with ?thing" :after #("hear-note"))
 (Beat "explain-fold" "explain-fold" morgan.id
  "Morgan shows the work board and explains the intended action: lay an empty sack flat, fold it once, and leave the folded sack visible for its owner to take. The board stays clear of the grip mat. A successful fold is not a repair, a weight test, or permission to use the sack for carrying."
  "Morgan shows the work board and explains the intended action: lay an empty sack flat, fold it once, and leave the folded sack visible for its owner to take." :pattern "ask ?thing about the folding" :after #("check-spare"))
 (Beat "discuss" "discuss" salim.id
  "Salim can remove his private note himself, lend the now-empty sack to Ada for one fold, and receive it back. Or he can keep the note inside his sack while Ada folds the house spare. Both plans keep the note private. Ada and Morgan agree to wait for Salim's choice before touching his sack."
  "Salim can remove his private note himself, lend the now-empty sack to Ada for one fold, and receive it back." :pattern "discuss the sack choice with ?thing" :after #("explain-fold"))
 (Beat "hear-ada" "hear-ada" ada.id
  "Ada says the house spare is available if Salim keeps his own sack. If he chooses to lend his sack, she will fold it only after he removes his note and explicitly gives her the sack, then hand it back. The grip mat and the staff house remain separate from this choice."
  "Ada says the house spare is available if Salim keeps his own sack." :pattern "ask ?thing about the two sacks" :after #("discuss"))
 (Beat "hear-salim" "hear-salim" salim.id
  "Salim says either plan is acceptable, but he will not lend the note. He wants to move the note himself if he chooses the loan. If he keeps the note inside, he keeps the sack too. Morgan says the final positions should show which sack was actually folded."
  "Salim says either plan is acceptable, but he will not lend the note." :pattern "ask ?thing what he wants to lend" :after #("hear-ada"))
 (Beat "choose-loan" "choose-loan" salim.id
  "Salim chooses to lend his sack for one fold, but first he must remove his folded private note. Ada agrees to wait for the actual removal and handoff. The note is still inside the sack on the tray. The house spare remains at its own waiting place."
  "Salim chooses to lend his sack for one fold, but first he must remove his folded private note." :pattern "choose to lend the empty sack with ?thing" :after #("hear-salim") :group "choice")
 (Beat "remove-note" "remove-note" salim.id
  "Salim takes his own folded note out of his sack and holds it. He does not open it or show its words. His sack is now empty on the tray, but Ada has not yet received it. The house spare remains separate. Salim may now decide whether to make the agreed short loan."
  "Salim takes his own folded note out of his sack and holds it." :pattern "remove the note with ?thing" :after #("choose-loan") :reveal #(#(note salim.id)))
 (Beat "lend-sack" "lend-sack" salim.id
  "Salim explicitly lends his now-empty sack to Ada for one folding practice and asks for it back afterward. Ada accepts the sack. Salim keeps his folded note in his own hand. The house spare stays at its waiting place, and no one has taken or read the note."
  "Salim explicitly lends his now-empty sack to Ada for one folding practice and asks for it back afterward." :pattern "lend the empty sack to ada with ?thing" :after #("remove-note") :reveal #(#(sack ada.id)))
 (Beat "fold-salim" "fold-salim" ada.id
  "Ada lays the borrowed empty sack flat on the work board and folds it once. Morgan sees the actual folded sack on the board. Salim holds his private note separately. Ada says the fold does not repair the sack or prove it can carry a load. She will return it to Salim now."
  "Ada lays the borrowed empty sack flat on the work board and folds it once." :pattern "fold salims sack with ?thing" :after #("lend-sack") :reveal #(#(sack board)))
 (Beat "return-sack" "return-sack" ada.id
  "Ada gives the actual folded sack back to Salim, who accepts it. The short loan has ended. Salim also still holds his own folded note as a separate object; it has not been put back inside the sack. The house practice sack remains unfolded at its waiting place."
  "Ada gives the actual folded sack back to Salim, who accepts it." :pattern "return salims sack with ?thing" :after #("fold-salim") :reveal #(#(sack salim.id)))
 (Beat "finish-loan" "finish-loan" morgan.id
  "Morgan checks that Salim holds both his folded sack and his separate private note. Ada's house practice sack remains unfolded at its waiting place. The loan was made and then actually returned; the note was never lent or read. The weigh house grip mat stayed at the step."
  "Morgan checks that Salim holds both his folded sack and his separate private note." :pattern "finish the borrowed sack lesson with ?thing" :after #("return-sack") :group "ending")
 (Beat "choose-spare" "choose-spare" salim.id
  "Salim chooses to keep his folded note inside his own sack and not lend it. He takes the sack from the tray and holds it himself. Ada agrees to use the house practice sack instead. The note stays inside Salim's sack and is not read. The house spare has not yet been folded."
  "Salim chooses to keep his folded note inside his own sack and not lend it." :pattern "choose to keep the sack and note with ?thing" :after #("hear-salim") :group "choice" :reveal #(#(sack salim.id)))
 (Beat "fold-spare" "fold-spare" ada.id
  "Ada lays the actual empty house practice sack flat on the work board and folds it once. Morgan sees the folded sack there. Salim holds his own separate sack with his folded note still inside. The fold is a demonstration, not a claim about the load or repair of a sack."
  "Ada lays the actual empty house practice sack flat on the work board and folds it once." :pattern "fold the house practice sack with ?thing" :after #("choose-spare") :reveal #(#(spare board)))
 (Beat "finish-spare" "finish-spare" morgan.id
  "Morgan checks the actual folded house sack on the work board. Salim holds his own sack, with his private note still inside and unread. Ada did not borrow that sack. The grip mat remains at the step, and nobody claims the folding tested the strength of the sack."
  "Morgan checks the actual folded house sack on the work board." :pattern "finish the house sack lesson with ?thing" :after #("fold-spare") :group "ending")
 (Beat "ask-mat" "ask-mat" ada.id
  "Ada says the Sack Step grip mat belongs to the weigh house. She may shift or lend it but has not offered it to the visitor. It stays at its own place while the group uses a separate board. The mat is not Salim's sack or part of the folding lesson."
  "Ada says the Sack Step grip mat belongs to the weigh house." :pattern "ask ?thing about the grip mat" :after #("visit"))
 (Beat "ask-note" "ask-note" salim.id
  "Salim says his folded note is inside his own sack on the tray. He has not opened or lent it. He can remove it himself if he chooses to lend the sack, or leave it inside and keep the sack. Ada and Morgan agree not to read the note."
  "Salim says his folded note is inside his own sack on the tray." :pattern "ask ?thing where the note is" :after #("check-sack"))
 ) :rooms [road.id house.id step.id] :closed [house.id] :cast {ada.id road.id salim.id road.id morgan.id road.id} :props {mat.id step.id sack salim.id note sack spare None tray None waiting None board None view None}
 :local {view (Entity "feature" "the visible personal sack" #("visible sack" "sack view") "A view of Salim's own sack, not another sack.") sack (Entity "feature" "Salim's personal sack" #("salim sack") "Salim's own sack for the possible short loan.") note (Entity "feature" "Salim's folded private note" #("private note") "Salim's own folded note; its words are private.") spare (Entity "feature" "the house practice sack" #("house sack" "practice sack") "A separate sack Ada can use for the house lesson.") tray (Entity "feature" "the sack waiting tray" #("sack tray" "tray") "The public waiting tray for Salim's sack.") waiting (Entity "feature" "the house sack place" #("house place") "The separate waiting place for the house sack.") board (Entity "feature" "the sack work board" #("work board" "board") "The board for the empty-sack folding lesson.")}
 :fixtures [mat.id sack note spare tray waiting board view] :open-holders {tray "on" waiting "on" board "on"} :aliases {ada.id #("ada") salim.id #("salim") morgan.id #("morgan") mat.id #("grip mat")} :answers {"where is salims note" note-answer "what happened to the loan" loan-answer "which sack was folded" fold-answer "where is the grip mat" (fn [w] (at-item w mat.id))} :village v))
(defclass SackNote [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "fold-salim") (not (in "lend-sack" self.story))) "Salim must remove his note and explicitly lend the empty sack first.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-note") (or (in "remove-note" self.story) (in "choose-spare" self.story))) (.play-beat (super) (beat._replace :reply (note-answer self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (in item #(sack view)) (cond (in "return-sack" self.story) "Salim's sack was folded once and returned to him; his note is separate." (in "fold-salim" self.story) "Salim's borrowed sack is folded on the work board; his note is separate." (in "remove-note" self.story) "Salim's sack is empty; he removed his separate private note." (in "check-sack" self.story) "Salim's sack contains his folded private note, which has not been read." True "Salim's sack has not yet been checked inside.") (= item spare) (if (in "fold-spare" self.story) "The house practice sack is folded once on the work board." "The separate house practice sack is unfolded.") True (.description (super) item))))
(setv story-type SackNote entry-room road.id anchor-facts #("wren-weigh-house-sack-step" "wren-weigh-house-sack-step-grip-mat" "wren-weigh-house" "alder-close" "ada-firth" "salim-dari" "morgan-dill")
 walkthroughs {"finish-loan" #("ask ada about the sack step" "ask salim about his sack" "ask morgan about the practice" "visit the sack step with ada" "go to sack step" "set out the sack places with ada" "check salims sack with salim" "ask salim about the note" "check the house practice sack with ada" "ask morgan about the folding" "discuss the sack choice with salim" "ask ada about the two sacks" "ask salim what he wants to lend" "choose to lend the empty sack with salim" "remove the note with salim" "lend the empty sack to ada with salim" "fold salims sack with ada" "return salims sack with ada" "finish the borrowed sack lesson with morgan") "finish-spare" #("ask ada about the sack step" "ask salim about his sack" "ask morgan about the practice" "visit the sack step with ada" "go to sack step" "set out the sack places with ada" "check salims sack with salim" "ask salim about the note" "check the house practice sack with ada" "ask morgan about the folding" "discuss the sack choice with salim" "ask ada about the two sacks" "ask salim what he wants to lend" "choose to keep the sack and note with salim" "fold the house practice sack with ada" "finish the house sack lesson with morgan")})
(setv optional-walkthroughs {"finish-spare" #("ask ada about the sack step" "ask salim about his sack" "ask morgan about the practice" "visit the sack step with ada" "go to sack step" "ask ada about the grip mat" "set out the sack places with ada" "check salims sack with salim" "ask salim where the note is" "ask salim about the note" "check the house practice sack with ada" "ask morgan about the folding" "discuss the sack choice with salim" "ask ada about the two sacks" "ask salim what he wants to lend" "choose to keep the sack and note with salim" "fold the house practice sack with ada" "finish the house sack lesson with morgan")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
