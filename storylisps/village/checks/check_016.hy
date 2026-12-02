"The Bell at Kite Rise, a Birchfield story about making a school-run plan together."

(import sys)
(import collections [Counter])
(import random [Random])
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Beat Entity Episode])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-dusk"
      danny (village.fact "danny-bell")
      lee (village.fact "lee-bell")
      oona (village.fact "oona-bell")
      mae (village.fact "mae-cole")
      erin (village.fact "erin-cole")
      anwar (village.fact "anwar-hess")
      naji (village.fact "naji-hess")
      iona (village.fact "iona-bell")
      bell-home (village.one lee.id "home")
      cole-home (village.fact "birchfield-23-kite-rise")
      hess-home (village.fact "birchfield-25-lime-fold")
      orchard-home (village.fact "birchfield-27-orchard-bank")
      [birch kite lime orchard] (lfor home [bell-home cole-home hess-home orchard-home]
                                  (village.one home.id "street"))
      ;; The drawings and the view from the pavement belong to this episode.
      bell-card "oona-bell-card"
      route-slip "naji-route-slip"
      corner "quiet-corner"
      kite-time "08:15"
      orchard-time "08:10"
      direct "bell-plan"
      quieter "orchard-plan"
      cast [danny oona mae erin anwar naji iona]
      homes [bell-home cole-home hess-home orchard-home]
      lanes [birch kite lime orchard]
      place-ids (set (gfor record (+ homes lanes) record.id)))

(for [[parent child home] [[danny lee bell-home] [danny oona bell-home] [iona oona bell-home]
                          [mae erin cole-home] [anwar naji hess-home]]]
  (assert (in parent.id (child.targets "parent")))
  (assert (in child.id (parent.targets "child")))
  (assert (= (child.one "home") (parent.one "home") home.id))
  (assert (in child.id (home.targets "residents"))))
(assert (in oona.id (lee.targets "sibling")))
(assert (in iona.id (mae.targets "neighbor")))
(assert (in anwar.id (mae.targets "neighbor")))
(assert (= (get mae.fields "role") "barber"))
(assert (= (get anwar.fields "role") "grocer"))
(for [home homes]
  (assert (= (get home.fields "access") "family"))
  (assert (= (get home.fields "approach") "front-path")))

