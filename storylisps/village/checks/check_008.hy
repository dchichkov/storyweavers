"Hay Before Dark, a village adventure about keeping a small promise."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "spring-dusk"
      court-marker (village.fact "wren-weigh-house-mill-court-location-marker")
      weigh-board (village.fact "wren-weigh-house-kit-inventory-board")
      bridge (village.fact "brook-footbridge")
      waymark (village.fact "brook-footbridge-waymark")
      key (village.fact "alderbank-garden-shed-bench-key")
      bed-marker (village.fact "bed-three-marker")
      window-marker (village.fact "tool-window-marker")
      clip (village.fact "alderbank-notice-board-clip")
      juniper (village.fact "alderbank-juniper")
      basket (village.fact "alderbank-juniper-hay-basket")
      brook (village.one bridge.id "street")
      home (village.one juniper.id "home")
      wren (village.one home.id "street")
      nora (village.one juniper.id "owner")
      kit (village.fact "kit-vale")
      window (village.one window-marker.id "kept-at")
      garden (village.one bed-marker.id "kept-at")
      shed (village.one key.id "kept-at")
      close (village.one shed.id "street")
      notice (village.one clip.id "kept-at")
      hall (village.one notice.id "building")
      weigh (village.one weigh-board.id "kept-at")
      court (village.one court-marker.id "kept-at")
      salim (village.fact "salim-dari")
      food (juniper.attribute "food" context)
      portion "junipers-portion"
      shelter (next (gfor [id facets] (.items window.slots)
                     :if (and (= (.get facets "access") "keeper")
                              (= (.get facets "cover") "full"))
                     id))
      fixtures [court-marker weigh-board waymark key bed-marker window-marker clip]
      rooms [bridge brook wren home close shed window garden notice hall weigh court]
      facts-by-room (dfor room rooms room.id room))

