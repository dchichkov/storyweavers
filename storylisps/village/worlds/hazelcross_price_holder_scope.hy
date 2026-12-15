"Rosa and Inez distinguish two prices for different work."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) holder (v.fact "clock-lane-fitting-shop-kit-price-holder") shop (v.one holder.id "owner") lane (v.one shop.id "street") rosa (v.one shop.id "stewards") inez (v.fact "inez-vega") table "price-scope-table" base-card "price-scope-base-card" extra-card "price-scope-extra-card" pocket "price-scope-card-pocket" strip "price-scope-strip" lining "price-scope-lining" tray "price-scope-work-tray" receipt "price-scope-work-note" rest "price-scope-note-rest")
(assert (= "public" (get shop.fields "access"))) (assert (shop.allowed? "manage" rosa.id))
(assert (= #(shop.id "hook") (v.initial-placement holder.id))) (assert (holder.allowed? "shift" rosa.id))
(assert (holder.allowed? "lend" rosa.id)) (assert (not (holder.allowed? "take" inez.id)))
(assert (in rosa.id (inez.targets "neighbor")))
(defn holder-answer [w] (cond (= (.get w.positions holder.id) table) "Rosa placed the shop's price holder on the public work table." (= (.get w.positions holder.id) rosa.id) "Rosa holds the shop's price holder while setting up the price." (= (.get w.positions holder.id) shop.id) "The shop's price holder is on its hook in the fitting shop." True "The price holder is not set out."))
(defn price-answer [w] (cond (= (.get w.positions extra-card) holder.id) "The holder displays SIX for the repair and the added lining together." (= (.get w.positions base-card) holder.id) "The holder displays FOUR for the repair alone." (in "prepare" w.story) "Rosa has not yet placed a price card in the holder." True "No price card has been set out."))
(defn strip-answer [w] (cond (= (.get w.positions strip) inez.id) (if (in "repair" w.story) "Inez holds her repaired strip." "Inez holds her strip; Rosa has not repaired it.") (= (.get w.positions strip) tray) (if (in "repair" w.story) "The repaired strip is in the work tray." (cond (in "choose-base" w.story) "Inez chose the repair, but her strip is still in the tray with its split open." (in "choose-wait" w.story) "Inez chose to wait; her strip remains untouched in the tray." True "Inez's strip is in the work tray, awaiting her decision.")) (in "send-strip" w.story) (at-item w strip) True "Inez has not yet put her strip in the tray."))
(defn plan-answer [w] (cond (in "give-repair" w.story) "Rosa repaired the strip alone and Inez received it; the added lining was not done." (in "give-wait" w.story) "Inez kept the untouched strip and a note of the combined price to consider later." (in "repair" w.story) "Rosa has repaired the strip alone; Inez has not yet received it." (in "choose-base" w.story) "Inez chose the repair alone, but Rosa has not yet done the work." (in "choose-wait" w.story) "Inez chose to consider the combined work later; the strip has not yet been returned." True "Inez has not chosen what work, if any, to ask for today."))
(defn note-answer [w] (cond (in "give-repair" w.story) "The note records the repair alone at four; Inez received the repaired strip." (in "give-wait" w.story) "The note records the proposed repair and lining at six; no work has been done." True "The work note has not yet recorded a final result."))
(setv seam "price-strip-seam" repaired-detail "The stitches close the split in Inez's strip. The strip has no added lining.")
(setv base (connected-story "The Price for the Extra Work" lane.id
 "Outside Clock Lane Fitting Shop, Inez asks Rosa about a small strip she wants mended. Rosa can repair the split for four, and Inez wonders what adding a lining would cost. Rosa uses the shop's price holder to keep a written price visible, but does not want the price for one kind of work to be mistaken for a promise about another. Inez wants to decide only after both amounts are clear."
 "Help Rosa show the work included in each price, then follow Inez's decision about the strip."
 {"finish-base" #("repair-alone-now" "Rosa repairs the strip alone and returns it to Inez.") "finish-wait" #("combined-work-to-consider" "Inez keeps her strip and a note of the combined price to consider later.")}
 #(
 (Beat "ask-rosa" "ask-rosa" rosa.id
 "Rosa manages the public fitting shop. She says a simple repair to Inez's small split strip would cost four. ‘That covers closing the split,’ she says. ‘It doesn't include a new lining.’ Inez says she may want a lining as well, but has not asked Rosa to start either job. Rosa proposes writing each job next to its price before Inez chooses."
 "Rosa offers a repair at four and makes clear that a lining is separate work." :pattern "ask ?thing about the repair price")
 (Beat "ask-inez" "ask-inez" inez.id
 "Inez says the strip belongs to her. She would like the split closed and is curious about a lining, but she has not decided whether the extra work is worth doing now. ‘Please don't start just because I ask the price,’ she says. Rosa agrees. They can look at the strip in the public shop and leave it untouched until Inez gives a clear instruction."
 "Inez owns the strip and asks for a price discussion before any work begins." :after #("ask-rosa") :pattern "ask ?thing about the strip")
 (Beat "enter" "enter" rosa.id
 "Rosa invites Inez and the visitor into the public fitting shop. Its price holder hangs on the shop's hook. The holder belongs to the shop; Rosa may shift or lend it, but Inez and the visitor have not been offered it. Inez keeps her own strip in hand while Rosa makes room on a small table."
 "Rosa invites the group into the public fitting shop; the shop holder remains on its hook." :after #("ask-inez") :pattern "visit the fitting shop with ?thing" :reveal #(#(rosa.id shop.id) #(inez.id shop.id) #(strip inez.id)))
 (Beat "ask-holder" "ask-holder" inez.id
 "Inez asks whether the shop holder can show the price while they talk. Rosa says she may move it from its hook to the work table and will handle it herself. ‘A number needs the work beside it,’ she adds. ‘Four for one job and six for two jobs cannot stand for the same promise.’ She has agreed to the setup but has not lifted the holder yet."
 "Rosa agrees to move the shop holder for a price display with the work named, but has not moved it yet." :after #("enter") :pattern "ask rosa about the holder with ?thing")
 (Beat "prepare" "prepare" rosa.id
 "Rosa sets a small work table in the public shop and puts a tray and an empty card pocket on it. She lays out two separate blank price cards, a blank work note and a reading rest. Inez keeps her strip for now. The shop's holder is still on its hook; the group has not chosen a price or placed any work in the tray."
 "Rosa places a work table, tray and blank cards; the holder remains on its hook." :after #("ask-holder") :pattern "prepare the price table with ?thing" :reveal #(#(table shop.id) #(tray table) #(pocket table) #(base-card table) #(extra-card table) #(receipt table) #(rest table)))
 (Beat "move-holder" "move-holder" rosa.id
 "Rosa lifts the actual shop price holder from its hook and sets it on the work table. She leaves the hook clear. The visitor cannot take the holder: it is the shop's equipment, and Rosa is using it here. Both price cards are still blank and lie on the table, so the holder does not yet display a price."
 "Rosa places the actual shop holder on the work table without putting a price in it yet." :after #("prepare") :pattern "move the price holder with ?thing" :reveal #(#(holder.id table)))
 (Beat "place-strip" "place-strip" inez.id
 "Inez puts her actual strip in the tray for Rosa to inspect. A small split can be seen at one edge. Rosa points without pulling it apart: ‘I can close that edge for four. I won't add the lining unless you ask for it.’ The strip remains Inez's, and looking at the split is not permission to repair it."
 "Inez places her strip in the tray for inspection, without agreeing to work." :after #("move-holder") :pattern "place the strip for inspection with ?thing" :reveal #(#(strip tray)))
 (Beat "show-base" "show-base" rosa.id
 "Rosa writes REPAIR ONLY — FOUR on the first card and puts the actual card in the shop holder. She shows Inez where the words say ONLY. ‘If you choose this, I close the split and leave out the lining,’ she says. Inez reads both the work included and the amount; she has not yet ordered the repair. The second card remains blank on the table."
 "Rosa displays REPAIR ONLY — FOUR in the holder without beginning work." :after #("place-strip") :pattern "show the repair price with ?thing" :reveal #(#(base-card holder.id)))
 (Beat "ask-extra" "ask-extra" inez.id
 "Inez asks what the lining would add. Rosa puts a separate small lining piece beside the tray so Inez can see what extra work means. She says adding it to the repair would cost two more, for six in all. Inez says she wants to think about the whole amount, not mistake the extra two for the total. The lining is separate from the strip and no work has started."
 "Rosa explains that the lining adds two, so the repair and lining together cost six." :after #("show-base") :pattern "ask rosa about the lining with ?thing" :reveal #(#(lining table)))
 (Beat "write-extra" "write-extra" rosa.id
 "Rosa writes REPAIR AND LINING — SIX on the separate second card. She leaves it on the table for Inez to read and keeps the four card in the holder. ‘Six is for both jobs together,’ she says. Inez reads the words back and notices that the price on the holder still describes only the repair. Rosa agrees they must not leave both cards as though they were the same offer."
 "Rosa writes a separate six card for the repair and lining, while the repair-only card remains displayed." :after #("ask-extra") :pattern "write the combined price with ?thing")
 (Beat "compare" "compare" inez.id
 "Inez reads each card in turn. The four card in the holder says REPAIR ONLY; the separate six card says REPAIR AND LINING. Rosa asks which price covers the lining by itself. Inez says the difference is two, but the six is a combined total, not a price for a lining alone. Rosa agrees. They have compared the words and numbers without beginning either job."
 "Inez distinguishes the four repair price, the two added, and the six combined price." :after #("write-extra") :pattern "compare the price cards with ?thing")
 (Beat "discuss" "discuss" rosa.id
 "Rosa says Inez can ask for the repair alone now at four, or take her strip and a note of the six price to consider the combined work later. Inez asks whether the later note books a time or commits her to pay. ‘No,’ Rosa says. ‘We would agree the work and time separately if you return.’ Rosa will move whichever card describes the chosen discussion into the holder; Inez decides whether she wants any work today."
 "Rosa offers the repair now or a note of the combined price for later." :after #("compare") :pattern "discuss the two choices with ?thing")
 (Beat "choose-base" "choose-base" inez.id
 "Inez asks Rosa to repair the split alone for four. Rosa repeats that the lining is not included and Inez agrees. The actual strip is still in the tray and the split has not yet been closed. The four card remains in the holder; the unused six card is still on the table until Rosa puts it away."
 "Inez agrees to the repair alone at four; Rosa has not yet done it." :after #("discuss") :group "choice" :pattern "choose the repair alone with ?thing")
 (Beat "put-extra-away" "put-extra-away" rosa.id
 "Rosa turns the separate six card face down and puts it into the table's card pocket. The four card stays visible in the actual holder. She checks with Inez that the strip is hers to work on. Inez says yes for the repair only. The split remains open until Rosa carries out the work."
 "Rosa puts the unused combined-price card face down in the pocket before work." :after #("choose-base") :pattern "put away the combined card with ?thing" :reveal #(#(extra-card pocket)))
 (Beat "repair" "repair" rosa.id
 "Rosa closes the actual split in Inez's strip with a short line of stitches. She returns the strip to the tray with the repaired edge visible. The separate lining piece remains untouched on the table. Inez looks at the closed edge but does not yet take the strip; Rosa will hand it to her after recording what was done."
 "Rosa closes the split and leaves the separate lining unused." :after #("put-extra-away") :pattern "repair the strip with ?thing" :reveal #(#(seam strip)))
 (Beat "write-repair" "write-repair" rosa.id
 "Rosa writes REPAIR ONLY — FOUR; LINING NOT DONE on the separate work note and puts it on the reading rest. Inez reads it beside the repaired strip. Rosa says this note describes the one job she has done, while the card in the shop holder still shows the agreed price. The strip remains in the tray until the handoff."
 "Rosa records the completed repair and the untouched lining on a separate work note." :after #("repair") :pattern "write the repair note with ?thing" :reveal #(#(receipt rest)))
 (Beat "give-repair" "give-repair" rosa.id
 "Rosa gives Inez her actual repaired strip, and Inez accepts it. Inez also takes the separate work note. The shop holder and repair-only price card remain on Rosa's work table; the unused lining is still separate. Inez says she can see the closed edge and the note does not pretend the lining was added."
 "Rosa hands Inez her repaired strip and the separate repair note." :after #("write-repair") :pattern "return the repaired strip with ?thing" :reveal #(#(strip inez.id) #(receipt inez.id)))
 (Beat "check-base" "check-base" inez.id
 "Inez reads her work note and points to the repaired edge of the strip she holds. She confirms that she asked for the repair alone and received it. Rosa points to the untouched lining on the table. They agree the four card describes the work just done; no one has agreed a later lining job."
 "Inez checks her repaired strip and note against the repair-only agreement." :after #("give-repair") :pattern "check the repair handoff with ?thing")
 (Beat "finish-base" "finish-base" rosa.id
 "Inez holds her repaired strip and the note of the repair alone. Rosa retains the shop price holder and its four card. The lining remains separate and unused. The work done matches the work Inez asked for; neither person has promised a second job."
 "Inez holds her repaired strip; the shop displays the repair-only price." :after #("check-base") :pattern "finish the repair alone with ?thing" :group "ending")
 (Beat "choose-wait" "choose-wait" inez.id
 "Inez decides not to ask for any work today. She would like a note of the six price for repair and lining together, then will consider it later. Rosa agrees: the note is not a booking and makes no promise about a later time. The strip is still in the tray; choosing to wait does not itself return it."
 "Inez chooses to consider the combined work later; the strip remains in the tray." :after #("discuss") :group "choice" :pattern "choose to consider later with ?thing")
 (Beat "change-display" "change-display" rosa.id
 "Rosa removes the repair-only card from the actual shop holder, turns it face down and puts it in the table pocket. She puts the separate REPAIR AND LINING — SIX card into the holder. Inez reads the work included beside the number. The strip is still in the tray and no work has begun; changing the display is not an order."
 "Rosa replaces the four card with the six combined card and puts the unused card face down." :after #("choose-wait") :pattern "show the combined price with ?thing" :reveal #(#(base-card pocket) #(extra-card holder.id)))
 (Beat "write-wait" "write-wait" rosa.id
 "Rosa writes PROPOSED REPAIR AND LINING — SIX; NO WORK DONE on the separate work note and puts it on the reading rest. Inez checks that it says proposed, not booked. Rosa says the note records the present discussion; if Inez returns they will still need to agree the work and a time. The strip remains untouched in the tray."
 "Rosa writes a separate note of the proposed combined price and no completed work." :after #("change-display") :pattern "write the later price note with ?thing" :reveal #(#(receipt rest)))
 (Beat "give-wait" "give-wait" rosa.id
 "Rosa gives the actual untouched strip back to Inez, who accepts it. She also gives Inez the separate note of the proposed combined price. The lining remains at the shop, and the holder continues to display REPAIR AND LINING — SIX. No work or booking has happened."
 "Rosa returns Inez's untouched strip and gives her the separate price note." :after #("write-wait") :pattern "return the waiting strip with ?thing" :reveal #(#(strip inez.id) #(receipt inez.id)))
 (Beat "check-wait" "check-wait" inez.id
 "Inez reads the note she holds, then looks at the still-open split in her own strip. She says she can consider the six price without thinking Rosa already did the work. Rosa confirms no time has been booked and the lining is still at the shop. Inez thanks her for saying which number covered which job."
 "Inez checks the untouched strip and the price note against the displayed combined price." :after #("give-wait") :pattern "check the waiting handoff with ?thing")
 (Beat "finish-wait" "finish-wait" rosa.id
 "Inez holds her untouched strip and the note of the proposed combined price. Rosa retains the shop holder showing the six card, and the separate lining remains at the shop. They have not booked a time or begun the work."
 "Inez holds her untouched strip and the combined-price note for later thought." :after #("check-wait") :pattern "finish the later price plan with ?thing" :group "ending")
 (Beat "ask-holder-place" "ask-holder-place" rosa.id "Rosa answers about the holder." "Rosa answers about the holder." :after #("prepare") :pattern "ask ?thing where the price holder is")
 (Beat "ask-strip-place" "ask-strip-place" inez.id "Inez answers about the strip." "Inez answers about the strip." :after #("enter") :pattern "ask ?thing where the strip is")
 (Beat "ask-current-plan" "ask-current-plan" rosa.id "Rosa answers about the plan." "Rosa answers about the plan." :after #("discuss") :pattern "ask ?thing what work is agreed")
 ) :rooms [lane.id shop.id] :cast {rosa.id lane.id inez.id lane.id} :props {holder.id shop.id table None base-card None extra-card None pocket None strip None lining None tray None receipt None rest None seam None}
 :local {table (Entity "feature" "the price work table" #("work table" "table") "A table for the public price discussion.") tray (Entity "feature" "the strip work tray" #("work tray" "tray") "A tray for Inez's strip.") pocket (Entity "feature" "the price card pocket" #("card pocket" "pocket") "A pocket for an unused face-down card.") base-card (Entity "feature" "the first price card" #("first price card" "repair card") "A card for the repair-only price.") extra-card (Entity "feature" "the second price card" #("second price card" "combined card") "A separate card for the combined price.") strip (Entity "feature" "Inez's strip" #("strip") "A small strip that belongs to Inez.") lining (Entity "feature" "the separate lining piece" #("lining piece" "lining") "A separate piece for the optional lining.") receipt (Entity "feature" "the separate work note" #("work note" "note") "A separate note of the agreed or proposed work.") rest (Entity "feature" "the note reading rest" #("reading rest" "rest") "A rest for the separate work note.") seam (Entity "feature" "the line of stitches" #("stitches" "seam") repaired-detail)}
 :fixtures [holder.id table tray pocket base-card extra-card strip lining receipt rest] :open-holders {table "on" tray "on" rest "on" holder.id "in"} :aliases {rosa.id #("rosa") inez.id #("inez") holder.id #("price holder" "holder")} :answers {"where is the price holder" holder-answer "what price is displayed" price-answer "where is the strip" strip-answer "what work is agreed" plan-answer "what does the work note say" note-answer} :village v))
(defclass PriceScope [base]
 (defn play-beat [self beat] (cond (= beat.id "ask-holder-place") (.play-beat (super) (beat._replace :reply (holder-answer self))) (= beat.id "ask-strip-place") (.play-beat (super) (beat._replace :reply (strip-answer self))) (= beat.id "ask-current-plan") (.play-beat (super) (beat._replace :reply (plan-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item holder.id) (+ (holder-answer self) " " (price-answer self)) (= item strip) (strip-answer self) (= item receipt) (note-answer self) (= item base-card) (if (= (.get self.positions base-card) pocket) "The unused first card is face down in the pocket." (if (in "show-base" self.story) "The first card says REPAIR ONLY — FOUR." "The first price card is blank.")) (= item extra-card) (if (= (.get self.positions extra-card) pocket) "The unused second card is face down in the pocket." (if (in "write-extra" self.story) "The second card says REPAIR AND LINING — SIX." "The second price card is blank.")) True (.description (super) item))))
(defclass PriceWithGripTest [PriceScope]
 (setv entities (| PriceScope.entities {strip (._replace (get PriceScope.entities strip) :kind "item")})
       fixtures (| (- PriceScope.fixtures #{strip}) #{seam})
       open-holders (| PriceScope.open-holders {strip "on"})
       linked-epilogues #{"return-test-strip"}
       beats (+ PriceScope.beats #(
        (Beat "send-strip" "send-strip" inez.id
         "Inez gives you the repaired strip for the Grip Stand. 'I want to try it with my gloves. Leave the stitches as they are.' She keeps her work note."
         "Inez sent her own repaired strip to the Grip Stand for a trial."
         :after #("check-base") :pattern "ask ?thing to send the repaired strip" :reveal #(#(strip "pack")))
        (Beat "return-test-strip" "return-test-strip" inez.id
         "Inez holds her original strip with the work note and runs a finger along the stitches. Rosa leaves the price holder and lining in place."
         "Inez received her original repaired strip after the trial."
         :after #("finish-base" "send-strip") :carry #(strip)
         :pattern "give the repaired strip back to ?thing" :reveal #(#(strip inez.id))))))
 (defn take [self item]
  (when (and (= item strip) (not (in "send-strip" self.story)))
   (raise (RuleError "Inez has not offered you her strip.")))
  (.take (super) item))
 (defn description [self item]
  (if (and (= item strip) (in "repair" self.story))
    repaired-detail
    (.description (super) item)))
 (defn play-beat [self beat]
  (if (and (= beat.id "finish-base") (in "send-strip" self.story))
   (.play-beat (super) (beat._replace
      :reply "Inez keeps the repair note and sends the repaired strip for a separate trial. The shop still shows the repair-only price. The lining remains unused."
      :reason "Inez kept the repair note and sent her repaired strip for a grip test."))
   (.play-beat (super) beat))))
(setv story-type PriceWithGripTest entry-room lane.id anchor-facts #("clock-lane-fitting-shop-kit-price-holder" "clock-lane-fitting-shop" "clock-lane" "rosa-dale" "inez-vega")
 walkthroughs {"finish-base" #("ask rosa about the repair price" "ask inez about the strip" "visit the fitting shop with rosa" "go to clock lane fitting shop" "ask rosa about the holder with inez" "prepare the price table with rosa" "move the price holder with rosa" "place the strip for inspection with inez" "show the repair price with rosa" "ask rosa about the lining with inez" "write the combined price with rosa" "compare the price cards with inez" "discuss the two choices with rosa" "choose the repair alone with inez" "put away the combined card with rosa" "repair the strip with rosa" "write the repair note with rosa" "return the repaired strip with rosa" "check the repair handoff with inez" "finish the repair alone with rosa")
 "finish-wait" #("ask rosa about the repair price" "ask inez about the strip" "visit the fitting shop with rosa" "go to clock lane fitting shop" "ask rosa about the holder with inez" "prepare the price table with rosa" "move the price holder with rosa" "place the strip for inspection with inez" "show the repair price with rosa" "ask rosa about the lining with inez" "write the combined price with rosa" "compare the price cards with inez" "discuss the two choices with rosa" "choose to consider later with inez" "show the combined price with rosa" "write the later price note with rosa" "return the waiting strip with rosa" "check the waiting handoff with inez" "finish the later price plan with rosa")})
(setv repair-steps (get walkthroughs "finish-base")
      optional-walkthroughs {"finish-base" (+ (cut repair-steps None -1)
        #("ask inez to send the repaired strip" (get repair-steps -1)))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
