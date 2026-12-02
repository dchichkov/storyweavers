"The Loan Window Bell, a Birchfield story about making room in a queue."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      period "autumn-morning"
      workshop (village.fact "birch-tool-loan")
      wall (village.fact "birch-tool-loan-handle-wall")
      marker (village.fact "birch-tool-loan-handle-wall-location-marker")
      window (village.fact "birch-tool-loan-loan-window")
      bell (village.fact "birch-tool-loan-loan-window-desk-bell")
      bench (village.fact "birch-tool-loan-marking-bench")
      brush (village.fact "birch-tool-loan-marking-bench-bench-brush")
      key (village.fact "birch-tool-loan-kit-bench-key")
      pip (village.fact "birchfield-pip")
      lead (village.fact "birchfield-pip-lead")
      tess (village.one workshop.id "stewards")
      iona (village.one pip.id "owner")
      home (village.one pip.id "home")
      rise (village.one workshop.id "street")
      walk (village.one home.id "street")
      edna (village.fact "edna-marsh")
      edna-home (village.one edna.id "home")
      oona (village.fact "oona-bell")
      claim "clamp-claim-card"
      clamp "chair-clamp"
      sign "quiet-queue-sign"
      ledge "curb-ledge"
      address (get workshop.fields "address"))

(for [room [wall window bench]]
  (assert (= (room.one "building") workshop.id))
  (assert (= (get room.fields "access") "staff")))
