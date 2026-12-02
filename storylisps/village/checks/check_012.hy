"The Floury Note, an Alderbank story about a loaf promised to a neighbor."

(import random sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "winter-dusk"
      mara (village.fact "mara-venn")
      elin (village.fact "elin-venn")
      dot (village.fact "alderbank-dot")
      jules (village.one dot.id "owner")
      home (village.one elin.id "home")
      penns (village.one dot.id "home")
      miller (village.one home.id "street")
      brook (village.one penns.id "street")
      mat (village.fact "alderbank-21-miller-row-doormat")
      dough-card (village.fact "mara-venn-dough-card")
      keys (village.fact "mara-venn-key-ring")
      tin (village.fact "mara-venn-pocket-tin")
      gloves (village.fact "mara-venn-gloves")
      rope (village.fact "elin-venn-jump-rope")
      bag (village.fact "elin-venn-cloth-bag")
      satchel (village.fact "elin-venn-satchel")
      pencil (village.fact "elin-venn-pencil")
      objects [mat dough-card keys tin gloves rope bag satchel pencil]
      records (dfor obj objects obj.id obj)
      rooms [home miller brook penns]
      room-ids (set (gfor room rooms room.id))
      address (get penns.fields "address")
      food (dot.attribute "food" context)
      opening (+ "You are Elin, just inside the door at " home.name
                 ". Your jump rope is curled beside your satchel. You meant to get in ten skips "
                 "before the street lamps came on. In the kitchen, Mara has cut a cross into a round loaf "
                 "so it will tear evenly between two people. The loaf is for Jules around the corner, who put the wheel "
                 "back on her bicycle yesterday. Its note has blown off the step."))

; The loaf, its note, the draft under the mat and the Penns' coop belong to
; this episode. Ownership, rooms, addresses and the remaining props come from Hy facts.
(setv loaf "round-loaf" note "floury-note" coop "penns-coop")

(assert (= (elin.one "parent") mara.id))
(assert (= (mara.one "home") home.id))
(assert (= (jules.one "home") penns.id))
(assert (= (mat.one "owner") home.id))
(assert (not (get mat.fields "portable")))
(assert (all (gfor item objects (= (get (village.initial-placement item.id) 0) home.id))))
(assert (all (gfor item [dough-card keys tin gloves] (= (item.one "owner") mara.id))))
(assert (all (gfor item [rope bag satchel pencil] (= (item.one "owner") elin.id))))
(assert (= (get dot.fields "species") "hen"))

