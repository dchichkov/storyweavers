"Over to Birchfield, a cross-district book exchange."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [playthroughs])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-dusk"
      square (village.fact "morgan-dill-square")
      keys (village.fact "morgan-dill-key-ring")
      gloves (village.fact "morgan-dill-gloves")
      notebook (village.fact "morgan-dill-notebook")
      morgan (village.one square.id "owner")
      morgan-home (village.one morgan.id "home")
      close (village.one morgan-home.id "street")
      wren (village.fact "wren-lane")
      brook (village.fact "brook-turn")
      birch (village.fact "birch-walk")
      kite (village.fact "kite-rise")
      lime (village.fact "lime-fold")
      orchard (village.fact "orchard-bank")
      iona (village.fact "iona-bell")
      iona-home (village.one iona.id "home")
      rooms [morgan-home close wren brook birch kite lime orchard iona-home]
      by-room (dfor room rooms room.id room)
      tools [square notebook]
      all-gear [square keys gloves notebook]
      shelf "porch-shelf"
      bench "orchard-bench"
      wedge "cedar-wedge"
      box "paperback-box")

(for [item all-gear]
  (assert (= (item.one "owner") morgan.id))
  (assert (in item.id (morgan.targets "owns")))
  (assert (= (get (village.initial-placement item.id) 0) morgan-home.id)))
(assert (= (get square.fields "use") "mark"))
(assert (= (get notebook.fields "use") "record"))
(assert (and (= (get keys.fields "use") "unlock") (= (get gloves.fields "use") "warm")))
(assert (= (get iona.fields "role") "nurse"))
(assert (= (get iona-home.fields "access") "family"))
(assert (= (iona-home.one "street") birch.id))
(assert (and (in birch.id (brook.targets "joins")) (in brook.id (birch.targets "joins"))))

(defn room-detail [place]
  (cond
    (= place.id morgan-home.id)
      (+ "You stop on the front path of " place.name ". Morgan has pulled a chair outside to get the last of the "
         (place.attribute "light" context) " light. Their tools are on the hook by the open door.")
    (= place.id close.id) "Alder Close is quiet enough that each key in Morgan's ring sounded separate a moment ago. Now you can hear a bus easing into the turn."
    (= place.id wren.id) "On Wren Lane someone has left a hall light burning. You pass a patch of yellow and step back out into the blue evening."
    (= place.id brook.id) "At Brook Turn a line of wet leaves lies where the wind put it. The next corner is Birch Walk, just across the district boundary."
    (= place.id birch.id)
      (+ "You are on " place.name ", in Birchfield. The " (place.attribute "grip" context)
         " pavement shines under the lamps. Iona's house is at number " (str (get iona-home.fields "number")) ".")
    (= place.id iona-home.id)
      (+ "You stop at the front path of " place.name ". Iona has caught the door before it can bang. "
         "Under the eaves a paperback box sits by a small shelf that rocks every time the door moves.")
    (= place.id kite.id)
      (+ "Despite its name, the stretch of " place.name " by the corner is "
         (place.attribute "slope" context) ". Loose seed heads catch along the edge of the pavement.")
    (= place.id lime.id)
      (+ "The " (place.attribute "slope" context) " bend on " place.name
         " gives you a view of Orchard Bank. The pavement goes on around the hedge without a step.")
    True "At Orchard Bank an empty bench stands under the little roof. Its slats are wide enough for the book box. A patch of dry pavement leads right up to it."))

(defn gear-detail [item]
  (cond
    (= item.id square.id) (+ "The " (item.attribute "base" context) " square is cold at the corner. Morgan has put a red mark on the side that goes against the shelf.")
    (= item.id notebook.id) (+ "The " (item.attribute "hue" context) " cover has a floury thumbprint. Inside, Morgan has drawn the shelf at 21 Birch Walk and circled the short back foot.")
    (= item.id keys.id) (+ "The " (item.attribute "base" context) " keys clink whenever Morgan's sleeve brushes them. Morgan needs them at home.")
    True (+ "Morgan's " (item.attribute "base" context) " gloves are still turned back at the cuffs from their last use.")))

