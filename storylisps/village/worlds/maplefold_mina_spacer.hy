"One Length for Two Cards"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      shop (village.fact "acorn-woodshop") rack (village.fact "acorn-woodshop-short-offcuts-rack")
      peg (village.fact "acorn-woodshop-short-offcuts-rack-rack-peg") mina (village.one shop.id "stewards")
      lise (village.one shop.id "workers") red (village.one shop.id "street") acorn (village.fact "acorn-row")
      wood "offered-spare-wood" spacers "two-card-spacers" rest "long-card-rest")
(assert (= "staff" (get shop.fields "access") (get rack.fields "access")))
(assert (= shop.id (rack.one "building") (peg.one "owner")))
(assert (= (get (village.initial-placement peg.id) 0) rack.id))
(assert (shop.allowed? "manage" mina.id))
(assert (peg.allowed? "shift" mina.id))
(assert (= shop.id (lise.one "works-at")))
(assert (in acorn.id (red.targets "joins")))
(defn result-answer [w]
  (cond (in "finish-pieces" w.story) "Mina gave Lise two spacers to keep a gap between cards." (in "finish-rest" w.story) "Mina gave Lise one long rest to support a single card." (in "choose-pieces" w.story) "Mina took the offered length to make two spacers." (in "choose-rest" w.story) "Mina took the offered length to make one long rest." True "The group has not chosen what Mina will make."))
(defn tool-answer [w]
  (cond (in "ask-rack" w.story) "Mina kept the staff rack and peg inside and offered one spare length outside." True "The woodshop rack and peg remain inside for staff."))
(defn gap-answer [w]
  (cond (in "test-gap" w.story) "Two paper folds showed a possible gap between cards; they were not finished wood spacers." True "The two-card gap has not been tested."))
(defn neighbor-answer [w]
  (cond (in "ask-stop" w.story) "Lise will ask before placing the result on the neighbor’s shelf." True "The group has not discussed placing the result at the neighbor’s shelf."))

