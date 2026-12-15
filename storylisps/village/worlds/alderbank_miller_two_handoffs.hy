"Two Errands at Miller Row"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) row (v.fact "miller-row") close (v.fact "alder-close") brook (v.fact "brook-turn") mara (v.fact "mara-venn") jules (v.fact "jules-penn") salim (v.fact "salim-dari") ada (v.fact "ada-firth") card "miller-mara-recipe-card" sample "miller-jules-sample" mara-hand "miller-mara-hand" jules-hand "miller-jules-hand" salim-hand "miller-salim-hand" ada-hand "miller-ada-hand" note "miller-errand-note")
(assert (in close.id (row.targets "joins")))
(assert (in brook.id (row.targets "joins")))
(assert (in jules.id (mara.targets "neighbor")))
(assert (in salim.id (mara.targets "neighbor")))
(assert (in jules.id (ada.targets "neighbor")))
(defn handoff-answer [w] (cond (in "hand-card" w.story) "Mara gave Salim her recipe card on Alder Close. Jules still holds his sample on Miller Row." (in "hand-sample" w.story) "Jules gave Ada his sample on Brook Turn. Mara still holds her recipe card on Miller Row." True "Neither handoff has happened: Mara holds her recipe card and Jules holds his sample on Miller Row."))
(defn roads-answer [w] "Miller Row joins both Alder Close and Brook Turn. These two checked joins do not establish any later route between the meeting places.")
(defn limits-answer [w] (if (or (in "hand-card" w.story) (in "hand-sample" w.story)) "The first actual handoff is recorded. The other item has not been delivered, and no later task has been completed here." "Neither handoff has been completed or recorded yet."))
(setv story-type (connected-story "Two Errands at Miller Row" row.id
 "Mara and her neighbour Jules meet on Miller Row with two separate errands. Mara wants to give Salim her own recipe card on joined Alder Close; Jules wants to give Ada a small sample on joined Brook Turn. The visitor has time to accompany one sender for the first handoff. The other sender will keep their item and wait on Miller Row."
 "Hear both requests, check the two joined streets, and accompany one actual handoff."
 {"finish-card" #("finish-card" "Mara gives Salim her recipe card; Jules keeps his sample on Miller Row.") "finish-sample" #("finish-sample" "Jules gives Ada his sample; Mara keeps her recipe card on Miller Row.")}
 #((Beat "ask-mara" "ask-mara" mara.id
  "Mara, a baker, shows her own small recipe card on Miller Row. She wants Salim to see the notes on it, and he is waiting at their agreed public meeting place on Alder Close. She will carry the card herself until she meets him. She says the visitor can accompany one of the two errands without promising to complete both."
  "Mara plans to take her own recipe card to Salim on Alder Close." :pattern "ask ?thing about the recipe card" :reveal #(#(mara-hand row.id) #(jules-hand row.id) #(salim-hand close.id) #(ada-hand brook.id) #(card mara-hand) #(note row.id)))
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules shows a separate small sample he wants to give Ada at a meeting place on Brook Turn. He says it is his sample, not part of Mara's recipe, and he will keep it until Ada accepts it. He and Mara are neighbors, but neither can hand over the other's item without asking."
  "Jules plans to take his own sample to Ada on Brook Turn." :pattern "ask ?thing about the sample" :after #("ask-mara") :reveal #(#(sample jules-hand)))
 (Beat "check-roads" "check-roads" mara.id
  "Mara points out the two real joined streets from Miller Row: Alder Close on one turn and Brook Turn on the other. She names Salim's meeting on Alder Close; Jules names Ada's meeting on Brook Turn. The two places are not the same, and naming the streets does not say that either item has arrived."
  "Mara checked Miller Row's joins to the two different meeting streets." :pattern "check the two roads with ?thing" :after #("ask-jules"))
 (Beat "check-card" "check-card" mara.id
  "Mara checks that the recipe card is the page she intended for Salim. It is her own card and she is willing to give it to him directly. She does not invite Jules to carry it as part of his separate errand, and a check of its writing does not mean Salim has already seen it."
  "Mara checked her own recipe card before any handoff." :pattern "check the recipe card with ?thing" :after #("check-roads"))
 (Beat "check-sample" "check-sample" jules.id
  "Jules checks the small sample in his hand. Ada asked to look at this one, and he plans to offer it to her directly on Brook Turn. It is a sample for their discussion, not evidence of a repair or a claim that Ada has already accepted it. Mara's separate card remains with her."
  "Jules checked his own sample before any handoff." :pattern "check the sample with ?thing" :after #("check-card"))
 (Beat "agree-wait" "agree-wait" mara.id
  "Mara and Jules agree that whichever person does not go first will remain here with their own item. Neither makes a promise about when the second errand will happen. The visitor can go with the chosen sender, see the receiving person accept the item, and come back later for the other plan if everyone agrees."
  "The two owners agreed the other item stays with its owner on Miller Row." :pattern "agree the waiting plan with ?thing" :after #("check-sample"))
 (Beat "compare" "compare" jules.id
  "Jules compares the two first errands. Mara can walk with the visitor to Salim on Alder Close while Jules waits here with the sample. Or Jules can walk with the visitor to Ada on Brook Turn while Mara waits here with her card. Both are direct joins from this street; each needs its own actual meeting."
  "Jules compared two separate first handoffs from Miller Row." :pattern "compare the two errands with ?thing" :after #("agree-wait"))
 (Beat "choose-card" "choose-card" mara.id
  "Mara chooses to make her card handoff first. She keeps the recipe card and tells Jules she is going to Alder Close with the visitor. Jules stays on Miller Row holding his sample. Salim is waiting on Alder Close, but the card has not yet changed hands."
  "Mara chose Alder Close first and retained her card before travel." :pattern "choose maras errand with ?thing" :after #("compare") :group "choice")
 (Beat "walk-close" "walk-close" mara.id
  "Mara walks from Miller Row to the joined Alder Close meeting place with her recipe card. Jules remains on Miller Row with his sample. Salim greets Mara at the meeting place and asks to see the card. Mara still holds it; the visitor can follow the real road before the handoff."
  "Mara reached Alder Close holding her recipe card." :pattern "walk to alder close with ?thing" :after #("choose-card") :reveal #(#(mara.id close.id) #(mara-hand close.id)))
 (Beat "ask-salim" "ask-salim" salim.id
  "On Alder Close, Salim says he would like to receive Mara's recipe card and look at it after their meeting. Mara shows him the page but keeps hold of it until she actually gives it to him. Salim's agreement is an answer to the offer, not proof that he already has the card."
  "Salim agreed to receive Mara's card; Mara still holds it." :pattern "ask ?thing to receive the card" :after #("walk-close"))
 (Beat "hand-card" "hand-card" mara.id
  "Mara gives her own recipe card to Salim on Alder Close, and Salim takes it. The present holder has changed from Mara to Salim. Jules is still waiting on Miller Row with his separate sample; Ada has not received it in this scene. Mara writes the completed first handoff on the note."
  "Mara physically gave her recipe card to Salim." :pattern "give the card to salim with ?thing" :after #("ask-salim") :reveal #(#(card salim-hand) #(note close.id)))
 (Beat "finish-card" "finish-card" salim.id
  "Salim holds Mara's recipe card at their Alder Close meeting place. He thanks her and says he will read it later; the group does not claim a new recipe has been made. Jules remains on Miller Row with his sample. The note records only the handoff that actually happened."
  "Salim holds Mara's card while Jules retains the separate sample." :pattern "finish the card errand with ?thing" :after #("hand-card") :group "ending")
 (Beat "choose-sample" "choose-sample" jules.id
  "Jules chooses to make his sample handoff first. He keeps the sample and tells Mara he is going to Brook Turn with the visitor. Mara stays on Miller Row holding her recipe card. Ada is waiting on Brook Turn, but the sample has not yet changed hands."
  "Jules chose Brook Turn first and retained his sample before travel." :pattern "choose jules errand with ?thing" :after #("compare") :group "choice")
 (Beat "walk-brook" "walk-brook" jules.id
  "Jules walks from Miller Row to the joined Brook Turn meeting place with his sample. Mara remains on Miller Row with her recipe card. Ada greets Jules at the meeting place and asks to see the sample. Jules still holds it; the visitor can follow the real road before the handoff."
  "Jules reached Brook Turn holding his sample." :pattern "walk to brook turn with ?thing" :after #("choose-sample") :reveal #(#(jules.id brook.id) #(jules-hand brook.id)))
 (Beat "ask-ada" "ask-ada" ada.id
  "On Brook Turn, Ada says she would like to receive Jules's sample and look at it after their meeting. Jules shows it to her but keeps hold until he actually gives it to her. Ada's agreement is an answer to the offer, not proof that she already has the sample."
  "Ada agreed to receive the sample; Jules still holds it." :pattern "ask ?thing to receive the sample" :after #("walk-brook"))
 (Beat "hand-sample" "hand-sample" jules.id
  "Jules gives his own sample to Ada on Brook Turn, and Ada takes it. The present holder has changed from Jules to Ada. Mara is still waiting on Miller Row with her separate recipe card; Salim has not received it in this scene. Jules writes the completed first handoff on the note."
  "Jules physically gave his sample to Ada." :pattern "give the sample to ada with ?thing" :after #("ask-ada") :reveal #(#(sample ada-hand) #(note brook.id)))
 (Beat "finish-sample" "finish-sample" ada.id
  "Ada holds Jules's sample at their Brook Turn meeting place. She thanks him and says she will look at it later; the group does not claim that a repair has happened. Mara remains on Miller Row with her recipe card. The note records only the handoff that actually happened."
  "Ada holds Jules's sample while Mara retains the separate card." :pattern "finish the sample errand with ?thing" :after #("hand-sample") :group "ending")
 (Beat "ask-card-owner" "ask-card-owner" mara.id
  "Mara says the recipe card is hers to give. She wants Salim to have this particular page, not a copy of the route or a report that someone else has already read it. She will carry it until he accepts it. If Jules goes first, she remains on Miller Row with the card."
  "Mara retained ownership and control of her recipe card." :pattern "ask ?thing about the card owner" :after #("check-card"))
 (Beat "ask-sample-owner" "ask-sample-owner" jules.id
  "Jules says the sample belongs to him. He intends it for Ada, who can decide whether she wants to take it. If Mara goes first, Jules will stay here holding it; a planned meeting on Brook Turn does not move the sample there."
  "Jules retained his sample until Ada accepts it." :pattern "ask ?thing about the sample owner" :after #("check-sample"))
 (Beat "ask-wait" "ask-wait" mara.id
  "Mara points to a place beside the public path where the person waiting can stand without blocking a doorway. They will keep their own item and can choose the later errand separately. Nobody is expected to give up an item just because the visitor has chosen the other trip first."
  "Mara named a clear waiting place and limited the first choice." :pattern "ask ?thing about waiting" :after #("agree-wait"))
 (Beat "ask-close" "ask-close" jules.id
  "Jules repeats that Alder Close joins Miller Row. Salim's meeting is on Alder Close, not on Brook Turn. He does not claim to see Salim from this place or know what Salim will do with the card after receiving it."
  "Jules distinguished the Alder Close meeting from the other turn." :pattern "ask ?thing about alder close" :after #("check-roads"))
 (Beat "ask-brook" "ask-brook" mara.id
  "Mara repeats that Brook Turn joins Miller Row. Ada's meeting is on Brook Turn, not on Alder Close. She does not claim to see Ada from this place or know what Ada will do with the sample after receiving it."
  "Mara distinguished the Brook Turn meeting from the other turn." :pattern "ask ?thing about brook turn" :after #("check-roads"))
 (Beat "ask-note" "ask-note" jules.id
  "Jules says the separate note will name the person who actually receives an item and the person who still holds the other one. It cannot turn a plan into a delivery. The chosen sender will take the note to the meeting and write on it only after the receiver accepts the item."
  "Jules explained that the note follows an actual first handoff." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [row.id close.id brook.id] :cast {mara.id row.id jules.id row.id salim.id close.id ada.id brook.id}
 :props {card None sample None note None mara-hand None jules-hand None salim-hand None ada-hand None}
 :local {mara-hand (Entity "feature" "Mara’s hand" #("mara hand") "Mara holds her recipe card here.") jules-hand (Entity "feature" "Jules’s hand" #("jules hand") "Jules holds his sample here.") salim-hand (Entity "feature" "Salim’s hand" #("salim hand") "Salim can receive the card here.") ada-hand (Entity "feature" "Ada’s hand" #("ada hand") "Ada can receive the sample here.") card (Entity "feature" "Mara's recipe card" #("recipe card" "card") "Mara's own small recipe card for Salim.") sample (Entity "feature" "Jules's small sample" #("sample") "Jules's separate small sample for Ada.") note (Entity "feature" "the first handoff note" #("note") "A note for the handoff that actually happens.")}
 :fixtures [card sample note mara-hand jules-hand salim-hand ada-hand] :open-holders {mara-hand "on" jules-hand "on" salim-hand "on" ada-hand "on"} :aliases {mara.id #("mara") jules.id #("jules") salim.id #("salim") ada.id #("ada")}
 :answers {"which handoff happened" handoff-answer "what do the roads join" roads-answer "what remains to be done" limits-answer} :village v))
(defclass MillerHandoffs [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "hand-card") (not (in "ask-salim" self.story))) "Mara must reach Alder Close and ask Salim whether he will receive the card first.")
      (when (and (= beat.id "hand-sample") (not (in "ask-ada" self.story))) "Jules must reach Brook Turn and ask Ada whether she will receive the sample first.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-card-owner") (in "hand-card" self.story)) (.play-beat (super) (beat._replace :reply "Mara says the recipe card was hers to give. Salim accepted it on Alder Close and holds it now. Jules still holds his separate sample on Miller Row." :reason "Mara confirmed Salim now holds the card she gave him."))
        (and (= beat.id "ask-sample-owner") (in "hand-sample" self.story)) (.play-beat (super) (beat._replace :reply "Jules says the sample was his to give. Ada accepted it on Brook Turn and holds it now. Mara still holds her separate card on Miller Row." :reason "Jules confirmed Ada now holds the sample he gave her."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item note) (cond (in "hand-card" self.story) "The note says Mara gave the recipe card to Salim; Jules still holds his sample on Miller Row."
                           (in "hand-sample" self.story) "The note says Jules gave the sample to Ada; Mara still holds her card on Miller Row."
                           True "The note is ready for the first actual handoff.")
        (= item card) (if (in "hand-card" self.story) "Mara's recipe card is now with Salim on Alder Close." "Mara's recipe card stays with Mara until she gives it to Salim.")
        (= item sample) (if (in "hand-sample" self.story) "Jules's small sample is now with Ada on Brook Turn." "Jules's small sample stays with Jules until he gives it to Ada.")
        (= item mara-hand) (if (in "hand-card" self.story) "Mara's hand is empty after she gave her card to Salim." "Mara holds her recipe card in this hand.")
        (= item salim-hand) (if (in "hand-card" self.story) "Salim holds Mara's recipe card in this hand." "Salim's hand is ready to receive the card.")
        (= item jules-hand) (if (in "hand-sample" self.story) "Jules's hand is empty after he gave his sample to Ada." "Jules holds his sample in this hand.")
        (= item ada-hand) (if (in "hand-sample" self.story) "Ada holds Jules's sample in this hand." "Ada's hand is ready to receive the sample.")
        True (.description (super) item))))
(setv story-type MillerHandoffs entry-room row.id anchor-facts #("miller-row" "alder-close" "brook-turn" "mara-venn" "jules-penn" "salim-dari" "ada-firth")
 walkthroughs {"finish-card" #("ask mara about the recipe card" "ask jules about the sample" "check the two roads with mara" "check the recipe card with mara" "check the sample with jules" "agree the waiting plan with mara" "compare the two errands with jules" "choose maras errand with mara" "walk to alder close with mara" "go to alder close" "ask salim to receive the card" "give the card to salim with mara" "finish the card errand with salim")
 "finish-sample" #("ask mara about the recipe card" "ask jules about the sample" "check the two roads with mara" "check the recipe card with mara" "check the sample with jules" "agree the waiting plan with mara" "compare the two errands with jules" "choose jules errand with jules" "walk to brook turn with jules" "go to brook turn" "ask ada to receive the sample" "give the sample to ada with jules" "finish the sample errand with ada")})
(setv optional-walkthroughs {"finish-card" #("ask mara about the recipe card" "ask jules about the sample" "check the two roads with mara" "ask jules about alder close" "ask mara about brook turn" "check the recipe card with mara" "ask mara about the card owner" "check the sample with jules" "ask jules about the sample owner" "agree the waiting plan with mara" "ask mara about waiting" "compare the two errands with jules" "ask jules about the note" "choose maras errand with mara" "walk to alder close with mara" "go to alder close" "ask salim to receive the card" "give the card to salim with mara" "finish the card errand with salim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
