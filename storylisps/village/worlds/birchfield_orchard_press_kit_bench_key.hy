"Two errands and a small green key."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "orchard-press-kit-bench-key")
      press (v.fact "orchard-press")
      lime (v.fact "lime-fold")
      kite (v.fact "kite-rise")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      anwar (v.fact "anwar-hess"))

(assert (and (= (key.one "owner") press.id)
             (= (key.attribute "base") "steel")
             (= (key.attribute "loan") "ask")))
(assert (and (key.allowed? "shift" mae.id)
             (key.allowed? "lend" mae.id)))
(assert (= (get press.fields "access") "staff"))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (= (get anwar.fields "pronouns") "he")))
(assert (and (in kite.id (lime.targets "joins"))
             (= (lime.attribute "access") "open")))

(setv entry-room lime.id
      anchor-facts #("orchard-press-kit-bench-key" "orchard-press"
                     "lime-fold" "kite-rise" "mae-cole" "erin-cole" "anwar-hess")
      patch "press-deadline-patch"
      card "press-deadline-card"
      crate "press-deadline-crate"
      bench "press-deadline-bench"
      block "press-deadline-block"
      clip "press-deadline-clip")

(defn key-place [w]
  (at-item w key.id))

(defn card-place [w]
  (at-item w card))

(defn block-place [w]
  (at-item w block))

(defn bench-state [w]
  (cond
    (in "turn-key" w.story)
      "Mae turned the key to level the workbench. Anwar tested it at the time."
    (in "seat-block" w.story)
      "The block was set under the low side, but Mae has not turned the key yet."
    (in "test-bench" w.story)
      "The test sent the block onto the patch. Mae has not adjusted the bench."
    True
      "The workbench has not been tested or adjusted."))

(defn choice-state [w]
  (cond
    (in "choose-bench" w.story)
      "You chose to make the workbench ready first. Erin agreed her card could wait on the patch for that."
    (in "choose-card" w.story)
      "You chose to get Erin's card up first. Anwar agreed the bench could wait."
    True
      "Neither errand has been chosen first."))

(defn deadline-state [w]
  (cond
    (in "bench-end" w.story)
      "The bench was made ready first. Erin's card was then set on it, and Mae gave Anwar the key to hold."
    (in "card-end" w.story)
      "The card was set up first. The bench adjustment was left for later, and Mae lent you the key to hold."
    (in "turn-key" w.story)
      "Mae has adjusted the bench; the work on Erin's card can come next."
    (in "pin-card" w.story)
      "Erin has clipped her card up. The bench adjustment is still waiting."
    (in "choose-bench" w.story)
      "The bench is first in the plan, but it is not adjusted yet."
    (in "choose-card" w.story)
      "The card is first in the plan, but it is not clipped up yet."
    True
      "The cart is expected soon. Both errands are still waiting."))

(defn clip-place [w]
  (at-item w clip))

