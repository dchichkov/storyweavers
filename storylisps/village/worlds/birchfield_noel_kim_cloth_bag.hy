"A paper wing on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "noel-kim-cloth-bag")
      noel (v.fact "noel-kim")
      ari (v.fact "ari-kim")
      anwar (v.fact "anwar-hess")
      home (v.fact "birchfield-27-orchard-bank")
      road (v.fact "orchard-bank")
      patch "wing-patch"
      tray "wing-tray"
      parcel "wing-parcel"
      ribbon "wing-ribbon")

(assert (= (bag.one "owner") noel.id))
(assert (bag.allowed? "shift" noel.id))
(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (get home.fields "access") "family")
             (in noel.id (ari.targets "parent"))))
(assert (and (= (get noel.fields "pronouns") "he")
             (in "birch-walk" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("noel-kim-cloth-bag" "noel-kim" "ari-kim"
                     "anwar-hess" "birchfield-27-orchard-bank" "orchard-bank"))

(defn bag-place [w]
  (at-item w bag.id))

(defn parcel-place [w]
  (at-item w parcel))

(defn surprise-state [w]
  (if (in "greet-noel" w.story)
    "Noel has made a paper bird for Ari. He wants Ari to find it later, not yet."
    "Noel has a surprise for Ari. He hasn't told you what it is yet."))

(defn wrapper-state [w]
  (cond
    (in "tie-parcel" w.story)
      "Noel tucked the corner in and tied the paper parcel with ribbon."
    (in "notice-wing" w.story)
      "Anwar tucked the loose corner back over the wing."
    (in "mistake" w.story)
      "A corner came loose when Anwar moved the parcel. He hasn't tucked it back yet."
    True "The parcel is folded shut."))

(defn witness-state [w]
  (if (in "mistake" w.story)
    "Anwar saw a blue paper wing when the corner came loose. That was before he tucked it back, if he has done so."
    "Anwar hasn't seen what is inside the parcel."))

(defn plan-state [w]
  (cond
    (in "pack-parcel" w.story)
      "The parcel has been placed in Noel's bag on the tray."
    (in "lay-bag" w.story)
      "Noel has placed his bag on the tray. The parcel hasn't been packed yet."
    (in "choose-bag" w.story)
      "Noel has agreed to use his bag, but the choice hasn't moved anything."
    (in "tie-parcel" w.story)
      "The parcel is tied on the tray; Noel still has his bag."
    (in "return-parcel" w.story)
      "The parcel is back on the tray, but it hasn't been tied yet."
    (in "choose-paper" w.story)
      "Noel has agreed to keep the parcel in its paper, but the choice hasn't moved anything."
    True "No plan has been chosen yet."))

(setv story-type
  (connected-story
    "The Wing Under Paper" road.id
    "A blue paper wing peeps from a fold, then vanishes as Noel presses it shut. Ari is only a few steps away. Anwar has set a wooden tray on the paving, and Noel's small parcel rests on it. Noel holds his blue cloth bag close and gives you a quick, worried smile."
    "Help Noel keep his surprise while giving Anwar enough information to help."
    {"bag-end" #("parcel-in-bag" "The parcel rests inside Noel's bag on the tray.")
     "paper-end" #("parcel-in-paper" "The tied parcel rests on the tray; Noel holds his bag.")}
    #(
      (Beat "greet-noel" "greet-noel" noel.id
        "Noel bends close enough to speak quietly. ‘It's a paper bird for Ari. I want them to find it later, when we're ready.’ He points to the parcel on the tray, then to the bag in his hand. ‘Anwar offered to help, but I haven't told him what's in the paper. Could you help me explain?’"
        "Noel told the visitor about the paper bird."
        :pattern "greet ?thing about the surprise")

      (Beat "ask-anwar" "ask-anwar" anwar.id
        "Anwar looks from the tray to Noel. ‘I can help, but I need to know which bit of paper matters,’ he says softly. ‘There's a loose edge, and I was going to clear the tray.’ Noel starts to answer as Ari calls his name. Anwar waits a moment, then reaches toward the parcel."
        "Anwar needs to know which paper to leave alone."
        :after #("greet-noel") :pattern "ask ?thing about the paper")

      (Beat "mistake" "mistake" anwar.id
        "Anwar mistakes the parcel for a piece of spare wrapping. He lifts it from the tray and sets it on a flat patch of paving. A corner slips open, showing the tip of a blue wing. ‘Oh,’ he says. Ari is busy looking at their boots; Anwar quickly keeps his hand still."
        "Anwar moved the parcel and a corner came loose."
        :after #("ask-anwar") :reveal #(#(parcel patch))
        :pattern "watch ?thing clear the tray")

      (Beat "notice-wing" "notice-wing" anwar.id
        "You point to the blue tip and tell Anwar, very quietly, that the paper holds Noel's surprise for Ari. ‘I thought it was empty,’ he whispers. He folds the corner back over the wing without lifting the parcel. Noel nods. ‘That's enough to know. Please help us keep the fold shut.’"
        "Anwar learned about the surprise and tucked the corner back."
        :after #("mistake") :pattern "tell ?thing about the wing")

      (Beat "play-game" "play-game" ari.id
        "Ari taps one boot against the paving. ‘Can you find a round stone?’ they ask. You point to one near their feet, and they point to a smaller one. Noel smiles at their careful search. Anwar has time to look at the folded parcel without reaching for it again."
        "Ari shared a small stone game with the visitor."
        :after #("notice-wing") :pattern "play stones with ?thing")

      (Beat "discuss-plan" "discuss-plan" noel.id
        "Noel speaks low while Ari studies another stone. ‘We could put the parcel in my cloth bag on the tray,’ he says. ‘Or we could leave it in the paper, bring it back to the tray and tie it.’ Anwar likes the second idea; Noel likes his bag. Both wait for your suggestion."
        "Noel and Anwar offered two ways to keep the parcel folded."
        :after #("play-game") :pattern "discuss the hiding place with ?thing")

      (Beat "choose-bag" "choose-bag" noel.id
        "You suggest using Noel's bag. ‘All right,’ he says, with a quick smile. ‘I'll set it on the tray so Anwar can put the parcel inside.’ Anwar agrees to keep the paper folded as he lifts it. For now Noel still holds the bag, and the parcel remains on the paving."
        "The group chose the bag; neither object has moved."
        :after #("discuss-plan") :group "hiding-choice"
        :pattern "choose the bag with ?thing")

      (Beat "lay-bag" "lay-bag" noel.id
        "Noel lowers his blue cloth bag onto the empty wooden tray and opens its mouth. The gray trim lies against the wood. ‘There's room for the parcel without folding the bird again,’ he says. Anwar crouches beside the patch, ready to lift the paper. Noel keeps one hand near the bag."
        "Noel placed his bag on the tray and opened it."
        :after #("choose-bag") :reveal #(#(bag.id tray))
        :pattern "ask ?thing to lay out the bag")

      (Beat "pack-parcel" "pack-parcel" anwar.id
        "At your signal, Anwar lifts the parcel with both hands and slides it into Noel's bag. The paper stays folded; a little of the parcel is visible at the mouth. Noel steadies the bag on the tray. ‘That will do,’ Anwar says. The flat patch where he left the parcel is clear."
        "Anwar moved the parcel from the patch into Noel's bag."
        :after #("lay-bag") :reveal #(#(parcel bag.id))
        :pattern "guide ?thing to pack the parcel")

      (Beat "bag-end" "finish-bag" ari.id
        "Ari comes back from the stone game and looks at the bag on the tray. ‘Is it shopping?’ they ask. Noel smiles. ‘Not quite. You'll see later.’ Ari considers the blue cloth for a moment. ‘The bag is being very quiet,’ they say, and put a finger to their own lips."
        "The parcel remains in the bag for Ari to find later."
        :after #("pack-parcel") :pattern "finish the bag plan with ?thing")

      (Beat "choose-paper" "choose-paper" noel.id
        "You suggest keeping the parcel in its paper and tying the fold. Anwar's face grows bright. ‘I have a bit of ribbon,’ he says. Noel agrees to hold his bag while Anwar brings the parcel back to the tray. Nothing has moved yet: the parcel is still on the patch, and Noel has the bag."
        "The group chose the paper plan; neither object has moved."
        :after #("discuss-plan") :group "hiding-choice"
        :pattern "choose the paper with ?thing")

      (Beat "return-parcel" "return-parcel" anwar.id
        "Anwar lifts the parcel from the paving, keeping his fingers on the folded corner. He sets it gently in the middle of the tray. ‘I know which paper matters now,’ he says, with a small smile. Noel holds his bag out of the way, and the patch beside the tray is clear."
        "Anwar returned the folded parcel to the tray."
        :after #("choose-paper") :reveal #(#(parcel tray))
        :pattern "guide ?thing to return the parcel")

      (Beat "tie-parcel" "tie-parcel" anwar.id
        "Anwar takes a short ribbon from his pocket. At your suggestion he passes it around the parcel and ties it over the folded corner, leaving the paper bird inside. The ribbon rests across the paper on the tray. ‘Not too tight,’ Noel says. Anwar slips a finger under the tie and nods."
        "Anwar tied the parcel with ribbon on the tray."
        :after #("return-parcel") :reveal #(#(ribbon parcel))
        :pattern "ask ?thing to tie the paper")

      (Beat "paper-end" "finish-paper" ari.id
        "Ari comes over and points at the ribbon. ‘Is that for me?’ Noel gives them a quick smile. ‘You can find out later.’ Ari looks at the paper and then at Anwar, who keeps his face very still. ‘The paper knows,’ they say quietly. ‘It isn't telling me either.’"
        "The tied parcel remains on the tray for Ari to find later."
        :after #("tie-parcel") :pattern "finish the paper plan with ?thing")

      (Beat "bag-detail" "bag-detail" noel.id
        "Noel rubs the blue cloth between a finger and thumb. ‘It's my shopping bag. The cloth is light, but the grip is firm,’ he says. ‘I brought it along because I thought it might be useful.’ He glances toward Ari and lowers his voice again. ‘I didn't expect the paper to need help first.’"
        "Noel described his cloth shopping bag."
        :after #("greet-noel") :pattern "ask ?thing about his cloth bag")

      (Beat "wing-detail" "wing-detail" anwar.id
        "Anwar keeps his voice low. ‘When I moved that paper, I saw a blue tip. I thought the wrapping was empty until then.’ He presses his lips together, then smiles. ‘I'm glad you told me what I was handling. I don't need to see the rest of the bird to help with the paper.’"
        "Anwar described what he saw when he moved the parcel."
        :after #("notice-wing") :pattern "ask ?thing what he saw")

      (Beat "stone-detail" "stone-detail" ari.id
        "Ari holds up two fingers, then points at the paving. ‘That one is round. That one is small,’ they say. They seem pleased that a stone can be both. Noel listens with a smile. Ari asks you to find another one sometime, and taps a boot beside the first stone."
        "Ari described the stones they found."
        :after #("play-game") :pattern "ask ?thing about the stones")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {noel.id road.id ari.id road.id anwar.id road.id}
    :props {bag.id noel.id patch road.id tray road.id parcel tray ribbon None}
    :local {
      patch (Entity "feature" "the flat patch" #("patch")
                    "A flat patch of paving beside the tray.")
      tray (Entity "feature" "the wooden tray" #("tray")
                   "A small wooden tray on the paving.")
      parcel (Entity "feature" "the paper parcel" #("parcel")
                     "A small parcel folded in paper.")
      ribbon (Entity "feature" "the short ribbon" #("ribbon")
                     "A short ribbon for tying the paper.")}
    :fixtures [bag.id patch tray parcel ribbon]
    :open-holders {patch "on" tray "on" bag.id "in" parcel "on"}
    :aliases {noel.id #("noel") ari.id #("ari") anwar.id #("anwar")
              bag.id #("bag" "cloth bag")}
    :answers {"where is noels cloth bag" bag-place
              "where is the parcel" parcel-place
              "what is the surprise" surprise-state
              "what happened to the wrapper" wrapper-state
              "what did anwar see" witness-state
              "what is the plan" plan-state}
    :village v))

(setv common #("greet noel about the surprise"
               "ask anwar about the paper"
               "watch anwar clear the tray"
               "tell anwar about the wing"
               "play stones with ari"
               "discuss the hiding place with noel")
      bag-route #("choose the bag with noel"
                  "ask noel to lay out the bag"
                  "guide anwar to pack the parcel"
                  "finish the bag plan with ari")
      paper-route #("choose the paper with noel"
                    "guide anwar to return the parcel"
                    "ask anwar to tie the paper"
                    "finish the paper plan with ari"))

(setv walkthroughs
  {"bag-end" (+ common bag-route)
   "paper-end" (+ common paper-route)}
  optional-walkthroughs
  {"bag-end" (+ common #("ask noel about his cloth bag"
                         "ask anwar what he saw"
                         "ask ari about the stones") bag-route)
   "paper-end" (+ common #("ask noel about his cloth bag"
                           "ask anwar what he saw"
                           "ask ari about the stones") paper-route)})

;; A sleeve too small for Arno's painting has room to spare for Noel's parcel.
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])

(setv cover "wing-arno-sleeve" stone "wing-round-stone" plain "wing-plain-side")

(defn sleeve-answer [w]
  (cond
    (in "keep-window" w.story) "The sleeve fits the parcel. Ari found the tip of a blue wing through the tear. The stone marks that corner."
    (in "close-window" w.story) "The sleeve fits the parcel. The tear faces the tray. Ari can see only the plain side and a round stone on top."
    (in "turn-window" w.story) "The tear faces the tray. The blue tip is out of sight, but the paper moves in the wind."
    (in "try-window" w.story) "The sleeve fits the parcel. A blue tip shows through the tear near one corner."
    (in "spread-sleeve" w.story) "Noel has opened Arno's sleeve on the tray. The parcel is still on the paving."
    True "Noel has yet to try Arno's paper sleeve."))

(defclass WingWithSleeve [story-type]
  (setv import-views
          {#("primrose-arno-noel-notebook" "wide-gift-sleeve")
            (ItemView cover (Entity "item" "Arno's paper sleeve" #("paper sleeve" "sleeve")
              "The paper caught on the wing of Arno's painting. There is a small tear at one corner."))}
        entities (| story-type.entities
          {plain (Entity "feature" "the plain side of the sleeve" #("plain side")
                   "This side of Arno's paper has no tear.")
           stone (Entity "feature" "Ari's round stone" #("round stone" "stone")
            "A small stone from the game on the paving.")})
        fixtures (| story-type.fixtures #{stone plain})
        open-holders (| story-type.open-holders {plain "on"})
        starting-positions (| story-type.starting-positions {stone None plain None})
        answers (| story-type.answers
          {"what did the tear show" sleeve-answer
           "what is the plan" (fn [w] (if (in "spread-sleeve" w.story) (sleeve-answer w) (plan-state w)))})
        linked-outcomes {"story" {
          "keep-window" #("wing-in-the-window" "Ari found a clue through the tear in Arno's sleeve. The rest of the bird is still a surprise.")
          "close-window" #("wing-under-cover" "Noel turned the tear down against the tray and Ari kept the sleeve still with a stone.")}}
        beats (+ story-type.beats #(
          (Beat "spread-sleeve" "spread-sleeve" noel.id
            "You pass Noel the paper sleeve that caught on Arno's painting. ‘That was a very big bird,’ you tell him. Noel spreads the sleeve on the empty tray. ‘Mine's a very small one.’ He slips a finger through the tear. ‘Oh. There's a window.’"
            "Noel spread Arno's torn sleeve on the tray."
            :after #("discuss-plan") :group "hiding-choice" :carry #(cover)
            :reveal #(#(cover tray)) :pattern "offer the torn sleeve to ?thing")
          (Beat "try-window" "try-window" anwar.id
            "Anwar brings the parcel from the paving. You hold the sleeve open while he slides the folded parcel inside. It goes all the way in. Just as you let go, a spot of blue shines through the tear. ‘Look at that,’ Anwar whispers. ‘The same wing got out twice.’"
            "A blue tip showed through the tear when the parcel went inside."
            :after #("spread-sleeve") :reveal #(#(parcel cover)) :pattern "slide the parcel inside with ?thing")
          (Beat "keep-window" "keep-window" ari.id
            "You ask Ari to put a stone beside the smallest patch of blue they can find. They look up at the sky, then down at the tray. ‘That one!’ They set a round stone beside the torn corner. ‘Is it a bit of the sky?’ Noel smiles. ‘Something that goes in it.’"
            "Ari found the blue tip and marked the corner with a stone."
            :after #("try-window") :group "window" :reveal #(#(stone tray)) :pattern "play the blue game with ?thing")
          (Beat "turn-window" "turn-window" noel.id
            "At your signal Noel turns the sleeve over, keeping one hand across its open end. Anwar stoops to look along the tray. No blue shows under the edge. A breath of wind lifts the plain side of the paper and lets it fall."
            "Noel turned the tear against the tray."
            :after #("try-window") :group "window" :reveal #(#(plain tray)) :pattern "hide the tear with ?thing")
          (Beat "close-window" "close-window" ari.id
            "‘Could you lend us a round one?’ you ask. Ari sets a stone on the plain side of the sleeve. The paper stops moving. ‘I found a flat bit underneath,’ they tell you. ‘That's why it stays.’ Noel thanks them. He can wait a little longer to show them the bird."
            "Ari kept the paper still without seeing any blue."
            :after #("turn-window") :reveal #(#(stone plain)) :pattern "borrow a stone from ?thing"))))
  (defn take [self item]
    (when (and (= item cover) (= (.get self.positions cover) tray))
      (raise (RuleError "Noel is using the sleeve for Ari's surprise.")))
    (.take (super) item))
  (defn description [self item]
    (if (and (= item cover) (in "turn-window" self.story))
      "The plain side faces up. The tear is against the tray."
      (.description (super) item))))
(setv story-type WingWithSleeve)
