"Two Names at the Token Slot"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) slot (v.fact "market-box-office-token-slot") office (v.one slot.id "building") road (v.one office.id "street") jem (v.one office.id "stewards") bina (v.fact "bina-gray") mina (v.fact "mina-dari") salim (v.fact "salim-dari") marker (v.fact "market-box-office-token-slot-location-marker") bina-tray "token-name-bina-tray" mina-tray "token-name-mina-tray" one "token-name-one" two "token-name-two" card-one "token-name-one-card" card-two "token-name-two-card")
(assert (= "staff" (get slot.fields "access")))
(assert (= "staff" (get office.fields "access")))
(assert (office.allowed? "manage" jem.id))
(assert (marker.allowed? "shift" jem.id))
(assert (= slot.id (get (v.initial-placement marker.id) 0)))
(assert (= salim.id (mina.one "parent")))
(assert (in bina.id (jem.targets "neighbor")))
(defn tokens-answer [w] (cond (in "swap" w.story) "Token one is on Bina's tray and token two on Mina's; the original cards name Bina for one and Mina for two." (in "correct" w.story) "Token one remains on Mina's tray and token two on Bina's; the corrected cards name Mina for one and Bina for two." (in "prepare" w.story) "Token one is on Mina's tray and token two on Bina's, while the cards name Bina for one and Mina for two." True "The group has not yet set out the actual tokens and cards."))
(defn first-answer [w] (cond (in "call-bina" w.story) "Jem called Bina for token one, and Bina answered with her sentence; Mina's second turn is still to come." (in "call-mina" w.story) "Jem called Mina for token one, and Mina answered with her sentence; Bina's second turn is still to come." (in "swap" w.story) "Bina is matched to token one, but Jem has not yet called the first turn." (in "correct" w.story) "Mina is matched to token one, but Jem has not yet called the first turn." True "The first turn has not yet been called."))
(defn agreement-answer [w] (if (in "ask-plans-mina" w.story) "Bina and Mina each accepted either swapping both tokens or keeping them while Jem changes both name cards." "The group has not yet heard both people agree to the complete plans."))
(setv story-type (connected-story "Two Names at the Token Slot" road.id
 "Bina and Mina are waiting for short story turns. Their two numbered tokens are on the opposite trays from the names on Jem's cards. The group can check both actual tokens and both names, ask each participant, then exchange the pieces or correct both names; the choice changes who answers the first turn."
 "Check both differences, get both answers, and match the first call to the final arrangement."
 {"finish-swap" #("finish-swap" "The tokens are exchanged and Bina answers the first turn.") "finish-correct" #("finish-correct" "Both name cards are corrected and Mina answers the first turn.")}
 #(
 (Beat "ask-jem" "ask-jem" jem.id
  "Jem manages the staff Market Box Office. Bina and Mina are waiting for a short turn each to tell one sentence at a small family story moment. Jem made two numbered waiting tokens and two name cards. The Token Slot is a staff waiting place, not a machine; Jem offers one supervised visit so the group can check the actual pieces."
  "Jem manages the staff Market Box Office." :pattern "ask ?thing about the tokens")
 (Beat "ask-bina" "ask-bina" bina.id
  "Bina says the card she was shown earlier named her beside token one, but she brought token two and will put it on her small waiting tray. She may have exchanged it with Mina while they were setting up. She is happy to swap back, or keep two if Mina agrees and Jem changes both name cards. She wants the first turn to go to the person actually named for token one."
  "Bina says the card she was shown earlier named her beside token one, but she brought token two and will put it on her small waiting tray." :pattern "ask ?thing about binas token" :after #("ask-jem"))
 (Beat "ask-mina" "ask-mina" mina.id
  "Mina says Salim brought her from Alderbank for the story moment. She brought token one and will put it on her tray, although she remembers being shown a card naming her beside two. She can swap back with Bina or keep one if Bina agrees and Jem changes both cards. She does not want an adult to decide her turn without asking her."
  "Mina says Salim brought her from Alderbank for the story moment." :pattern "ask ?thing about minas token" :after #("ask-bina"))
 (Beat "ask-salim" "ask-salim" salim.id
  "Salim agrees to stay with Mina. He says the group can check which actual token lies on each tray and what each card says before choosing. Mina may say which plan she accepts; he will not call her turn on her behalf. Bina and Mina can each give a short sentence once their order is settled."
  "Salim agrees to stay with Mina." :pattern "ask ?thing about waiting" :after #("ask-mina"))
 (Beat "invite" "invite" jem.id
  "Jem invites Bina, Mina, Salim and the visitor into the staff box office and its Token Slot for one supervised waiting visit. Jem will handle the office location marker. The numbered pieces and name cards are for this specific small story turn, not tickets or a general booking record. Leaving ends the staff invitation."
  "Jem invites Bina, Mina, Salim and the visitor into the staff box office and its Token Slot for one supervised waiting visit." :pattern "ask ?thing to invite us to the slot" :after #("ask-salim") :reveal #(#(jem.id slot.id) #(bina.id slot.id) #(mina.id slot.id) #(salim.id slot.id)))
 (Beat "prepare" "prepare" jem.id
  "At the Token Slot, Jem sets Bina's waiting tray and Mina's waiting tray on a counter. The yellow token marked one is on Mina's tray; the blue token marked two is on Bina's. Two separate cards say ‘one: Bina’ and ‘two: Mina.’ Jem leaves the office location marker at its place. No turn has been called."
  "At the Token Slot, Jem sets Bina's waiting tray and Mina's waiting tray on a counter." :pattern "prepare the waiting trays with ?thing" :after #("invite") :reveal #(#(bina-tray slot.id) #(mina-tray slot.id) #(one mina-tray) #(two bina-tray) #(card-one slot.id) #(card-two slot.id) #(marker.id slot.id)))
 (Beat "check-one" "check-one" bina.id
  "Bina reads the actual card for one: it names Bina. She then points to Mina's tray, where the actual token marked one rests. Mina agrees that this is her tray. The record and the current token holder do not match; neither person has moved a piece yet."
  "Bina reads the actual card for one: it names Bina." :pattern "check the one card with ?thing" :after #("prepare"))
 (Beat "check-two" "check-two" mina.id
  "Mina reads the actual card for two: it names Mina. She points to Bina's tray, where the actual token marked two rests. Bina agrees that this is her tray. Both numbered pieces and both cards are now checked; Jem says the group should ask the people before changing either arrangement."
  "Mina reads the actual card for two: it names Mina." :pattern "check the two card with ?thing" :after #("check-one"))
 (Beat "compare" "compare" jem.id
  "Jem lays out the difference: the one card names Bina while one is on Mina's tray; the two card names Mina while two is on Bina's tray. The group could swap the physical tokens to match the existing cards, or keep the tokens and change both names by agreement. The slot is a waiting place; no token has been put into a machine."
  "Jem lays out the difference: the one card names Bina while one is on Mina's tray; the two card names Mina while two is on Bina's tray." :pattern "compare both token places with ?thing" :after #("check-two"))
 (Beat "ask-plans-bina" "ask-plans-bina" bina.id
  "Bina agrees to either complete plan. If the tokens are exchanged, she will have one and speak first under the original cards. If they remain where they are, she accepts a corrected two card and Mina will speak first. She asks Jem not to change only one card and leave both naming the same person."
  "Bina agrees to either complete plan." :pattern "ask bina about both plans with ?thing" :after #("compare"))
 (Beat "ask-plans-mina" "ask-plans-mina" mina.id
  "Mina agrees to either complete plan too. She will take two if they exchange tokens, or keep one and speak first if Jem changes both cards. Salim hears her answer directly. Neither person has made a final choice, and the actual tokens and cards still show the difference."
  "Mina agrees to either complete plan too." :pattern "ask mina about both plans with ?thing" :after #("ask-plans-bina"))
 (Beat "discuss" "discuss" jem.id
  "Jem repeats the choice. Swapping the actual tokens preserves the old name cards and gives Bina the first turn. Keeping the actual tokens requires changing both cards and gives Mina the first turn. Both people have accepted both plans; Bina and Mina will choose together, then Jem will call the person actually matched with one."
  "Jem repeats the choice." :pattern "discuss the first turn with ?thing" :after #("ask-plans-mina"))
 (Beat "choose-swap" "choose-swap" bina.id
  "Bina proposes swapping the tokens. Mina agrees, knowing Bina will have the first turn and Mina the second. The trays still hold the old pieces until the exchange actually happens. Jem will leave both original cards as they are and then check each match."
  "Bina proposes swapping the tokens." :pattern "choose to exchange the tokens with ?thing" :after #("discuss") :group "choice")
 (Beat "swap" "swap" mina.id
  "Mina and Bina exchange the two actual tokens: Mina moves one to Bina's tray and Bina moves two to Mina's. The one card still says Bina and the two card still says Mina. Jem checks that each numbered piece now matches the name card and the person at that tray."
  "Mina and Bina exchange the two actual tokens: Mina moves one to Bina's tray and Bina moves two to Mina's." :pattern "exchange the two waiting tokens with ?thing" :after #("choose-swap") :reveal #(#(one bina-tray) #(two mina-tray)))
 (Beat "call-bina" "call-bina" jem.id
  "Jem reads token one and its unchanged Bina card. Bina answers and gives the first short sentence: ‘The market has a bright door.’ Mina waits with token two on her tray and can take the later turn. Salim hears Bina's actual answer; Jem does not call Mina first under the old cards."
  "Jem reads token one and its unchanged Bina card." :pattern "call the first turn for bina with ?thing" :after #("swap"))
 (Beat "finish-swap" "finish-swap" salim.id
  "Salim checks Bina's tray holds one, Mina's holds two, and the two original name cards match. Bina has answered the first turn and Mina's second turn is still to come. The office marker remains at the Token Slot; no ticket has been claimed."
  "Salim checks Bina's tray holds one, Mina's holds two, and the two original name cards match." :pattern "finish the exchanged tokens with ?thing" :after #("call-bina") :group "ending")
 (Beat "choose-correct" "choose-correct" mina.id
  "Mina proposes keeping the tokens already on their trays. Bina agrees that Mina will take the first turn, provided Jem changes both name cards. The pieces and cards are still mismatched until Jem actually makes those two corrections."
  "Mina proposes keeping the tokens already on their trays." :pattern "choose to keep the tokens with ?thing" :after #("discuss") :group "choice")
 (Beat "correct" "correct" jem.id
  "With both people' agreement, Jem changes the card for one to ‘one: Mina’ and the card for two to ‘two: Bina.’ The actual tokens do not move: one remains on Mina's tray and two on Bina's. Jem checks both changed cards against both pieces; this is an agreed change, not a guess based on a similar name."
  "With both people' agreement, Jem changes the card for one to ‘one: Mina’ and the card for two to ‘two: Bina." :pattern "correct both name cards with ?thing" :after #("choose-correct"))
 (Beat "call-mina" "call-mina" jem.id
  "Jem reads token one and its corrected Mina card. Mina answers for herself and gives the first short sentence: ‘The market has a red door.’ Bina waits with token two on her tray and can take the later turn. Salim hears Mina's actual answer; the group does not call Bina first under the old record."
  "Jem reads token one and its corrected Mina card." :pattern "call the first turn for mina with ?thing" :after #("correct"))
 (Beat "finish-correct" "finish-correct" salim.id
  "Salim checks Mina's tray holds one, Bina's holds two, and both corrected cards match. Mina has answered the first turn and Bina's second turn is still to come. The office marker remains at the Token Slot; no ticket has been claimed."
  "Salim checks Mina's tray holds one, Bina's holds two, and both corrected cards match." :pattern "finish the corrected cards with ?thing" :after #("call-mina") :group "ending")
 (Beat "ask-marker" "ask-marker" jem.id
  "Jem says the location marker belongs to the box office and is kept at the Token Slot. They may shift it but have not offered it to the visitor. It identifies the staff waiting place and does not by itself assign a token or decide whose turn comes first."
  "Jem says the location marker belongs to the box office and is kept at the Token Slot." :pattern "ask ?thing about the slot marker" :after #("prepare"))
 (Beat "ask-mismatch" "ask-mismatch" bina.id
  "Bina says the one card names her but token one is on Mina's tray; the two card names Mina but token two is on Bina's. A complete plan must either exchange both tokens or change both names after both people agree."
  "Bina says the one card names her but token one is on Mina's tray; the two card names Mina but token two is on Bina's." :pattern "ask ?thing about the difference" :after #("compare"))
 (Beat "ask-first" "ask-first" mina.id
  "Mina says Bina will be first if they exchange the tokens and keep the original cards. Mina will be first if they keep the pieces and Jem corrects both cards. Both people have agreed to either plan, but have not yet chosen one or taken the first turn."
  "Mina says Bina will be first if they exchange the tokens and keep the original cards." :pattern "ask ?thing about the first turn" :after #("discuss"))
 ) :rooms [road.id office.id slot.id] :cast {jem.id road.id bina.id road.id mina.id road.id salim.id road.id}
 :props {marker.id slot.id bina-tray None mina-tray None one None two None card-one None card-two None}
 :local {bina-tray (Entity "feature" "Bina's waiting tray" #("binas tray" "bina tray") "The tray where Bina keeps her waiting token.") mina-tray (Entity "feature" "Mina's waiting tray" #("minas tray" "mina tray") "The tray where Mina keeps her waiting token.") one (Entity "feature" "the yellow token one" #("token one" "yellow token") "The separate yellow token marked one.") two (Entity "feature" "the blue token two" #("token two" "blue token") "The separate blue token marked two.") card-one (Entity "feature" "the card for one" #("one card" "card one") "The separate name card for token one.") card-two (Entity "feature" "the card for two" #("two card" "card two") "The separate name card for token two.")}
 :fixtures [marker.id bina-tray mina-tray one two card-one card-two] :open-holders {bina-tray "on" mina-tray "on"} :aliases {jem.id #("jem") bina.id #("bina") mina.id #("mina") salim.id #("salim") marker.id #("slot marker" "location marker")}
 :answers {"which names match the tokens" tokens-answer "who answered the first turn" first-answer "what did both people agree" agreement-answer} :village v))
(defclass TokenNames [story-type]
 (defn before-travel [self room]
  (when (in room #(office.id slot.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Jem must invite you for the supervised waiting visit first.")))
   (when (and (= room office.id) (= self.location road.id) (in slot.id self.visited)) (raise (RuleError "That supervised office visit has ended; the staff office is closed to this visitor.")))
   (when (and (= room slot.id) (in slot.id self.visited)) (raise (RuleError "That supervised slot visit has ended; the staff place is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "call-bina") (not (in "swap" self.story))) "First exchange both tokens and check their name cards.")
      (when (and (= beat.id "call-mina") (not (in "correct" self.story))) "First correct both name cards and check the tokens.")
      (when (and (in beat.id #("swap" "correct")) (not (in "discuss" self.story))) "First hear both people agree to the complete plans.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-mismatch") (or (in "swap" self.story) (in "correct" self.story))) (.play-beat (super) (beat._replace :reply (tokens-answer self)))
        (and (= beat.id "ask-first") (or (in "call-bina" self.story) (in "call-mina" self.story))) (.play-beat (super) (beat._replace :reply (first-answer self)))
        (and (= beat.id "ask-first") (or (in "swap" self.story) (in "correct" self.story))) (.play-beat (super) (beat._replace :reply (first-answer self)))
        (and (= beat.id "ask-first") (in "choose-swap" self.story)) (.play-beat (super) (beat._replace :reply "Bina and Mina chose to exchange tokens; the exchange and first call have not happened yet."))
        (and (= beat.id "ask-first") (in "choose-correct" self.story)) (.play-beat (super) (beat._replace :reply "Bina and Mina chose to keep tokens and correct both cards; the correction and first call have not happened yet."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item one) (if (= (.get self.positions one) bina-tray) "The yellow token one is on Bina's tray." "The yellow token one is on Mina's tray.")
        (= item two) (if (= (.get self.positions two) mina-tray) "The blue token two is on Mina's tray." "The blue token two is on Bina's tray.")
        (= item bina-tray) (if (= (.get self.positions one) bina-tray) "Bina's tray holds token one." "Bina's tray holds token two.")
        (= item mina-tray) (if (= (.get self.positions one) mina-tray) "Mina's tray holds token one." "Mina's tray holds token two.")
        (= item card-one) (if (in "correct" self.story) "The corrected card says one: Mina." "The original card says one: Bina.")
        (= item card-two) (if (in "correct" self.story) "The corrected card says two: Bina." "The original card says two: Mina.")
        True (.description (super) item))))
(setv story-type TokenNames entry-room road.id anchor-facts #("market-box-office-token-slot" "market-box-office-token-slot-location-marker" "market-box-office" "market-walk" "jem-nash" "bina-gray" "mina-dari" "salim-dari")
 walkthroughs {"finish-swap" #("ask jem about the tokens" "ask bina about binas token" "ask mina about minas token" "ask salim about waiting" "ask jem to invite us to the slot" "go to market box office" "go to token slot" "prepare the waiting trays with jem" "check the one card with bina" "check the two card with mina" "compare both token places with jem" "ask bina about both plans with bina" "ask mina about both plans with mina" "discuss the first turn with jem" "choose to exchange the tokens with bina" "exchange the two waiting tokens with mina" "call the first turn for bina with jem" "finish the exchanged tokens with salim")
 "finish-correct" #("ask jem about the tokens" "ask bina about binas token" "ask mina about minas token" "ask salim about waiting" "ask jem to invite us to the slot" "go to market box office" "go to token slot" "prepare the waiting trays with jem" "check the one card with bina" "check the two card with mina" "compare both token places with jem" "ask bina about both plans with bina" "ask mina about both plans with mina" "discuss the first turn with jem" "choose to keep the tokens with mina" "correct both name cards with jem" "call the first turn for mina with jem" "finish the corrected cards with salim")})
(setv optional-walkthroughs {"finish-swap" #("ask jem about the tokens" "ask bina about binas token" "ask mina about minas token" "ask salim about waiting" "ask jem to invite us to the slot" "go to market box office" "go to token slot" "prepare the waiting trays with jem" "ask jem about the slot marker" "check the one card with bina" "check the two card with mina" "compare both token places with jem" "ask bina about the difference" "ask bina about both plans with bina" "ask mina about both plans with mina" "discuss the first turn with jem" "ask mina about the first turn" "choose to exchange the tokens with bina" "exchange the two waiting tokens with mina" "call the first turn for bina with jem" "finish the exchanged tokens with salim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