(setv story-type
  (connected-story
    "Erin's Card and Mae's Green Key"
    lime.id
    "A card hits the paving on Lime Fold. Erin catches one corner before it can slide into a little puddle, but the painted apple is already speckled with water. Beside her, Anwar's folding workbench gives a wooden clack. A cart is expected soon: Erin wants her card up where it can be seen, and Anwar wants a level bench for its crates. Mae looks from one to the other."
    "Help Mae, Erin and Anwar decide which errand comes first, and see where the bench key goes."
    {"bench-end" #("bench-first" "Anwar holds the key for Mae while the card stands on the level bench.")
     "card-end" #("card-first" "You hold the key for Mae while Erin's card stands on the crate.")}

    #((Beat "hear-erin" "hear-erin" erin.id
       "Erin keeps one finger on the damp corner. ‘I painted it for the cart. I want them to see the apple, not the wet bit.’ She points at a dry crate and then at the folding bench. The card is still on the patch; she has not decided where to stand it. Mae crouches beside her, careful not to brush the paint."
       "Erin wants her painted card visible when the cart arrives."
       :pattern "hear the card idea from ?thing")

      (Beat "hear-anwar" "hear-anwar" anwar.id
       "Anwar presses a palm on the folding bench. It tips with a small clack. ‘I brought this out for the crates,’ he says softly. ‘If I set one down now, it could slide.’ A wooden block rests on the crate beside him. He thinks the block may help, but he wants to see which side of the bench is low."
       "Anwar wants a level surface for the arriving crates."
       :after #("hear-erin")
       :pattern "hear the bench problem from ?thing")

      (Beat "test-bench" "test-bench" anwar.id
       "You press the near edge of the bench while Anwar watches. The far side lifts and knocks the block off the crate. It lands on the patch beside Erin's card, close enough to send a drop of water onto the paint. ‘Oh,’ you say. Anwar looks at the low side again. ‘I had it the wrong way round,’ he admits."
       "The test knocked the block onto the patch and showed Anwar the low side."
       :after #("hear-anwar")
       :reveal #(#(block patch))
       :pattern "test the bench beside ?thing")

      (Beat "hear-mae" "hear-mae" mae.id
       "Mae looks at the block and then at the bench. ‘The block can support that side while I adjust the leg. There's a key for the bench at the press.’ Erin holds her wet finger away from the painted apple. ‘Could we do my card first?’ she asks. Anwar opens his mouth, then waits for Mae to answer."
       "Mae identifies the support and the key needed for the bench."
       :after #("test-bench")
       :pattern "show the low side to ?thing")

      (Beat "fetch-key" "fetch-key" mae.id
       "Mae goes into Orchard Press and comes back with a small green steel key. She keeps it in her hand. ‘The press keeps this for adjusting the bench,’ she says. ‘I can use it, or lend it if I need to. First let's decide what can wait.’ The card and the fallen block remain where they landed."
       "Mae brought the press key outside and holds it."
       :after #("hear-mae")
       :reveal #(#(key.id mae.id))
       :pattern "invite ?thing to fetch the key")

      (Beat "weigh-errands" "weigh-errands" anwar.id
       "Anwar listens for the cart, then shakes his head. ‘Not here yet. I can wait for the bench, but I can't promise how long.’ Erin points to the dry top of the crate. ‘The card could stand there with my clip. Or it could go on the bench after Mae makes it level.’ Mae asks you to choose what they should do first."
       "The group has two places for the card and time to begin one errand."
       :after #("fetch-key")
       :pattern "weigh the errands with ?thing")

      (Beat "choose-bench" "choose-bench" mae.id
       "You point to the low side of the bench. ‘Let's make that ready first.’ Anwar gives a quick nod. Erin draws a line in the air above her card. ‘Please don't step on it while it waits.’ Mae agrees and holds the key ready. No one has moved the block or the card yet."
       "The bench was chosen first; neither object moved."
       :after #("weigh-errands") :group "first-errand"
       :pattern "choose the bench first with ?thing")

      (Beat "seat-block" "seat-block" anwar.id
       "You lift the wooden block from the patch and set it under the low side as Anwar steadies the bench. The card stays clear of your boots. The bench no longer drops as far when he presses it, though the top is still tilted. ‘That's the side,’ he says. ‘I was sure it was the other one until we tried.’"
       "You placed the block under the low side of the bench."
       :after #("choose-bench")
       :reveal #(#(block bench))
       :pattern "set the block with ?thing")

      (Beat "turn-key" "turn-key" mae.id
       "Mae fits the small key to the bench leg and turns it. The leg comes down against the block. Anwar presses one corner, then the other; this time the top stays level. The key gives a light click as Mae draws it out. ‘That's much better,’ he says, and leaves the top clear for Erin's card."
       "Mae adjusted the bench with the key and kept the key."
       :after #("seat-block")
       :pattern "turn the key with ?thing")

      (Beat "bench-card" "bench-card" erin.id
       "You lift the card by its dry edges and stand it on the level bench. Erin comes close to look. The apple has a few dark spots, but its green leaf is clear. ‘They'll still know what it is,’ she says. Anwar smiles. He leaves a space at the other end of the bench for the first crate."
       "You moved Erin's card from the patch to the level bench."
       :after #("turn-key")
       :reveal #(#(card bench))
       :pattern "stand the card on the bench with ?thing")

      (Beat "bench-end" "bench-end" mae.id
       "Anwar offers his open hand. ‘I'll hold the key while you help Erin with the card.’ Mae places the green key in his palm. He closes his fingers around it rather than setting it on the bench. Erin turns her painted apple toward the road. Mae leans beside her to see whether it can be read from there."
       "Mae handed the key to Anwar to hold."
       :after #("bench-card")
       :reveal #(#(key.id anwar.id))
       :pattern "pass the key to anwar with ?thing")

      (Beat "choose-card" "choose-card" erin.id
       "You point to the dry crate. ‘Let's get your card up first.’ Erin's face looks brighter. Anwar looks at the tilted bench, then moves his hands away from it. ‘The crates can wait a little,’ he says. Mae keeps the key in her hand. The card is still on the patch and the block is still beside it."
       "The card was chosen first; neither object moved."
       :after #("weigh-errands") :group "first-errand"
       :pattern "choose the card first with ?thing")

      (Beat "crate-card" "crate-card" erin.id
       "You lift the card by its dry edges and set it on the crate. Erin turns it so the apple faces the road. A breeze catches the top and makes it bend. She puts a finger against it. ‘The clip is right there,’ she says. The bench remains tilted, and the block remains on the patch."
       "You moved the card from the patch to the crate."
       :after #("choose-card")
       :reveal #(#(card crate))
       :pattern "stand the card on the crate with ?thing")

      (Beat "pin-card" "pin-card" erin.id
       "You take Erin's little clip from the patch and fasten the card to the edge of the crate. She lifts her finger. The top bends in the breeze, then snaps back without falling. ‘Look, the leaf still shows,’ she says. Anwar bends to look from her height and agrees that the apple is easy to see."
       "You clipped the card to the crate."
       :after #("crate-card")
       :reveal #(#(clip crate))
       :pattern "fasten the card with ?thing")

      (Beat "card-wait" "card-wait" anwar.id
       "Anwar presses the bench once, gently this time. It still tips. ‘I won't put a crate on that yet,’ he says. He sets his hands on his waist and looks down the street. Erin has room to stand by her card without holding it. Mae turns the green key over in her palm while they listen for the cart."
       "Anwar saw that the bench still needed adjustment."
       :after #("pin-card")
       :pattern "check the waiting bench with ?thing")

      (Beat "card-end" "card-end" mae.id
       "Mae offers you the key. ‘Would you hold this for me while I help Erin? I'll ask for it back when we do the bench.’ You accept the small cool piece of steel. Anwar keeps his hands free beside the tilted bench. Erin steps back from the crate and points out the painted leaf to Mae."
       "Mae lent you the key to hold until she asks for it back."
       :after #("card-wait")
       :reveal #(#(key.id "pack"))
       :pattern "accept the key from ?thing")

      (Beat "card-colour" "card-colour" erin.id
       "Erin tells you she painted the apple green because that was the paint she had most of. ‘I nearly made it red,’ she says. ‘Then there wouldn't have been enough for the leaf.’ She holds up her damp finger and laughs at the tiny mark of colour on it. She is glad the leaf can still be seen."
       "Erin described her choice of colours."
       :after #("test-bench")
       :pattern "ask ?thing about the painted apple")

      (Beat "block-story" "block-story" anwar.id
       "Anwar rubs the back of his neck. ‘I thought the far side was low. When you pressed the near edge, I saw the far side come up. I should have watched before guessing.’ He gives you a small smile. ‘At any rate, a wooden block can stand a fall. I was more worried when the water reached Erin's card.’"
       "Anwar explained what the bench test taught him."
       :after #("test-bench")
       :pattern "ask ?thing about his guess")

      (Beat "key-story" "key-story" mae.id
       "Mae holds out a finger and traces a little oval in the air. ‘It's a plain key, easy to miss if you don't know what you're looking for. The press keeps it on a hook, and I brought it out for this bench.’ She smiles at Erin. ‘It doesn't make the decision for us, though.’"
       "Mae described the key and where the press keeps it."
       :after #("fetch-key")
       :pattern "ask ?thing about the green key")

      (Beat "cart-story" "cart-story" anwar.id
       "Anwar cups a hand to his ear. ‘I thought I heard wheels earlier, but it was only a noise from the other street.’ He smiles at his own mistake. ‘I'd like a level place ready for the crates when the cart does come. I don't know exactly when that will be, so I'm listening as well as looking.’"
       "Anwar explained what he heard and why he wants the bench ready."
       :after #("weigh-errands")
       :pattern "ask ?thing about the cart")

      (Beat "clip-story" "clip-story" erin.id
       "Erin shows you how wide her fingers can open. ‘The little clip opens about this much. I brought it for my card, in case the air was moving.’ She blows across her hand to show you what she means. ‘I don't want to hide the apple behind a big piece of wood. I want people to see it.’"
       "Erin explained what she brought the clip for."
       :after #("weigh-errands")
       :pattern "ask ?thing about her clip"))

    :rooms [lime.id kite.id press.id]
    :closed [press.id]
    :cast {mae.id lime.id erin.id lime.id anwar.id lime.id}
    :props {key.id press.id
            patch lime.id card patch crate lime.id bench lime.id
            block crate clip patch}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A patch of paving with a little water at one edge.")
            card (Entity "feature" "Erin's card" #("card")
                   "A card painted with a green apple and a leaf.")
            crate (Entity "feature" "the dry crate" #("crate")
                    "A dry wooden crate with a clear top and an edge for a clip.")
            bench (Entity "feature" "the folding workbench" #("bench" "workbench")
                    "Anwar brought this folding workbench outside for the arriving crates.")
            block (Entity "feature" "the wooden block" #("block")
                    "A small block of wood for supporting the low side of the bench.")
            clip (Entity "feature" "Erin's clip" #("clip")
                   "A little clip that can hold the edge of Erin's card.")}
    :fixtures [key.id patch card crate bench block clip]
    :open-holders {patch "on" crate "on" bench "on"}
    :aliases {mae.id #("mae") erin.id #("erin") anwar.id #("anwar")
              key.id #("key" "bench key") press.id #("press")}
    :answers {"where is the key" key-place
              "where is erins card" card-place
              "where is the block" block-place
              "where is the clip" clip-place
              "what happened to the bench" bench-state
              "which errand is first" choice-state
              "what can wait" deadline-state}
    :village v))

