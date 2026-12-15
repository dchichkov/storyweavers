"An unexpected listener and a paper fish on Cress Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "sam-flint-cloth-bag")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-23-cress-lane")
      street (v.fact "cress-lane")
      patch "fish-trick-patch"
      crate "fish-trick-crate"
      fish "fish-trick-paper-fish")

(assert (= (bag.one "owner") sam.id))
(assert (and (bag.allowed? "shift" sam.id)
             (bag.allowed? "take" sam.id)
             (= (bag.attribute "base") "cloth")))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (lake.one "parent") sam.id)
             (in sam.id (hal.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("sam-flint-cloth-bag" "sam-flint" "lake-flint"
                     "hal-amin" "fernwick-23-cress-lane" "cress-lane"))

(defn bag-place [w]
  (at-item w bag.id))

(defn fish-place [w]
  (setv place (.get w.positions fish))
  (cond
    (= place bag.id) "The paper fish is inside Sam's bag, hidden by the cloth."
    (= place crate) "The paper fish is on the low crate."
    (= place patch) "The paper fish is on the clear patch of pavement."
    True (at-item w fish)))

(defn fish-story [w]
  (if (in "show-fish" w.story)
    "Sam found Lake's paper fish in the bag. Hal's hand left a crease across it."
    "Lake says the voice was theirs. Nobody has shown Hal what is inside the bag yet."))

(defn lake-ready [w]
  (cond
    (or (in "bag-surprise" w.story) (in "crate-surprise" w.story))
      "Lake has seen the return surprise."
    (in "invite-lake" w.story)
      "Lake agreed to a return surprise and is facing away while it is made."
    True "Lake has not yet been invited to receive a return surprise."))

(defn return-plan [w]
  (cond
    (in "choose-bag" w.story)
      "Hal's plan uses the bag as the hiding place. Sam chose to handle their bag."
    (in "choose-crate" w.story)
      "Hal's plan gives the fish a place on the crate while Sam holds the bag."
    (in "plan-return" w.story)
      "Hal has suggested a surprise in the bag or a speaking fish on the crate. No one has chosen yet."
    True "Hal has not yet made a return plan."))

(defn hal-story [w]
  (if (in "call-hal" w.story)
    "Hal heard Lake's voice and thought a bird was in the bag. He pressed the bag before Lake could tell him."
    "Hal is kneeling beside the bag. Lake has just said the voice was theirs."))

(setv story-type
  (connected-story
    "Sam's Bag and the Fish That Asked"
    street.id
    "‘Hold on, little bird!’ Hal is on one knee beside Sam's blue cloth bag. The bag gives a soft rustle under his hand. Lake stops whispering. ‘That was me,’ they say. Sam looks from Lake to Hal, then at the bag on the pavement. A low crate stands beside them in the mild afternoon air."
    "Find out what happened, then help Hal make a return surprise for Lake."
    {"bag-end" #("fish-from-bag" "The fish rests on the crate, and Sam's bag remains beside it.")
     "crate-end" #("fish-on-crate" "The fish stands on the crate, and Sam holds their bag.")}

    #((Beat "call-hal" "call-hal" hal.id
       "You call Hal back before he presses the bag again. He sits back on his heel, then gets up, brushing his knee. ‘I thought I heard a bird asking for help. I didn't know what else to do.’ Lake's quick smile has gone. Sam bends to see the bag, and Hal steps aside to give them room."
       "Hal stopped pressing the bag and explained his mistake."
       :pattern "call ?thing back")

      (Beat "show-fish" "show-fish" sam.id
       "Sam opens their bag and draws out a little paper fish. A crease runs across its middle where Hal pressed the cloth. They set it on the crate. Lake touches the crease with one finger. ‘I folded it for you,’ they tell Sam. Hal looks at the fish, then at his own hand. ‘Oh. I thought there was a bird.’"
       "Sam moved Lake's creased paper fish from the bag to the crate."
       :after #("call-hal")
       :reveal #(#(fish crate))
       :pattern "ask ?thing to show the fish")

      (Beat "invite-lake" "invite-lake" lake.id
       "‘Would you like a surprise back?’ you ask Lake. They study Hal for a moment, then nod. ‘Yes, but don't tell me what it is. I want to guess.’ They walk a few paces away and turn their back, their hands at their sides. ‘I can still hear you if you shout,’ they add. Hal lowers his voice at once."
       "Lake agreed to a return surprise and turned away."
       :after #("show-fish")
       :pattern "invite ?thing to be surprised")

      (Beat "bag-permission" "bag-permission" sam.id
       "Sam lifts the edge of the blue cloth and lets it fall again. ‘I need my bag for the shop later,’ they say. ‘You can use it for this, but I'll move it myself.’ The fish was Lake's idea, they explain; the bag was already out for the trip. They smile at Hal. ‘A fish is easier to carry than a bird.’"
       "Sam agreed to use their bag and will handle it themselves."
       :after #("invite-lake")
       :pattern "ask ?thing about using the bag")

      (Beat "plan-return" "plan-return" hal.id
       "Hal bends close enough to speak softly. ‘We could hide the fish in the bag and let Lake find it. Or we could stand it up on the crate and make it speak.’ He gives you a pencil for pointing, then keeps it in his hand. ‘You decide. Lake can hear us if we get loud, and I want the words to be a surprise.’"
       "Hal offered two return surprises without moving the fish or bag."
       :after #("bag-permission")
       :pattern "make a return plan with ?thing")

      (Beat "choose-bag" "choose-bag" hal.id
       "You point to the bag. Hal nods and cups a hand beside his mouth. ‘The fish can ask for help again, but this time Lake will know it's a game.’ Sam looks toward Lake, who is still facing away. The bag remains on the pavement and the fish remains on the crate. Hal waits for Sam to move the bag."
       "The bag surprise was chosen; neither object moved."
       :after #("plan-return") :group "return-choice"
       :pattern "choose the bag surprise with ?thing")

      (Beat "lift-bag" "lift-bag" sam.id
       "Sam picks up their bag from the clear patch and sets it on one end of the low crate. The blue cloth settles beside the fish; the gray trim lies against the wood. They leave the opening loose. ‘There's room for our small friend,’ Sam says, quietly enough that Lake does not turn. Hal moves his pencil out of the way."
       "Sam moved their bag from the pavement to the crate."
       :after #("choose-bag")
       :reveal #(#(bag.id crate))
       :pattern "lift the bag with ?thing")

      (Beat "hide-fish" "hide-fish" sam.id
       "Sam takes the fish gently by its tail and slips it into their bag. The blue cloth folds over the paper, and the fish disappears from view. Hal tries the small voice once, so softly that you must lean close to hear it. ‘Help, I'm a fish.’ He holds back a laugh. Lake's boots turn a little, then become still again."
       "Sam hid the paper fish inside their bag."
       :after #("lift-bag")
       :reveal #(#(fish bag.id))
       :pattern "hide the fish with ?thing")

      (Beat "bag-surprise" "bag-surprise" lake.id
       "‘Help, I'm a fish,’ Hal calls in a small voice. Lake turns, surprised, then goes to the crate. ‘That sounds like you!’ they say. At Sam's nod, they reach into the bag and lift out the fish, setting it on the wood. The crease is still there. Lake presses a fingertip beside it and gives Hal a broad smile."
       "Lake found the fish in the bag and set it on the crate."
       :after #("hide-fish")
       :reveal #(#(fish crate))
       :pattern "call ?thing to find the fish")

      (Beat "bag-end" "bag-end" sam.id
       "Sam leans close to the fish. ‘It asked for help, and you found it,’ they tell Lake. ‘A very good return.’ Hal gives a bow to the fish, which makes Lake laugh again. Sam leaves their bag on the crate for the moment; they can take it to the shop when they are ready. The paper fish rests beside the blue cloth."
       "The fish and Sam's bag remain on the crate."
       :after #("bag-surprise")
       :pattern "finish the bag surprise with ?thing")

      (Beat "choose-crate" "choose-crate" hal.id
       "You point to the crate. Hal's eyes grow brighter. ‘A fish that can speak without a bag. Lake won't expect that.’ Sam glances at their child and puts a hand near the bag, but does not lift it. The fish is still on the crate. Hal asks you to give its folded tail a good base before it has to stand."
       "The crate surprise was chosen; neither object moved."
       :after #("plan-return") :group "return-choice"
       :pattern "choose the crate surprise with ?thing")

      (Beat "fold-fish" "fold-fish" fish
       "You lift the paper fish from the crate, fold its tail a little wider, and set it on the clear patch to see whether it will stand. It leans, catches on the new fold, and stays up. The crease across its middle is still plain. Hal puts a hand over his mouth to keep his laugh quiet. Lake does not turn."
       "You folded the fish's tail and stood it on the pavement."
       :after #("choose-crate")
       :reveal #(#(fish patch))
       :pattern "fold ?thing by the patch")

      (Beat "hold-bag" "hold-bag" sam.id
       "Sam lifts their bag from the pavement and holds it at their side. ‘I'll keep this out of our fish's way,’ they whisper. The clear patch now has only the little paper fish on it. Hal looks at the empty crate and points to its flat top. Sam keeps their bag in hand, ready for the shop after the game."
       "Sam lifted their bag and holds it."
       :after #("fold-fish")
       :reveal #(#(bag.id sam.id))
       :pattern "clear the patch with ?thing")

      (Beat "stand-fish" "stand-fish" fish
       "You lift the paper fish by its wide tail and stand it on the crate. For a moment it leans toward the edge. You turn the tail across the wood, and the fish stays upright. Hal crouches on the far side, where Lake will not see his mouth at first. ‘I'll speak when Lake turns,’ he whispers."
       "You moved the fish from the pavement and stood it on the crate."
       :after #("hold-bag")
       :reveal #(#(fish crate))
       :pattern "stand ?thing on the crate")

      (Beat "crate-surprise" "crate-surprise" lake.id
       "You call Lake back. They turn and find the fish standing on the crate. ‘I'm a fish,’ says Hal's small voice from the far side. ‘I'd like a bag.’ Lake stops, then bends to find Hal. ‘Fish can't shop!’ they say with a laugh. Hal rises with a smile. Sam holds the bag, and the fish stays upright on its folded tail."
       "Lake found the speaking fish on the crate."
       :after #("stand-fish")
       :pattern "call ?thing to meet the fish")

      (Beat "crate-end" "crate-end" hal.id
       "Hal gives the fish a little bow. ‘You were right,’ he tells Lake. ‘I should have listened for your voice.’ Lake tries the little voice again: ‘I'm a fish, and I'd like a very small bag.’ Sam laughs and keeps their own bag in hand. The fish's wide tail holds it upright on the crate."
       "The fish remains upright on the crate while Sam holds the bag."
       :after #("crate-surprise")
       :pattern "finish the crate surprise with ?thing")

      (Beat "hal-heard" "hal-heard" hal.id
       "Hal rubs the dusty mark on his knee. ‘I heard a little voice say help. I saw the bag move and thought something inside needed me.’ He shakes his head. ‘It was Lake moving the cloth, wasn't it? I didn't wait to see.’ He says the last words softly, looking at Lake rather than at the bag."
       "Hal described what he heard and what he assumed."
       :after #("show-fish")
       :pattern "ask ?thing what he heard")

      (Beat "lake-folded" "lake-folded" lake.id
       "Lake shows you how they made the fish, folding an empty hand in the air. ‘The tail goes like this. I wanted Sam to hear it talk before they went to the shop.’ They smile at their own hand. ‘I didn't know Hal was there until he said bird.’ They give the hand a little shake, as if it could swim."
       "Lake described making the fish and said the first trick was meant for Sam."
       :after #("show-fish")
       :pattern "ask ?thing about folding")

      (Beat "sam-cloth" "sam-cloth" sam.id
       "Sam runs a finger along their sleeve. ‘My bag is blue, with gray trim. It's light, but the cloth is firm enough for my shopping.’ They smile. ‘Lake asked to use it for a moment, so I brought it out. I didn't know what the voice would say.’ A breeze moves the end of their sleeve against their wrist."
       "Sam described the bag and bringing it out for Lake."
       :after #("bag-permission")
       :pattern "ask ?thing about the cloth")

      (Beat "hal-apology" "hal-apology" hal.id
       "Hal turns to Lake. ‘I'm sorry I creased your fish. I thought I was helping, but I pressed before I knew what was there.’ Lake nods. ‘It can still be a fish,’ they say. Hal's shoulders come down. ‘Good. I was afraid I'd made it into a very small sheet of paper.’ Lake laughs at that."
       "Hal said sorry for creasing Lake's fish."
       :after #("show-fish")
       :pattern "ask ?thing about the crease")

      (Beat "lake-yes" "lake-yes" lake.id
       "Lake rocks back on their heels. ‘I like surprises when I get to say yes,’ they tell you. ‘I don't have to know everything first. Just tell me if I'm meant to close my eyes or turn around.’ They make a great show of turning their head one way and then the other, and Sam has to cover a smile."
       "Lake explained what they enjoy about a surprise."
       :after #("invite-lake")
       :pattern "ask ?thing about surprises")

      (Beat "sam-shop" "sam-shop" sam.id
       "‘There's no great hurry,’ Sam says when you ask about the shop. ‘I wanted the bag ready, that's all. A few minutes with a fish won't change what I need to buy.’ They glance at Lake. ‘I heard the first little voice too, but Hal got there before I could answer it.’ Their quick smile returns."
       "Sam explained that the shop trip can wait a few minutes."
       :after #("bag-permission")
       :pattern "ask ?thing about the shop"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {sam.id street.id lake.id street.id hal.id street.id}
    :props {bag.id patch patch street.id crate street.id fish bag.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement beside the low crate.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low wooden crate with a flat top.")
            fish (Entity "feature" "the paper fish" #("fish")
                   "A little folded paper fish with a crease across its middle.")}
    :fixtures [bag.id patch crate fish]
    :open-holders {patch "on" crate "on"}
    :aliases {sam.id #("sam") lake.id #("lake") hal.id #("hal")
              bag.id #("bag" "cloth bag")}
    :answers {"where is sams bag" bag-place
              "where is the paper fish" fish-place
              "what happened to the fish" fish-story
              "is lake ready" lake-ready
              "what is the return plan" return-plan
              "what did hal hear" hal-story}
    :village v))

(setv common
  #("call hal back"
    "where is the paper fish"
    "ask sam to show the fish"
    "where is the paper fish"
    "invite lake to be surprised"
    "ask sam about using the bag"
    "make a return plan with hal"))

(setv walkthroughs
  {"bag-end"
   (+ common
      #("choose the bag surprise with hal"
        "where is sams bag"
        "lift the bag with sam"
        "where is sams bag"
        "where is the paper fish"
        "hide the fish with sam"
        "where is the paper fish"
        "call lake to find the fish"
        "where is the paper fish"
        "finish the bag surprise with sam"))
   "crate-end"
   (+ common
      #("choose the crate surprise with hal"
        "where is the paper fish"
        "fold paper fish by the patch"
        "where is the paper fish"
        "where is sams bag"
        "clear the patch with sam"
        "where is sams bag"
        "where is the paper fish"
        "stand paper fish on the crate"
        "where is the paper fish"
        "call lake to meet the fish"
        "finish the crate surprise with hal"))})

(setv optional-common
  (+ common
     #("ask hal what he heard"
       "ask lake about folding"
       "ask sam about the cloth"
       "ask hal about the crease"
       "ask lake about surprises"
       "ask sam about the shop"
       "what is the return plan")))

(setv optional-walkthroughs
  {"bag-end"
   (+ optional-common
      #("choose the bag surprise with hal"
        "where is sams bag"
        "lift the bag with sam"
        "where is sams bag"
        "where is the paper fish"
        "hide the fish with sam"
        "where is the paper fish"
        "call lake to find the fish"
        "where is the paper fish"
        "finish the bag surprise with sam"))
   "crate-end"
   (+ optional-common
      #("choose the crate surprise with hal"
        "where is the paper fish"
        "fold paper fish by the patch"
        "where is the paper fish"
        "where is sams bag"
        "clear the patch with sam"
        "where is sams bag"
        "where is the paper fish"
        "stand paper fish on the crate"
        "where is the paper fish"
        "call lake to meet the fish"
        "finish the crate surprise with hal"))})
