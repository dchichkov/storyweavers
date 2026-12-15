"Santi Chooses the Seed"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) santi (v.fact "santi-vega") lena (v.fact "lena-vega") inez (v.fact "inez-vega") home (v.one santi.id "home") road (v.one home.id "street") satchel (v.fact "santi-vega-satchel") table "santi-seed-table" tray "santi-seed-tray" view "santi-seed-viewing-place" packet "santi-seed-packet" seed "santi-seed-one" pot "santi-seed-pot" soil "santi-seed-soil" card "santi-seed-plan")
(assert (= "family" (get home.fields "access"))) (assert (= lena.id (santi.one "parent"))) (assert (= inez.id (santi.one "grandparent"))) (assert (= santi.id (satchel.one "owner"))) (assert (satchel.allowed? "shift" santi.id))
(defn seed-answer [w] (cond (in "plant" w.story) "Santi placed the seed in the pot and Lena covered it with soil; it is no longer visible." (in "save" w.story) "Santi put the seed in its folded packet and placed that packet in his satchel." (in "open-packet" w.story) "The actual seed is visible on the tray; Santi has not yet moved it to a final place." (in "prepare" w.story) "The seed is inside Santi's folded packet and has not been planted." True "Santi holds his folded packet; the seed has not been shown."))
(defn pot-answer [w] (cond (in "plant" w.story) "The pot contains Santi's seed beneath the loose soil; no plant has been seen." (in "prepare" w.story) "The pot contains loose soil but no seed has been planted." True "The pot has not yet been set out."))
(defn plan-answer [w] (cond (in "plant" w.story) "The plan card says SEED IN SOIL." (in "save" w.story) "The plan card says SEED IN PACKET." (in "prepare" w.story) "The plan card is blank." True "The plan card has not yet been set out."))
(setv base (connected-story "Santi Chooses the Seed" road.id
 "Lena gives Santi one seed. With Inez and Lena, he can plant it in a little pot or save it in his own packet. The final card records what actually happens, without promising a plant."
 "Let Santi choose and move his seed, and leave an clear plan card."
 {"finish-plant" #("finish-plant" "Santi's seed is beneath soil in the pot.") "finish-save" #("finish-save" "Santi's seed is in his packet inside his satchel.")}
 #(
 (Beat "ask-lena" "ask-lena" lena.id
  "Lena has given Santi one seed in a small folded packet. Santi wants to do something with it while Inez visits. He can plant it in a little pot with Lena's help, or keep it in the packet for another day. Lena says neither choice promises that a plant will grow."
  "Lena has given Santi one seed in a small folded packet." :pattern "ask ?thing about santis seed")
 (Beat "ask-santi" "ask-santi" santi.id
  "Santi holds up the folded packet and says, ‘Mine.’ He wants to choose what happens to the seed. Inez asks before touching the packet, and Santi says he will open it with Lena when he is ready. Lena says showing a seed does not mean Santi has chosen to put it in soil."
  "Santi holds up the folded packet and says, ‘Mine." :pattern "ask ?thing about the seed" :after #("ask-lena"))
 (Beat "ask-inez" "ask-inez" inez.id
  "Inez offers a small pot of loose soil and a separate tray for the packet. She can help Santi see both choices. If he keeps the seed, the packet can go back into his own satchel. If he plants, Lena can help cover it. Inez will not claim to know when or whether anything will grow."
  "Inez offers a small pot of loose soil and a separate tray for the packet." :pattern "ask ?thing about waiting or planting" :after #("ask-santi"))
 (Beat "invite" "invite" lena.id
  "Lena invites the visitor inside the family home for one short supervised visit with Santi and Inez. The invitation does not permit a later entry after the visitor leaves. Santi keeps his packet and chooses the seed's place. The family pets and their equipment are not part of this activity."
  "Lena invites the visitor inside the family home for one short supervised visit with Santi and Inez." :pattern "ask ?thing for a seed visit" :after #("ask-inez") :reveal #(#(lena.id home.id) #(santi.id home.id) #(inez.id home.id) #(packet santi.id)))
 (Beat "prepare" "prepare" lena.id
  "Lena puts the little pot of loose soil and a separate tray on a low table. Santi sets his folded packet on the tray; the single seed remains inside it and cannot be seen. His own satchel waits beside the table. Inez points to a blank plan card. Nothing has been planted yet."
  "Lena puts the little pot of loose soil and a separate tray on a low table." :pattern "set out the seed places with ?thing" :after #("invite") :reveal #(#(table home.id) #(tray table) #(view tray) #(pot table) #(soil pot) #(card table) #(satchel.id home.id) #(packet tray)))
 (Beat "ask-packet" "ask-packet" santi.id
  "Santi says the packet and its seed are his. Lena gave the seed to him and he can decide whether to open the packet. Inez can watch, but Santi has not given the seed away. The folded packet remains on the tray with the seed inside; the pot is still only soil."
  "Santi says the packet and its seed are his." :pattern "ask ?thing about his packet" :after #("prepare"))
 (Beat "open-packet" "open-packet" santi.id
  "Santi opens his own folded packet with Lena's help and tips the actual seed onto the small viewing place on the tray. The empty packet stays beside it. Inez can now see the seed without touching it. The pot still holds only soil. Santi has not chosen planting merely by opening the packet."
  "Santi opens his own folded packet with Lena's help and tips the actual seed onto the small viewing place on the tray." :pattern "open the seed packet with ?thing" :after #("ask-packet") :reveal #(#(seed view)))
 (Beat "look-seed" "look-seed" inez.id
  "Inez points to the one actual seed on the tray and says she can see it. Santi points too. Lena says the seed could go into the soil or return to its packet, but seeing it does not establish whether it will grow. The seed stays at the viewing place until Santi chooses."
  "Inez points to the one actual seed on the tray and says she can see it." :pattern "study the seed with ?thing" :after #("open-packet"))
 (Beat "check-pot" "check-pot" lena.id
  "Lena shows Santi the loose soil in the little pot. There is no seed in it yet. She can make a small place in the soil if Santi wants to plant, and help cover the seed after he puts it there. The pot does not need to be moved or measured for this choice."
  "Lena shows Santi the loose soil in the little pot." :pattern "check the seed pot with ?thing" :after #("look-seed"))
 (Beat "discuss" "discuss" santi.id
  "Santi points first to the soil and then to his packet. Lena says he may plant the seed now or put it back into the packet and keep it in his satchel. Inez will write a card describing the choice after the actual move. Santi can decide without promising a future planting or a growing plant."
  "Santi points first to the soil and then to his packet." :pattern "discuss the seed choice with ?thing" :after #("check-pot"))
 (Beat "hear-inez" "hear-inez" inez.id
  "Inez says she will write either SEED IN SOIL or SEED IN PACKET after Santi makes the actual move. The card must not say a seed is planted just because a pot is nearby, or say a seed is saved while it remains on the viewing place. It will describe this one seed only."
  "Inez says she will write either SEED IN SOIL or SEED IN PACKET after Santi makes the actual move." :pattern "ask ?thing about the plan card" :after #("discuss"))
 (Beat "hear-santi" "hear-santi" santi.id
  "Santi points to the pot and says, ‘In,’ then points to the packet and says, ‘Keep.’ Lena repeats both possibilities and waits for his choice. She will help with the soil or the fold only after he chooses. The seed is still visible on the tray at this point."
  "Santi points to the pot and says, ‘In,’ then points to the packet and says, ‘Keep." :pattern "ask ?thing where the seed should go" :after #("hear-inez"))
 (Beat "choose-plant" "choose-plant" santi.id
  "Santi chooses the pot. Lena agrees to help make a small place in the soil. The actual seed is still on its viewing place; choosing does not put it in the pot. Inez leaves the plan card blank until Santi moves the seed and Lena helps cover it."
  "Santi chooses the pot." :pattern "choose to plant the seed with ?thing" :after #("hear-santi") :group "choice")
 (Beat "make-place" "make-place" lena.id
  "Lena makes one small place in the loose soil for Santi. The seed remains on the tray and can still be seen. Santi points to the place. Lena says this is a place for this seed, not a rule about how deep every seed should go."
  "Lena makes one small place in the loose soil for Santi." :pattern "make the seed place with ?thing" :after #("choose-plant"))
 (Beat "plant" "plant" santi.id
  "Santi puts the actual seed in the small place in the soil. Lena helps cover it with loose soil. The seed is now inside the pot and no longer visible. Inez writes SEED IN SOIL on the separate plan card. The empty packet remains on the tray; nothing has grown."
  "Santi puts the actual seed in the small place in the soil." :pattern "plant the seed with ?thing" :after #("make-place") :reveal #(#(seed soil)))
 (Beat "finish-plant" "finish-plant" inez.id
  "Inez points to the pot and reads SEED IN SOIL. Santi chose and placed his actual seed, and Lena helped cover it. The seed cannot be seen under the soil. The empty packet remains on the tray. The card describes what happened today, not a promise of a plant."
  "Inez points to the pot and reads SEED IN SOIL." :pattern "finish the planted seed with ?thing" :after #("plant") :group "ending")
 (Beat "choose-save" "choose-save" santi.id
  "Santi chooses to keep the seed for another day. Lena agrees to help fold his packet after he puts the seed back. The seed is still at the viewing place, and the card remains blank until the seed actually moves. The pot remains unplanted soil."
  "Santi chooses to keep the seed for another day." :pattern "choose to keep the seed with ?thing" :after #("hear-santi") :group "choice")
 (Beat "save" "save" santi.id
  "Santi puts the actual seed back into his own packet. Lena helps fold the packet closed, and Santi puts it into his satchel. The seed is inside the closed packet and cannot be seen. Inez writes SEED IN PACKET on the separate plan card. The pot still contains only soil."
  "Santi puts the actual seed back into his own packet." :pattern "return the seed to the packet with ?thing" :after #("choose-save") :reveal #(#(seed packet) #(packet satchel.id)))
 (Beat "finish-save" "finish-save" inez.id
  "Inez points to Santi's satchel and reads SEED IN PACKET. Santi chose and put his actual seed back into the packet, which is now in his satchel. The pot remains unplanted soil. They have not set a later planting time or promised that the seed will grow."
  "Inez points to Santi's satchel and reads SEED IN PACKET." :pattern "finish the saved seed with ?thing" :after #("save") :group "ending")
 (Beat "ask-soil" "ask-soil" lena.id
  "Lena says the pot contains loose soil and no seed yet. It can hold this seed if Santi chooses to plant. The current check is not a general planting guide, and nobody can tell from it whether a seed will grow. Santi still controls his own seed."
  "Lena says the pot contains loose soil and no seed yet." :pattern "ask ?thing about the pot" :after #("check-pot"))
 (Beat "ask-plan" "ask-plan" inez.id
  "Inez says the card is still blank. She will write what Santi actually does after the seed moves, not what the group guessed he might choose. The seed remains on the viewing place and the empty packet is on the tray. Santi has not yet chosen a final place."
  "Inez says the card is still blank." :pattern "ask ?thing about what will be written" :after #("discuss"))
 ) :rooms [road.id home.id] :cast {santi.id road.id lena.id road.id inez.id road.id} :props {satchel.id home.id table None tray None view None packet santi.id seed packet pot None soil None card None}
 :local {table (Entity "feature" "the seed table" #("seed table" "table") "A low table for Santi's seed choices.") tray (Entity "feature" "the seed tray" #("seed tray" "tray") "A tray for Santi's packet and viewing place.") view (Entity "feature" "the seed viewing place" #("viewing place") "The place where Santi can show the seed.") packet (Entity "feature" "Santi's seed packet" #("seed packet" "packet") "Santi's own folded seed packet.") seed (Entity "feature" "Santi's seed" #("seed") "The one seed Lena gave to Santi.") pot (Entity "feature" "the little seed pot" #("seed pot" "pot") "A small pot holding loose soil.") soil (Entity "feature" "the loose soil" #("loose soil" "soil") "Loose soil inside the little pot.") card (Entity "feature" "the seed plan card" #("plan card") "A card for the actual seed choice.")}
 :fixtures [satchel.id table tray view packet seed pot soil card] :open-holders {table "on" tray "on" view "on" pot "in" satchel.id "in"} :aliases {santi.id #("santi") lena.id #("lena") inez.id #("inez") satchel.id #("satchel")} :answers {"where is the seed" seed-answer "what is in the pot" pot-answer "what does the seed plan say" plan-answer "where is santis satchel" (fn [w] (at-item w satchel.id))} :village v))
(defclass SantiSeed [base]
 (defn before-travel [self room] (when (= room home.id) (when (not (in "invite" self.story)) (raise (RuleError "Lena must invite you for the short family visit first."))) (when (in home.id self.visited) (raise (RuleError "The supervised family visit has ended.")))) (.before-travel (super) room))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "plant") (not (in "make-place" self.story))) "Santi has not chosen planting and Lena has not made a place in the soil." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-plan") (or (in "plant" self.story) (in "save" self.story))) (.play-beat (super) (beat._replace :reply (+ (plan-answer self) " " (seed-answer self))))
  (and (= beat.id "ask-plan") (or (in "choose-plant" self.story) (in "choose-save" self.story))) (.play-beat (super) (beat._replace :reply "Santi chose a plan, but the seed is still on the viewing place and the card remains blank until it moves."))
  (and (= beat.id "ask-soil") (in "plant" self.story)) (.play-beat (super) (beat._replace :reply (pot-answer self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item pot) (pot-answer self) (= item card) (plan-answer self) (= item packet) (cond (in "save" self.story) "Santi's folded packet holds his seed in his satchel." (in "open-packet" self.story) "Santi's packet is open and empty." True "Santi's folded packet holds his seed.") True (.description (super) item))))
(setv story-type SantiSeed entry-room road.id anchor-facts #("santi-vega" "santi-vega-satchel" "lena-vega" "inez-vega" "hazelcross-21-hazel-crescent" "hazel-crescent")
 walkthroughs {"finish-plant" #("ask lena about santis seed" "ask santi about the seed" "ask inez about waiting or planting" "ask lena for a seed visit" "go to 21 hazel crescent" "set out the seed places with lena" "ask santi about his packet" "open the seed packet with santi" "study the seed with inez" "check the seed pot with lena" "discuss the seed choice with santi" "ask inez about the plan card" "ask santi where the seed should go" "choose to plant the seed with santi" "make the seed place with lena" "plant the seed with santi" "finish the planted seed with inez") "finish-save" #("ask lena about santis seed" "ask santi about the seed" "ask inez about waiting or planting" "ask lena for a seed visit" "go to 21 hazel crescent" "set out the seed places with lena" "ask santi about his packet" "open the seed packet with santi" "study the seed with inez" "check the seed pot with lena" "discuss the seed choice with santi" "ask inez about the plan card" "ask santi where the seed should go" "choose to keep the seed with santi" "return the seed to the packet with santi" "finish the saved seed with inez")})
(setv optional-walkthroughs {"finish-save" #("ask lena about santis seed" "ask santi about the seed" "ask inez about waiting or planting" "ask lena for a seed visit" "go to 21 hazel crescent" "set out the seed places with lena" "ask santi about his packet" "open the seed packet with santi" "study the seed with inez" "check the seed pot with lena" "ask lena about the pot" "discuss the seed choice with santi" "ask inez about what will be written" "ask inez about the plan card" "ask santi where the seed should go" "choose to keep the seed with santi" "return the seed to the packet with santi" "finish the saved seed with inez")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