(defn at-person [person detail]
  (Entity "person" person.name #((.lower (get (.split person.name) 0))) detail))

(defn outside [record detail]
  (Entity "room" record.name #() detail))

(defclass BellAtKiteRise [Adventure]
  (setv title "The Bell at Kite Rise"
        classic-goal "Help Oona and Erin agree where to meet on the first school morning. They can use Oona's bell card or try the quieter Orchard Bank route."
        classic-finish "All three households know how the walk will start tomorrow."
        opening (+ "You are " lee.name ". At " bell-home.name ", the street lamp has come on while the sky still looks blue. "
                   "Oona is kneeling on the front step in her " (oona.attribute "coat" context)
                   " coat, holding a scrap of card flat with both thumbs. For weeks you've gone out of the door in the same direction. "
                   "Tomorrow she and Erin want to make the first turn their own. Danny has promised to walk behind you, "
                   "but he wants the two families to agree on one place and one time before anyone goes in for tea.")
        help (+ "Ask Danny about the walk and Oona about the bell at " bell-home.name
                ". Talk to Erin and Mae at " cole-home.name ". For a quieter route, ask Anwar and Naji at " hess-home.name
                " and check the corner outside " orchard-home.name ". WHAT CAN I DO? shows available actions.")
        entities
        {birch.id (outside birch (+ "The lamp at the bend in " birch.name " makes a clean circle on the paving. "
                                     "A pale seam in the pavement runs across it and disappears on either side."))
         kite.id (outside kite (+ "At the top of " kite.name ", a gust takes a single leaf all the way across the street. "
                                  "Beside the door at " cole-home.name " there are two pots with the last of the mint in them."))
         lime.id (outside lime (+ "The light falls away along " lime.name ". By the Hess front door, the edge of a packing crate "
                                  "casts a ladder of shadows across the side wall."))
         orchard.id (outside orchard (+ "The pavement on " orchard.name " bends between a low wall and a row of houses. "
                                        "The view opens before the bend itself. You can hear someone putting plates away."))
         bell-home.id (outside bell-home (+ "From the pavement at " bell-home.name
                                            " you can see a lit kitchen behind Danny. Oona has claimed the top step as her desk."))
         cole-home.id (outside cole-home (+ "You stop on the pavement outside " cole-home.name
                                            ". Mae has the door propped with a shoe. Erin is trying a hop from one square of paving to the next."))
         hess-home.id (outside hess-home (+ "The crate leaves a dusty square on the path at " hess-home.name
                                            ". Anwar knocks the dust off his hands. Naji has one finger marking a place in his book."))
         orchard-home.id (outside orchard-home (+ "You stay on the public pavement outside " orchard-home.name
                                                 ". Here the wall drops low enough for you to see the bend from where a smaller person would stand."))
         danny.id (at-person danny "Danny rubs a thumb over the rim of his mug. He keeps looking from Oona to the first turn.")
         oona.id (at-person oona (+ "Oona's " (oona.attribute "coat" context) " coat makes a tent around her knees. She has pressed so hard on the drawing that you can see the bell through the back of the card."))
         iona.id (at-person iona "Iona stands just inside the doorway, straightening a strap on her bag. She can hear everything you say.")
         erin.id (at-person erin (+ "Erin's scarf is " (erin.attribute "scarf" context) ". She has tucked the end into one sleeve."))
         mae.id (at-person mae "Mae keeps one hand on the door. She has an appointment book tucked against her side.")
         anwar.id (at-person anwar "Anwar brushes a last bit of cardboard from his wrist. He shifts out of the way so nobody needs to step off the pavement.")
         naji.id (at-person naji "Naji leaves his book on the crate and walks to the end of the path. He waits to see if he has heard the question right.")
         bell-card (Entity "item" "the bell card" #("card" "oona's card")
                     "A blue pencil bell, a line that bends at Kite Rise, and two pairs of feet. The smallest pair leads.")
         route-slip (Entity "item" "the route note" #("route slip" "note")
                      (+ "Naji wrote " orchard-time " in the corner. A short line marks the public pavement along Orchard Bank to Kite Rise."))
         corner (Entity "feature" "the quiet corner" #("corner" "bend")
                   "Stand on the pavement by the number tile. At Erin's height the corner itself remains visible.")}
        exits (dfor id place-ids id (tuple (gfor to (village.adjacent id) :if (in to place-ids) to)))
        episodes {"story" (Episode title bell-home.id opening classic-goal
                            {direct #(direct "Before you leave, Erin taps the picture twice. \"That's the practice one,\" she says. \"I'll save the next two for Oona.\"")
                             quieter #(quieter "Oona turns the card over and adds a small bend on the blank side. She says the front can still be for another day.")})}
        seed-rules #()
        actions {}
        predicates {}
        beats #(
          (Beat "asked-danny" "talk-to-danny" danny.id
            "\"I'll walk at the back,\" Danny says. \"I said I'd give them room to run the morning, and I meant it. But Mae and I need to know which corner to wait on. Can you help them agree before we set our alarms?\""
            "Danny agreed to follow once the households had a route and a time."
            :pattern "ask ?thing about the walk")
          (Beat "heard-iona" "talk-to-iona" iona.id
            "\"At the hospital I write a time down even when I'm sure I'll remember it,\" Iona says. \"The next person gets the time I'd meant, not the time they thought they heard. Oona's picture might work like that too.\""
            "Iona suggested leaving something the next person can read."
            :pattern "ask ?thing about the plan")
          (Beat "took-bell" "think-with-oona" oona.id
            "\"If Erin sees this, she knows it's our walk,\" Oona says. \"She can point to the first turn whenever I forget what I was going to say.\" She tilts the card to show how the pencil shines, then folds it once and gives it to you. \"I put my feet first. I hope she doesn't mind.\""
            "Oona drew the turn and trusted you to carry her card."
            :after #("asked-danny") :reveal #(#(bell-card "pack"))
            :pattern "ask ?thing about the bell")
          (Beat "asked-erin" "think-with-erin" erin.id
            "\"I know the turn,\" Erin says, trying to straighten the end of the scarf without pulling it out of her sleeve. \"Oona was worried I'd laugh if she says it wrong. Could I just tap the bell twice when she's got it right?\" Erin studies the tiny feet. \"I don't mind following. I'd like to do the tap though.\""
            "Erin proposed two taps on the card as Oona's signal."
            :after #("took-bell") :carry #(bell-card) :pattern "ask ?thing how the bell works")
          (Beat "asked-mae" "talk-to-mae" mae.id
            (+ "Mae opens her appointment book over one knee. \"My first haircut's early tomorrow, but I can wait with Erin at "
               cole-home.name " until " kite-time
               ". If you want the longer way, tell me tonight. Otherwise Erin will be waiting here while you're looking for her somewhere else.\"")
            "Mae committed to meeting with Erin at the Kite Rise door if they keep the bell plan."
            :after #("asked-erin") :pattern "ask ?thing about the meeting time")
          (Beat "asked-anwar" "talk-to-anwar" anwar.id
            "\"Our morning delivery goes the short way,\" Anwar says. He sets the crate against the wall instead of carrying it inside. \"If you want to hear the little ones talking, go round by Orchard Bank. Naji walks it when the grocer's van is coming. Ask him where he actually stands to see past the bend.\""
            "Anwar suggested scouting the quieter pavement before changing the walk."
            :after #("took-bell") :pattern "ask ?thing about the quieter way")
          (Beat "asked-naji" "talk-to-naji" naji.id
            (+ "\"The bend looks sharp from here,\" Naji says. \"Go as far as " orchard-home.name
               " and look from the number tile. You don't need to go up anybody's path. If you can still see the corner from down low, come back and tell me. I can show you the walk in the morning.\"")
            "Naji gave a landmark on public pavement for the corner check."
            :after #("asked-anwar") :pattern "ask ?thing about the bend")
          (Beat "checked-corner" "sight-the-corner" corner
            (+ "You crouch by the number tile outside " orchard-home.name
               ". The bend is still in sight from below the top of the wall. A blackbird hops across the narrow strip of grass. From here you can see it the whole way.")
            "You checked that a child can see the bend from the public pavement."
            :after #("asked-naji") :pattern "check ?thing")
          (Beat "wrote-route" "report-the-corner" naji.id
            (+ "\"Then we can go round without guessing,\" Naji says. He tears a clean corner off an old list and writes " orchard-time
               ". \"That's when I'll go past the Bells' door if your dad comes too. We can start there. Give Mae the time before Erin puts her shoes out.\"")
            "Naji wrote a route and an earlier time after you checked the corner."
            :after #("checked-corner") :reveal #(#(route-slip "pack"))
            :pattern "tell ?thing what you saw")
          (Beat "mae-approved-alternate" "share-the-time" mae.id
            (+ "Mae reads the note, presses her thumb over the earlier time, and hands it back. \"If Danny agrees, we'll meet at the Bells' door at "
               orchard-time " then. Erin, shall we put your shoes by the door tonight?\" Erin asks if she can still bring the two taps. Mae tells her she has pockets for them.")
            "Mae could bring Erin to the Bells' door at the earlier time if Danny agreed."
            :after #("wrote-route" "asked-mae") :carry #(route-slip)
            :pattern "show the route note to ?thing")
          (Beat direct "share-bell-card" erin.id
            (+ "You give Erin the card. \"The little feet are Oona's,\" you say. Mae writes " kite-time
               " in her book. Erin folds the card just the way Oona did and tucks it into her coat. \"I'll ask her if she wants me to stand on the same square of paving as last time.\"")
            "Erin has Oona's bell card. Mae confirmed their meeting and Oona will lead with Danny following."
            :after #("asked-mae") :carry #(bell-card) :reveal #(#(bell-card erin.id))
            :group "morning-plan" :pattern "give the bell card to ?thing")
          (Beat quieter "agree-the-route" danny.id
            (+ "You hold out the route note. Danny reads " orchard-time
               " back to you and puts it behind his bus pass. \"Right. I'll meet Mae and Erin here and go round behind Naji.\" "
               "You give Oona her card. \"I'll still carry this for the long way,\" she says. \"He can show us the turn once. Then I'll draw it properly.\"")
            "Danny has the agreed route note, Oona has her card, and Naji will lead around Orchard Bank."
            :after #("mae-approved-alternate") :carry #(route-slip bell-card)
            :reveal #(#(route-slip danny.id) #(bell-card oona.id))
            :group "morning-plan" :pattern "give the route note to ?thing")))

  (defn __init__ [self]
    (.__init__ (super) bell-home.id
      (| (dfor person cast person.id (person.one "home"))
         {corner orchard-home.id})))

  (defn finish-command [self] None)

  (defn holder [self id]
    (setv place (.get self.positions id))
    (cond
      (not place) "Nobody has handed you that yet."
      (= place "pack") (+ "You are carrying " (self.name id) ".")
      (= (self.kind place) "person") (+ (self.name place) " has " (self.name id) ".")
      True (+ (.capitalize (self.name id)) " is outside at " (self.name place) ".")))

  (defn query [self command]
    (cond
      (= command "who has the bell card") (self.holder bell-card)
      (= command "who has the route note") (self.holder route-slip)
      (= command "who will lead the walk")
        (cond
          (= self.ending direct) (+ oona.name " will lead and " danny.name " will follow.")
          (= self.ending quieter) (+ naji.name " will show the way and " danny.name " will follow.")
          True "Nobody has agreed who will lead yet.")
      (= command "when will we meet")
        (cond
          (= self.ending direct) (+ "At " kite-time " outside " cole-home.name ".")
          (= self.ending quieter) (+ "At " orchard-time " outside " bell-home.name ".")
          True "There is no agreed meeting time yet.")
      (= command "which way will we walk")
        (cond
          (= self.ending direct) (+ "You'll take the first turn toward " kite.name ".")
          (= self.ending quieter) (+ "You'll go around by the quieter pavement on " orchard.name ".")
          True "The route is still open.")))

  (defn questions [self]
    (+ (.questions (super)) ["Who will lead the walk?" "When will we meet?" "Which way will we walk?"]
       (if (in bell-card self.positions) ["Who has the bell card?"] [])
       (if (in route-slip self.positions) ["Who has the route note?"] []))))

(defn game []
  (setv world (BellAtKiteRise))
  (world.start-episode "story")
  (AdventureSession world))

(defn verify-route [outcome]
  (setv session (game))
  (defn relay [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (+ (if (= outcome direct) "The bell plan" "The quieter way") "\n\n" (session.look) "\n"))
  (relay "Who will lead the walk?" "Nobody has agreed")
  (relay "Ask Iona about the plan." "write a time down")
  (relay "Ask Oona about the bell." "something to discover")
  (relay "Ask Danny about the walk." "I'll walk at the back")
  (relay "Ask Oona about the bell." "I put my feet first")
  (relay "Who has the bell card?" "You are carrying")
  (relay "Go to Birch Walk." birch.name)
  (relay "Go to Kite Rise." kite.name)
  (relay "Go to 23 Kite Rise." cole-home.name)
  (relay "Examine Erin." (erin.attribute "scarf" context))
  (relay "Ask Erin how the bell works." "tap the bell twice")
  (relay "Ask Mae about the meeting time." kite-time)
  (if (= outcome direct)
    (do
      (relay "Give the bell card to Erin." "taps the picture twice")
      (relay "Who has the bell card?" erin.name)
      (relay "Who will lead the walk?" oona.name)
      (relay "Which way will we walk?" kite.name)
      (relay "When will we meet?" (+ kite-time " outside " cole-home.name))
      (assert (= (get session.world.positions bell-card) erin.id))
      (assert (not (in route-slip session.world.positions))))
    (do
      (relay "Show the route note to Mae." "something to discover")
      (relay "Go to Kite Rise." kite.name)
      (relay "Go to Lime Fold." lime.name)
      (relay "Go to 25 Lime Fold." hess-home.name)
      (relay "Ask Anwar about the quieter way." "morning delivery")
      (relay "Ask Naji about the bend." orchard-home.name)
      (relay "Go to Lime Fold." lime.name)
      (relay "Go to Orchard Bank." orchard.name)
      (relay "Go to 27 Orchard Bank." orchard-home.name)
      (relay "Check the quiet corner." "bend is still in sight")
      (relay "Go to Orchard Bank." orchard.name)
      (relay "Go to Lime Fold." lime.name)
      (relay "Go to 25 Lime Fold." hess-home.name)
      (relay "Tell Naji what you saw." orchard-time)
      (relay "Who has the route note?" "You are carrying")
      (relay "Go to Lime Fold." lime.name)
      (relay "Go to Kite Rise." kite.name)
      (relay "Go to 23 Kite Rise." cole-home.name)
      (relay "Show the route note to Mae." "reads the note")
      (relay "Go to Kite Rise." kite.name)
      (relay "Go to Birch Walk." birch.name)
      (relay "Go to 21 Birch Walk." bell-home.name)
      (relay "Give the route note to Danny." "adds a small bend")
      (relay "Who has the route note?" danny.name)
      (relay "Who has the bell card?" oona.name)
      (relay "Who will lead the walk?" naji.name)
      (relay "Which way will we walk?" orchard.name)
      (relay "When will we meet?" (+ orchard-time " outside " bell-home.name))
      (assert (= (get session.world.positions route-slip) danny.id))
      (assert (= (get session.world.positions bell-card) oona.id))))
  (relay "What solved the problem?" (if (= outcome direct) "Erin has Oona" "Naji will lead"))
  (assert (= session.world.ending outcome)))

(defn verify-sampling []
  (setv counts (Counter (gfor seed (range 48)
                         (get (sample-one BellAtKiteRise (Random seed) None "story") "ending"))))
  (assert (= (set counts) #{direct quieter}))
  (assert (= (sum (.values counts)) 48))
  (print (dict counts)))

(when (= __name__ "__main__")
  (match (cut sys.argv 1 None)
    ["--play"] (play (game) False)
    ["--check-sampler"] (verify-sampling)
    _ (do (verify-route direct) (verify-route quieter) (print "Checkpoint 016 passed both endings."))))