(defn label [record kind detail [aliases #()]]
  (Entity kind record.name aliases detail))

(defn look-of [obj]
  (+ (obj.attribute "hue" context) " " (obj.attribute "base" context)))

(defclass TheFlouryNote [Adventure]
  (setv title "The Floury Note"
        classic-goal "Keep Mara's promise to Jules. Put the loaf in his hands or leave him a note telling him when to collect it."
        classic-finish "Jules knows the loaf is his."
        help "As Elin, ask Mara about the loaf and look under the doormat. Use WHAT CAN I DO? to see your next choices."
        entities {
          home.id (label home "room"
                    (+ "The front entry at " home.name " has a " (mat.attribute "hue" context)
                       " mat and a row of hooks. From inside you hear the bread make tiny noises under its towel.")
                    #("home" "venn house"))
          miller.id (label miller "room"
                      (+ "The light on " miller.name " is " (miller.attribute "light" context)
                         ". Someone coming down the row has left a neat chain of boot marks beside the gutter."))
          brook.id (label brook "room"
                     (+ "The curb bends where the pavement reaches " brook.name
                        ". You can hear a small, cross cluck from the Penns' path."))
          penns.id (label penns "room"
                     (+ "At " address ", Jules has one boot in the doorway and one on the front path. "
                        "Beyond the side gate you can see the low roof of the coop.")
                     #("penn house" "jules's house"))
          mara.id (label mara "person"
                    (+ "Mara's " (mara.attribute "coat" context)
                       " coat is hooked over her shoulders. There is flour in the creases of one wrist.")
                    #("mara" "mum"))
          jules.id (label jules "person"
                     "Jules still has a little black line where the axle grease dried on his thumb."
                     #("jules"))
          dot.id (label dot "feature"
                   (+ "Dot has a " (dot.attribute "front" context) " breast and a "
                      (dot.attribute "back" context) " back. She takes two steps, stops, and looks for another seed.")
                   #("dot" "hen"))
          mat.id (label mat "feature"
                   (+ "The " (look-of mat) " fibres catch the flour on your soles. The corner by the step has curled.")
                   #("mat" "doormat"))
          dough-card.id (label dough-card "item"
                          (+ "The " (look-of dough-card) " card is thin enough to scrape dough off the board. "
                             "Mara has rubbed the edges smooth with use.")
                          #("card" "dough card"))
          keys.id (label keys "item" (+ "The " (keys.attribute "base" context)
                                       " keys hang at the end of the row. Mara reaches for them without looking.")
                    #("keys" "key ring"))
          tin.id (label tin "item"
                   (+ "The " (look-of tin) " tin has a lid that eats the last bit of sound when you press it shut.")
                   #("tin" "pocket tin"))
          gloves.id (label gloves "item"
                      (+ "Mara's " (look-of gloves) " gloves are pushed together into one lumpy mitten on the hook.")
                      #("gloves"))
          rope.id (label rope "item"
                    (+ "Your " (look-of rope) " rope is coiled with its handles pointing out, ready to take with one hand.")
                    #("rope" "jump rope"))
          bag.id (label bag "item"
                   (+ "Your " (look-of bag) " shopping bag is clean and wide enough to keep one small loaf flat.")
                   #("bag" "cloth bag"))
          satchel.id (label satchel "item"
                       (+ "The " (look-of satchel) " satchel is already full. Books make a hard wall along the bottom.")
                       #("satchel"))
          pencil.id (label pencil "item"
                       (+ "The tip of your " (look-of pencil) " pencil has just enough point for one careful line.")
                       #("pencil"))
          loaf (Entity "feature" "the round loaf" #("loaf" "bread")
                       "The cross in the crust is just deep enough to pull the two halves apart. The loaf is still warm.")
          note (Entity "item" "the floury note" #("note")
                       "Paper folded once, with a soft patch where the flour has got wet.")
          coop (Entity "feature" "the coop" #("henhouse")
                       "A low wooden shelter with straw visible between the boards.")}
        exits (dfor room rooms room.id
                (tuple (gfor neighbor (village.adjacent room.id) :if (in neighbor room-ids) neighbor)))
        episodes {"story" (Episode title home.id opening classic-goal
                             {"bread-delivered" #("bread-delivered" "Jules gets his loaf while it is still warm.")
                              "pickup-arranged" #("pickup-arranged" "Jules takes the note and agrees to come over after dusk.")})}
        actions {"ask-loaf" 1 "peek-mat" 1 "borrow-card" 1 "ease-note" 1 "return-card" 1
                 "ask-smudge" 1 "write-address" 1 "borrow-tin" 1 "pack-bread" 1 "unpack-bread" 1
                 "seal-note" 1 "settle-hen" 1 "give-loaf" 1 "give-tin" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about the loaf) (ask-loaf ?person))"
                     "(rule (look under ?thing) (peek-mat ?thing))"
                     "(rule (ask ?person for the dough card) (borrow-card ?person))"
                     "(rule (ease the note out with ?thing) (ease-note ?thing))"
                     "(rule (return the dough card to ?person) (return-card ?person))"
                     "(rule (ask ?person about the smudge) (ask-smudge ?person))"
                     "(rule (rewrite the note with ?thing) (write-address ?thing))"
                     "(rule (ask ?person for a tin) (borrow-tin ?person))"
                     "(rule (pack the loaf in ?thing) (pack-bread ?thing))"
                     "(rule (unpack the loaf from ?thing) (unpack-bread ?thing))"
                     "(rule (seal the note in ?thing) (seal-note ?thing))"
                     "(rule (ask ?person about dot) (settle-hen ?person))"
                     "(rule (give the loaf to ?person) (give-loaf ?person))"
                     "(rule (give the tin to ?person) (give-tin ?person))"))

  (defn __init__ [self]
    (.__init__ (super) home.id
      (| (dfor item objects item.id (get (village.initial-placement item.id) 0))
         {mara.id home.id jules.id penns.id dot.id penns.id coop penns.id
          loaf home.id note "under-mat"}))
    (setv self.note-address None self.pickup None self.loans (frozenset)))

  (defn scene-detail [self]
    (if (and (= self.location home.id) (not self.history)) opening (.scene-detail (super))))

  (defn here? [self id]
    (cond
      (= id loaf) (or (.here? (super) id)
                      (and (= (get self.positions loaf) bag.id) (self.accessible? bag.id)))
      (= id note) (or (.here? (super) id)
                      (and (= (get self.positions note) tin.id) (self.accessible? tin.id)))
      True (.here? (super) id)))

  (defn take [self id]
    (self.require-access id)
    (setv item (.get records id))
    (when (and item (not (or (item.allowed? "take" elin.id) (self.loaned? id))))
      (raise (RuleError
               (if (get item.fields "portable") "Ask Mara before taking one of her things."
                 "The mat stays at the door."))))
    (.take (super) id))

  (defn loaned? [self id]
    (in id self.loans))

  (defn accept-loan [self id]
    (setv (get self.positions id) "pack"
          self.loans (.union self.loans #{id})))

  (defn expect [self condition reply]
    (when (not condition) (raise (RuleError reply))))

  (defn speech [self request speaker response]
    (self.tell (+ "You say, \"" request "\""))
    (self.tell (+ speaker " says, \"" response "\"")))

  (defn seal-ending [self goal reason]
    (setv self.ending goal self.resolution goal)
    (self.note goal reason))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "ask-loaf")
      (do
        (self.expect (= item mara.id) "Ask Mara. She made the loaf.")
        (self.note "promise" "Mara told Elin what the loaf was for.")
        (self.speech "Couldn't we just tell him it's ready?" "Mara"
          "You can. I wanted him to know I remembered the bicycle, that's all. You could take it in your cloth bag while it's warm. If you'd rather leave it here, write where and when he can come. First find the note. I saw a bit of paper go down by the mat."))

      (= verb "peek-mat")
      (do
        (self.expect (= item mat.id) "Look under the doormat at home.")
        (self.expect (in "promise" self.story) "Ask Mara what has gone missing first.")
        (self.expect (= (get self.positions note) "under-mat") "You already got the note out.")
        (self.note "saw-note" "The corner of the note was visible under the mat.")
        (self.tell "You press the curl in the mat with one fingertip. A corner of paper shows. It has gone so soft that the paper moves when you breathe on it.")
        (self.tell "\"Don't pull that bit,\" Mara says. \"It'll be the only one you get.\""))

      (= verb "borrow-card")
      (do
        (self.expect (and (= item mara.id) (dough-card.allowed? "lend" item)
                          (not (self.loaned? dough-card.id))
                          (in "saw-note" self.story) (= (get self.positions dough-card.id) home.id))
          "Show Mara where the paper is caught before you borrow her card.")
        (self.accept-loan dough-card.id)
        (self.speech "May I slide your dough card under it?" "Mara"
          "Here. Bring the whole corner up together. It's like moving dough when it sticks."))

      (= verb "ease-note")
      (do
        (self.expect (and (= item dough-card.id) (self.carried? item) (= self.location home.id)
                          (= (get dough-card.fields "use") "scrape") (in "saw-note" self.story)
                          (= (get self.positions note) "under-mat"))
          "Borrow Mara's dough card and use it by the mat.")
        (setv (get self.positions note) "pack")
        (self.note "saved-paper" "Elin used the dough card to get the note out whole.")
        (self.tell "You slip the dough card along the floor, under the damp paper. The mat lifts just enough. The note comes up in one piece, with a little trail of flour across the middle."))

      (= verb "return-card")
      (do
        (self.expect (and (= item mara.id) (self.carried? dough-card.id)) "Bring the dough card back to Mara.")
        (setv (get self.positions dough-card.id) home.id
              self.loans (.difference self.loans #{dough-card.id}))
        (self.tell "\"Thanks,\" Mara says. She puts the dough card back on its hook and rubs the flour mark off it with her thumb."))

      (= verb "ask-smudge")
      (do
        (self.expect (and (= item mara.id) (self.carried? note)) "Show Mara the note first.")
        (self.note "heard-address" "Mara repeated Jules's address and the arrangement.")
        (self.speech "I've got his name, but the number's a flour mark. What did it say?" "Mara"
          (+ address ". His workbench is by the path tonight. Dot follows him every time he carries the "
             food ". Ask him to put her behind the gate before you go up. And tell him after dusk if "
             "he decides to come here. My gloves are still on the hook. I'll be in.")))

      (= verb "write-address")
      (do
        (self.expect (and (= item pencil.id) (self.carried? item) (self.carried? note)
                          (in "heard-address" self.story) (= (get pencil.fields "use") "write"))
          "Get your pencil and check the address with Mara first.")
        (setv self.note-address address)
        (self.tell (+ "In the margin you write " self.note-address
                      " in the careful figures you'd use on an envelope. Below it you add, "
                      "\"Round loaf for Jules, with thanks. Come after dusk if it's still here.\"")))

      (= verb "borrow-tin")
      (do
        (self.expect (and (= item mara.id) (tin.allowed? "lend" item) self.note-address
                          (not (self.loaned? tin.id))
                          (= (get self.positions tin.id) home.id))
          "Write the address and ask Mara for her pocket tin.")
        (self.accept-loan tin.id)
        (self.speech "Could I keep the note dry in your tin?" "Mara"
          "Take it. If he hasn't got two hands spare for bread, one pocket will do for that."))

      (= verb "pack-bread")
      (do
        (self.expect (and (= item bag.id) (self.carried? item) (= self.location home.id) self.note-address
                          (= (get self.positions loaf) home.id))
          "Bring your cloth bag to the table after checking the address.")
        (setv (get self.positions loaf) bag.id)
        (self.tell "You spread the cloth bag flat and lift the bread in with both hands. The crust gives a little crack. The bottom of the bag grows warm against your palm.")
        (self.tell "\"You'll want the other hand free at his gate,\" Mara says. \"Put your satchel down here. Your rope can wait half a minute.\""))

      (= verb "unpack-bread")
      (do
        (self.expect (and (= item bag.id) (= self.location home.id) (= (get self.positions loaf) item))
          "Bring the bag and loaf back to the kitchen first.")
        (setv (get self.positions loaf) home.id)
        (self.tell "You put the loaf back under the towel. One small crumb stays in the corner of the bag."))

      (= verb "seal-note")
      (do
        (self.expect (and (= item tin.id) (self.carried? item) (self.carried? note) self.note-address)
          "Get the tin from Mara and finish the note first.")
        (setv (get self.positions note) tin.id)
        (self.tell "You fold the damp patch to the outside and tuck the note into the tin. The lid shuts with a small click. The loaf is still giving off warmth under the towel."))

      (= verb "settle-hen")
      (do
        (self.expect (and (= item jules.id) (= (dot.one "owner") item))
          "Ask Jules at the Penns' front path. Dot is his hen.")
        (self.expect (!= (get self.positions dot.id) coop) "Dot is already in the coop.")
        (setv (get self.positions dot.id) coop)
        (self.speech "Mara said Dot would be underfoot. Can you get her inside while I give you something?" "Jules"
          "Of course. She thinks both boots are about to turn into supper. Wait right there by the step.")
        (self.tell (+ "Jules rattles a little " food
                      " in the coop feeder. Dot gives one quick cluck and goes after it, and he latches the gate.")))

      (= verb "give-loaf")
      (do
        (self.expect (and (= item jules.id) (= (get self.positions loaf) bag.id) (self.carried? bag.id))
          "Pack the loaf in your cloth bag and bring it to Jules.")
        (self.expect (= (get self.positions dot.id) coop) "Ask Jules about Dot before you open the bag.")
        (setv (get self.positions loaf) jules.id)
        (self.speech "For putting Mum's wheel back on. It's one you can break down the middle." "Jules"
          "Wait, I can feel it through the cloth. I was going to start another job, but I'll go in and split this with Rafi while it's warm.")
        (self.tell "Jules lifts the loaf with both hands and gives you the empty bag. When he turns toward the doorway, you can smell the crust in the cold air.")
        (self.seal-ending "bread-delivered" "Elin carried the loaf in her cloth bag and handed it to Jules."))

      (= verb "give-tin")
      (do
        (self.expect (and (= item jules.id) (self.carried? tin.id) (= (get self.positions note) tin.id)
                          (= (get self.positions loaf) home.id))
          "Seal the note in Mara's tin. Leave the loaf at home and take the tin to Jules.")
        (self.expect (= (get self.positions dot.id) coop) "Ask Jules about Dot first.")
        (setv (get self.positions tin.id) jules.id self.pickup "after dusk"
              self.loans (.difference self.loans #{tin.id}))
        (self.speech "The loaf's under a towel at ours. Mum asked me to give you this." "Jules"
          "I'll come after dusk. Rafi's finishing something in the kitchen, and he'll want to be the one who breaks it. Tell Mara the tin can come back with me.")
        (self.tell "Jules checks the address, presses the lid back on and puts the tin in his pocket.")
        (self.seal-ending "pickup-arranged" "Jules kept Elin's note and agreed to collect the loaf after dusk."))

      True (.scene-action (super) verb item target)))

  (defn toward-beat [self goal]
    (cond
      (not (in "promise" self.story)) (or (self.go-toward home.id) "Ask Mara about the loaf.")
      (not (in "saw-note" self.story)) (or (self.go-toward home.id) "Look under the mat.")
      (not (in "saved-paper" self.story))
        (cond
          (self.carried? dough-card.id) (or (self.go-toward home.id) "Ease the note out with the dough card.")
          (self.loaned? dough-card.id) (self.retrieve dough-card.id)
          True (or (self.go-toward home.id) "Ask Mara for the dough card."))
      (self.loaned? dough-card.id)
        (if (self.carried? dough-card.id) (or (self.go-toward home.id) "Return the dough card to Mara.")
          (self.retrieve dough-card.id))
      (and (not self.note-address) (not (self.carried? note))) (self.retrieve note)
      (not (in "heard-address" self.story)) (or (self.go-toward home.id) "Ask Mara about the smudge.")
      (not self.note-address)
        (if (self.carried? pencil.id) "Rewrite the note with Elin's pencil." (self.retrieve pencil.id))
      (and (= goal "bread-delivered") (= (get self.positions loaf) home.id))
        (if (self.carried? bag.id)
          (or (self.go-toward home.id) "Pack the loaf in Elin's cloth bag.")
          (self.retrieve bag.id))
      (and (= goal "bread-delivered") (not (self.carried? bag.id))) (self.retrieve bag.id)
      (and (= goal "pickup-arranged") (= (get self.positions loaf) bag.id))
        (if (self.carried? bag.id) (or (self.go-toward home.id) "Unpack the loaf from Elin's cloth bag.")
          (self.retrieve bag.id))
      (and (= goal "pickup-arranged") (= (get self.positions note) "pack"))
        (cond
          (self.carried? tin.id) "Seal the note in Mara's pocket tin."
          (self.loaned? tin.id) (self.retrieve tin.id)
          True (or (self.go-toward home.id) "Ask Mara for a tin."))
      (and (= goal "pickup-arranged") (not-in (get self.positions note) ["pack" tin.id])) (self.retrieve note)
      (and (= goal "pickup-arranged") (not (self.carried? tin.id))) (self.retrieve tin.id)
      (!= (get self.positions dot.id) coop)
        (or (self.go-toward penns.id) "Ask Jules about Dot.")
      True
        (or (self.go-toward penns.id)
            (if (= goal "bread-delivered") "Give the loaf to Jules." "Give the tin to Jules."))))

  (defn finish-command [self] None)

  (defn activities [self]
    (setv choices (dict.fromkeys
                    [(self.toward-beat "bread-delivered") (self.toward-beat "pickup-arranged")]))
    (lfor choice choices :if choice choice))

  (defn questions [self]
    (+ (.questions (super))
       ["Where is the loaf?" "Where is Dot?" "When will Jules collect the loaf?"]
       (if (in "saw-note" self.story) ["Where is the note?" "What does the note say?"] [])))

  (defn query [self command]
    (cond
      (= command "where is the loaf")
        (do
          (setv location (get self.positions loaf))
          (cond
            (= location jules.id) "Jules has the loaf at the Penns' front door."
            (= location bag.id)
              (if (self.carried? bag.id) "The loaf is in the cloth bag you're carrying."
                (+ "The loaf is in the cloth bag at " (self.name (get self.positions bag.id)) "."))
            True (+ "The loaf is under a towel at " home.name ".")))
      (= command "where is dot")
        (if (= (get self.positions dot.id) coop) "Dot is in the Penns' coop."
          (+ "Dot is on the front path at " address "."))
      (= command "where is the note")
        (do
          (setv location (get self.positions note))
          (cond
            (= location "pack") "You're carrying the note."
            (= location "under-mat") "The note is caught under the mat."
            (= location tin.id)
              (do
                (setv holder (get self.positions tin.id))
                (cond
                  (= holder jules.id) "Jules has the note inside Mara's pocket tin."
                  (= holder "pack") "The note is inside Mara's pocket tin in your pack."
                  True (+ "The note is inside Mara's pocket tin at " (self.name holder) ".")))
            True (+ "The note is at " (self.name location) ".")))
      (= command "what does the note say")
        (cond
          self.note-address (+ "For Jules at " self.note-address ". Round loaf, with thanks. Come after dusk if it's still here.")
          (= (get self.positions note) "under-mat") "You haven't recovered the note."
          True "You can read Jules's name, but flour has covered the address.")
      (= command "when will jules collect the loaf")
        (cond
          self.pickup (+ "Jules agreed to collect it " self.pickup ".")
          (= (get self.positions loaf) jules.id) "You already gave the loaf to Jules."
          True "Jules hasn't arranged a pickup yet."))))

(defn verify-route [goal]
  (print (+ "=== " goal " ==="))
  (setv session (AdventureSession (TheFlouryNote)))
  (print (session.look))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "\n> " command "\n" reply)))
  (turn "What can I do?" "Ask Mara about the loaf.")
  (turn "Take Mara's key ring." "Ask Mara before")
  (turn "Ask Mara about the loaf." "I wanted him to know")
  (turn "Look under the mat." "so soft")
  (turn "Ask Mara for the dough card." "Bring the whole corner up together.")
  (turn "Ease the note out with the dough card." "one piece")
  (turn "What does the note say?" "flour has covered the address.")
  (turn "Return the dough card to Mara." "back on its hook")
  (turn "Ask Mara about the smudge." address)
  (turn "Take Elin’s pencil." "You pick up")
  (turn "Rewrite the note with Elin's pencil." "careful figures")
  (turn "What does the note say?" address)
  (if (= goal "bread-delivered")
      (do
        (turn "Take Elin's cloth bag." "You pick up")
        (turn "Pack the loaf in Elin's cloth bag." "little crack")
        (turn "Where is the loaf?" "bag you're carrying"))
      (do
        (turn "Ask Mara for a tin." "one pocket will do")
        (turn "Seal the note in Mara's pocket tin." "small click")
        (turn "Where is the note?" "pocket tin in your pack")))
  (turn "Go to Miller Row." miller.name)
  (turn "Go to Brook Turn." brook.name)
  (turn (+ "Go to " address ".") address)
  (turn "Where is Dot?" "front path")
  (turn (if (= goal "bread-delivered") "Give the loaf to Jules." "Give the tin to Jules.") "Ask Jules about Dot")
  (turn "Ask Jules about Dot." "latches the gate")
  (turn "Where is Dot?" "Penns' coop")
  (if (= goal "bread-delivered")
      (do
        (turn "Give the loaf to Jules." "split this with Rafi")
        (turn "Where is the loaf?" "Jules has the loaf")
        (turn "Where is the note?" "You're carrying the note")
        (turn "When will Jules collect the loaf?" "already gave")
        (assert (= (get session.world.positions loaf) jules.id))
        (assert (= (get session.world.positions tin.id) home.id)))
      (do
        (turn "Give the tin to Jules." "I'll come after dusk.")
        (turn "Where is the loaf?" "under a towel")
        (turn "Where is the note?" "Jules has the note")
        (turn "When will Jules collect the loaf?" "agreed to collect it after dusk")
        (assert (= (get session.world.positions loaf) home.id))
        (assert (= (get session.world.positions note) tin.id))
        (assert (= (get session.world.positions tin.id) jules.id))))
  (turn "What solved the problem?" (if (= goal "bread-delivered") "handed it to Jules" "agreed to collect"))
  (assert (= session.world.ending goal))
  (assert (= (get session.world.positions dough-card.id) home.id))
  (assert (= (get session.world.positions dot.id) coop)))

(defn verify []
  (verify-route "bread-delivered")
  (verify-route "pickup-arranged")
  (setv borrowed (AdventureSession (TheFlouryNote)))
  (for [command ["Ask Mara about the loaf." "Look under the mat." "Ask Mara for the dough card."
                 "Drop the dough card." "Take Mara’s dough card." "Ease the note out with the dough card."
                 "Return the dough card to Mara."]]
    (borrowed.turn command))
  (assert (borrowed.world.carried? note))
  (assert (not (borrowed.world.loaned? dough-card.id)))
  (setv endings #{})
  (for [seed (range 20)]
    (setv sample (sample-one TheFlouryNote (random.Random seed) None "story"))
    (assert (get sample "ending") seed)
    (.add endings (get sample "ending")))
  (assert (= endings #{"bread-delivered" "pickup-arranged"}))
  (print "\nBoth scripted routes and all 20 samples passed."))

(when (= __name__ "__main__")
  (if (in "--play" sys.argv)
    (play (AdventureSession (TheFlouryNote)) False)
    (verify)))