(setv common
  #("hear the card idea from erin"
    "hear the bench problem from anwar"
    "test the bench beside anwar"
    "show the low side to mae"
    "invite mae to fetch the key"
    "weigh the errands with anwar"))

(setv walkthroughs
  {"bench-end"
    (+ common
       #("choose the bench first with mae"
         "set the block with anwar"
         "turn the key with mae"
         "stand the card on the bench with erin"
         "pass the key to anwar with mae"))
   "card-end"
    (+ common
       #("choose the card first with erin"
         "stand the card on the crate with erin"
         "fasten the card with erin"
         "check the waiting bench with anwar"
         "accept the key from mae"))})

(setv optional-walkthroughs
  {"bench-end"
    (+ common
       #("ask erin about the painted apple"
         "ask anwar about his guess"
         "ask mae about the green key"
         "ask anwar about the cart"
         "ask erin about her clip"
         "go to kite rise"
         "go to lime fold"
         "choose the bench first with mae"
         "set the block with anwar"
         "turn the key with mae"
         "stand the card on the bench with erin"
         "pass the key to anwar with mae"))
   "card-end"
    (+ common
       #("ask erin about the painted apple"
         "ask anwar about his guess"
         "ask mae about the green key"
         "ask anwar about the cart"
         "ask erin about her clip"
         "choose the card first with erin"
         "stand the card on the crate with erin"
         "fasten the card with erin"
         "check the waiting bench with anwar"
         "accept the key from mae"))})
