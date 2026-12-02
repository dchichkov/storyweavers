"A Ticket at the Boat Store, a playable Alderbank story."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-afternoon"
      brush (village.fact "brook-cycle-shed-bench-bay-bench-brush")
      bench-key (village.fact "brook-cycle-shed-kit-bench-key")
      store (village.fact "alder-boat-store")
      rail (village.fact "alder-boat-store-ticket-rail")
      clip (village.fact "alder-boat-store-ticket-rail-spring-clip")
      gate (village.fact "alder-boat-store-slip-gate")
      pin (village.fact "alder-boat-store-slip-gate-gate-pin")
      rack (village.fact "alder-boat-store-dry-rack")
      peg (village.fact "alder-boat-store-dry-rack-rack-peg")
      porch (village.fact "alder-boat-store-boat-porch")
      bench (village.one brush.id "kept-at")
      shed (village.one bench-key.id "kept-at")
      brook (village.one shed.id "street")
      wren (village.one store.id "street")
      nora (village.fact "nora-vale")
      kit (village.fact "kit-vale")
      fixtures [brush bench-key clip pin peg]
      rooms [brook wren shed bench store rail gate rack porch]
      room-ids (set (gfor room rooms room.id))
      ticket "kit-claim-ticket"
      label "wax-paper-label"
      cloth "nora-handkerchief"
      kit-pocket "kit-button-pocket"
      nora-folder "nora-paper-folder"
      stripe "red stripe"
      fold "folded corner")

(assert (in nora.id (kit.targets "parent")))
(assert (= (brush.one "owner") (bench-key.one "owner") (bench.one "building") shed.id))
(for [[fixture room] [[clip rail] [pin gate] [peg rack]]]
  (assert (= (fixture.one "owner") (room.one "building") store.id))
  (assert (= (get (village.initial-placement fixture.id) 0) room.id)))
(assert (= (get porch.fields "access") (get gate.fields "access") "public"))
(assert (= (get rail.fields "access") (get rack.fields "access") "staff"))