(for [[item room slot use] [[marker wall "shelf" "mark"] [bell window "shelf" "ring"]
                           [brush bench "shelf" "sweep"] [key workshop "hook" "adjust"]]]
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (item.allowed? "shift" tess.id)))
(assert (workshop.allowed? "manage" tess.id))
(assert (= (pip.one "equipment") lead.id))
(assert (= (lead.one "used-with") pip.id))
(assert (= (village.initial-placement lead.id) #(home.id "hook")))
(assert (lead.allowed? "shift" iona.id))
(assert (= (lead.one "owner") iona.id))
(assert (in iona.id (oona.targets "parent")))
(assert (in edna.id (iona.targets "neighbor")))

(defn signal-answer [world]
  (cond
    (= (.get world.positions sign) ledge)
      (+ "People will look for their names on the card at the curb. The " (bell.attribute "base" period)
         " desk bell is on the Handle Wall keeper's shelf.")
    (in "heard-tess" world.story) "Visitors ring the bell at the Loan Window. Tess comes to call the next turn."
    True "Tess can tell you how the queue works."))

(defn clamp-answer [world]
  (cond
    (= (.get world.positions clamp) edna.id) (+ edna.name " has the chair clamp.")
    (= (.get world.positions clamp) tess.id) "Tess has the brushed clamp ready at the curb."
    (in "bench-reservation" world.story) "The clamp is reserved for Edna on the Marking Bench."
    (in "heard-tess" world.story) "The clamp is still on the Marking Bench."
    True "Ask Tess about Edna's clamp first."))

(setv LoanWindowBell
  (connected-story
    "The Loan Window Bell" rise.id
    (+ "You are Oona. At " address ", the Loan Window is high enough that you have to stand on your toes "
       "to see the " (bell.attribute "base" period) " bell behind it. It gives one bright note. "
       "Pip answers with one bark and a pull on the lead. Mum waits for all four paws to stop moving. "
       "Edna, beside you, gets as far as \"I've come for—\" and closes her mouth on the rest. "
       "She has brought a piece of thick paper to write her name on if she needs to.")
    "Help Edna borrow a clamp for her kitchen chair. Find a way through the tool-loan queue without crowding Pip."
    {"handed-over-clamp" #("checked-out-now"
      "Edna carries the clamp home with its jaws tucked under her elbow. \"If you sit in the chair tomorrow and it wobbles,\" she says, \"you are allowed to tell me.\"")
     "kept-ednas-place" #("reserved-at-bench"
      "Edna slips the card into her coat pocket and goes home for her glasses. Pip lies across Mum's shoe. The next person reads the new sign and looks up at Tess.")}
    #(
      (Beat "heard-edna" "hear-edna" edna.id
        (+ "\"Which tool are you waiting for?\" you ask. Edna puts a finger over the piece of paper so the corner won't curl. "
           "\"A small clamp. The back of my kitchen chair is coming away at the joint. I've got the glue. "
           "I thought I'd borrow the clamp rather than put it on the pile of things I only use once.\" "
           "She hands you the card. \"Will you show Tess? I always seem to start talking just when the bell goes.\"")
        "Edna gave you her claim card and asked you to help her borrow a chair clamp."
        :reveal #(#(claim "pack")) :pattern "ask ?thing about the chair")
      (Beat "heard-tess" "hear-tess" tess.id
        (+ "You hold up Edna's card. Tess touches its edge with a dusty finger. \"I remember the chair. Little clamp, red screw. "
           "It's on the Marking Bench. The key's on the hook by the Handle Wall marker.\" "
           "She looks back at the Loan Window. \"When I'm inside, people call me with that bell. "
           "A card on the ledge would work while I'm out here. I can move the bell if we switch.\"")
        "Tess showed you how a written queue could replace the bell and where Edna's clamp waited."
        :after #("heard-edna") :carry #(claim) :pattern "show the claim card to ?thing")
      (Beat "walked-home" "clear-queue" iona.id
        (+ "\"Could Pip go home with you for a bit?\" you ask. Mum runs the loop of the lead all the way onto her wrist. "
           "\"Yes. Let's give it a corner without a bell in it.\" Pip swings around so fast the "
           (lead.attribute "hue" period) " strap brushes Mum's boot. "
           "At the end of Kite Rise she puts up a hand to say she has it, and the two of them go on towards Birch Walk.")
        "Iona took Pip home on its own lead, leaving a clear space by the window."
        :after #("heard-tess") :group "queue-plan" :reveal #(#(iona.id home.id) #(pip.id home.id))
        :pattern "ask ?thing to take pip home")
      (Beat "prepared-clamp" "prepare-clamp" tess.id
        (+ "\"Can Edna have the clamp now?\" you ask. Tess takes the bench key from its hook. "
           "\"Give me a moment to get the old shavings out of the thread.\" "
           "Through the staff doorway you see her stop at the Handle Wall marker. From the Marking Bench comes the short "
           "rasp of the brush. When she comes back, she opens and closes the clamp once for Edna to see.")
        "Tess used the bench key and brush, then brought the clean clamp out from the Marking Bench."
        :after #("walked-home") :reveal #(#(clamp tess.id) #(key.id tess.id))
        :pattern "ask ?thing to prepare the clamp")
      (Beat "handed-over-clamp" "issue-clamp" tess.id
        (+ "You give Tess the card. Tess crosses it off and hands Edna the clamp with the screw shut. "
           "\"Keep it until the glue has set,\" she says. \"Let the chair have a day to itself.\" "
           "Edna takes it by the middle and tries the weight in both hands.")
        "Tess logged the card and handed the prepared clamp to Edna during today's bell queue."
        :after #("prepared-clamp") :carry #(claim) :reveal #(#(claim tess.id) #(clamp edna.id) #(edna.id edna-home.id))
        :pattern "give the claim card to ?thing")
      (Beat "quiet-queue" "change-signal" tess.id
        (+ "\"Could you use a sign here while Pip waits with Mum?\" you ask. Tess watches Pip round itself against Mum's boot. "
           "\"While I can see the ledge, yes. Point your pencil at the first name, and I'll know who's next.\" "
           "She collects the desk bell herself and sets it on the high keeper's shelf at the Handle Wall, beside the marker. "
           "Then she brings out a card stiff enough to stay flat under the pencil.")
        "With the bell safely stowed by Tess, the curb ledge carries a visible queue card."
        :after #("heard-tess") :group "queue-plan" :reveal #(#(bell.id wall.id) #(sign ledge))
        :pattern "ask ?thing for a quiet queue")
      (Beat "bench-reservation" "reserve-bench" tess.id
        (+ "You point to Edna's name. \"Could she collect her clamp after she goes home for her glasses?\" "
           "Tess writes HOLD beneath it. \"I'll keep the clamp at the Marking Bench and brush it before I hand it over. "
           "When Edna comes back, she can show me her own card and I'll know where we left off.\"")
        "Tess reserved the clamp on the Marking Bench for Edna's return."
        :after #("quiet-queue") :pattern "ask ?thing to hold the clamp")
      (Beat "kept-ednas-place" "return-claim" edna.id
        (+ "You show Edna the word HOLD on the big card and return her little one. "
           "\"Now you can come back when you're ready,\" you say. Edna reads the ledge card without looking up at the window. "
           "\"Yes,\" she says. \"And this time I know exactly what to say when I get here.\"")
        "Edna took her claim card home while Tess kept her place in the written queue and held the clamp at the bench."
        :after #("bench-reservation") :carry #(claim) :reveal #(#(claim edna.id) #(edna.id edna-home.id))
        :pattern "return the claim card to ?thing"))
    :rooms [rise.id walk.id home.id edna-home.id workshop.id window.id wall.id bench.id]
    :cast {iona.id rise.id tess.id rise.id edna.id rise.id}
    :props {marker.id None bell.id None brush.id None key.id None pip.id rise.id lead.id pip.id
            clamp bench.id claim edna.id sign None ledge rise.id}
    :local {claim (Entity "item" "the claim card" #("card" "claim") "Edna has pencilled her name on a card as thick as a postcard.")
            clamp (Entity "feature" "the chair clamp" #("clamp") "A small clamp with a red screw and a little wood dust in its thread.")
            sign (Entity "feature" "the quiet queue sign" #("sign") "A card headed WAIT HERE. Tess can see the first name from the curb.")
            ledge (Entity "feature" "the curb ledge" #("ledge") "A low ledge by the public side of the window. A pencil fits in the narrow joint.")}
    :details {rise.id (+ "You're on the public pavement outside " address ". "
                        "The keeper can speak to people here without anyone going in through the staff door.")
              walk.id "You follow the fronts of the houses on Birch Walk. The loudest thing here is a bicycle freewheel."
              home.id (+ home.name " has a sheltered front path with room for Mum and Pip.")
              pip.id (+ "Pip's " (pip.attribute "back" period) " back is level with your knee. When it settles, the lead dips into a loop.")
              lead.id (+ "Pip's " (lead.attribute "hue" period) " walking lead clips to its collar.")
              bell.id (+ "The " (bell.attribute "base" period) " desk bell sits on the Loan Window keeper's shelf.")
              marker.id "The location marker identifies the Handle Wall shelf."
              brush.id (+ "The " (brush.attribute "base" period) " bench brush lives on the Marking Bench shelf.")
              key.id "Tess keeps the bench key on the workshop hook."}
    :aliases {tess.id #("tess" "keeper") edna.id #("edna") iona.id #("iona" "mum")
              bell.id #("bell" "desk bell") lead.id #("lead")}
    :fixtures [marker.id bell.id brush.id key.id lead.id]
    :closed [workshop.id window.id wall.id bench.id]
    :answers {"where is pip" (fn [world]
               (if (= (.get world.positions pip.id) home.id)
                   (+ "Pip is with " iona.name " at " home.name ".")
                   (+ "Pip is with " iona.name " beside the queue on " rise.name ".")))
              "where is the claim card" (fn [world] (at-item world claim))
              "where is the bench key" (fn [world] (at-item world key.id))
              "who has the clamp" clamp-answer
              "how are people called" signal-answer}
    :village village))

(defn verify-route [expected]
  (setv session (AdventureSession (instance LoanWindowBell)))
  (defn command [line part]
    (setv reply (session.turn line))
    (assert (in part reply) #(line part reply))
    (print (+ "> " line "\n" reply "\n")))
  (print (+ "## " (if (= expected "checked-out-now") "Bring the clamp out now" "Keep Edna's place")
            "\n\n" (session.look) "\n"))
  (command "Go to 50 Kite Rise." "closed to visitors")
  (command "Where is Pip?" rise.name)
  (command "Where is the claim card?" edna.name)
  (command "Who has the clamp?" "Ask Tess")
  (command "Ask Edna about the chair." "hands you the card")
  (command "Where is the claim card?" "carrying")
  (command "Show the claim card to Tess." "key's on the hook")
  (command "How are people called?" window.name)
  (command "Who has the clamp?" bench.name)
  (if (= expected "checked-out-now")
    (do
      (command "Ask Mum to take Pip home." "towards Birch Walk")
      (command "Where is Pip?" home.name)
      (command "Ask Tess for a quiet queue." "already made your choice")
      (command "Give the claim card to Tess." "something to discover")
      (assert (session.world.carried? claim))
      (command "Ask Tess to prepare the clamp." "rasp of the brush")
      (command "Who has the clamp?" "Tess has")
      (command "Where is the bench key?" tess.name)
      (command "Give the claim card to Tess." "screw shut")
      (command "How are people called?" window.name)
      (command "Where is the claim card?" tess.name)
      (command "Who has the clamp?" edna.name)
      (assert (= (get session.world.positions pip.id) home.id))
      (assert (= (get session.world.positions lead.id) pip.id))
      (assert (= (get session.world.positions bell.id) window.id))
      (assert (= (get session.world.positions clamp) edna.id))
      (assert (= (get session.world.positions edna.id) edna-home.id))
      (assert (is (.get session.world.positions sign) None)))
    (do
      (command "Ask Tess for a quiet queue." "high keeper's shelf")
      (command "How are people called?" wall.name)
      (command "Ask Mum to take Pip home." "already made your choice")
      (command "Return the claim card to Edna." "something to discover")
      (assert (session.world.carried? claim))
      (command "Ask Tess to hold the clamp." "HOLD")
      (command "Who has the clamp?" "reserved for Edna")
      (command "Return the claim card to Edna." "exactly what to say")
      (command "Where is Pip?" rise.name)
      (command "Where is the claim card?" edna.name)
      (command "Where is the bench key?" workshop.name)
      (assert (= (get session.world.positions lead.id) pip.id))
      (assert (= (get session.world.positions bell.id) wall.id))
      (assert (= (get session.world.positions sign) ledge))
      (assert (= (get session.world.positions key.id) workshop.id))
      (assert (= (get session.world.positions edna.id) edna-home.id))
      (assert (= (get session.world.positions clamp) bench.id))))
  (command "What solved the problem?" (if (= expected "checked-out-now") "handed the prepared clamp" "kept her place"))
  (assert (= session.world.ending expected)))

(defn verify-sampler []
  (setv endings (Counter (gfor seed (range 64)
                           (get (sample-one LoanWindowBell (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"checked-out-now" "reserved-at-bench"}))
  (assert (= (sum (.values endings)) 64))
  (print (dict endings)))

(when (= __name__ "__main__")
  (match (cut sys.argv 1 None)
    ["--play"] (play-connected LoanWindowBell)
    ["--check-sampler"] (verify-sampler)
    _ (do (verify-route "checked-out-now") (verify-route "reserved-at-bench"))))