(assert (= (juniper.targets "equipment") #(basket.id)))
(assert (= (basket.one "used-with") juniper.id))
(assert (= (basket.one "owner") nora.id))
(assert (= (get (village.initial-placement basket.id) 0) home.id))
(assert (= (get juniper.fields "species") "rabbit"))
(assert (basket.allowed? "lend" nora.id))
(assert (not (.get waymark.fields "portable")))
(assert (= (get window-marker.fields "use") "mark"))

(defn caption [record kind detail [aliases #()]]
  (Entity kind record.name aliases detail))

(defclass HayBeforeDark [Adventure]
  (setv title "Hay Before Dark"
        classic-goal "Collect Juniper's hay and arrange for it to reach Nora before the evening gets away from her."
        classic-finish "You made sure Juniper's hay would reach home."
        help "Ask Kit what happened. At 4 Wren Lane, ask Nora about Juniper. Then find Salim at the tool window."
        entities
        (| {bridge.id (caption bridge "room"
               (+ "Dusk gathers over the little bridge. The " (bridge.attribute "ground" context)
                  " decking keeps a dark print where each of your shoes lands. Kit stands by the waymark, shielding something in both hands. "
                  "When he straightens you see two damp strands. The rest of Juniper's hay slid through the holes in the bag."))
            brook.id (caption brook "room"
               (+ "You step down to " brook.name ". Water runs in the gutter, inching bits of leaf toward the brook."))
            wren.id (caption wren "room"
               (+ "The front curtains on " wren.name " are warm squares in the dusk. At "
                  (get home.fields "address") ", Nora has left the outside light on."))
            home.id (caption home "room"
               (+ "On the doorstep of " (get home.fields "address")
                  ", a half-finished shopping list flutters under Nora's thumb. Behind the threshold Juniper rustles in a nest of paper. "
                  "Nora holds the door with her heel, leaving you room under the eaves."))
            close.id (caption close "room"
               (+ "You cross " close.name ". Rain sifts past the hedge. The tool window is still lit."))
            shed.id (caption shed "room" "The garden shed door is for staff. The light comes from Salim's window."
                            #("garden shed"))
            window.id (caption window "room"
               "You smell dry soil and a little grease from the trowels. The window shelter sits out of the rain. Salim is wrapping up a tool loan."
               #("tool window"))
            garden.id (caption garden "room" "Garden Bed Three has a marker and a soft muddy border." #("bed three"))
            notice.id (caption notice "room" "The spare clip is at the notice board in case the wind picks up." #("notice board"))
            hall.id (caption hall "room" "You are outside Alderbank Hall.")
            weigh.id (caption weigh "room" "The weigh house board is hung where its steward can see it.")
            court.id (caption court "room" "The court marker stands on the staff side of the weigh house.")
            kit.id (caption kit "person"
               (+ "Kit's " (kit.attribute "coat" context)
                  " coat is wet at the cuffs. He keeps rubbing the same spot with his thumb.") #("kit"))
            nora.id (caption nora "person"
               (+ "Nora wears a " (nora.attribute "coat" context) " coat, buttoned the wrong way in her hurry.") #("nora"))
            salim.id (caption salim "person" "Salim wipes the counter in patient circles as the last daylight goes." #("salim"))
            juniper.id (caption juniper "feature"
               (+ juniper.name " is a " (get juniper.fields "species") ". A pair of ears pokes up behind Nora's shoes."))
            basket.id (caption basket "item"
               (+ "The " (basket.attribute "base" context) " basket is light and deep enough to catch the loose stems.") #("basket" "hay basket"))
            portion (Entity "feature" "Juniper's hay" #("hay") "A small bundle of dry stems for Juniper.")}
           (dfor item fixtures item.id
             (caption item "feature"
               (+ item.name " is made of " (item.attribute "base" context) ".")
               (cond (= item.id waymark.id) #("waymark")
                     (= item.id window-marker.id) #("window marker")
                     (= item.id clip.id) #("spare clip")
                     True #()))))
        exits (dfor room rooms room.id
                (tuple (gfor neighbor (village.adjacent room.id) :if (in neighbor facts-by-room) neighbor)))
        episodes {"story" (Episode title bridge.id (. (get entities bridge.id) detail) classic-goal
                            {"at-home" #("at-home" "") "kept-dry" #("kept-dry" "")})}
        actions {"ask-what-happened" 1 "ask-about-juniper" 1 "ask-for-hay" 1
                 "hand-basket-home" 2 "leave-basket-window" 2}
        predicates {}
        seed-rules #("(rule (ask ?person what happened) (ask-what-happened ?person))"
                     "(rule (ask ?person about juniper) (ask-about-juniper ?person))"
                     "(rule (ask ?person for hay) (ask-for-hay ?person))"
                     "(rule (give ?item to ?person) (hand-basket-home ?item ?person))"
                     "(rule (leave ?item with ?person) (leave-basket-window ?item ?person))"))

  (defn __init__ [self]
    (.__init__ (super) bridge.id
      (| {kit.id bridge.id nora.id home.id salim.id window.id juniper.id home.id
           basket.id (get (village.initial-placement basket.id) 0)}
         (dfor fixture fixtures fixture.id (get (village.initial-placement fixture.id) 0))))
    (setv self.basket-slot None))

  (defn before-travel [self destination]
    (when (or (and (= destination shed.id) (shed.allowed? "unlock" salim.id))
              (= (.get (. (get facts-by-room destination) fields) "access") "staff"))
      (raise (RuleError "That entrance is for staff. Stay on the public path."))))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (in "heard-kit" self.story)) (or (self.go-toward bridge.id) "Ask Kit what happened.")
      (not (in "loan" self.story)) (or (self.go-toward home.id) "Ask Nora about Juniper.")
      (not (self.carried? basket.id)) (self.retrieve basket.id)
      (!= (.get self.positions portion) basket.id) (or (self.go-toward window.id) "Ask Salim for hay.")
      (= goal "at-home") (or (self.go-toward home.id) "Give the basket to Nora.")
      True (or (self.go-toward window.id) "Leave the basket with Salim.")))

  (defn questions [self]
    (+ (.questions (super)) (if (in "loan" self.story) ["What is in the basket?" "Where is the basket?"] [])))

  (defn activities [self]
    (setv loaned (in "loan" self.story) full (= (.get self.positions portion) basket.id))
    (cond
      (and (self.here? kit.id) (not (in "heard-kit" self.story))) ["Ask Kit what happened."]
      (and (self.here? nora.id) (in "heard-kit" self.story) (not loaned)) ["Ask Nora about Juniper."]
      (and (self.here? basket.id) loaned) ["Take the basket."]
      (and (self.here? salim.id) (self.carried? basket.id))
        [(if full "Leave the basket with Salim." "Ask Salim for hay.")]
      (and (self.here? nora.id) (self.carried? basket.id) full) ["Give the basket to Nora."]
      True []))

  (defn take [self id]
    (when (= id basket.id)
      (self.require-access id)
      (when (not (in "loan" self.story))
        (raise (RuleError "Ask Nora before taking Juniper's basket."))))
    (.take (super) id))

  (defn finish-with-basket [self verb item keeper]
    (self.require-access keeper)
    (when (not (and (= item basket.id) (self.carried? basket.id)))
      (raise (RuleError "Have Juniper's basket in hand first.")))
    (when (!= (.get self.positions portion) basket.id)
      (raise (RuleError "The basket is still empty. Collect the hay from Salim first.")))
    (cond
      (and (= verb "hand-basket-home") (= keeper nora.id))
      (do
        (setv (get self.positions basket.id) home.id
              self.ending "at-home" self.resolution self.ending)
        (self.tell "You say, \"Here's the basket. I kept it under my coat past the hedge.\"")
        (self.tell "Nora takes it in both hands. \"Good. I can give Juniper this now and leave the list for tomorrow.\"")
        (self.tell "Across the threshold, Juniper comes close enough to sniff. The paper stops rustling for a moment.")
        (self.note self.ending "You carried the dry hay home and handed it to Nora."))
      (and (= verb "leave-basket-window") (= keeper salim.id))
      (do
        (setv (get self.positions basket.id) window.id self.basket-slot shelter
              self.ending "kept-dry" self.resolution self.ending)
        (self.tell "You ask, \"Could you leave it under cover for Nora to fetch? She's coming by after she shuts up the house.\"")
        (self.tell (+ "Salim says, \"Yes. I'll use the " shelter
                      ". When she sees the basket she'll know the hay is hers.\""))
        (self.tell "He sets it back from the sill. Rain runs off the ledge without reaching the handle.")
        (self.note self.ending "Salim stored the full basket under cover for Nora to collect."))
      True (raise (RuleError "Give it to Nora at home or leave it under cover with Salim."))))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "ask-what-happened")
      (do
        (when (!= item kit.id) (raise (RuleError "Kit saw what happened at the bridge.")))
        (self.tell "You ask, \"Why are you still out here, Kit?\"")
        (self.tell (+ "Kit opens his hands. \"I thought if I held the bag shut it would be fine. The rain came through the bottom. "
                      "I was supposed to bring " food " for Juniper, and now this is all I've got.\""))
        (self.tell (+ "You say you'll go back with him if he wants. He shakes his head. \"Will you tell Nora first? I live at "
                      (get home.fields "address") ". I'll be along after I get the paper off the bridge.\""))
        (self.note "heard-kit" "Kit asked you to tell Nora that he lost the hay."))
      (= verb "ask-about-juniper")
      (do
        (when (not (and (= item nora.id) (basket.allowed? "lend" item)))
          (raise (RuleError "Ask Nora. The basket belongs to her.")))
        (when (not (in "heard-kit" self.story))
          (raise (RuleError "Find out what happened on the bridge first.")))
        (self.tell "You say, \"Kit lost the hay on the bridge. He wanted you to know.\"")
        (self.tell (+ "Nora looks past your shoulder, down the lane. \"Well, he'll be worrying himself sick. "
                      "Thank you for telling me. Could you take Juniper's basket? Salim kept some dry " food
                      " back at the tool window.\""))
        (self.tell "She pulls the door in a little. \"If you bring it straight here, I'll give it to Juniper. If the rain gets worse, leave it with Salim under cover. I'm going along there before he shuts.\"")
        (self.note "loan" "Nora lent the basket and agreed to either handoff."))
      (= verb "ask-for-hay")
      (do
        (when (!= item salim.id) (raise (RuleError "Salim set aside Juniper's hay.")))
        (when (not (and (self.carried? basket.id) (in "loan" self.story)))
          (raise (RuleError "Bring Juniper's basket from Nora first.")))
        (when (in portion self.positions) (raise (RuleError "Juniper's portion is already in the basket.")))
        (self.tell "You ask, \"Is there still a little hay for Juniper?\"")
        (self.tell "Salim says, \"I kept it dry for Kit. I saw him trying to make a bag out of that thin paper.\" He cups the stems between his work gloves. \"Here. Lift the handle for me, will you?\"")
        (setv (get self.positions portion) basket.id)
        (self.tell "You hold the handle up while he lowers the hay into the basket. The loose ends fall inside."))
      (in verb #("hand-basket-home" "leave-basket-window"))
      (self.finish-with-basket verb item target)
      True (.scene-action (super) verb item target)))

  (defn query [self command]
    (cond
      (= command "what does juniper eat")
      (+ juniper.name "'s food is " food ".")
      (= command "who owns the basket")
      (+ (. (village.one basket.id "owner") name) " owns the basket.")
      (= command "what is in the basket")
      (if (= (.get self.positions portion) basket.id) "Juniper's dry hay is in the basket." "The basket is empty.")
      (= command "where is the basket")
      (cond (self.carried? basket.id) "You're carrying Juniper's basket."
            self.basket-slot (+ "Juniper's basket is on the " self.basket-slot " at " window.name ".")
            True (+ "Juniper's basket is at " (self.name (get self.positions basket.id)) "."))
      (= command "who will bring the hay to juniper")
      (cond (= self.ending "at-home") "Nora already has the hay at home."
            (= self.ending "kept-dry") "Salim is keeping the hay dry for Nora to collect."
            True "You haven't arranged a handoff yet."))))

(defn verify []
  (for [branch ["home" "window"]]
    (print (+ "Handoff route: " branch "\n"))
    (setv session (AdventureSession (HayBeforeDark)))
    (defn turn [command expected]
      (setv reply (session.turn command))
      (assert (in expected reply) #(command expected reply))
      (print (+ "> " command "\n" reply "\n")))
    (turn "Look." (bridge.attribute "ground" context))
    (turn "Examine the waymark." (waymark.attribute "base" context))
    (turn "Take the waymark." "carry loose items")
    (turn "Ask Kit what happened." "bring hay for Juniper")
    (turn "Go to Brook Turn." brook.name)
    (turn "Go to Wren Lane." wren.name)
    (turn (+ "Go to " (get home.fields "address") ".") (get home.fields "address"))
    (turn "Take the basket." "Ask Nora")
    (turn "What does Juniper eat?" food)
    (turn "Who owns the basket?" nora.name)
    (turn "Ask Nora about Juniper." "leave it with Salim")
    (turn "Take the basket." basket.name)
    (turn "What is in the basket?" "empty")
    (turn "Give the basket to Nora." "still empty")
    (assert (session.world.carried? basket.id))
    (turn "Go to Wren Lane." wren.name)
    (turn "Go to Alder Close." close.name)
    (turn "Go to the garden shed." "for staff")
    (turn "Go to the tool window." "Salim")
    (turn "Examine the window marker." (window-marker.attribute "base" context))
    (turn "Ask Salim for hay." "lowers the hay")
    (assert (= (get session.world.positions portion) basket.id))
    (turn "What is in the basket?" "dry hay")
    (turn "Who will bring the hay to Juniper?" "haven't arranged")
    (if (= branch "home")
      (do
        (turn "Go to Alder Close." close.name)
        (turn "Go to Wren Lane." wren.name)
        (turn (+ "Go to " (get home.fields "address") ".") (get home.fields "address"))
        (turn "Give the basket to Nora." "give Juniper this now")
        (assert (= session.world.ending "at-home"))
        (assert (= (get session.world.positions basket.id) home.id))
        (turn "Where is the basket?" (get home.fields "address"))
        (turn "Who will bring the hay to Juniper?" "already has the hay"))
      (do
        (turn "Leave the basket with Salim." "sets it back from the sill")
        (assert (= session.world.ending "kept-dry"))
        (assert (= (get session.world.positions basket.id) window.id))
        (assert (= session.world.basket-slot shelter))
        (turn "Where is the basket?" (+ "the " shelter))
        (turn "Who will bring the hay to Juniper?" "keeping the hay dry")))
    (assert (= (get session.world.positions portion) basket.id))
    (turn "What is in the basket?" "dry hay")
    (turn "What solved the problem?" (if (= branch "home") "handed it to Nora" "under cover")))
  (print "Checkpoint 008 passed both handoffs."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (play (AdventureSession (HayBeforeDark)) False)
    (verify)))
