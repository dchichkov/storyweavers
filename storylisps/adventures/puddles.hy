"One playable Park/Puddles setup from the curated Puddles generator."

(import storyworlds.worlds.puddles :as baseline)
(import . [park])
(import .runtime [Adventure Entity Gateway rule-instructions])
(import ..rules [RuleError])

(setv premise (get baseline.CURATED 0)
      activity (get baseline.ACTIVITIES premise.activity)
      prize (get baseline.PRIZES premise.prize)
      gear (dfor item baseline.GEAR :if (in item.id #("boots" "raincoat")) item.id item))

(defclass Puddles [Adventure]
  (setv title "Puddles" classic-resolution "clean-shoes"
        place-name "the park" world-aliases #("park" "puddles")
        offstage {"downstream" "The paper boat went downstream past the bend in the park."
                  "with-ada" "Ada has it at the footbridge."}
        gateways {"street" (Gateway "bench" "street" "park-gate" "the street" #("park exit" "park gate"))}
        classic-goal "Play around the park, then show Mum clean shoes at the bench."
        classic-finish "You finished playing at the park and brought clean white shoes back to Mum."
        entities {"bench" (Entity "room" "the bench" #("park bench") "You are Lily, by the bench with Mum. Your new white shoes still shine.")
                  "path" (Entity "room" "the path" #("park path") "A puddle stretches across the park path. Dry stones poke out along its edge.")
                  "mum" (Entity "person" "Mum" #("mom" "mother") "Mum has left some wet-weather gear at the bench.")
                  "boots" (Entity "item" "the rain boots" #("boots" "rain boots") "Tall rubber boots. They cover your feet and can replace your white shoes.")
                  "raincoat" (Entity "item" "the raincoat" #("coat") "The raincoat covers your top. Your feet stick out underneath.")
                  "shoes" (Entity "item" "the white shoes" #("shoes" "new shoes" "white shoes") "The shoes are new, with white toes and neat laces.")
                  "towel" (Entity "item" "the towel" #("cloth") "An old towel for wiping muddy shoes.")
                  "puddle" (Entity "feature" "the puddle" #("puddles" "water") "Deep enough for a good splash. The water will reach your feet and legs.")
                  "stones" (Entity "feature" "the stepping stones" #("stones" "dry stones") "The dry tops make a path along the puddle." )}
        entities (| entities park.entities)
        exits park.exits
        beats park.beats
        episodes park.episodes
        actions {"wear" 1 "remove" 1 "jump" 1 "dry" 1 "balance-on" 1 "talk-to" 1 "show" 2}
        predicates {"wearing" 1 "wet" 1}
        seed-rules #("(rule (wear ?item) (wear ?item))"
                     "(rule (put on ?item) (wear ?item))"
                     "(rule (take off ?item) (remove ?item))"
                     "(rule (jump in ?spot) (jump ?spot))"
                     "(rule (jump into ?spot) (jump ?spot))"
                     "(rule (balance on ?spot) (balance-on ?spot))"
                     "(rule (dry ?item) (dry ?item))"
                     "(rule (wipe ?item) (dry ?item))"
                     "(rule (talk to ?person) (talk-to ?person))"
                     "(rule (show ?item to ?person) (show ?item ?person))")
        help "Try TALK TO MUM, WEAR THE RAIN BOOTS, or GO TO THE PATH. Ask WHAT CAN I DO? for local actions or WHY DID THAT MATTER? after a discovery. To finish, SHOW THE SHOES TO MUM at the bench."
        instructions (+ rule-instructions "

You are in Puddles, adapted from the park/white-shoes story. Lily can play
by the puddle and then show clean shoes to Mum at the bench. Rain boots
replace the white shoes. The raincoat covers only the torso. Use these actions
for real changes. (wear ?item) puts on reachable gear, (remove ?item) takes
it off, (jump ?puddle) splashes nearby water, (balance-on ?stones) plays along
the dry edge, (dry ?shoes) wipes the shoes if a towel is reachable,
(talk-to ?person) talks to Mum, (show ?shoes ?mum) shows her the shoes.
Tests: (wearing ?item) and (wet ?item)."))

  (defn __init__ [self]
    (.__init__ (super) "bench" (| {"mum" "bench" "boots" "bench" "raincoat" "bench" "shoes" "pack"
                                  "towel" "bench" "puddle" "path" "stones" "path"} park.positions))
    (setv self.model (baseline.World (get baseline.SETTINGS premise.place)))
    (self.model.add (baseline.Entity :id "lily" :kind "character" :type premise.gender :label premise.name))
    (self.model.add (baseline.Entity :id "mum" :kind "character" :type premise.parent :label "Mum"))
    (self.model.add (baseline.Entity :id "shoes" :type prize.type :label prize.label
                                    :caretaker "mum" :worn-by "lily" :region prize.region :plural prize.plural))
    (for [[id item] (.items gear)]
      (self.model.add (baseline.Entity :id id :label (self.name id) :protective True
                                      :covers item.covers :guards item.guards)))
    None)

  (defn fork [self]
    (setv trial (.fork (super)) trial.model (self.model.copy))
    trial)

  (defn wearing? [self item]
    (and (in item self.model.entities) (= (. (self.model.get item) worn_by) "lily")))

  (defn worn? [self item] (or (self.wearing? item) (.worn? (super) item)))

  (defn wet? [self item]
    (and (in item self.model.entities) (>= (.get (. (self.model.get item) meters) "dirty" 0) baseline.THRESHOLD)))

  (defn scene-test [self predicate item]
    (if (= predicate "wearing") (self.wearing? item) (self.wet? item)))

  (defn inventory [self]
    (setv worn (lfor item (self.cargo) :if (self.worn? item) (self.name item))
          bag (lfor item (self.cargo) :if (not (self.worn? item)) (self.name item)))
    (+ "You're wearing " (if worn (.join ", " worn) "no rain gear or shoes") "."
       (if bag (+ " Your bag holds " (.join ", " bag) ".") "")))

  (defn scene-detail [self]
    (setv base (.scene-detail (super)))
    (if (= self.location "bench")
      (+ "You are Lily, by the bench with Mum. "
         (if (self.wet? "shoes") "There are wet streaks on the white shoes." "The white shoes are clean."))
      base))

  (defn description [self item]
    (if (= item "shoes")
      (if (self.wet? item) "The white shoes are wet and streaked with dirt." "The white toes are clean and dry.")
      (.description (super) item)))

  (defn model-state [self] (self.description "shoes"))

  (defn played? [self]
    (or (> (.get (. (self.model.get "lily") meters) "play_steps" 0) 0)
        (any (gfor beat self.beats (in beat.id self.story)))))

  (defn activities [self]
    (+ (.activities (super))
       (lfor item #("boots" "raincoat")
         :if (and (self.accessible? item) (not (self.wearing? item))) (self.command "wear" item))
       (if (and (self.here? "mum") (not (self.did? "talk-to" "mum"))) ["Talk to Mum."] [])
       (if (and (self.here? "puddle") (not (in (if (self.wearing? "boots") "boots-splash" "wet-splash") self.story)))
         ["Jump in the puddle."] [])
       (if (and (self.here? "stones") (not (in "dry-stones" self.story))) ["Balance on the stepping stones."] [])
       (if (and (self.wet? "shoes") (self.accessible? "towel")) ["Dry the shoes."] [])))

  (defn finish-command [self]
    (cond
      (not (self.carried? "shoes")) (self.retrieve "shoes")
      (not (self.played?)) (if (= self.location "path") "Balance on the stepping stones." (self.go-toward "path"))
      (and (self.wet? "shoes") (not (self.accessible? "towel")))
        (self.go-toward (get self.positions "towel"))
      (self.wet? "shoes") "Dry the shoes."
      (!= self.location "bench") (self.go-toward "bench")
      True "Show the shoes to Mum."))

  (defn questions [self]
    (+ (.questions (super)) ["Will my shoes get wet?" "Are my shoes clean?"]
      (if (in "returned-mitten" self.story) ["How did Ada get her mitten back?"] [])
      (if (in "mended-pinwheel" self.story) ["Why does the pinwheel spin?"] [])))

  (defn drop [self item]
    (when (self.wearing? item) (raise (RuleError "Take it off first.")))
    (.drop (super) item))

  (defn query [self command]
    (cond
      (in command #("what if i jump" "what if i jump in the puddle" "will my shoes get wet"))
      (cond
        (self.wet? "shoes") "The white shoes are already wet. The towel can dry them."
        (not (self.wearing? "shoes")) "The white shoes aren't on your feet, so the splash won't reach them."
        (get (baseline.predict_mess self.model (self.model.get "lily") activity "shoes") "soiled")
          "If you jump now, the puddle will wet your white shoes."
        True "If you jump now, the white shoes will stay dry.")
      (in command #("are my shoes clean" "are my shoes wet")) (self.description "shoes")
      (= command "how did ada get her mitten back")
        (.get self.story "returned-mitten" "Ada hasn't got her mitten back yet.")
      (= command "why does the pinwheel spin")
        (.get self.story "mended-pinwheel" "The pinwheel is stuck. The paper sail keeps catching on the stick.")))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "wear")
        (do
          (when (not (in item #("boots" "raincoat" "shoes")))
            (raise (RuleError "You can wear the rain boots, raincoat, or shoes.")))
          (when (self.wearing? item) (raise (RuleError "You're already wearing those.")))
          (setv swaps-shoes (and (= item "boots") (self.wearing? "shoes")))
          (when (in item #("shoes" "boots"))
            (setv (. (self.model.get (if (= item "shoes") "boots" "shoes")) worn_by) None))
          (setv (get self.positions item) "pack" (. (self.model.get item) worn_by) "lily")
          (self.tell (if swaps-shoes
                       "You pull on the rain boots and tuck the white shoes in your bag."
                       (+ "You put on " (self.name item) "."))))
      (= verb "remove")
        (do
          (when (not (self.wearing? item)) (raise (RuleError "You're not wearing that.")))
          (setv (. (self.model.get item) worn_by) None)
          (self.tell (+ "You take off " (self.name item) ".")))
      (= verb "jump")
        (do
          (when (!= item "puddle") (raise (RuleError "Jump into the puddle for a splash.")))
          (when (not (or (self.wearing? "boots") (self.wearing? "shoes")))
            (raise (RuleError "Put something on your feet before you jump.")))
          (setv already-wet (self.wet? "shoes"))
          (baseline._do_activity self.model (self.model.get "lily") activity :narrate False)
          (if (self.wearing? "boots")
            (self.note "boots-splash" "The boots took the splash while your white shoes stayed in the bag.")
            (self.note "wet-splash" "The puddle splashed your white shoes because you were wearing them."))
          (self.tell (cond
                       (and already-wet (self.wearing? "boots")) "Plip, plop! The boots slosh. The white shoes still need a wipe."
                       (self.wet? "shoes") "Plip, plop! Your white shoes are wet and speckled."
                       True "Plip, plop! The boots slosh, and the white shoes stay dry.")))
      (= verb "balance-on")
        (do
          (when (!= item "stones") (raise (RuleError "The stepping stones are the dry route.")))
          (+= (get (. (self.model.get "lily") meters) "play_steps") 1)
          (self.note "dry-stones" "The tops of the stepping stones stayed above the water, keeping your feet dry.")
          (self.tell "You hop along the dry stones. Your arms swing wide at the last jump."))
      (= verb "talk-to")
        (do
          (when (!= item "mum") (raise (RuleError "Mum is here to talk with you.")))
          (self.tell (if (self.wet? "shoes")
                       "Mum holds out the towel. “Let's wipe your shoes before the mud dries.”"
                       "“Can I splash?” you ask. Mum points to the boots. “Keep those white toes dry for the walk home.”")))
      (= verb "dry")
        (do
          (when (!= item "shoes") (raise (RuleError "The white shoes are the ones to wipe.")))
          (when (not (self.accessible? "towel")) (raise (RuleError "The towel is out of reach.")))
          (when (not (self.wet? item)) (raise (RuleError "Your shoes are already clean and dry.")))
          (setv meters (. (self.model.get item) meters))
          (when (> (get meters "cleaning_due") 0)
            (setv work (. (self.model.get "mum") meters))
            (setv (get work "workload") (max 0 (- (get work "workload") 1))))
          (for [meter #("wet" "dirty" "cleaning_due")] (setv (get meters meter) 0))
          (self.note "dried-shoes" "The towel took the mud off your white shoes before you showed them to Mum.")
          (self.tell "You wipe the white toes until the towel has the dirt and the shoes shine again."))
      (= verb "show")
        (do
          (when (not (and (= item "shoes") (= target "mum")))
            (raise (RuleError "Show Mum your white shoes.")))
          (self.require-access target)
          (when self.episode (raise (RuleError self.episode.goal)))
          (when (not (self.played?))
            (raise (RuleError "There's still time to play by the puddle first.")))
          (when (self.wet? item)
            (raise (RuleError "Mum touches one wet toe. “Bring the towel over and we'll get these dry.”")))
          (cond
            (in "returned-mitten" self.story)
              (do (setv self.ending "ada-waves")
                  (self.tell "“Clean shoes and one found mitten,” you tell Mum. Ada waves both orange hands from the bridge."))
            (in "propped-flowers" self.story)
              (do (setv self.ending "flowers-upright")
                  (self.tell "Mum nods at your clean toes. Behind you, the gardener shakes the last drops off a standing flower."))
            True (do (setv self.ending "clean-shoes")
                     (self.tell "“Still white!” you tell Mum. She holds your hand as you leave the puddles sparkling behind you."))))
      True (.scene-action (super) verb item target))))