(setv story-type
 (connected-story "One Length for Two Cards" red.id
 "On Red Sill outside the staff Acorn Woodshop, Mina has offered one spare length of wood for Lise's neighbor. The length could become two spacers for a gap between cards or one long rest for a single card. Lise wants to try both ideas before Mina changes it."
 "Compare the two uses and choose what Mina will make."
 {"finish-pieces" #("finish-pieces" "Two spacers keep a gap between cards.") "finish-rest" #("finish-rest" "One long rest supports a single card.")}
 #(
  (Beat "ask-mina" "ask-mina" mina.id
   "Mina has brought one spare length of wood out from the staff woodshop to Red Sill. ‘Lise wants to help a neighbor keep two cards apart on a shelf,’ she says. ‘This piece can become two small spacers, or remain one long rest for a card. I can only use it one way today.’ Lise asks to try a card against the uncut piece before Mina marks it. The woodshop rack and its peg stay inside."
   "Mina offers one spare length for two spacers or one long card rest." :pattern "ask ?thing about the spare wood")
  (Beat "ask-lise" "ask-lise" lise.id
   "Lise holds two cards at the edge of the public table. ‘If they stand close together, the first hides the second. Two little spacers could keep a gap between them. A long rest could hold one card up so the neighbor can read it from a chair,’ she says. She asks not to promise that both cards will stand at once if they choose the single rest. Mina agrees to test the two shapes before any cut."
   "Lise wants either a gap between two cards or a rest for one card." :pattern "ask ?thing about the cards" :after #("ask-mina"))
  (Beat "test-long" "test-long" mina.id
   "Mina lays the uncut wood behind one practice card. Lise can lean the card against it and read the large line while sitting. She then puts the second card nearby; the first still hides part of it. ‘One card is easy to see,’ she says, ‘but the long rest alone doesn't make a gap between them.’ Mina lifts the wood away. The test leaves the piece whole and does not decide the final job."
   "The long piece supported one card but did not separate two cards." :pattern "test the long rest with ?thing" :after #("ask-lise"))
  (Beat "test-gap" "test-gap" lise.id
   "Lise sets two small paper folds between the practice cards to stand in for spacers. A little gap appears, and she can see an edge of each card. Mina asks her not to call the paper a finished wood piece: it shows the position, not how the wood will stand. Lise removes the folds and puts the cards flat. The group now knows what each plan is meant to do, and the spare length remains uncut."
   "Paper folds showed a gap between two cards without becoming finished spacers." :pattern "test the gap with ?thing" :after #("test-long"))
  (Beat "ask-method" "ask-method" mina.id
   "Mina checks the spare length against the two paper folds. ‘I can cut it into two small pieces and smooth the new ends, or keep it whole and smooth one long edge for the rest,’ she says. Lise asks whether a cut piece can become the full length again. ‘Not from this one piece today,’ Mina replies. She will do the work in the staff shop and bring the result out; the visitor does not enter the shop."
   "Mina can make two pieces or keep one whole, and will do the work herself." :pattern "ask ?thing about the two methods" :after #("test-gap"))
  (Beat "choose-pieces" "choose-pieces" mina.id
   "The group chooses two spacers. Lise points to the place between the paper folds where the single length should be divided. Mina repeats the choice and takes her spare wood inside. The early choice will turn one length into two small pieces for a gap; it will no longer be a single long rest. Lise keeps both practice cards outside while Mina works."
   "Mina took the spare wood inside to make two small spacers." :pattern "choose two spacers with ?thing" :after #("ask-method") :group "method")
  (Beat "choose-rest" "choose-rest" mina.id
   "The group chooses one long rest. Lise asks Mina to keep the spare wood in one piece and smooth the edge that holds the card. Mina repeats the choice and takes it inside. The early choice preserves the long rest for one card; it will not also make two separate spacers from this piece. Lise keeps both practice cards outside while Mina works."
   "Mina took the spare wood inside to make one long card rest." :pattern "choose the long rest with ?thing" :after #("ask-method") :group "method")
  (Beat "fit-pieces" "fit-pieces" lise.id
   "Mina returns with two small pieces and asks Lise to place them between the practice cards. Lise uses one near each end so the cards stand apart without one corner swinging close. She checks that both pieces are smooth where a hand will touch. The second card can now be seen behind the first. Mina asks her not to treat this particular gap as a rule for every shelf; it fits these cards today."
   "Lise used two small spacers to keep a gap between the practice cards." :pattern "fit the two spacers with ?thing" :after #("choose-pieces") :reveal #(#(wood spacers) #(spacers red.id)))
  (Beat "fit-rest" "fit-rest" lise.id
   "Mina returns with the single long rest and asks Lise to lean one practice card against it. Lise sits and can read the large line without holding the card up. She tries adding the second card and finds the first still hides part of it, just as in the trial. Mina does not claim the rest separates two cards. The group has made one readable support from the whole length."
   "Lise used one long rest to support a single card for reading." :pattern "fit the long rest with ?thing" :after #("choose-rest") :reveal #(#(wood rest) #(rest red.id)))
  (Beat "finish-pieces" "finish-pieces" mina.id
   "Mina gives the two finished spacers to Lise for the neighbor, with permission to use them for the card gap. The original spare length is now two pieces and cannot also serve as the long rest. Lise keeps the cards flat while carrying the pieces and promises to ask the neighbor before setting them on the shelf. The staff rack peg remains inside at its usual place."
   "Mina gave Lise the two spacers for an agreed card gap." :pattern "finish the spacer plan with ?thing" :after #("fit-pieces") :group "ending" :reveal #(#(spacers lise.id)))
  (Beat "finish-rest" "finish-rest" mina.id
   "Mina gives the long rest to Lise for the neighbor, with permission to use it for one card. The spare length remains whole and cannot also make two separate spacers today. Lise carries the cards flat and promises to ask the neighbor before placing the rest on the shelf. The staff rack peg remains inside at its usual place."
   "Mina gave Lise the one long rest for an agreed card display." :pattern "finish the long rest plan with ?thing" :after #("fit-rest") :group "ending" :reveal #(#(rest lise.id)))
  (Beat "ask-rack" "ask-rack" mina.id
   "You ask to enter the woodshop to see the rack. Mina says the workshop and its Short Offcuts Rack are for staff. She can bring a suitable piece outside; visitors do not need to handle the rack peg. Mina manages the shop and may shift the peg, but she returns it to its shelf. The loose length on the public table is the piece she has offered for this task, not permission to take other stock."
   "Mina kept the staff rack and its peg inside and offered one piece outside." :pattern "ask ?thing about the rack" :after #("ask-mina"))
  (Beat "ask-height" "ask-height" lise.id
   "You ask Lise whether the long rest makes the card higher. She sits and looks at the line from the same chair with and without the rest. The card leans toward her, so the words are easier to see, but the wood does not make the whole shelf taller. ‘I want to describe the support, not promise a new height,’ she says. Mina agrees to keep the rest as one possible shape rather than call it a shelf."
   "Lise distinguished leaning a card toward a reader from raising a shelf." :pattern "ask ?thing about the view" :after #("test-long"))
  (Beat "ask-equal" "ask-equal" mina.id
   "Mina matches the two paper folds at their edges. One is wider, so the cards would not stay the same distance apart at both ends. She adjusts the fold and asks Lise to look again. This does not measure an exact length; it compares two examples against each other. Mina says she can use the same check when making two pieces, and will smooth their cut ends before lending or giving either one."
   "Mina compared two paper gap examples without claiming a measured length." :pattern "ask ?thing about matching the gaps" :after #("test-gap"))
  (Beat "ask-cut" "ask-cut" lise.id
   "You ask Lise where she wants the wood cut if the group chooses spacers. She points to the center and says she wants the pieces to match, but asks Mina to check before cutting. Mina lays the two paper folds beside the length and shows where a dividing mark would go. Lise confirms that both ends could have a piece. Mina leaves the mark on the paper only; the real wood is still whole."
   "Lise and Mina found a possible dividing place without cutting the wood." :pattern "ask ?thing about the dividing place" :after #("ask-method"))
  (Beat "ask-owner" "ask-owner" mina.id
   "You ask whether anyone may take another offcut from the staff rack. Mina says no. She manages the woodshop and has offered this particular spare length for the lesson. A separate small piece might be offered for a different job, but it needs its own agreement. Lise says she will not treat the rack peg or the rest of the stock as part of the loan. They can share a useful idea without taking a tool that was not offered."
   "Mina limited the offer to the chosen spare length, with any other piece requiring agreement." :pattern "ask ?thing about another piece" :after #("ask-method"))
  (Beat "ask-stop" "ask-stop" lise.id
   "You ask what happens if the neighbor cannot reach the card after the group makes its choice. Lise says she will ask before changing the arrangement and can bring the result back to Mina. ‘A spacer that works for my hand might not work for theirs,’ she says. Mina agrees not to fix anything to the neighbor's shelf today. The lesson ends with a loose piece or pieces, so the final position remains the neighbor's choice."
   "Lise will ask the neighbor before placing the loose result on their shelf." :pattern "ask ?thing about the neighbor" :after #("ask-method"))
  (Beat "ask-return" "ask-return" mina.id
   "Mina explains the difference between the shop's rack peg and the spare length. The peg is a fixture used to hang stock and stays with the shop. The length is the piece she has offered to make into a result for Lise. You ask whether the result is a loan. Mina says she will give the chosen finished piece or pieces to Lise for the neighbor, while any separate sample would need its own offer. The words match who controls each item."
   "Mina will give the chosen result while keeping the staff rack peg at the shop." :pattern "ask ?thing who keeps the result" :after #("ask-method"))
  (Beat "ask-sequence" "ask-sequence" lise.id
   "Lise puts the paper folds down in order: first choose the job, then Mina makes the shape, then the neighbor tries it. ‘If the neighbor wants another position, we ask before moving their cards,’ she says. Mina adds one step: check the new wood edges before handing it over. They repeat the order. The plan covers both choices without promising the neighbor will use a piece they have not yet seen."
   "Lise and Mina planned a check before the neighbor tries the chosen result." :pattern "ask ?thing about the order" :after #("ask-method")))
 :rooms [red.id acorn.id shop.id rack.id]
 :cast {mina.id red.id lise.id red.id}
 :props {peg.id None wood red.id spacers None rest None}
 :local {wood (Entity "feature" "the spare length" #("wood" "length") "One offered length for the chosen job.") spacers (Entity "feature" "the two spacers" #("spacers") "Two small pieces for a gap between cards.") rest (Entity "feature" "the long rest" #("rest") "One long piece for supporting a card.")}
 :fixtures [peg.id wood spacers rest] :closed [shop.id rack.id]
 :aliases {mina.id #("mina") lise.id #("lise")}
 :answers {"result" result-answer "tool" tool-answer "gap" gap-answer "neighbor" neighbor-answer}
 :village village))
(defclass MinaSpacer [story-type]
  (setv entities (| story-type.entities {"mina-small-spacer"
    (Entity "item" "Mina's small spacer" #("small spacer" "spacer")
      "A small smooth wood block with two flat opposite faces. It can be placed between two edges to compare a gap; it is not a ruler.")})
    beats (+ story-type.beats #((Beat "received-spacer" "receive-spacer" mina.id
      "You ask Mina for a piece to try at another gap. She brings out a small smooth block and leaves the length promised to Lise where it is. She puts the two flat faces of the block against the loose cards. ‘If this fits between two edges, there's room for a gap this wide. Use your ruler when you need the length,’ she says. She gives you the block to keep."
      "Mina gave you a separate small spacer for comparing a gap; her offered length remains for Lise." :after #("test-gap") :reveal #(#("mina-small-spacer" "pack")) :pattern "ask ?thing for a small spacer")))
    answers (| story-type.answers {"what can the small spacer check" (fn [w] (if (in "received-spacer" w.story) "Mina's block can compare a gap to its thickness or set that same gap twice; it does not measure a whole edge." "Mina has not offered a separate spacer."))})))
(setv story-type MinaSpacer)
(setv entry-room red.id anchor-facts #("acorn-woodshop-short-offcuts-rack" "acorn-woodshop-short-offcuts-rack-rack-peg" "acorn-woodshop" "mina-soto" "lise-clay" "red-sill" "acorn-row")
 walkthroughs {"finish-pieces" #("ask mina about the spare wood" "ask lise about the cards" "test the long rest with mina" "test the gap with lise" "ask mina about the two methods" "choose two spacers with mina" "fit the two spacers with lise" "finish the spacer plan with mina") "finish-rest" #("ask mina about the spare wood" "ask lise about the cards" "test the long rest with mina" "test the gap with lise" "ask mina about the two methods" "choose the long rest with mina" "fit the long rest with lise" "finish the long rest plan with mina")})
(setv optional-walkthroughs {"finish-pieces" #("ask mina about the spare wood" "ask mina about the rack" "ask lise about the cards" "test the long rest with mina" "ask lise about the view" "test the gap with lise" "ask mina about matching the gaps" "ask mina for a small spacer" "ask mina about the two methods" "ask lise about the dividing place" "ask mina about another piece" "ask lise about the neighbor" "ask mina who keeps the result" "ask lise about the order" "choose two spacers with mina" "fit the two spacers with lise" "finish the spacer plan with mina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
