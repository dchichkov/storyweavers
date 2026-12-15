"Ella chooses where her closed needle case can rest while Zo sorts picture cards."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) case (v.fact "ella-webb-needle-case") ella (v.fact "ella-webb") zo (v.fact "zo-webb") dian (v.fact "dian-webb") home (v.one case.id "kept-at") road (v.one home.id "street") table "ella-case-table" tray "ella-case-tray" pocket "ella-case-pocket" cards "ella-case-cards" card-one "ella-case-card-one" card-two "ella-case-card-two" mark "ella-case-mark" cloth "ella-case-cloth")
(assert (= (get home.fields "access") "family"))
(assert (= (case.one "owner") ella.id))
(assert (case.allowed? "shift" ella.id))
(assert (= (case.one "kept-at") home.id))
(assert (in zo.id (ella.targets "grandchild")))
(setv entry-room road.id anchor-facts #("ella-webb-needle-case" "ella-webb" "zo-webb" "dian-webb" "primrose-25-violet-row" "violet-row"))
(defn case-place [w] (if (in "bring" w.story) (at-item w case.id) "Ella holds her closed needle case."))
(defn trial [w] (cond (in "pocket-seen" w.story) "Zo watched Ella place the closed case in the cloth pocket and take it out again. The pocket held this case for that check." (in "pocket-put" w.story) "Ella placed the closed case in the cloth pocket; Zo has not yet checked it." (in "tray-seen" w.story) "Zo watched Ella place the closed case on the tray and take it back. The case rolled when the tray moved." (in "tray-put" w.story) "Ella placed the closed case on the tray; Zo has not yet checked it." True "Ella and Zo have not tested a place for the case."))
(defn agreement [w] (cond (in "choose-pocket" w.story) "Ella and Zo agreed that Ella would keep her closed case in the cloth pocket while Zo uses the table." (in "choose-hold" w.story) "Ella and Zo agreed that Ella would hold her closed case while Zo uses the table." True "Ella and Zo have not yet chosen where the case will rest."))
(defn result [w] (cond (in "pocket-finish" w.story) "Ella placed her closed case in the cloth pocket; Zo put both picture cards on the table." (in "hold-finish" w.story) "Ella holds her closed case; Zo put both picture cards on the table." (or (in "cards-hold" w.story) (in "cards-pocket" w.story)) (+ "Zo set out both picture cards. " (case-place w)) True "Zo has not yet set out both picture cards."))
(setv story-type (connected-story "A Place for Ella's Case" road.id
 "Ella holds her closed needle case outside while her grandchild Zo makes a place for two picture cards. The small round case and the cards need room on the same table. Ella and Zo can test two places for the case, then decide whether Ella will hold it or put it in a cloth pocket. Ella controls her own case; neither test is a gift or a repair."
 "Ask Ella and Zo what they need, check two places, and help them carry out a shared choice."
 {"pocket-finish" #("case-in-pocket" "The closed case rests in the cloth pocket and Zo's cards are on the table.") "hold-finish" #("ella-holds-case" "Ella holds the closed case and Zo's cards are on the table.")}
 #((Beat "ask-ella" "ask-ella" ella.id
 "Ella stands on Violet Row with Zo and Dian. 'I want to sit with Zo while the pictures are set out,' she says. 'I brought my needle case from its shelf at home and would like to keep it with me until I go back.' She owns the little blue wooden case and will decide where it goes. Dian asks whether the table outside will be big enough for both jobs."
 "Ella says she wants to keep her case near her while Zo sets out pictures." :pattern "ask ?thing about the case")
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo holds two picture cards together. 'I want to see both at once,' Zo says, 'and leave a space between them so I can tell the two apart.' Ella says she can wait while Zo finds a place; she does not ask Zo to move the case. Dian offers a small table for this visit."
 "Zo wants both picture cards visible with a space between them." :after #("ask-ella") :pattern "ask ?thing about the pictures")
 (Beat "ask-dian" "ask-dian" dian.id
 "Dian sets a small table on the public street beside the family gate. 'You can use this table,' Dian says. 'It is for the two of you today, and the path stays clear.' Ella says she brought her case from home. The visitor need not enter the family home."
 "Dian offered a table outside and kept the path clear." :after #("ask-zo") :reveal #(#(table road.id)) :pattern "ask ?thing about a table")
 (Beat "bring" "bring" ella.id
 "Ella holds her closed blue wooden needle case, which she brought from home. She sets a small tray and a cloth with a pocket beside the table. 'Please ask me before moving the case,' she says. Zo puts the picture cards together on the table for now, without spreading them out. The case remains in Ella's hand."
 "Ella brought her closed case and holds it herself." :after #("ask-dian") :reveal #(#(case.id ella.id) #(tray table) #(cloth table) #(pocket cloth) #(cards table) #(card-one cards) #(card-two cards)) :pattern "bring the case outside with ?thing")
 (Beat "look-table" "look-table" zo.id
 "Zo points to the two cards, still together. Ella holds the small wooden case above the table so Zo can see its shape without taking it. 'It is round,' Zo says. 'Could it move if the table moves?' Ella says they can try a place with the case closed and watch what happens."
 "Zo noticed the round case and suggested a check." :after #("bring") :pattern "check the table with ?thing")
 (Beat "tray-put" "tray-put" ella.id
 "Ella puts her closed needle case on the separate tray. It rests there for the group to see, away from the two cards. Dian has not moved the tray yet. Ella keeps responsibility for the case and asks Zo to watch its round side."
 "Ella placed her closed case on the tray for a check." :after #("look-table") :reveal #(#(case.id tray)) :pattern "place the case on the tray with ?thing")
 (Beat "tray-seen" "tray-seen" zo.id
 "Dian tips the tray a little while Ella keeps a hand close. Zo watches the closed case roll across the tray; Ella catches it before it reaches the edge and takes it back into her hand. 'That tray moved, so the case moved too,' Zo says. Ella agrees that this one check does not show what every tray would do."
 "Zo saw the case roll on the moved tray; Ella caught and holds it." :after #("tray-put") :reveal #(#(case.id ella.id)) :pattern "check the tray with ?thing")
 (Beat "pocket-put" "pocket-put" ella.id
 "Ella opens the cloth pocket and places her closed case inside. Its top can still be seen. She leaves it there for Zo to inspect, with the cloth flat on the table. She says she has not yet chosen this as its resting place for the pictures."
 "Ella placed the closed case in the cloth pocket for a check." :after #("tray-seen") :reveal #(#(case.id pocket)) :pattern "place the case in the pocket with ?thing")
 (Beat "pocket-seen" "pocket-seen" zo.id
 "Zo looks into the cloth pocket. Ella lifts one side of the cloth slightly and the case stays inside the pocket during this small movement. Ella takes the case back into her hand. 'That held it for our check,' Zo says. 'We can still choose another way.' Ella nods; a test is not a promise."
 "Zo watched the pocket check; Ella took her case back." :after #("pocket-put") :reveal #(#(case.id ella.id)) :pattern "check the pocket with ?thing")
 (Beat "discuss" "discuss" dian.id
 "Dian asks what each person wants now that both checks are done. Zo wants enough clear table for both cards and does not need to touch the case. Ella would like it nearby and closed. She can hold it, leaving the cloth clear, or place it back in the pocket. Zo says either arrangement leaves room for the cards. Ella will choose; Dian will not choose for her."
 "Ella and Zo considered holding the case or using the pocket." :after #("pocket-seen") :pattern "discuss the two places with ?thing")
 (Beat "choose-hold" "choose-hold" ella.id
 "'I will hold it while you make your picture,' Ella tells Zo. Zo agrees and asks her to keep her hand beside the table while the cards are set down. The pocket remains empty. Ella still holds the case; no final picture arrangement has been made yet."
 "Ella chose to hold her case and Zo agreed." :after #("discuss") :group "choice" :pattern "agree to hold the case with ?thing")
 (Beat "choose-pocket" "choose-pocket" ella.id
 "'I would like the pocket, so my hands are free to point,' Ella says. Zo agrees and offers to leave the cloth where Ella can reach it. Ella still holds the case: choosing the pocket has not moved it yet. The cards are still together."
 "Ella chose the pocket and Zo agreed." :after #("discuss") :group "choice" :pattern "agree to use the pocket with ?thing")
 (Beat "cards-hold" "cards-hold" zo.id
 "Zo separates the picture cards and places them on the table with a space between them. Ella holds her closed case beside the table as agreed. Zo points from one picture to the other and asks Ella which she would like to see first."
 "Zo set out both cards while Ella held the case." :after #("choose-hold") :reveal #(#(card-one table) #(card-two table)) :pattern "set out the cards for holding with ?thing")
 (Beat "hold-finish" "hold-finish" dian.id
 "Dian checks the space between the two cards and the clear path. Ella still holds her own closed case; the empty cloth pocket stays on the table. Zo starts with the first picture, and Ella listens. Ella can put her case back at home later, but has not done so yet."
 "Ella holds her case while Zo shows both pictures." :after #("cards-hold") :reveal #(#(mark table)) :pattern "finish with the case held with ?thing")
 (Beat "pocket-final" "pocket-final" ella.id
 "Ella places her closed needle case back in the cloth pocket. The top is visible and Ella can reach it. She points to the clear space on the table and asks Zo to set out the cards. The case remains hers and has not been lent."
 "Ella put her closed case in the pocket she chose." :after #("choose-pocket") :reveal #(#(case.id pocket)) :pattern "put the case away in the pocket with ?thing")
 (Beat "cards-pocket" "cards-pocket" zo.id
 "Zo separates the picture cards and puts both on the table with a space between them. Ella points to one with a free hand. The case remains in the cloth pocket; the two cards are visible without resting on it."
 "Zo set out both cards beside the pocket." :after #("pocket-final") :reveal #(#(card-one table) #(card-two table)) :pattern "set out the cards by the pocket with ?thing")
 (Beat "pocket-finish" "pocket-finish" dian.id
 "Dian checks the two cards and the clear path. Ella's closed case remains in the cloth pocket. Zo starts with the first picture and Ella points to a small detail. The case stays Ella's; she has not offered it for anyone else to take."
 "Ella's case rests in the pocket while Zo shows both pictures." :after #("cards-pocket") :reveal #(#(mark table)) :pattern "finish with the case in the pocket with ?thing")
 (Beat "detail-owner" "detail-owner" ella.id "Ella says the case is hers and asks that others let her move it. Its small wooden body is useful for keeping her needles together. She brought it outside closed, and she has not offered it to the visitor to take." "Ella explained who controls the case." :after #("bring") :pattern "ask ?thing who moves the case")
 (Beat "detail-zo" "detail-zo" zo.id "Zo says both cards matter: putting them side by side lets Ella compare them. Zo wants to make the space without moving Ella's case. 'I can ask, and Ella can tell me what works for her,' Zo says." "Zo explained the space between the cards." :after #("bring") :pattern "ask ?thing about the space")
 (Beat "detail-tray" "detail-tray" zo.id "Zo describes watching the closed case roll on the moving tray. Ella caught it and took it back. The check was about this case on that tray, not a claim about every round thing." "Zo recalled the tray check." :after #("tray-seen") :pattern "ask ?thing what the tray showed")
 (Beat "detail-pocket" "detail-pocket" zo.id "Zo describes seeing the closed case stay in the cloth pocket during the small lift. Ella took it out after the check. The check did not give Zo permission to move the case." "Zo recalled the pocket check." :after #("pocket-seen") :pattern "ask ?thing what the pocket showed")
 (Beat "detail-ella" "detail-ella" ella.id "Ella says she wants her closed case nearby while she looks at Zo's pictures. She can hold it or put it in the pocket. Both leave the picture space clear, but she has not yet chosen either plan." "Ella explained the two possible places." :after #("discuss") :pattern "ask ?thing why the place matters")
 (Beat "detail-dian" "detail-dian" dian.id "Dian says the table is outside for this visit and the family path should stay clear. Ella has the say over her own case, and Zo has the say over the picture cards. Dian can help them check the space without taking either person's things." "Dian explained the shared table." :after #("discuss") :pattern "ask ?thing about sharing the table")
 ) :rooms [road.id] :cast {ella.id road.id zo.id road.id dian.id road.id} :props {case.id ella.id table None tray None pocket None cloth None cards None card-one None card-two None mark None}
 :local {table (Entity "feature" "the small table" #("table") "Dian's small table stands outside with the path clear.") tray (Entity "feature" "the case tray" #("tray") "A separate tray for testing the case.") cloth (Entity "feature" "the pocket cloth" #("cloth") "A cloth with a pocket for Ella's closed case.") pocket (Entity "feature" "the cloth pocket" #("pocket") "A pocket on the cloth, open enough to see the case inside.") cards (Entity "feature" "the picture card stack" #("card stack") "Zo's two picture cards begin together.") card-one (Entity "feature" "the first picture card" #("first card") "Zo's first picture card.") card-two (Entity "feature" "the second picture card" #("second card") "Zo's second picture card.") mark (Entity "feature" "the table space" #("table space") "A space between Zo's two picture cards.")}
 :fixtures [case.id table tray cloth pocket cards card-one card-two mark] :open-holders {table "on" tray "on" cloth "on" pocket "in" cards "on"} :aliases {ella.id #("ella") zo.id #("zo") dian.id #("dian") case.id #("needle case" "case")}
 :answers {"where is the needle case" case-place "what did the checks show" trial "what did ella and zo agree" agreement "what happened to the pictures" result "where is the first picture card" (fn [w] (at-item w card-one)) "where is the second picture card" (fn [w] (at-item w card-two))} :village v))
(defclass EllaCasePlace [story-type]
 (defn play-beat [self beat]
  (cond
   (and (= beat.id "detail-zo") (or (in "cards-hold" self.story) (in "cards-pocket" self.story))) (.play-beat (super) (beat._replace :reply "Zo says both cards are now side by side, so Ella can compare them. Zo asked Ella where the case should go and did not move it."))
   (= beat.id "detail-pocket") (.play-beat (super) (beat._replace :reply (+ "Zo remembers the small pocket check. " (case-place self))))
   (= beat.id "detail-ella") (.play-beat (super) (beat._replace :reply (+ "Ella wants her closed case nearby while she looks at Zo's pictures. " (agreement self) " " (case-place self))))
   True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item pocket) (+ "The cloth pocket is open. " (case-place self)) (= item cards) (if (or (in "cards-hold" self.story) (in "cards-pocket" self.story)) "The picture cards have been set out separately on the table." "Zo's two picture cards begin together.") (= item case.id) (+ "Ella's small blue wooden needle case is closed. " (case-place self)) True (.description (super) item))))
(setv story-type EllaCasePlace)
(setv walkthroughs {"hold-finish" #("ask ella about the case" "ask zo about the pictures" "ask dian about a table" "bring the case outside with ella" "check the table with zo" "place the case on the tray with ella" "check the tray with zo" "place the case in the pocket with ella" "check the pocket with zo" "discuss the two places with dian" "agree to hold the case with ella" "set out the cards for holding with zo" "finish with the case held with dian") "pocket-finish" #("ask ella about the case" "ask zo about the pictures" "ask dian about a table" "bring the case outside with ella" "check the table with zo" "place the case on the tray with ella" "check the tray with zo" "place the case in the pocket with ella" "check the pocket with zo" "discuss the two places with dian" "agree to use the pocket with ella" "put the case away in the pocket with ella" "set out the cards by the pocket with zo" "finish with the case in the pocket with dian")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
