"The Chalk Course, a Brook Turn story about making the rules of a game."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [playthroughs])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "summer-afternoon"
      scoop (village.fact "alderbank-dot-feed-scoop")
      mat (village.fact "alderbank-23-brook-turn-doormat")
      spanner (village.fact "jules-penn-pedal-spanner")
      jules-bag (village.fact "jules-penn-cloth-bag")
      pencil (village.fact "jules-penn-pencil")
      jules-tin (village.fact "jules-penn-pocket-tin")
      rope (village.fact "rafi-penn-jump-rope")
      rafi-bag (village.fact "rafi-penn-cloth-bag")
      rafi-tin (village.fact "rafi-penn-pocket-tin")
      bottle (village.fact "rafi-penn-water-bottle")
      home (village.one mat.id "owner")
      street (village.one home.id "street")
      jules (village.one spanner.id "owner")
      rafi (village.one rope.id "owner")
      dot (village.one scoop.id "used-with")
      elin (village.fact "elin-venn")
      equipment [scoop mat spanner jules-bag pencil jules-tin rope rafi-bag rafi-tin bottle]
      equipment-ids (set (gfor item equipment item.id))
      jules-kit [scoop spanner jules-bag pencil jules-tin]
      rafi-kit [rope rafi-bag rafi-tin bottle]
      ;; Episode fixtures and contents belong to this scene.
      yard "penn-back-yard"
      pen "dot-pen"
      pedal "loose-pedal"
      washer "pedal-washer"
      finish-line "chalk-finish-line"
      scorecard "course-scorecard")

(assert (= (rafi.one "parent") (dot.one "owner") jules.id))
(assert (= (scoop.one "owner") jules.id))
(assert (= (.get jules.fields "role") "mechanic"))
(assert (in (.one elin "parent") (jules.targets "neighbor")))
(assert (= (get home.fields "access") "family"))
(assert (= (get home.fields "approach") "front-path"))
(assert (= (get dot.fields "species") "hen"))
(assert (in home.id (village.adjacent street.id)))
(for [item equipment]
  (assert (= (get (village.initial-placement item.id) 0) home.id)))
(for [[items owner] [[jules-kit jules] [rafi-kit rafi]] item items]
  (assert (= (item.one "owner") owner.id))
  (assert (item.allowed? "lend" owner.id)))
(assert (= (get (village.initial-placement mat.id) 1) "floor"))
(assert (not (get mat.fields "portable")))

(defn object-caption [item]
  (cond
    (= item.id mat.id) (+ "The " (mat.attribute "base" context) " mat is powdered blue at one edge. Rafi uses it to steady his paper when he draws a flag.")
    (= item.id scoop.id) (+ "Dot's " (scoop.attribute "base" context) " scoop clicks like a bell against the side of the feed bin.")
    (= item.id spanner.id) (+ "The " (spanner.attribute "base" context) " pedal spanner has a clean line across the handle where Jules grips it.")
    (= item.id pencil.id) "Jules's pencil is worn down to the length of Rafi's little finger."
    (= item.id jules-bag.id) (+ "The " (jules-bag.attribute "hue" context) " shopping bag has a wide mouth. Jules uses it to carry small things into the yard.")
    (= item.id jules-tin.id) "A shallow tin with an oily thumbprint on the lid. If you tilt it, something small clicks against the edge."
    (= item.id rope.id) "The two handles of the jump rope are different lengths. Rafi knows which one he wants at each end of a line."
    (= item.id rafi-bag.id) (+ "A " (rafi-bag.attribute "hue" context) " cloth bag with Rafi's name written along the inside of one handle.")
    (= item.id rafi-tin.id) "A hinge like a tiny piano hinge. The tin is just deep enough to keep a folded drawing from getting crushed."
    (= item.id bottle.id) (+ "A " (bottle.attribute "base" context) " bottle that makes a hollow note when Rafi knocks it against the railing.")))

