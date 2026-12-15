"Lena's Lead at the Lodge"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) hook (v.fact "paddock-lodge-lead-hook") lodge (v.one hook.id "building") road (v.one lodge.id "street") pio (v.one lodge.id "stewards") lena (v.fact "lena-vega") aki (v.fact "aki-kish") lead (v.fact "hazelcross-handel-lead") loop (v.fact "paddock-lodge-lead-hook-loop") bag "lead-wait-lena-bag" tray "lead-wait-tray" card "lead-wait-card")
(assert (= "public" (get lodge.fields "access"))) (assert (= "public" (get hook.fields "access"))) (assert (lodge.allowed? "manage" pio.id)) (assert (= lena.id (lead.one "owner"))) (assert (= lodge.id (loop.one "owner"))) (assert (= hook.id (get (v.initial-placement loop.id) 0)))
(defn lead-answer [w] (cond (in "hang" w.story) "Lena's lead is on the lodge loop; Pio is keeping it and will return it when Lena asks. It has not yet been returned." (in "lend" w.story) "Lena lent her lead to Pio, who holds it; it has not yet been hung." (in "bag-lead" w.story) "Lena's lead is in her own bag; Pio has not borrowed it." (in "check-bag" w.story) "Pio returned Lena's lead and she put it on the tray; no new loan has been made." (in "return-first" w.story) "Pio returned Lena's lead to her; the house loop remains at the hook." (in "prepare" w.story) "Pio is briefly holding Lena's lead on the house loop with her agreement; it has not yet been returned." True "Lena has not yet set out the lead."))
(defn plan-answer [w] (cond (in "hang" w.story) "The card says Lena owns the lead, Pio is keeping it at the hook, and it should return to her when she asks." (in "bag-lead" w.story) "The card says Lena keeps her lead in her own bag." (in "prepare" w.story) "The plan card is blank." True "The plan card has not yet been set out."))
(defn owner-answer [w] "Lena owns Handel's lead. The separate loop belongs to Paddock Lodge; the dog is at home.")
(setv base (connected-story "Lena's Lead at the Lodge" road.id
 "Lena brings Handel's loose lead while the dog remains at home. She can lend the lead to Pio for a short wait on the lodge loop, or keep it in her own bag. Aki records the arrangement after the lead actually moves."
 "Let Lena decide who keeps the loose lead and leave an clear plan."
 {"finish-hook" #("finish-hook" "Pio keeps Lena's lead on the lodge loop under their agreement.") "finish-bag" #("finish-bag" "Lena keeps her lead in her own bag.")}
 #(
 (Beat "ask-lena" "ask-lena" lena.id
  "Lena has brought Handel's lead to Paddock Lodge from home. Handel is at home, not attached to the lead or visiting the lodge. Lena owns the lead and wants to decide whether to keep it with her or leave it in Pio's care while she has a short visit."
  "Lena has brought Handel's lead to Paddock Lodge from home." :pattern "ask ?thing about handels lead")
 (Beat "ask-pio" "ask-pio" pio.id
  "Pio manages the public lodge and can use its Lead Hook and house loop for a temporary wait. Lena asks him to hang her lead briefly on the house loop while they talk; he agrees to return it to her for a closer look. He does not assume the lead belongs to the lodge. The house loop belongs to the lodge and stays there."
  "Pio manages the public lodge and can use its Lead Hook and house loop for a temporary wait." :pattern "ask ?thing about the lead hook" :after #("ask-lena"))
 (Beat "ask-aki" "ask-aki" aki.id
  "Aki says a lead hanging at the hook might look like a lodge item to someone who did not see Lena bring it. They suggest a small separate plan card that names whose lead it is and who is keeping it. Pio agrees to write only the agreed plan, and Lena says she can instead keep the lead in her own bag."
  "Aki says a lead hanging at the hook might look like a lodge item to someone who did not see Lena bring it." :pattern "ask ?thing about the waiting lead" :after #("ask-pio"))
 (Beat "visit" "visit" pio.id
  "Pio invites Lena, Aki and the visitor to the public Lead Hook inside Paddock Lodge. Handel remains at home. The lodge loop is kept at the hook and Pio may shift or lend it, but has not offered it for anyone to take away. Lena holds the loose lead until Pio hangs it under their brief agreement."
  "Pio invites Lena, Aki and the visitor to the public Lead Hook inside Paddock Lodge." :pattern "visit the lead hook with ?thing" :after #("ask-aki") :reveal #(#(pio.id hook.id) #(lena.id hook.id) #(aki.id hook.id)))
 (Beat "prepare" "prepare" lena.id
  "Lena gives Pio her loose lead for the brief agreed look. He hangs it on the house loop at the hook. Her own bag and a separate tray are nearby. Aki wonders whether the loop is part of Lena's lead. No dog is attached, and the plan card is blank."
  "Lena puts her own loose lead on a separate tray at the hook so the group can see it." :pattern "set out the lead wait with ?thing" :after #("visit") :reveal #(#(tray hook.id) #(bag hook.id) #(lead.id loop.id) #(card hook.id)))
 (Beat "check-loop" "check-loop" pio.id
  "Pio points to the actual loop at the Lead Hook and Lena's lead hanging from it. The loop belongs to the lodge, not Lena. Aki asks whether the two things can come apart. Pio says he will return the lead to Lena and leave the house loop in place so they can see."
  "Pio points to the actual loop at the Lead Hook." :pattern "check the house loop with ?thing" :after #("prepare"))
 (Beat "return-first" "return-first" pio.id
  "Pio lifts Lena's actual lead off the separate house loop and returns the lead to her. Lena accepts it. Aki sees that the loop stays at Lead Hook while the lead is now in Lena's hand. Their first short keeping agreement has ended; they have not chosen a new plan. The dog remains at home."
  "Pio returned Lena's lead and the house loop stayed at the hook." :after #("check-loop") :pattern "return the lead to lena with ?thing" :reveal #(#(lead.id lena.id)))

 (Beat "check-bag" "check-bag" lena.id
  "After Pio returns it, Lena opens her own bag and places the loose lead inside briefly, then takes it back to the tray. She says she can keep it with her if she prefers. The dog is not attached and the trial does not test a lead on an animal. Pio keeps the house loop at the hook."
  "After Pio returns it, Lena opens her own bag and places the loose lead inside briefly, then takes it back to the tray." :pattern "check lenas lead bag with ?thing" :after #("return-first") :reveal #(#(lead.id tray)))
 (Beat "hear-aki" "hear-aki" aki.id
  "Aki says a card could state that Lena owns the lead and whether Pio is keeping it on the house loop or Lena has put it in her bag. The card should not claim a later return has already happened. Pio leaves the card blank until Lena chooses and the actual lead moves."
  "Aki says a card could state that Lena owns the lead and whether Pio is keeping it on the house loop or Lena has put it in her bag." :pattern "ask ?thing about the plan card" :after #("check-bag"))
 (Beat "hear-pio" "hear-pio" pio.id
  "Pio says he is willing to hold Lena's lead at the hook for her short visit and return it when she asks. He will use the house loop only at the lodge. If Lena takes the lead with her instead, he will leave the loop free. Lena can say no to the offer without explaining her visit."
  "Pio says he is willing to hold Lena's lead at the hook for her short visit and return it when she asks." :pattern "ask ?thing about keeping the lead" :after #("hear-aki"))
 (Beat "discuss" "discuss" lena.id
  "Lena repeats the choices: lend the loose lead to Pio for keeping on the lodge loop, or put it in her own bag and keep it with her. Handel remains at home in either plan. Aki asks them to say what has actually moved before the card is written. Lena will decide."
  "Lena repeats the choices: lend the loose lead to Pio for keeping on the lodge loop, or put it in her own bag and keep it with her." :pattern "discuss the lead choices with ?thing" :after #("hear-pio"))
 (Beat "choose-hook" "choose-hook" lena.id
  "Lena chooses the lodge hook and agrees to lend Pio the loose lead only for keeping during her visit. Pio agrees to return it when she asks. The lead is still on the tray until Lena actually gives it to him. The house loop remains at the hook, and the card is still blank."
  "Lena chooses the lodge hook and agrees to lend Pio the loose lead only for keeping during her visit." :pattern "choose the lodge hook with ?thing" :after #("discuss") :group "choice")
 (Beat "lend" "lend" lena.id
  "Lena explicitly gives Pio her loose lead for the agreed wait. Pio accepts it; he has not hung it yet. Lena retains ownership and Handel remains at home. The house loop stays at the hook, the bag is separate, and the blank card does not yet claim where the lead will wait."
  "Lena explicitly gives Pio her loose lead for the agreed wait." :pattern "lend the lead to pio with ?thing" :after #("choose-hook") :reveal #(#(lead.id pio.id)))
 (Beat "hang" "hang" pio.id
  "Pio hangs the actual borrowed lead on the lodge loop at Lead Hook. Lena watches and confirms that the dog is not attached. Aki writes a separate card: Lena's lead, Pio keeping at the hook, return to Lena when asked. The lead is not a gift to the lodge and has not yet been returned."
  "Pio hangs the actual borrowed lead on the lodge loop at Lead Hook." :pattern "hang lenas lead with ?thing" :after #("lend") :reveal #(#(lead.id loop.id)))
 (Beat "check-hook" "check-hook" aki.id
  "Aki points to the actual lead on the lodge loop and reads the plan card. Lena confirms it is her lead and Pio confirms he is keeping it for her. The card says to return it when she asks; it does not pretend that return has already happened. Lena's bag remains separate."
  "Aki points to the actual lead on the lodge loop and reads the plan card." :pattern "check the hook plan with ?thing" :after #("hang"))
 (Beat "finish-hook" "finish-hook" pio.id
  "Pio leaves Lena's loose lead hanging on the lodge loop under their agreed temporary keeping plan. The separate card records Lena as owner and Pio as the person keeping it. Lena has not yet collected it; Handel is at home. The lodge loop remains at its own hook."
  "Pio leaves Lena's loose lead hanging on the lodge loop under their agreed temporary keeping plan." :pattern "finish the lead hook wait with ?thing" :after #("check-hook") :group "ending")
 (Beat "choose-bag" "choose-bag" lena.id
  "Lena chooses to keep her loose lead in her own bag. Pio agrees and leaves the house loop free. The lead remains on the tray until Lena actually moves it. Aki waits to write the plan card, and nobody claims the lead has been lent."
  "Lena chooses to keep her loose lead in her own bag." :pattern "choose to keep the lead with ?thing" :after #("discuss") :group "choice")
 (Beat "bag-lead" "bag-lead" lena.id
  "Lena puts her actual loose lead in her own bag. Pio has not received it and the lodge loop is free. Aki writes a separate card: Lena keeps her lead in her bag. Handel remains at home, and no animal is attached to the stored lead."
  "Lena puts her actual loose lead in her own bag." :pattern "put the lead in lenas bag with ?thing" :after #("choose-bag") :reveal #(#(lead.id bag)))
 (Beat "check-bag-plan" "check-bag-plan" aki.id
  "Aki points to Lena's own bag and reads the plan card. Lena confirms the lead is inside and remains hers. Pio confirms he is not keeping it for this wait. The lodge loop remains free at the hook. No later handoff or collection is claimed."
  "Aki points to Lena's own bag and reads the plan card." :pattern "check the bag plan with ?thing" :after #("bag-lead"))
 (Beat "finish-bag" "finish-bag" pio.id
  "Lena keeps her loose lead in her own bag during the visit. The separate plan card says she is keeping it; Pio has not borrowed it. The lodge loop remains free at Lead Hook and Handel remains at home. Lena can decide about the lead again later."
  "Lena keeps her loose lead in her own bag during the visit." :pattern "finish the lead bag wait with ?thing" :after #("check-bag-plan") :group "ending")
 (Beat "ask-loop" "ask-loop" pio.id
  "Pio says the loop belongs to Paddock Lodge and is kept at Lead Hook. He may shift or lend it, but has not offered it for the visitor to take. It is separate from Lena's personal lead. A temporary keeping plan for the lead would not transfer ownership of either item."
  "Pio says the loop belongs to Paddock Lodge and is kept at Lead Hook." :pattern "ask ?thing who owns the house loop" :after #("prepare"))
 (Beat "ask-lead" "ask-lead" lena.id
  "Lena says Handel's lead is hers, and Handel is safely at home rather than attached to it here. The lead is on the tray for discussion. Aki may look, but may not take it. Lena can explicitly lend it to Pio for keeping or put it in her own bag."
  "Lena says Handel's lead is hers, and Handel is safely at home rather than attached to it here." :pattern "ask ?thing who owns the lead" :after #("prepare"))
 ) :rooms [road.id lodge.id hook.id] :cast {pio.id road.id lena.id road.id aki.id road.id} :props {loop.id hook.id lead.id lena.id bag None tray None card None}
 :local {bag (Entity "feature" "Lena's lead bag" #("lena bag" "lead bag") "Lena's own bag for the loose lead.") tray (Entity "feature" "the lead waiting tray" #("lead tray" "tray") "A separate tray for discussing the loose lead.") card (Entity "feature" "the lead plan card" #("plan card") "A separate card for the agreed arrangement.")}
 :fixtures [loop.id lead.id bag tray card] :open-holders {loop.id "on" bag "in" tray "on"} :aliases {pio.id #("pio") lena.id #("lena") aki.id #("aki") lead.id #("handel lead" "lead") loop.id #("house loop")} :answers {"where is lenas lead" lead-answer "what does the lead plan say" plan-answer "who owns the lead and loop" owner-answer "where is the house loop" (fn [w] (at-item w loop.id))} :village v))
(defclass LeadWait [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "hang") (not (in "lend" self.story))) "Lena must explicitly lend the lead to Pio before he hangs it." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-lead") (in "prepare" self.story)) (.play-beat (super) (beat._replace :reply (+ (owner-answer self) " " (lead-answer self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item card) (plan-answer self) (= item lead.id) (lead-answer self) True (.description (super) item))))
(setv story-type LeadWait entry-room road.id anchor-facts #("paddock-lodge-lead-hook" "paddock-lodge-lead-hook-loop" "paddock-lodge" "long-paddock" "lena-vega" "aki-kish" "pio-kish" "hazelcross-handel-lead")
 walkthroughs {"finish-hook" #("ask lena about handels lead" "ask pio about the lead hook" "ask aki about the waiting lead" "visit the lead hook with pio" "go to paddock lodge" "go to lead hook" "set out the lead wait with lena" "check the house loop with pio" "return the lead to lena with pio" "check lenas lead bag with lena" "ask aki about the plan card" "ask pio about keeping the lead" "discuss the lead choices with lena" "choose the lodge hook with lena" "lend the lead to pio with lena" "hang lenas lead with pio" "check the hook plan with aki" "finish the lead hook wait with pio") "finish-bag" #("ask lena about handels lead" "ask pio about the lead hook" "ask aki about the waiting lead" "visit the lead hook with pio" "go to paddock lodge" "go to lead hook" "set out the lead wait with lena" "check the house loop with pio" "return the lead to lena with pio" "check lenas lead bag with lena" "ask aki about the plan card" "ask pio about keeping the lead" "discuss the lead choices with lena" "choose to keep the lead with lena" "put the lead in lenas bag with lena" "check the bag plan with aki" "finish the lead bag wait with pio")})
(setv optional-walkthroughs {"finish-hook" #("ask lena about handels lead" "ask pio about the lead hook" "ask aki about the waiting lead" "visit the lead hook with pio" "go to paddock lodge" "go to lead hook" "set out the lead wait with lena" "ask pio who owns the house loop" "ask lena who owns the lead" "check the house loop with pio" "return the lead to lena with pio" "check lenas lead bag with lena" "ask aki about the plan card" "ask pio about keeping the lead" "discuss the lead choices with lena" "choose the lodge hook with lena" "lend the lead to pio with lena" "hang lenas lead with pio" "check the hook plan with aki" "finish the lead hook wait with pio")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