(defn room-entity [room]
  (setv address (.get room.fields "address")
        detail
        (cond
          (= room.id brook.id)
            (+ "Outside " shed.name ", Nora turns her bicycle so the wind will stop making the bell chatter. "
               "A scrap of wet leaf sticks to the front mudguard.")
          (= room.id wren.id)
            (+ "Leaves scrape along " wren.name " in little races. A painted oar hangs above the door at "
               (get store.fields "address") ". The shorter path beside it goes down to the water.")
          (= room.id gate.id)
            (+ "The " (gate.attribute "ground" context) " path reaches " gate.name
               ". The gate jumps a little in its frame, and its pin makes a dry tap each time.")
          (= room.id porch.id)
            (+ porch.name " is open to the lane. A sheet of rain has already passed over the water, "
               "and the loose end of the rain chain ticks against its post.")
          True (+ "You are at " room.name ".")))
  (Entity "room" room.name (if address #((.lower address)) #()) detail))

(defn fixture-entity [item]
  (Entity "feature" item.name (if (= item.id pin.id) #("pin" "gate pin") #())
          (+ item.name " is made of " (item.attribute "base" context) ".")))

(defclass BoatStoreTicket [Adventure]
  (setv title "A Ticket at the Boat Store"
        classic-goal "Find Kit's claim ticket and work out how to get it back safely before the next shower."
        classic-finish "The claim ticket is safely tucked away."
        help "Ask Nora where Kit went. Follow him to the boat porch and ask what he lost. WHAT CAN I DO? lists choices where you are."
        entities
        (| (dfor room rooms room.id (room-entity room))
           (dfor item fixtures item.id (fixture-entity item))
           {nora.id (Entity "person" nora.name #("nora")
                           "Nora is holding the bicycle between her knees while she straightens a twisted handlebar strap.")
            kit.id (Entity "person" kit.name #("kit")
                          (+ "Kit has zipped his " (kit.attribute "coat" context)
                             " coat all the way up. His bare thumb keeps finding the empty loop where a pocket button used to be."))
            ticket (Entity "item" "the claim ticket" #("ticket" "claim ticket")
                           (+ "There is a faint red line across the " fold
                              " and a pencilled nine with a long tail. The corner wants to unroll."))
            label (Entity "item" "the paper label" #("label" "paper label" "wax label")
                          "There is a bright red stripe across one fold. On the other side it says FLOOR WAX in thin blue capitals.")
            cloth (Entity "item" "Nora's handkerchief" #("cloth" "handkerchief")
                          "The cotton is worn so thin in the middle that you can see the shadow of your fingers through it.")})
        exits (dfor room rooms room.id
                  (tuple (gfor next (village.adjacent room.id) :if (in next room-ids) next)))
        episodes {"story" (Episode title brook.id (. (get entities brook.id) detail) classic-goal
                            {"button-pocket" #("button-pocket" "") "kept-flat" #("kept-flat" "")})}
        actions {"ask-directions" 1 "ask-cloth" 1 "ask-loss" 1 "ask-label" 1
                 "search-ticket" 1 "look-under-pin" 1 "confirm-ticket" 1 "blot-ticket" 1
                 "ask-nora-help" 1 "give-ticket" 1}
        predicates {}
        seed-rules #("(rule (ask ?person where kit went) (ask-directions ?person))"
                     "(rule (ask ?person for a cloth) (ask-cloth ?person))"
                     "(rule (ask ?person what he lost) (ask-loss ?person))"
                     "(rule (ask ?person about the label) (ask-label ?person))"
                     "(rule (search ?place) (search-ticket ?place))"
                     "(rule (look under ?fixture) (look-under-pin ?fixture))"
                     "(rule (ask ?person if the ticket is his) (confirm-ticket ?person))"
                     "(rule (blot the ticket with ?cloth) (blot-ticket ?cloth))"
                     "(rule (ask ?person if nora can hold the ticket) (ask-nora-help ?person))"
                     "(rule (give the ticket to ?person) (give-ticket ?person))"))

  (defn __init__ [self]
    (.__init__ (super) brook.id
      (| (dfor item fixtures item.id (get (village.initial-placement item.id) 0))
         {nora.id brook.id kit.id porch.id cloth "with-nora"}))
    (setv self.dry-ticket False self.damp-cloth False))

  (defn scene-detail [self]
    (setv description (.scene-detail (super)))
    (if (and (= self.location porch.id) (not self.ending))
      (+ description " Kit flattens his pockets one by one, then starts over.")
      description))

  (defn before-travel [self destination]
    (when (= (.get (. (village.fact destination) fields) "access") "staff")
      (raise (RuleError (+ (self.name destination) " is for staff. Try the public porch instead.")))))

  (defn ask-directions [self person]
    (when (!= person nora.id)
      (raise (RuleError "Ask Nora at the cycle shed. She saw where Kit went.")))
    (self.tell "“Did Kit come this way?” you ask. Nora looks up from the handlebar strap.")
    (self.tell (+ "“He tipped out both pockets in " bench.name ". The mechanic pointed him past the brush on the "
                  (get (village.initial-placement brush.id) 1) " and the "
                  (bench-key.attribute "base" context) " key on its " (get (village.initial-placement bench-key.id) 1)
                  ", but there was only a bus receipt.” Nora looks down the lane. “He went back to the boat porch at "
                  (get store.fields "address") ". He wants to collect his boat himself this time. See how he's doing before you offer to take over.”")))

  (defn ask-cloth [self person]
    (when (!= person nora.id) (raise (RuleError "Nora is the one with the handkerchief.")))
    (when (!= (get self.positions cloth) "with-nora")
      (raise (RuleError "Nora has already lent you her handkerchief.")))
    (setv (get self.positions cloth) "pack")
    (self.note "borrowed-cloth" "Nora lent you a clean cotton handkerchief.")
    (self.tell "“Have you got a cloth I could use?” you ask. Nora pulls a thin cotton handkerchief from her sleeve and gives it a shake. “Here. If you find a wet bit of paper, lay it down flat and press. It tears if you wipe at it.”"))

  (defn talk-to-kit [self verb person]
    (when (!= person kit.id) (raise (RuleError "Kit is the one looking for his claim ticket.")))
    (cond
      (= verb "ask-loss")
      (do
        (self.note "heard-loss" "Kit described the fold in his ticket and named the slip gate.")
        (self.tell "“What are you looking for?” you ask. Kit keeps one hand in the pocket he has already checked.")
        (self.tell "“My claim ticket. I can carry my own boat now. I spent all morning putting the sail back on, and the woman at the counter said I could come and get it myself. Then I stopped at the slip gate to watch a duck. I think that's where the ticket went.”")
        (self.tell "He runs his nail back and forth along the seam of his coat. “I folded one corner so I could feel it through the lining. Mum would have put it in her bag straight away.”"))
      (= verb "ask-label")
      (do
        (when (not (self.carried? label))
          (raise (RuleError "Bring the paper label so Kit can look at it.")))
        (self.tell "“This has a red stripe and a fold. Could it be yours?” You hold the paper label by its dry edge.")
        (self.tell "Kit shakes his head. “That's printed. I did mine with the shortest pencil in the kitchen. The stripe goes right over the fold. Where I stood, the gate pin kept tapping the post. Maybe something blew into that corner.”")
        (self.note "ruled-out-label" "Kit distinguished the printed label from his pencilled claim ticket."))
      (= verb "confirm-ticket")
      (do
        (when (not (self.carried? ticket))
          (raise (RuleError "Bring the claim ticket so Kit can see it.")))
        (self.tell "“Is this the one?” you ask. You turn the card over, leaving just the fold where Kit can see it.")
        (self.tell (+ "“A " stripe " should go through there. And a nine, with the tail down here.” "
                      "He traces a shape in the air, then looks down when you turn the card. "
                      "“That's mine. I put the nine there because there were nine knots before I got the sail right.”"))
        (self.note "ticket-identified" "Kit recognized the fold, the pencilled stripe, and his handwritten nine."))
      (= verb "ask-nora-help")
      (do
        (when (not (in "ticket-identified" self.story))
          (raise (RuleError "Let Kit see whether the ticket is his first.")))
        (self.tell "“Would you like Nora to hold it while it's still so windy?” you ask.")
        (self.tell "Kit looks towards the oar over the door. “Would she let me do the asking when we come back? I want to tell the woman I got the sail right.” After a moment he adds, “She can keep the paper if she lets me do that.”")
        (self.note "kit-asked-nora" "Kit asked Nora to keep the ticket until he can take it to the counter himself."))))

  (defn search-gate [self place]
    (when (!= place gate.id) (raise (RuleError "Search the place Kit named by the water.")))
    (when (not (in "heard-loss" self.story))
      (raise (RuleError "Find out what Kit lost before you search the path.")))
    (when (in "searched-gate" self.story)
      (raise (RuleError "You've searched the open path. You can still look under the gate pin.")))
    (setv (get self.positions label) gate.id)
    (self.note "searched-gate" "You found a folded paper label on the path and noticed paper under the gate pin.")
    (self.tell "A scrap of card lies face down in a seam between two stones. Its folded corner carries a bright stripe. Over at the gate, something pale flicks out below the pin, then disappears again when the gate falls back against its post."))

  (defn look-under-pin [self fixture]
    (when (!= fixture pin.id) (raise (RuleError "Look under the pin at the slip gate.")))
    (when (not (in "searched-gate" self.story))
      (raise (RuleError "Search the path first. From here the shadows under the gate all look alike.")))
    (when (in "found-ticket" self.story)
      (raise (RuleError "You've already uncovered the damp card under the pin.")))
    ;; The gate and pin stay in place. Parting the leaves uncovers the loose card.
    (setv (get self.positions ticket) gate.id)
    (self.note "found-ticket" "You uncovered a damp claim ticket in the leaves under the gate pin.")
    (self.tell (+ "You crouch on the path side of the gate and part the leaves below the "
                  (pin.attribute "base" context) " pin. A second piece of paper clings to a wet leaf. "
                  "Its fold is soft, but a pencil mark crosses it and there is a crooked nine underneath. "
                  "You leave the gate as it was. The card is loose now.")))

  (defn blot-ticket [self tool]
    (when (not (and (= tool cloth) (self.carried? cloth) (self.carried? ticket)))
      (raise (RuleError "Bring both the ticket and Nora's handkerchief.")))
    (when (!= self.location porch.id)
      (raise (RuleError "Bring the card to the flat counter on the boat porch.")))
    (when self.dry-ticket (raise (RuleError "The ticket is already dry enough to put away.")))
    (setv self.dry-ticket True self.damp-cloth True)
    (self.note "blotted-ticket" "You pressed the ticket dry with Nora's handkerchief at the boat porch.")
    (self.tell "Kit holds the corners of the handkerchief down as you press the damp card between its folds. When you lift the cloth, the pencilled nine is still there and the corner has stopped curling. Kit lets out the breath he was holding."))

  (defn give-ticket [self person]
    (when (not (self.carried? ticket))
      (raise (RuleError "Pick up the claim ticket first.")))
    (when (not (in "ticket-identified" self.story))
      (raise (RuleError "Check whether the ticket is Kit's first.")))
    (cond
      (= person kit.id)
      (do
        (when (not self.dry-ticket)
          (raise (RuleError "Kit's coat pocket is crumpled. He asks if you can blot the ticket with a cloth first.")))
        (setv (get self.positions ticket) kit-pocket self.ending "button-pocket")
        (self.note self.ending "You dried the ticket and gave it to Kit for his collection.")
        (self.tell "You give Kit the dry card. He puts it into the inside pocket and works its good button through the hole. For a moment his hand stays there, flat over the pocket.")
        (self.tell "“I can tell her about the last knot,” he says. He goes back to watching the painted oar, now with his shoulders down."))
      (= person nora.id)
      (do
        (when (not (in "kit-asked-nora" self.story))
          (raise (RuleError "Nora says, “Check what Kit wants first. He was going to collect it himself.”")))
        (setv (get self.positions ticket) nora-folder self.ending "kept-flat")
        (self.note self.ending "At Kit's request, Nora kept the ticket flat in her folder until collection.")
        (self.tell "You tell Nora what Kit asked. She puts a foot on the bicycle pedal to hold it still and opens the paper folder from her bag. You lay the ticket on the dry inner leaf, and she closes the folder over it.")
        (self.tell "“I'll keep it flat till the shower's over. He gets to do the talking at the counter,” she says. She holds the folder inside her coat and turns the bicycle back towards the boat store."))
      True (raise (RuleError "The ticket should go to Kit, or to Nora if he asks.")))
    (setv self.resolution self.ending))

  (defn scene-action [self verb subject target]
    (self.require-access subject)
    (cond
      (= verb "ask-directions") (self.ask-directions subject)
      (= verb "ask-cloth") (self.ask-cloth subject)
      (in verb #("ask-loss" "ask-label" "confirm-ticket" "ask-nora-help")) (self.talk-to-kit verb subject)
      (= verb "search-ticket") (self.search-gate subject)
      (= verb "look-under-pin") (self.look-under-pin subject)
      (= verb "blot-ticket") (self.blot-ticket subject)
      (= verb "give-ticket") (self.give-ticket subject)
      True (.scene-action (super) verb subject target)))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (self.did? "ask-directions" nora.id))
        (or (self.go-toward brook.id) "Ask Nora where Kit went.")
      (and (= goal "button-pocket") (not (self.carried? cloth)))
        (or (self.go-toward brook.id) "Ask Nora for a cloth.")
      (not (in "heard-loss" self.story))
        (or (self.go-toward porch.id) "Ask Kit what he lost.")
      (not (in "searched-gate" self.story))
        (or (self.go-toward gate.id) "Search the slip gate.")
      (and (= goal "button-pocket") (not (in "ruled-out-label" self.story)))
        (if (self.carried? label) (or (self.go-toward porch.id) "Ask Kit about the label.")
          (self.retrieve label))
      (not (in "found-ticket" self.story))
        (or (self.go-toward gate.id) "Look under the gate pin.")
      (not (self.carried? ticket)) (self.retrieve ticket)
      (not (in "ticket-identified" self.story))
        (or (self.go-toward porch.id) "Ask Kit if the ticket is his.")
      (= goal "button-pocket")
        (or (self.go-toward porch.id) (if self.dry-ticket "Give the ticket to Kit." "Blot the ticket with the cloth."))
      (not (in "kit-asked-nora" self.story))
        (or (self.go-toward porch.id) "Ask Kit if Nora can hold the ticket.")
      True (or (self.go-toward brook.id) "Give the ticket to Nora.")))

  (defn questions [self]
    (+ (.questions (super)) (if (in "found-ticket" self.story) ["Who has the ticket?" "Is the ticket dry?"] [])))

  (defn activities [self]
    (cond
      (= self.location brook.id)
        (+ ["Ask Nora where Kit went."]
           (if (= (.get self.positions cloth) "with-nora") ["Ask Nora for a cloth."] [])
           (if (and (self.carried? ticket) (in "kit-asked-nora" self.story)) ["Give the ticket to Nora."] []))
      (= self.location porch.id)
        (+ (if (in "heard-loss" self.story) [] ["Ask Kit what he lost."])
           (if (and (self.carried? label) (not (in "ruled-out-label" self.story))) ["Ask Kit about the label."] [])
           (if (self.carried? ticket)
             (+ (if (in "ticket-identified" self.story)
                  (if (in "kit-asked-nora" self.story) [] ["Ask Kit if Nora can hold the ticket."])
                  ["Ask Kit if the ticket is his."])
                (if self.dry-ticket
                  (if (in "ticket-identified" self.story) ["Give the ticket to Kit."] [])
                  (if (self.carried? cloth) ["Blot the ticket with the cloth."] [])))
             []))
      (= self.location gate.id)
        (+ (cond
             (not (in "heard-loss" self.story)) []
             (not (in "searched-gate" self.story)) ["Search the slip gate."]
             (not (in "found-ticket" self.story)) ["Look under the gate pin."]
             True [])
           (lfor item [label ticket] :if (self.here? item) (self.command "take" item)))
      True []))

  (defn query [self command]
    (setv position (.get self.positions ticket))
    (cond
      (in command #("where is the ticket" "where is the claim ticket" "who has the ticket" "who has the claim ticket"))
      (cond
        (= position "pack") "You're carrying the claim ticket."
        (= position kit-pocket) (+ kit.name " has the claim ticket in his button pocket.")
        (= position nora-folder) (+ nora.name " has the claim ticket in her paper folder.")
        position (+ "The claim ticket is at " (self.name position) ".")
        True "You haven't found the claim ticket yet.")
      (in command #("is the ticket dry" "is the claim ticket dry"))
      (cond
        (not position) "You haven't found the claim ticket yet."
        self.dry-ticket "The claim ticket was pressed dry before it went away."
        (= position nora-folder) "The claim ticket is still damp. Nora is keeping it flat in her folder."
        True "The claim ticket is damp where it lay in the leaves.")
      (in command #("is the cloth dry" "is the handkerchief dry"))
      (cond
        (not (self.carried? cloth)) "You don't have Nora's handkerchief."
        self.damp-cloth "The handkerchief is damp where it took up the water from the ticket."
        True "Nora's handkerchief is dry.")
      (= command "which parts of the boat store are for staff")
      (if (in porch.id self.visited)
        (+ (.join " and " (gfor place (village.linked store.id "places")
                                :if (= (.get place.fields "access") "staff") place.name))
           " are for staff. The notice by the door shows a "
           (clip.attribute "base" context) " spring clip on the ticket rail and a "
           (peg.attribute "base" context) " peg at the dry rack.")
        "Ask about it from the boat porch."))))

(defn verify [ending]
  (setv session (AdventureSession (BoatStoreTicket)))
  (defn turn [command expected [show True]]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (when show (print (+ "> " command "\n" reply "\n"))))
  (turn "Ask Nora where Kit went." (get store.fields "address"))
  (when (= ending "button-pocket")
    (turn "Ask Nora for a cloth." "gives it a shake")
    (assert (session.world.carried? cloth)))
  (turn (+ "Go to " wren.name ".") (get store.fields "address"))
  (turn (+ "Go to " (get store.fields "address") ".") "for staff" False)
  (turn "Where is the claim ticket?" "haven't found" False)
  (turn "Go to the boat porch." porch.name)
  (turn "Which parts of the boat store are for staff?" (+ rail.name " and " rack.name))
  (turn "Ask Kit what he lost." "folded one corner")
  (turn "What can I do?" "Go to Wren Lane" False)
  (turn (+ "Go to " wren.name ".") "painted oar")
  (turn "Go to the slip gate." gate.name)
  (turn "Look under the gate pin." "Search the path first" False)
  (turn "Search the slip gate." "bright stripe")
  (assert (and (= (get session.world.positions label) gate.id) (not (in ticket session.world.positions))))
  (turn "Examine the paper label." "FLOOR WAX")
  (when (= ending "kept-flat")
    (turn "Take the label." "pick up")
    (turn (+ "Go to " wren.name ".") "painted oar")
    (turn "Go to the boat porch." porch.name)
    (turn "Ask Kit about the label." "shortest pencil")
    (turn (+ "Go to " wren.name ".") "painted oar")
    (turn "Go to the slip gate." gate.name))
  (turn "Look under the gate pin." (pin.attribute "base" context))
  (assert (= (get session.world.positions ticket) gate.id))
  (turn "Where is the ticket?" gate.name)
  (turn "Take the ticket." "pick up")
  (turn "Is the ticket dry?" "damp")
  (turn (+ "Go to " wren.name ".") "painted oar")
  (turn "Go to the boat porch." porch.name)
  (turn "Give the ticket to Kit." "Check whether" False)
  (turn "Ask Kit if the ticket is his." "nine knots")
  (turn "Give the ticket to Kit." "blot the ticket" False)
  (assert (and (session.world.carried? ticket) (not session.world.ending)))
  (if (= ending "button-pocket")
    (do
      (turn "Blot the ticket with the cloth." "stopped curling")
      (turn "Is the ticket dry?" "pressed dry")
      (turn "Is the handkerchief dry?" "took up the water")
      (turn "Give the ticket to Kit." "good button")
      (assert (and (= (get session.world.positions ticket) kit-pocket) session.world.dry-ticket))
      (turn "Who has the ticket?" "Kit Vale has the claim ticket in his button pocket.")
      (turn "What solved the problem?" "dried the ticket"))
    (do
      (turn (+ "Go to " wren.name ".") "painted oar" False)
      (turn (+ "Go to " brook.name ".") shed.name False)
      (turn "Give the ticket to Nora." "Check what Kit wants first" False)
      (assert (and (session.world.carried? ticket) (not session.world.ending)))
      (turn (+ "Go to " wren.name ".") "painted oar" False)
      (turn "Go to the boat porch." porch.name False)
      (turn "Ask Kit if Nora can hold the ticket." "lets me do that")
      (turn (+ "Go to " wren.name ".") "painted oar")
      (turn (+ "Go to " brook.name ".") shed.name)
      (turn "Give the ticket to Nora." "opens the paper folder")
      (assert (and (= (get session.world.positions ticket) nora-folder) (not session.world.dry-ticket)))
      (turn "Who has the ticket?" "Nora Vale has the claim ticket in her paper folder.")
      (turn "Is the ticket dry?" "still damp")
      (turn "What solved the problem?" "kept the ticket flat")))
  (assert (= session.world.ending ending))
  (for [item fixtures]
    (assert (= (get session.world.positions item.id) (get (village.initial-placement item.id) 0))))
  (print (+ "Checkpoint 005 passed with " ending ".")))

(when (= __name__ "__main__")
  (setv args (cut sys.argv 1 None))
  (cond
    (= args ["--play"]) (play (AdventureSession (BoatStoreTicket)) False)
    (= args ["--kit"]) (verify "button-pocket")
    (= args ["--nora"]) (verify "kept-flat")
    True (do (verify "button-pocket") (verify "kept-flat"))))
