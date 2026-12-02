"A playable safe-light branch of the curated Pirates living-room story."

(import storyworlds.worlds.pirates :as baseline)
(import . [ship])
(import .runtime [Adventure Beat Entity Gateway rule-instructions])
(import .network [ItemView])
(import ..rules [RuleError])

(setv premise (get baseline.CURATED 0)
      lights (dfor id #(premise.light1 premise.light2) id (get baseline.SAFE_LIGHTS id)))

(defclass Pirates [Adventure]
  (setv title "Pirates" classic-resolution "bring-back-treasure"
        place-name "Lily's house" world-aliases #("pirates" "house" "home")
        gateways {"street" (Gateway "deck" "street" "doorstep" "the street" #("front door"))}
        import-views {#("puddles" "boat") (ItemView "park-skiff"
          (Entity "item" "the paper skiff" #("paper boat" "boat from the park")
            "The paper boat has its blue stripe and a sharp little bow. Tom calls it a skiff."))
                      #("library" "workshop-boat") (ItemView "workshop-skiff"
          (Entity "item" "the workshop boat" #("library boat")
            "The boat from the library has wide folded sides and a colored paper sail."))}
        linked-outcomes {"harbor-race" {"sailed-park-skiff" #("park-boat-past-the-gate"
          "Tom moves the finish pillow closer. The blue stripe touches it first.")
          "sailed-workshop-boat" #("workshop-boat-past-the-reef"
          "Tom follows the sail with his finger. He stops when it touches the finish pillow.")}}
        classic-goal "Get a safe light, find the shoebox treasure, and bring it back to Tom."
        classic-finish "With an electric light, you found the shoebox treasure and brought paper coins back to Tom."
        entities {"deck" (Entity "room" "the ship" #("deck" "sofa" "pirate ship") "You are Lily, on the sofa ship with Captain Tom. A dark cave waits under the big table.")
                  "kitchen" (Entity "room" "the kitchen" #() "Mum is in the kitchen. The matches are in a drawer.")
                  "cave" (Entity "room" "the cave" #("treasure cave" "table" "under the table") "The tablecloth hangs like a cave wall. A shoebox treasure chest sits under the table.")
                  "tom" (Entity "person" "Tom" #("captain" "captain tom") "Tom is steering the sofa ship with a cushion.")
                  "mum" (Entity "person" "Mum" #("mom" "mother") "Mum knows where the safe lights are kept.")
                  "map" (Entity "item" "the crayon map" #("treasure map") "An X marks the table. A little sun beside it means to bring a light.")
                  "matches" (Entity "feature" "the matches" #("box of matches" "match") "Mum keeps the matches in the drawer. The tablecloth could catch fire.")
                  "flashlight" (Entity "item" "the flashlight" #("torch" "light" "safe light") "A pocket flashlight with a round button.")
                  "lantern" (Entity "item" "the lantern" #("camping lantern" "light" "safe light") "A little camping lantern with a handle.")
                  "chest" (Entity "feature" "the shoebox chest" #("chest" "shoebox" "treasure chest") "A shoebox with a lid. Tom has drawn a keyhole on the front.")
                  "treasure" (Entity "item" "the treasure" #("paper coins" "coins" "gold") "Three paper coins, with crayon stars where kings should be.")}
        entities (| entities ship.entities)
        exits ship.exits
        beats (+ ship.beats #((Beat "sailed-park-skiff" "sail-skiff" "gate"
          "The paper skiff is narrow enough to slip between the bricks. Tom watches its blue stripe glide onto the carpet sea."
          "The paper boat you brought from the park fit between the bricks and sailed past the closed harbor gate."
          :carry #("park-skiff") :reveal #(#("park-skiff" "here")) :pattern "sail the paper skiff past ?thing")
          (Beat "sailed-workshop-boat" "sail-workshop-boat" "shells"
            "The workshop boat's wide sides would catch on the bricks. You follow the pencil line round the cushions instead. Its colored sail passes the last reef mark."
            "The boat folded at the library could go around the reef once you charted a route from the painted shells."
            :after #("charted-channel") :carry #("workshop-skiff")
            :reveal #(#("workshop-skiff" "here")) :pattern "sail the workshop boat past ?thing")))
        episodes ship.episodes
        actions {"talk-to" 1 "warn" 1 "ask-for" 2 "switch-on" 1 "switch-off" 1 "open" 1 "show" 2}
        predicates {"lit" 1 "open?" 1}
        seed-rules #("(rule (talk to ?person) (talk-to ?person))"
                     "(rule (warn ?person about the matches) (warn ?person))"
                     "(rule (warn ?person) (warn ?person))"
                     "(rule (ask ?person for ?item) (ask-for ?person ?item))"
                     "(rule (turn on ?item) (switch-on ?item))"
                     "(rule (switch on ?item) (switch-on ?item))"
                     "(rule (turn off ?item) (switch-off ?item))"
                     "(rule (light ?item) (switch-on ?item))"
                     "(rule (strike ?item) (switch-on ?item))"
                     "(rule (open ?item) (open ?item))"
                     "(rule (show ?item to ?person) (show ?item ?person))")
        help "Try TALK TO TOM or ASK MUM FOR THE FLASHLIGHT. Ask WHAT CAN I DO? for local actions or WHY IS THE CAVE DARK? for a clue. Show Tom the treasure to finish."
        instructions (+ rule-instructions "

You are in Pirates, a pretend pirate adventure in a living room. Lily and Tom
need a safe light to look under the table for treasure. Only the flashlight
and lantern can be switched on. Matches stay in the drawer.
(talk-to ?person) talks to Tom or Mum. (warn ?tom) warns Tom about the matches.
(ask-for ?mum ?light) asks nearby Mum for a flashlight or lantern.
(switch-on ?light) or (switch-off ?light) operates a reachable safe light.
(open ?chest) opens the chest when the player can see under the table.
(show ?treasure ?tom) shows the carried treasure to Tom on the ship.
Tests: (lit ?light), (open? ?chest)."))

  (defn __init__ [self]
    (.__init__ (super) "deck" (| {"tom" "deck" "mum" "kitchen" "matches" "kitchen" "map" "deck"
                                 "flashlight" "cupboard" "lantern" "cupboard" "chest" "cave" "treasure" "chest"}
                                ship.positions))
    (setv self.on #{} self.warned False self.chest-open False))

  (defn fork [self]
    (setv trial (.fork (super)) trial.on (.copy self.on))
    trial)

  (defn start-episode [self name]
    (.start-episode (super) name)
    (when (and self.linked (= name "harbor-race"))
      (setv self.episode (self.episode._replace :goal
        "Get a boat to the finish pillow. A narrow boat can slip through the harbor gate. A wider boat needs the charted route around the reef."))))

  (defn cave-lit? [self]
    (any (gfor light self.on (or (self.carried? light) (= (.get self.positions light) "cave")))))

  (defn activities [self]
    (+ (.activities (super))
      (if (self.here? "tom")
        (+ (if (self.did? "talk-to" "tom") [] ["Talk to Tom."])
           (if self.warned [] ["Warn Tom."])) [])
      (if (self.here? "mum")
        (lfor light lights :if (= (get self.positions light) "cupboard")
          (+ "Ask Mum for " (self.name light) ".")) [])
      (lfor light lights :if (and (self.accessible? light) (not (in light self.on)))
        (self.command "turn on" light))
      (if (and (self.accessible? "chest") (not self.chest-open)) ["Open the chest."] [])
      (if (self.here? "treasure") ["Take the treasure."] [])))

  (defn finish-command [self]
    (setv light (next (gfor light lights :if (self.carried? light) light) None))
    (cond
      (self.carried? "treasure")
        (if (= self.location "deck") "Show the treasure to Tom." (self.go-toward "deck"))
      (and (not (self.cave-lit?)) (not light))
        (do
          (setv available (next (gfor light lights :if (in (get self.positions light) self.exits) light) None))
          (if available (self.retrieve available)
            (if (= self.location "kitchen") "Ask Mum for the flashlight." (self.go-toward "kitchen"))))
      (not (self.cave-lit?)) (self.command "turn on" light)
      (not self.chest-open) (if (= self.location "cave") "Open the chest." (self.go-toward "cave"))
      True (self.retrieve "treasure")))

  (defn questions [self]
    (+ (.questions (super)) ["Is the cave lit?" "What is in the chest?"]
      (if self.chest-open ["What did I find in the chest?"] [])
      (if self.warned ["Why did I warn Tom?"] [])
      (if (in "docked-turtle" self.story) ["How did the turtle get to the harbor?"] [])))

  (defn query [self command]
    (cond
      (in command #("is the cave lit" "why is the cave dark" "can i see in the cave"))
        (if (self.cave-lit?) "Yes. A safe light is on and can shine under the table."
          "It's dark under the table. You need to bring an electric light and switch it on.")
      (in command #("what is in the chest" "what does the chest contain"))
        (cond
          (not self.chest-open) "The lid is still on. You'll need to open it to find out."
          (or (self.did? "take" "treasure") (not (= (get self.positions "treasure") "cave")))
            "The chest is empty. You already took the paper coins."
          True "There are three paper coins in the shoebox.")
      (= command "what did i find in the chest")
        (if self.chest-open "You found three paper coins with crayon stars on them."
          "You haven't opened the chest yet.")
      (= command "why did i warn tom")
        (.get self.story "warned-tom" "You haven't warned Tom yet.")
      (= command "how did the turtle get to the harbor")
        (.get self.story "docked-turtle" "The turtle hasn't reached the harbor yet.")))

  (defn before-travel [self place]
    (when (and (= place "cave") (not (self.cave-lit?)))
      (raise (RuleError "It's too dark to search the cave. Bring a safe light and turn it on."))))

  (defn scene-detail [self]
    (cond
      (and (= self.location "cave") (not (self.cave-lit?)))
        "It's dark under the table. The opening back to the ship is the bright patch ahead."
      (and self.linked (= self.premise "harbor-race") (= self.location "deck"))
        (if self.ending "The race is over. Tom is still on the sofa ship."
          "Tom waves you over to the sofa ship. “The finish line's at the far pillow. What have we got that can reach it?”")
      True (.scene-detail (super))))

  (defn accessible? [self item]
    (and (.accessible? (super) item)
         (or (self.carried? item) (!= self.location "cave") (self.cave-lit?)
             (= item self.location))))

  (defn here? [self item]
    (and (.here? (super) item)
         (or (!= self.location "cave") (self.cave-lit?) (= item self.location))))

  (defn description [self item]
    (cond
      (= item "chest") (if self.chest-open "The shoebox lid is off." (.description (super) item))
      (and (= item "treasure") (in "left-coin-cache" self.story))
        "Two paper coins with crayon stars. The third is tucked in the blanket tunnel."
      (in item lights) (+ (.description (super) item) (if (in item self.on) " It's on." " It's off."))
      True (.description (super) item)))

  (defn model-state [self]
    (+ "Lights switched on: " (if self.on (.join ", " (sorted self.on)) "none")
       ". The chest is " (if self.chest-open "open." "closed.")))

  (defn scene-test [self predicate item]
    (if (= predicate "lit") (in item self.on) (and (= item "chest") self.chest-open)))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "talk-to")
        (cond
          (= item "tom") (self.tell
            (if self.warned
              "Tom pats the sofa cushion. “I'll guard the ship while you fetch a safe light.”"
              "Tom squints under the table. “We need a light. What about the matches in the kitchen?”"))
          (= item "mum") (self.tell "“We need a light for our cave,” you tell Mum. “Ask me for the flashlight or lantern,” she says.")
          True (raise (RuleError "Tom and Mum can talk with you.")))
      (= verb "warn")
        (do
          (when (!= item "tom") (raise (RuleError "Tom is the one who suggested the matches.")))
          (setv self.warned True)
          (self.note "warned-tom" "A match could catch the tablecloth, so you warned Tom and asked for a safe light instead.")
          (self.tell "“A flame could catch the tablecloth,” you tell Tom. His hand drops from the ship's rail. “Let's ask Mum for a light.”"))
      (= verb "ask-for")
        (do
          (when (not (and (= item "mum") (in target lights)))
            (raise (RuleError "You can ask Mum for the flashlight or lantern.")))
          (when (!= (.get self.positions target) "cupboard")
            (raise (RuleError (+ "Mum already gave you " (self.name target) "."))))
          (setv (get self.positions target) "pack")
          (self.tell (+ "“Here,” says Mum. She takes " (self.name target) " out of the cupboard and hands it to you.")))
      (in verb #("switch-on" "switch-off"))
        (do
          (when (not (in item lights)) (raise (RuleError "The matches stay in the drawer. Use a flashlight or a lantern.")))
          (setv on (= verb "switch-on"))
          (when (= (in item self.on) on) (raise (RuleError (if on "It's already on." "It's already off."))))
          (if on (.add self.on item) (.discard self.on item))
          (when on (self.note (+ item "-lit") (+ (.capitalize (self.name item)) " gave you a light for exploring under the table.")))
          (self.tell (if on (+ "Click. " (.capitalize (self.name item)) " lights up.") "The light goes out.")))
      (= verb "open")
        (do
          (when (!= item "chest") (raise (RuleError "The shoebox chest is the thing to open.")))
          (when self.chest-open (raise (RuleError "The chest is already open.")))
          (setv self.chest-open True (get self.positions "treasure") "cave")
          (self.note "opened-treasure" "The light let you see the shoebox, and opening it uncovered the paper coins.")
          (self.tell "The lid slides up. Three paper coins gleam in the light."))
      (= verb "show")
        (do
          (when (not (and (= item "treasure") (= target "tom")))
            (raise (RuleError "Show the treasure to Tom on the ship.")))
          (self.require-access target)
          (when self.episode (raise (RuleError self.episode.goal)))
          (when (not (self.carried? item)) (raise (RuleError "Bring the treasure back to the ship first.")))
          (cond
            (in "left-coin-cache" self.story)
              (do (setv self.ending "next-explorer")
                  (self.tell "“Two for us,” says Tom, counting the coins. You point to the tunnel. “And one for the next explorer.”"))
            (in "docked-turtle" self.story)
              (do (setv self.ending "treasure-and-turtle")
                  (self.tell "You tip the coins onto the sofa. Tom sails one over to the pillow berth. “Treasure for our new crew member.”"))
            True (do (setv self.ending "treasure-found")
                     (self.tell "“Gold!” Tom cries. You tip the paper coins onto the cushion, and he slides one back to you: “That's the explorer's share.”"))))
      True (.scene-action (super) verb item target))))