(defclass OverToBirchfield [Adventure]
  (setv title "Over to Birchfield"
        classic-goal "Help Iona set up the paperback exchange and bring Morgan's tools back."
        classic-finish "The paperbacks are ready for the next reader."
        opening (+ "At " morgan-home.name " the sky is going the color of a pencil mark. Morgan is trying to put a square and a notebook into the same glove. "
                   "“That isn't going to work,” they say, taking both out again. “Iona's shelf won't stand up straight, either. "
                   "Could you go over to Birchfield and see what she wants to do about the books? She'll be waiting outside before her shift.”")
        help "Ask Morgan to lend the tools. At 21 Birch Walk, ask Iona about the book box. Check and level the shelf, or ask her about Orchard Bank. Use WHAT CAN I DO? for nearby actions."
        entities
        (| (dfor room rooms room.id (Entity "room" room.name #() (room-detail room)))
           (dfor item all-gear item.id (Entity "item" item.name
             (cond (= item.id square.id) #("square") (= item.id notebook.id) #("notebook")
                   (= item.id keys.id) #("keys" "key ring") True #("gloves"))
             (gear-detail item)))
           {morgan.id (Entity "person" morgan.name #("morgan") "Morgan rubs at a smear of pencil on their thumb. It stays right where it is.")
            iona.id (Entity "person" iona.name #("iona") (+ "Iona pulls her " (iona.attribute "coat" context)
              " coat closer. She is holding the door handle as if it were a sleeping child's hand."))
            shelf (Entity "feature" "the porch shelf" #("shelf") "One of the wooden feet has worn away at the edge. The shelf can be reached from the path.")
            bench (Entity "feature" "the covered bench" #("bench") "The bench stands under a roof. There is a dry stretch between the first two slats.")
            wedge (Entity "feature" "the cedar wedge" #("wedge") "A plain wedge cut from a soft piece of cedar. It can be tapped under the short foot.")
            box (Entity "item" "the book box" #("box" "books") "The top flap says TAKE ONE, LEAVE ONE. Three paperbacks sit snugly inside.")})
        exits (dfor room rooms room.id (tuple (gfor neighbor (village.adjacent room.id) :if (in neighbor by-room) neighbor)))
        episodes {"story" (Episode title morgan-home.id opening classic-goal
                    {"shelf-swap" #("shelf-swap" "") "bench-swap" #("bench-swap" "")})}
        actions {"lend-kit" 1 "talk-box" 1 "talk-bench" 1 "inspect-shelf" 1 "level-shelf" 1
                 "check-turn" 1 "set-out" 2 "return-kit" 1}
        predicates {}
        seed-rules #("(rule (ask ?person to lend the tools) (lend-kit ?person))"
                     "(rule (ask ?person about the book box) (talk-box ?person))"
                     "(rule (ask ?person about orchard bank) (talk-bench ?person))"
                     "(rule (check the turn at ?place) (check-turn ?place))"
                     "(rule (check ?thing) (inspect-shelf ?thing))"
                     "(rule (level ?thing) (level-shelf ?thing))"
                     "(rule (set ?item on ?support) (set-out ?item ?support))"
                     "(rule (return the tools to ?person) (return-kit ?person))"))

  (defn __init__ [self]
    (.__init__ (super) morgan-home.id
      (| (dfor item all-gear item.id (get (village.initial-placement item.id) 0))
         {morgan.id morgan-home.id iona.id iona-home.id shelf iona-home.id wedge iona-home.id
          box iona-home.id bench orchard.id})))

  (defn scene-detail [self]
    (if (and (= self.location morgan-home.id) (not self.history)) self.opening (.scene-detail (super))))

  (defn here? [self id]
    (setv position (.get self.positions id))
    (cond
      (= position shelf) (= self.location iona-home.id)
      (= position bench) (= self.location orchard.id)
      True (.here? (super) id)))

  (defn take [self id]
    (self.require-access id)
    (when (and (in id [square.id notebook.id keys.id gloves.id])
               (or (in id [keys.id gloves.id]) (not (in "borrowed-kit" self.story))))
      (raise (RuleError "Leave Morgan's things on their hook unless Morgan lends them.")))
    (when (and (= id box) (not (in "heard-iona" self.story)))
      (raise (RuleError "Check with Iona before carrying her books.")))
    (when (and (= id box) (in "set-out" self.story))
      (raise (RuleError "The book box is already out for readers.")))
    (.take (super) id))

  (defn before-travel [self destination]
    (when (and (self.carried? box)
               (or (and (= self.location birch.id) (= destination orchard.id))
                   (and (= self.location orchard.id) (= destination birch.id))))
      (raise (RuleError "The short cut past the roots is fine on foot. Use Kite Rise and Lime Fold with the box."))))

  (defn scene-action [self verb item target]
    (when (not (in verb self.actions)) (return (.scene-action (super) verb item target)))
    (self.require-access item)
    (cond
      (= verb "lend-kit")
        (do
          (when (!= item morgan.id) (raise (RuleError "Ask Morgan for their tools.")))
          (when (in "borrowed-kit" self.story) (raise (RuleError "Morgan already lent you both tools.")))
          (when (not (all (gfor tool tools (and (tool.allowed? "lend" item) (self.here? tool.id)))))
            (raise (RuleError "Morgan needs both tools here before they can lend them.")))
          (for [tool tools] (setv (get self.positions tool.id) "pack"))
          (self.note "borrowed-kit" "Morgan lent you the square and notebook for Iona's shelf.")
          (self.tell "You ask, “Can I take the things for the shelf?” Morgan puts two fingers under the notebook and lifts it clear of the keys. “These two. Leave the keys here or you'll be standing outside with me when you get back.”")
          (self.tell "“Through Brook Turn and straight onto Birch Walk,” they say. “If the shelf's no good, I'm sure Iona has a second idea already.”"))
      (= verb "talk-box")
        (do
          (when (!= item iona.id) (raise (RuleError "Ask Iona about the paperbacks.")))
          (self.note "heard-iona" "Iona agreed you could set out the books on the shelf or work out a different place with her.")
          (self.tell "“I wanted people to be able to browse without coming inside,” Iona says. “Yesterday someone rang for one book, then rang again to show me the one they brought. I was asleep the first time.”")
          (self.tell "She puts one finger on the shelf, and the other side lifts. “If you can stop that, the box can stay here. Or we could put it somewhere people can stop for longer.”"))
      (= verb "talk-bench")
        (do
          (when (or (!= item iona.id) (not (in "heard-iona" self.story))) (raise (RuleError "Ask Iona about the book box first.")))
          (self.note "bench-agreed" "Iona agreed to the covered bench after you check the wide turns.")
          (self.tell "“The covered bench at Orchard Bank,” Iona says. “People are always waiting there for someone. I'd rather the books weren't sitting with nothing to read but my door number.”")
          (self.tell "You start to point across Birch Walk. She shakes her head. “The path by the roots is too narrow with a box in your arms. Check the wide turns on Kite Rise and Lime Fold. If those are clear, you can leave the books under the roof.”"))
      (= verb "inspect-shelf")
        (do
          (when (or (!= item shelf) (not (in "heard-iona" self.story))) (raise (RuleError "Ask Iona about the box and check the porch shelf.")))
          (when (not (all (gfor tool tools (self.carried? tool.id)))) (raise (RuleError "Bring Morgan's square and notebook.")))
          (self.note "checked-shelf" "Morgan's square and drawing showed which shelf foot needed the wedge.")
          (self.tell "The square fits neatly against the white edge of the shelf. You tip it to the pencilled mark in Morgan's notebook and see a thin gap at the back.")
          (self.tell "“That little foot?” Iona asks. She crouches beside you. “They left me a bit of cedar yesterday. I thought it was the end of a pencil.”"))
      (= verb "level-shelf")
        (do
          (when (or (!= item shelf) (not (in "checked-shelf" self.story))) (raise (RuleError "Check the shelf's feet first.")))
          (when (= (get self.positions wedge) shelf) (raise (RuleError "The shelf is already level.")))
          (setv (get self.positions wedge) shelf)
          (self.tell "Iona holds the top steady while you slip the cedar wedge under the short foot. You press the front corner with your thumb. This time nothing lifts.")
          (self.note "level-shelf" "The cedar wedge is under the shelf and it no longer rocks."))
      (= verb "check-turn")
        (do
          (when (or (!= item self.location) (not (in item [kite.id lime.id])) (not (in "bench-agreed" self.story)))
            (raise (RuleError "Ask Iona about Orchard Bank, then check the turns on Kite Rise and Lime Fold.")))
          (when (not (self.carried? notebook.id)) (raise (RuleError "Bring Morgan's notebook to mark the turn.")))
          (self.note item (+ (self.name item) " has a clear, flat turn toward Orchard Bank."))
          (self.tell (+ "You put " (self.name item) " in Morgan's notebook. The pavement is "
                       ((. (get by-room item) attribute) "slope" context)
                       " through the bend. Someone with both hands full has room to turn here.")))
      (= verb "set-out")
        (do
          (when (or (!= item box) (not (self.carried? box))) (raise (RuleError "Pick up the book box first.")))
          (self.require-access target)
          (cond
            (= target shelf)
              (do
                (when (!= (get self.positions wedge) shelf) (raise (RuleError "The shelf still rocks. Level it before putting the books there.")))
                (self.tell "The box lands square on the shelf. Iona tries the door once, very gently. The paperbacks don't move.")
                (self.tell "“You can open the flap,” she says. “Leave it so they can read the sign without thinking they have to ring.”"))
            (= target bench)
              (do
                (when (not (and (in "bench-agreed" self.story) (in kite.id self.story) (in lime.id self.story)))
                  (raise (RuleError "Check both wide turns with Iona's agreement before setting up at the bench.")))
                (self.tell "You set the box at the dry end of the bench, with room for two people to sit. Water keeps falling from the roof in a straight line just beyond your shoes.")
                (self.tell "You turn the flap toward the pavement. Even from the corner you can see the thick black letters."))
            True (raise (RuleError "Set the book box on the porch shelf or the covered bench.")))
          (setv (get self.positions box) target)
          (self.note "set-out" (+ "You set the book box on " (self.name target) ".")))
      (= verb "return-kit")
        (do
          (when (or (!= item morgan.id) (not (in "set-out" self.story))) (raise (RuleError "Set the books out before returning Morgan's kit to them.")))
          (when (not (all (gfor tool tools (self.carried? tool.id)))) (raise (RuleError "Bring both the square and the notebook back to Morgan.")))
          (for [tool tools] (setv (get self.positions tool.id) morgan-home.id))
          (setv self.ending (if (= (get self.positions box) shelf) "shelf-swap" "bench-swap") self.resolution self.ending)
          (self.note self.ending (get self.story "set-out"))
          (self.tell "Morgan hangs the square up beside the keys and keeps the notebook open while you tell them how it went.")
          (self.tell (if (= self.ending "shelf-swap")
            "“Good,” they say. “Next time Iona wakes up, somebody else's book will have turned up without making a sound.”"
            "“That's a better spot than I thought,” they say. “I'll have a look there on my way round tomorrow. I know which corner you mean now.”")))))

  (defn finish-command [self] None)

  (defn activities [self]
    (lfor goal ["shelf-swap" "bench-swap"] :setv command (self.toward-beat goal)
          :if (and command (not (.startswith command "Go to "))) command))

  (defn toward-beat [self goal]
    (cond
      self.ending None
      (not (in "borrowed-kit" self.story))
        (or (self.go-toward morgan-home.id) "Ask Morgan to lend the tools.")
      (not (all (gfor tool tools (self.carried? tool.id))))
        (next (gfor tool tools :if (not (self.carried? tool.id)) (self.retrieve tool.id)))
      (in "set-out" self.story)
        (or (self.go-toward morgan-home.id) "Return the tools to Morgan.")
      (not (in "heard-iona" self.story))
        (or (self.go-toward iona-home.id) "Ask Iona about the book box.")
      (and (= goal "shelf-swap") (not (in "checked-shelf" self.story)))
        (or (self.go-toward iona-home.id) "Check the porch shelf.")
      (and (= goal "shelf-swap") (!= (get self.positions wedge) shelf))
        (or (self.go-toward iona-home.id) "Level the porch shelf.")
      (and (= goal "bench-swap") (not (in "bench-agreed" self.story)))
        (or (self.go-toward iona-home.id) "Ask Iona about Orchard Bank.")
      (not (self.carried? box)) (self.retrieve box)
      (= goal "shelf-swap") (or (self.go-toward iona-home.id) "Set the box on the shelf.")
      (not (in kite.id self.story)) (or (self.go-toward kite.id) "Check the turn at Kite Rise.")
      (not (in lime.id self.story)) (or (self.go-toward lime.id) "Check the turn at Lime Fold.")
      True (or (self.go-toward orchard.id) "Set the box on the bench.")))

  (defn questions [self]
    (+ (.questions (super)) ["Where is the book box?" "Where is Morgan's square?" "Which district am I in?"]
       (if (in "heard-iona" self.story) ["Is the porch shelf level?" "Which turns have I checked?"] [])))

  (defn query [self command]
    (cond
      (= command "which district am i in")
        (+ "You are in " (.capitalize (. (get by-room self.location) district)) ".")
      (= command "where is the book box")
        (cond
          (self.carried? box) "You are carrying the book box."
          (= (get self.positions box) shelf) (+ "The book box is on the porch shelf at " iona-home.name ".")
          (= (get self.positions box) bench) (+ "The book box is on the covered bench at " orchard.name ".")
          True (+ "The book box is at " (self.name (get self.positions box)) "."))
      (= command "where is morgan's square")
        (if (self.carried? square.id) "You are carrying Morgan's square."
          (+ "Morgan's square is at " (self.name (get self.positions square.id)) "."))
      (= command "is the porch shelf level")
        (if (= (get self.positions wedge) shelf) "Yes. The wedge holds the short foot up." "No. The porch shelf still rocks.")
      (= command "which turns have i checked")
        (do
          (setv checked (lfor turn [kite lime] :if (in turn.id self.story) turn.name))
          (if checked (+ "You checked " (.join " and " checked) ".") "You have not checked either wide turn.")))))

(defn verify-route [goal]
  (setv session (AdventureSession (OverToBirchfield)))
  (print (if (= goal "shelf-swap") "Set the books on the porch shelf" "Bring the books to the covered bench"))
  (print (session.look))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (turn "Examine Morgan’s key ring." "needs them at home")
  (turn "Examine Morgan's gloves." (gloves.attribute "base" context))
  (turn "Take the keys." "unless Morgan lends them")
  (turn "Ask Morgan to lend the tools." "Through Brook Turn")
  (turn "Examine Morgan's notebook." "short back foot")
  (turn "Go to Alder Close." "Alder Close is quiet")
  (turn "Go to Wren Lane." "hall light")
  (turn "Go to Brook Turn." "across the district boundary")
  (turn "Which district am I in?" "Alderbank")
  (turn "Go to Birch Walk." "in Birchfield")
  (turn "Which district am I in?" "Birchfield")
  (turn (+ "Go to " iona-home.name ".") "front path")
  (turn "Ask Iona about the book box." "I was asleep")
  (if (= goal "shelf-swap")
    (do
      (turn "Take the book box." "pick up")
      (turn "Set the box on the shelf." "still rocks")
      (turn "Check the porch shelf." "thin gap")
      (turn "Level the porch shelf." "nothing lifts")
      (turn "Set the box on the shelf." "paperbacks don't move")
      (turn "Where is the book box?" "on the porch shelf")
      (turn "Is the porch shelf level?" "Yes.")
      (assert (= (get session.world.positions box) shelf))
      (assert (= (get session.world.positions wedge) shelf)))
    (do
      (turn "Ask Iona about Orchard Bank." "path by the roots")
      (turn "Take the book box." "pick up")
      (turn "Go to Birch Walk." "in Birchfield")
      (turn "Go to Orchard Bank." "Use Kite Rise and Lime Fold")
      (turn "Go to Kite Rise." "stretch of Kite Rise")
      (turn "Check the turn at Kite Rise." "flat through")
      (turn "Go to Lime Fold." "bend on Lime Fold")
      (turn "Check the turn at Lime Fold." "flat through")
      (turn "Go to Orchard Bank." "empty bench")
      (turn "Set the box on the bench." "dry end")
      (turn "Where is the book box?" "covered bench")
      (turn "Is the porch shelf level?" "still rocks")
      (turn "Which turns have I checked?" "Kite Rise and Lime Fold")
      (assert (= (get session.world.positions box) bench))
      (assert (= (get session.world.positions wedge) iona-home.id))))
  (while (!= session.world.location morgan-home.id)
    (turn (session.world.go-toward morgan-home.id) ""))
  (turn "Return the tools to Morgan." "hangs the square up")
  (turn "Where is Morgan's square?" morgan-home.name)
  (turn "What solved the problem?" (if (= goal "shelf-swap") "porch shelf" "covered bench"))
  (assert (= session.world.ending goal))
  (for [tool tools] (assert (= (get session.world.positions tool.id) morgan-home.id))))

(defn verify []
  (verify-route "shelf-swap")
  (verify-route "bench-swap")
  (print "Checkpoint 015 passed both endings."))

(defn verify-sampler []
  (setv samples (list (playthroughs {"over-to-birchfield" OverToBirchfield} 32 26 :premise "story"))
        endings (set (gfor sample samples (get sample "ending"))))
  (assert (= endings #{"shelf-swap" "bench-swap"}) endings)
  (print "32 shared sampler runs reached both endpoints."))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play (AdventureSession (OverToBirchfield)) False)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (verify)))