(defclass ChalkCourse [Adventure]
  (setv title "The Chalk Course"
        classic-goal "Help Rafi get his chalk course ready. He can ride it with Jules beside him or lead it on foot."
        classic-finish "Rafi has made a game and led the first round."
        opening (+ "You're Elin, at the bend in " street.name
                   ". The " (street.attribute "light" context) " light catches the loose ends of a chalk arrow "
                   "on the Penns' front path. It points away from the street and through the side gate. "
                   "Rafi was going to be the first bicycle rider round his new course. You promised to come see. "
                   "Now he's sitting on the step at " home.name
                   " with a chalk flag on his knees. He keeps listening for the little clank from the yard.")
        help (+ "Go to 23 Brook Turn and ask Rafi about the course. Ask Jules about the pedal and ask him to settle Dot. "
                "Through the side gate, check the pedal. Then borrow the spanner from Jules or ask Rafi for the rope. "
                "WHAT CAN I DO? gives the next steps.")
        entities (| (dfor item equipment item.id (Entity (if (get item.fields "portable") "item" "feature")
                                                        item.name
                                                        (cond
                                                          (= item.id spanner.id) #("spanner" "pedal spanner")
                                                          (= item.id rope.id) #("rope" "jump rope")
                                                          (= item.id mat.id) #("mat" "doormat")
                                                          True #())
                                                        (object-caption item)))
                   {street.id (Entity "room" street.name #()
                                (+ "The bend in " street.name " hides the Penns' gate until you're nearly in front of it. "
                                   "A chalk arrow on the paving points toward the house. Its tail is a thumbprint."))
                    home.id (Entity "room" home.name #("penn house" "front path")
                               "The front step is warm through the soles of your shoes. Jules has brought the household things out to sort them. Rafi sits with a drawing on his knees and watches the side gate.")
                    yard (Entity "room" "the back yard" #("yard" "side gate")
                          "The yard is fenced, with a loop of paving round a strip of grass. Rafi has drawn a chalk ferry, a moon, and a line of steps that are meant to be waves. A bicycle waits by the fence.")
                    jules.id (Entity "person" jules.name #("jules")
                                "Jules has two little arcs of bicycle grease on one wrist. He rubs them with his cuff without quite managing to wipe either one away.")
                    rafi.id (Entity "person" rafi.name #("rafi")
                               (+ "There is a grey smear on one cheek and a chalk mark on Rafi's "
                                  (rafi.attribute "shirt" context) " shirt. He holds his drawing so you see the flag first."))
                    dot.id (Entity "feature" dot.name #("hen")
                               (+ "Dot is a hen, with " (dot.attribute "front" context)
                                  " feathers in front. Even walking slowly, she has the air of going somewhere important."))
                    pen (Entity "feature" "Dot's pen" #("pen" "coop")
                           "The mesh gate stays shut once the latch drops. There is room on the grass outside it for the chalk course to turn.")
                    pedal (Entity "feature" "the pedal" #("pedal" "bicycle")
                             "A small pedal on Rafi's bicycle. The bike leans against the fence.")
                    washer (Entity "feature" "the spare washer" #("washer")
                              "A small silver washer from Jules's tin.")
                    finish-line (Entity "feature" "the finish line" #("line" "finish line")
                                    "The chalk line goes to the edge of the grass. A little flag at the end looks like a fish with one fin.")
                    scorecard (Entity "feature" "Rafi's scorecard" #("scorecard" "score card" "card")
                                  "The other side of the flag drawing. Rafi will use it to keep a record of the first round.")})
        exits {street.id #(home.id) home.id #(street.id yard) yard #(home.id)}
        episodes {"story" (Episode title street.id opening classic-goal
                                    {"course-on-wheels" #("course-on-wheels" "")
                                     "course-on-foot" #("course-on-foot" "")})}
        actions {"ask-course" 1 "ask-pedal" 1 "settle-dot" 1 "inspect-pedal" 1 "borrow-spanner" 2
                  "repair-pedal" 1 "ask-rope" 1 "lay-rope" 1 "start-course" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about the course) (ask-course ?person))"
                     "(rule (ask ?person about the pedal) (ask-pedal ?person))"
                     "(rule (ask ?person to settle dot) (settle-dot ?person))"
                     "(rule (check ?part) (inspect-pedal ?part))"
                     "(rule (borrow ?tool from ?person) (borrow-spanner ?tool ?person))"
                     "(rule (ask ?person to fix the pedal) (repair-pedal ?person))"
                     "(rule (ask ?person for the rope) (ask-rope ?person))"
                     "(rule (lay ?rope beside the line) (lay-rope ?rope))"
                     "(rule (start the course with ?person) (start-course ?person))"))

  (defn __init__ [self]
    (.__init__ (super) street.id
      (| (dfor item equipment item.id (get (village.initial-placement item.id) 0))
         {jules.id home.id rafi.id home.id dot.id yard pen yard pedal yard finish-line yard
          washer jules-tin.id scorecard rafi.id}))
    (setv self.plan None self.pedal-tight False self.laps 0 self.course-leader None))

  (defn scene-detail [self]
    (if (and (= self.location street.id) (not self.history))
      self.opening
      (.scene-detail (super))))

  (defn before-travel [self room]
    (when (and (= room yard) (not (in "yard-invited" self.story)))
      (raise (RuleError "The side gate is shut. Ask Jules before you go through."))))

  (defn room-for [self item]
    (setv place (.get self.positions item))
    (while (in place self.positions)
      (setv place (get self.positions place)))
    (if (= place "pack") self.location place))

  (defn here? [self item]
    (if (and (= item washer) (not self.pedal-tight))
      False
      (or (.here? (super) item)
          (and (not (self.carried? item)) (= (self.room-for item) self.location)))))

  (defn take [self item]
    (setv borrowed (or (and (= item spanner.id) (= self.plan "bike") (not self.pedal-tight))
                       (and (= item rope.id) (= self.plan "foot"))))
    (when (and (in item equipment-ids) (not borrowed))
      (self.require-access item)
      (raise (RuleError (cond
                         (= item mat.id) "The mat stays at the door."
                         (= item spanner.id) "Ask Jules to lend you the spanner."
                         (= item rope.id) "Ask Rafi for the rope. He brought it for his game."
                         True "It belongs to the Penn household. Ask before taking it."))))
    (.take (super) item))

  (defn ask-course [self person]
    (when (!= person rafi.id) (raise (RuleError "Rafi drew the course. Ask him about it.")))
    (self.tell "“What's the little ferry supposed to be?” you ask.")
    (self.tell "Rafi turns the drawing round, then round again. “The ferry goes to the moon. You have to stop at both, even if you're first. That's the rule I made.” He tucks one corner under his thumb. “When he heard that noise, Dad said to leave the bicycle. Do you think I still get to go first?”")
    (self.note "heard-course" "Rafi wants to be the first round his course and show Elin where to stop."))

  (defn invite-to-yard [self person]
    (when (!= person jules.id) (raise (RuleError "Ask Jules about fixing the bike.")))
    (when (not (in "heard-course" self.story))
      (raise (RuleError "Ask Rafi what he was planning first.")))
    (when (in "yard-invited" self.story) (raise (RuleError "Jules has already opened the side gate for you.")))
    (setv (get self.positions rafi.id) yard)
    (self.tell "“I heard you ask about the ferry,” says Jules. “I thought the idea was to race. He spent breakfast on those stops, didn't he?”")
    (self.tell "He opens the side gate, and Rafi goes ahead to check the chalk. “Have a look at the pedal,” Jules says. “It hasn't come off, and that doesn't mean it's ready to ride. I can use the spanner if you want wheels. If Rafi would rather get going on his feet, I'll still come and see.”")
    (self.note "yard-invited" "Jules opened the gate and offered to help with either version of the course."))

  (defn settle-dot [self person]
    (when (not (and (= person jules.id) (in "yard-invited" self.story)
                    (scoop.allowed? "shift" person) (= (get scoop.fields "use") "feed")))
      (raise (RuleError "Get Jules's permission to use the yard first.")))
    (when (in "dot-settled" self.story) (raise (RuleError "Dot is already in her pen.")))
    (setv (get self.positions dot.id) pen
          (get self.positions scoop.id) pen
          (get self.positions jules.id) yard
          (get self.positions jules-bag.id) yard
          (get self.positions jules-tin.id) jules-bag.id
          (get self.positions pencil.id) jules-bag.id
          (get self.positions spanner.id) jules.id
          (get self.positions rafi-bag.id) yard
          (get self.positions rafi-tin.id) rafi-bag.id
          (get self.positions bottle.id) rafi-bag.id
          (get self.positions rope.id) rafi-bag.id)
    (self.tell "“Can we make sure Dot doesn't get in the way?” you ask. Jules lifts the scoop. It gives one small ring against the bin.")
    (self.tell "Dot runs to the pen as if she'd thought of it herself. Jules puts the scoop inside the gate and drops the latch. Dot begins to eat. “There. She's got her own game now.” He brings the bags through the side gate, with his pencil and pocket tin in the shop bag and the spanner in his hand.")
    (self.note "dot-settled" "Jules fed Dot inside her pen and latched the mesh gate."))

  (defn check-pedal [self item]
    (when (!= item pedal) (raise (RuleError "Check the pedal on Rafi's bicycle.")))
    (when self.pedal-tight (raise (RuleError "Jules has fixed the pedal. It turns without wobbling.")))
    (self.tell "You keep a hand on the fence and turn the pedal with a fingertip. The outer end rocks sideways as it goes round. That was what you heard from the street. The chalk ferry is hardly two steps away.")
    (self.note "pedal-checked" "Elin checked the bicycle and found that the pedal was still loose."))

  (defn choose-course [self plan]
    (when self.plan (raise (RuleError "You've already started setting up a course with Rafi.")))
    (when (not (and (in "pedal-checked" self.story) (in "dot-settled" self.story)))
      (raise (RuleError "Ask Jules to settle Dot and check the pedal first.")))
    (setv self.plan plan))

  (defn borrow-spanner [self tool person]
    (when (not (and (= tool spanner.id) (= person jules.id) (spanner.allowed? "lend" person)))
      (raise (RuleError "Ask Jules to lend you his pedal spanner.")))
    (self.require-access person)
    (self.choose-course "bike")
    (setv (get self.positions tool) "pack")
    (self.tell "“Could I pass things to you?” you ask. Jules sets the spanner across your palm. It is heavier at one end than you expected.")
    (self.tell "“That's usually the best way to help,” he says. “Rafi can stay up by the line and tell us when it stops making that noise.”"))

  (defn repair-pedal [self person]
    (when (!= person jules.id) (raise (RuleError "Jules can check and fix the bike.")))
    (when (not (and (= self.plan "bike") (self.carried? spanner.id)))
      (raise (RuleError "Bring Jules his spanner first.")))
    (setv self.pedal-tight True
          (get self.positions washer) pedal
          (get self.positions spanner.id) jules-bag.id)
    (self.tell "You hand Jules the spanner. He opens his pocket tin, shakes a washer into his palm and fits it to the pedal. When he's finished, he spins the pedal, checks the brake, and drops the spanner into his bag.")
    (self.tell "Rafi tilts his head. “I can't tell you when the noise stopped. I missed it stopping.”")
    (self.tell "“That's a fair report,” Jules says. “I'll walk beside you for the first round.”")
    (self.note "pedal-fixed" "Jules repaired and checked the pedal with the spanner. Its spare washer is on the bike."))

  (defn ask-rope [self person]
    (when (not (and (= person rafi.id) (rope.allowed? "lend" person)))
      (raise (RuleError "The rope is Rafi's. Ask him whether he'd like to use it.")))
    (self.choose-course "foot")
    (setv (get self.positions rope.id) "pack")
    (self.tell "“How far can we go on our feet?” you ask.")
    (self.tell "“All the same places.” Rafi pulls the rope out of his bag and gives you the middle so the handles don't bang together. “Put it on the grass right by the line. When we get back, you can do one jump if you like. Feet can stop on a moon much easier than wheels.”"))

  (defn lay-rope [self item]
    (when (not (and (= item rope.id) (= self.plan "foot") (self.carried? item)))
      (raise (RuleError "Borrow Rafi's jump rope and bring it to the line.")))
    (when (!= self.location yard) (raise (RuleError "Set the rope beside the finish line in the yard.")))
    (setv (get self.positions item) finish-line)
    (self.tell "You put the rope on the grass, clear of the paved loop. Rafi moves one handle so the two ends meet. “It can be a round place for people who've got back,” he says. “Like where the ferries go.”")
    (self.note "rope-laid" "The jump rope marks the end of the walking course on the grass."))

  (defn start-course [self person]
    (when (!= person rafi.id) (raise (RuleError "Rafi drew this course. Ask him to lead it.")))
    (cond
      (= self.plan "bike")
        (do
          (when (not self.pedal-tight) (raise (RuleError "Let Jules fix and check the pedal before anyone rides.")))
          (self.tell "Rafi pushes off with one foot. Jules keeps pace. The ferry makes them stop almost immediately. “We have to wait for water,” Rafi says, looking down at the painted waves. Jules stands as still as if there were real water there.")
          (self.tell "They go on to the moon, then back to the gate. Rafi puts both feet down exactly on the chalk line. “First rider,” he says, looking straight at you. “Can that be the name of a job?”")
          (setv self.ending "course-on-wheels"))
      (= self.plan "foot")
        (do
          (when (!= (get self.positions rope.id) finish-line) (raise (RuleError "Set the rope beside the line first.")))
          (self.tell "Rafi sets off with both arms out. The ferry wants foot passengers today. At the moon he makes you stop with your toes on the thin edge of the chalk. Jules stays back two steps and asks for a ticket.")
          (self.tell "On the last turn Rafi calls, “All aboard the grass!” You step into the rope circle after him. He leaves the bicycle leaning where it was. “Next time,” he says, “I might want to make a bigger moon.”")
          (setv self.ending "course-on-foot"))
      True (raise (RuleError "Choose the spanner or the rope with Rafi and Jules first.")))
    (setv self.laps 1 self.course-leader rafi.id self.resolution self.ending
          (get self.positions scorecard) rafi-tin.id (get self.positions bottle.id) rafi.id)
    (self.tell "Rafi borrows Jules's pencil and draws one tally on the back of the flag. He puts the pencil back and folds the scorecard into his tin. Then he drinks from his bottle and holds it out for you to feel how cold the outside is.")
    (self.note self.ending
          (if (= self.plan "bike")
            "Jules fixed the pedal, and Rafi led the first round on his bicycle."
            "Rafi marked a finish with the rope and led the first round on foot.")))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "ask-course") (self.ask-course item)
      (= verb "ask-pedal") (self.invite-to-yard item)
      (= verb "settle-dot") (self.settle-dot item)
      (= verb "inspect-pedal") (self.check-pedal item)
      (= verb "borrow-spanner") (self.borrow-spanner item target)
      (= verb "repair-pedal") (self.repair-pedal item)
      (= verb "ask-rope") (self.ask-rope item)
      (= verb "lay-rope") (self.lay-rope item)
      (= verb "start-course") (self.start-course item)
      True (.scene-action (super) verb item target)))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (in "heard-course" self.story)) (or (self.go-toward home.id) "Ask Rafi about the course.")
      (not (in "yard-invited" self.story)) (or (self.go-toward home.id) "Ask Jules about the pedal.")
      (not (in "dot-settled" self.story)) (or (self.go-toward home.id) "Ask Jules to settle Dot.")
      (not (in "pedal-checked" self.story)) (or (self.go-toward yard) "Check the pedal.")
      (and (not self.plan) (= goal "course-on-wheels"))
        (or (self.go-toward yard) (+ "Borrow " spanner.name " from Jules."))
      (not self.plan) (or (self.go-toward yard) "Ask Rafi for the rope.")
      (and (= self.plan "bike") (not self.pedal-tight))
        (if (self.carried? spanner.id)
          (or (self.go-toward yard) "Ask Jules to fix the pedal.")
          (self.retrieve spanner.id))
      (and (= self.plan "foot") (!= (get self.positions rope.id) finish-line))
        (if (self.carried? rope.id)
          (or (self.go-toward yard) (+ "Lay " rope.name " beside the line."))
          (self.retrieve rope.id))
      True (or (self.go-toward yard) "Start the course with Rafi.")))

  (defn activities [self]
    (setv commands (dict.fromkeys
                    (lfor goal ["course-on-wheels" "course-on-foot"]
                          (self.toward-beat goal))))
    (lfor command commands :if (and command (not (.startswith command "Go to "))) command))

  (defn questions [self]
    (+ (.questions (super)) ["Who is leading the course?" "Is the pedal fixed?" "Where is Dot?"]
       (if self.ending ["How many rounds did Rafi finish?" "Where is the scorecard?"] [])))

  (defn query [self command]
    (cond
      (= command "who is leading the course")
        (cond self.course-leader (+ (self.name self.course-leader) " led the course "
                                     (if (= self.plan "bike") "on his bicycle." "on foot."))
              (in "heard-course" self.story) "Rafi wants to lead. His course hasn't started yet."
              True "Ask Rafi about his course.")
      (= command "is the pedal fixed")
        (cond self.pedal-tight "Yes. Jules fixed and checked the pedal."
              (in "pedal-checked" self.story) "No. The pedal still wobbles."
              True "Check the pedal in the yard first.")
      (= command "where is dot")
        (cond (= (get self.positions dot.id) pen) "Dot is in her pen. Jules closed the gate."
              (in yard self.visited) "Dot is still in the yard."
              True "You haven't seen Dot yet.")
      (in command #("where is the spanner" "where is jules's pedal spanner"))
        (cond (self.carried? spanner.id) "You're carrying the spanner."
              (= (get self.positions spanner.id) jules-bag.id) "Jules put the spanner back in his cloth bag."
              (= (get self.positions spanner.id) jules.id) "Jules has the spanner in his hand."
              (in home.id self.visited) "The spanner is at the house."
              True "You haven't seen the spanner yet.")
      (in command #("where is the rope" "where is rafi's jump rope"))
        (cond (self.carried? rope.id) "You're carrying Rafi's jump rope."
              (= (get self.positions rope.id) finish-line) "The rope is on the grass beside the finish line."
              (= (get self.positions rope.id) rafi-bag.id) "The rope is in Rafi's cloth bag."
              (in home.id self.visited) "The rope is at the house."
              True "You haven't seen the rope yet.")
      (= command "how many rounds did rafi finish")
        (if (= self.laps 1) "Rafi finished one round." "Rafi hasn't finished a round yet.")
      (= command "where is the scorecard")
        (cond (= (get self.positions scorecard) rafi-tin.id) "Rafi folded the scorecard into his pocket tin."
              (in "heard-course" self.story) "Rafi still has the flag drawing in his hand."
              True "Ask Rafi about the course."))))

(defn verify-route [wheels]
  (setv session (AdventureSession (ChalkCourse)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (if wheels "--- On wheels ---" "--- On foot ---"))
  (print (+ (session.look) "\n"))
  (turn "Go to 23 Brook Turn." "drawing on his knees")
  (turn "Go to the yard." "side gate is shut")
  (turn "Take the doormat." "mat stays at the door")
  (turn "Ask Jules about the pedal." "Ask Rafi")
  (turn "Ask Rafi about the course." "Do you think I still get to go first?")
  (turn "Who is leading the course?" "hasn't started")
  (turn "Ask Jules about the pedal." "If Rafi would rather get going on his feet")
  (turn "Ask Jules to settle Dot." "She's got her own game now")
  (assert (= (get session.world.positions dot.id) (get session.world.positions scoop.id) pen))
  (assert (= (get session.world.positions mat.id) home.id))
  (turn "Go to the back yard." "a moon")
  (turn "Where is Dot?" "in her pen")
  (turn "Check the pedal." "rocks sideways")
  (turn "Is the pedal fixed?" "still wobbles")
  (turn "How many rounds did Rafi finish?" "hasn't finished a round yet")
  (if wheels
    (do
      (turn (+ "Borrow " spanner.name " from Jules.") "heavier at one end")
      (assert (session.world.carried? spanner.id))
      (turn "Start the course with Rafi." "fix and check the pedal")
      (turn "Where is the spanner?" "carrying the spanner")
      (turn "Drop the spanner." "set down")
      (turn "Take Jules's pedal spanner." "pick up")
      (assert (session.world.carried? spanner.id))
      (turn "Ask Jules to fix the pedal." "can't tell you when the noise stopped")
      (assert (= (get session.world.positions washer) pedal))
      (turn "Where is the spanner?" "back in his cloth bag"))
    (do
      (turn "Ask Rafi for the rope." "stop on a moon")
      (assert (session.world.carried? rope.id))
      (turn "Start the course with Rafi." "beside the line first")
      (turn (+ "Lay " rope.name " beside the line.") "where the ferries go")
      (turn "Where is the rope?" "on the grass beside the finish line")))
  (turn "Start the course with Rafi." (if wheels "First rider" "All aboard the grass"))
  (assert (= session.world.ending (if wheels "course-on-wheels" "course-on-foot")))
  (assert (= session.world.laps 1))
  (assert (= (get session.world.positions scorecard) rafi-tin.id))
  (assert (= (get session.world.positions bottle.id) rafi.id))
  (assert (= session.world.pedal-tight wheels))
  (assert (= (get session.world.positions rope.id) (if wheels rafi-bag.id finish-line)))
  (turn "Who is leading the course?" (if wheels "on his bicycle" "on foot"))
  (turn "Is the pedal fixed?" (if wheels "fixed and checked" "still wobbles"))
  (turn "How many rounds did Rafi finish?" "finished one round")
  (turn "Where is the scorecard?" "folded the scorecard into his pocket tin")
  (turn "What solved the problem?" (if wheels "fixed the pedal" "marked a finish")))

(defn verify []
  (verify-route True)
  (verify-route False)
  (print "Checkpoint 013 passed both endings."))

(defn verify-sampler []
  (setv samples (list (playthroughs {"the-chalk-course" ChalkCourse} 20 1713 :premise "story"))
        endings (set (gfor sample samples (get sample "ending"))))
  (assert (= endings #{"course-on-wheels" "course-on-foot"}) endings)
  (assert (all (gfor sample samples (get sample "questions"))))
  (print "20 Storylisps samples reached both endings."))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play (AdventureSession (ChalkCourse)) False)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (verify)))
