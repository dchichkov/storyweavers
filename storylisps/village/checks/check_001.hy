"Rain on the rail, a playable verification of Alderbank's first ten files."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Beat Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "spring-dusk"
      card (village.fact "alderbank-event-card")
      [board] (village.linked card.id "kept-at")
      [hall] (village.linked board.id "building")
      [lane] (village.linked hall.id "street")
      [ida] (village.linked card.id "tended-by")
      kit (village.fact "kit-vale")
      [home] (village.linked kit.id "home")
      [nora] (village.linked kit.id "parent")
      dog (village.fact "bramble")
      lead (village.fact "bramble-lead")
      sleeve "recipe-sleeve"
      initial-slot (get card.fields "slot")
      safe-slot (next (gfor [id traits] (.items board.slots)
                        :if (and (= (.get traits "access") "public")
                                 (= (.get traits "cover") "full")
                                 (= (.get traits "exposure") "still"))
                        id))
      card-shifters (get card.permissions "shift"))

(assert (= (get card.links "owner") [hall.id]))
(assert (in kit.id (get ida.links "grandchild")))
(assert (in dog.id (get nora.links "pets")))
(assert (in lead.id (get dog.links "equipment")))
(assert (= (get lead.links "kept-at") [home.id]))

(defn text-name [id] (.replace id "-" " "))

(defn event-time []
  (+ (.capitalize (get card.fields "day")) " at "
     (.format "{:02d}:{:02d}" (get card.fields "hour") (get card.fields "minute"))))

(defn add-entity [fact kind aliases detail]
  (Entity kind fact.name aliases detail))

(defclass RainOnTheRail [Adventure]
  (setv title "Rain on the Rail"
        classic-goal "Keep the mending table notice dry and readable for the next person who walks by."
        classic-finish "The next visitor can read about the mending table."
        help "At the notice board, ask Ida how to help and ask Kit about the steps. You can help Ida move the card or look for a clear cover at 4 Wren Lane."
        entities
        {lane.id (add-entity lane "room" #()
                   (+ "At dusk the stream has a voice again. Its chatter follows you onto "
                      lane.name ", where the " (lane.attribute "light" context)
                      " light makes the road and the footpath almost the same color. At the lit hall porch,"
                      " someone in a dark coat is trying to hold a white card flat against the wind."))
         hall.id (add-entity hall "room" #("hall")
                   (+ "Rain drums on the roof of " hall.name ". The main door is shut. Its porch light"
                      " makes a small island on the pavement and a second one upside down in the puddle."))
         board.id (add-entity board "room" #("notice board")
                    (+ "A few drops reach " board.name ". The public rail runs all the way from the steps"
                       " to the dry end under the roof. Kit is trying to read the card over Ida's elbow."))
         home.id (add-entity home "room" #("number four")
                   (+ "You stop outside " (get home.fields "address") ". Nora holds the kitchen door"
                      " ajar with her foot. A stripe of yellow light falls over the mat."))
         ida.id (add-entity ida "person" #("ida")
                  (+ ida.name "'s " (ida.attribute "coat" context) " coat is starting to darken at the shoulders."
                     " She presses the notice with her palm whenever the wind comes up."))
         kit.id (add-entity kit "person" #("kit")
                  (+ kit.name " keeps pulling the hood of his " (kit.attribute "coat" context)
                     " coat away from his eyes. He has the look of someone waiting to finish a sentence."))
         nora.id (add-entity nora "person" #("nora") (+ nora.name " stands by the door with one slipper on the mat."))
         dog.id (add-entity dog "animal" #("dog")
                  (+ dog.name " watches from the step. One paw rests on the mat, as close to the rain as he cares to get."))
         lead.id (add-entity lead "item" #("lead") (+ lead.name " hangs by the door in a loose red loop."))
         sleeve (Entity "item" "the clear sleeve" #("sleeve" "cover")
                  "A clear plastic sleeve from Nora's recipe folder. The closed edge can face into the rain.")
         card.id (add-entity card "item" #("event card" "card")
                   (+ card.name " lists the " (get card.fields "event") " table for " (event-time)
                      ". Even the little drawing of a needle at the bottom is still sharp."))}
        exits {lane.id #(home.id hall.id) home.id #(lane.id) hall.id #(lane.id board.id) board.id #(hall.id)}
        episodes {"story" (Episode title lane.id (. (get entities lane.id) detail) classic-goal
                            {"moved-notice" #("moved-notice" "")
                             "covered-in-place" #("covered-in-place" "")})}
        beats #(
          (Beat "checked-notice" "check-notice" ida.id
                (+ "You ask, \"How can I help?\"\nIda squints at the paper. \"Which part of the rail is taking rain?"
                   " I've got people coming with shirts missing buttons. If the notice goes to pulp,"
                   " they'll come on the wrong day and try the locked door.\"")
                "You checked how to help."
                :pattern "ask ?thing how to help")
          (Beat "read-from-steps" "talk-steps" kit.id
                (+ "You ask, \"Are the steps your usual reading spot?\"\n\"It's where Mum waits with Bramble,\""
                   " Kit says. \"I read the signs to her. I can read this one all the way from there if it stays"
                   " by the steps. Under the roof I'd have to come up on my own. Bramble hates the last step.\" He looks back at the"
                   " house. \"Nora has a clear thing in the kitchen that she puts recipes in when we're making buns.\"")
                "Kit explained why families read the card from the steps."
                :pattern "ask ?thing about the steps")
          (Beat "borrowed-cover" "ask-cover" nora.id
                (+ "You say, \"Could we borrow one of your recipe sleeves for the sign?\"\nNora looks down at"
                   " Bramble. \"Hold that thought. If I open the door wider, he'll come out and then ask to"
                   " come straight back in.\" She eases the door shut and opens it again with a clear sleeve."
                   " \"Here. Turn the shut edge up, or it'll be a very tidy bag of rainwater.\"")
                "Nora left a clear sleeve on the step for the notice."
                :after #("read-from-steps") :reveal #(#(sleeve "here"))
                :pattern "ask ?thing for a cover"))
        seed-rules #("(rule (tell ?person about the rain) (report-rain ?person))"
                     "(rule (give the sleeve to ?person) (fit-cover ?person))")
        actions {"report-rain" 1 "fit-cover" 1}
        predicates {})

  (defn __init__ [self]
    (.__init__ (super) lane.id {ida.id board.id kit.id board.id nora.id home.id dog.id home.id
                              lead.id home.id card.id initial-slot}))

  (defn here? [self id]
    (cond
      (= id card.id) (and (= self.location board.id) (in (get self.positions id) board.slots))
      (= (.get self.positions id) "around-card") (= self.location board.id)
      True (.here? (super) id)))

  (defn take [self id]
    (self.require-access id)
    (when (and (= id card.id) (not (in "visitor" (get card.permissions "take"))))
      (raise (RuleError "Visitors can read the card in place.")))
    (when (= id lead.id) (raise (RuleError (+ "Ask " nora.name " before taking the lead."))))
    (.take (super) id))

  (defn scene-action [self verb item target]
    (when (not (in verb #("report-rain" "fit-cover"))) (return (.scene-action (super) verb item target)))
    (self.require-access item)
    (when (not (in item card-shifters))
      (raise (RuleError (+ (self.name item) " cannot move the public card."))))
    (when (not (in "checked-notice" self.story))
      (raise (RuleError "Ask how to help first.")))
    (if (= verb "report-rain")
      (do
        (setv (get self.positions card.id) safe-slot self.ending "moved-notice")
        (self.note self.ending (+ (self.name item) " clipped the notice at the " (text-name safe-slot) "."))
        (self.tell "You say, \"Rain is coming in at the open end.\"")
        (self.tell "Ida glances at the ink. \"Then let's move it under the roof, before Saturday turns into a blue smudge.\"")
        (self.tell (get self.story self.ending))
        (self.tell "\"Still two o'clock,\" Kit calls from beside her. He goes back down one step.")
        (self.tell "\"I'll tell Mum when I see her. Maybe we can show Bramble the ramp next time.\""))
      (do
        (when (not (self.carried? sleeve)) (raise (RuleError "Bring the clear sleeve from Nora first.")))
        (setv (get self.positions sleeve) "around-card" self.ending "covered-in-place")
        (self.note self.ending "Ida fitted the clear sleeve so the card could stay at the open end.")
        (self.tell "You hand Ida the sleeve. \"Nora says the shut edge goes up.\"")
        (self.tell "\"She's right about that,\" Ida says. She slips in the card, turns the seam up, and closes the clip over the plastic.")
        (self.tell "A drop races down the sleeve. Kit backs down the steps until only his yellow hood shows above the rail.")
        (self.tell "\"Two o'clock Saturday,\" he calls. \"I can still read it from here. Tell Nora her bun thing worked.\"")))
    (setv self.resolution self.ending))

  (defn activities [self]
    (+ (.activities (super))
       (if (and (self.here? ida.id) (in "checked-notice" self.story))
         (+ ["Tell Ida about the rain."] (if (self.carried? sleeve) ["Give the sleeve to Ida."] []))
         [])
       (if (and (self.here? sleeve) (not self.ending)) ["Take the clear sleeve."] [])))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (in "checked-notice" self.story))
        (or (self.go-toward board.id) "Ask Ida how to help.")
      (not (in "read-from-steps" self.story))
        (or (self.go-toward board.id) "Ask Kit about the steps.")
      (= goal "moved-notice")
        (or (self.go-toward board.id) "Tell Ida about the rain.")
      (not (in "borrowed-cover" self.story))
        (or (self.go-toward home.id) "Ask Nora for a cover.")
      (not (self.carried? sleeve)) (self.retrieve sleeve)
      True (or (self.go-toward board.id) "Give the sleeve to Ida.")))

  (defn questions [self]
    (+ (.questions (super))
       (if (in board.id self.visited) ["Where is the event card?" "When is the mending table?" "Is the notice protected?"] [])
       (if (in "read-from-steps" self.story) ["Can Kit read it from the steps?"] [])))

  (defn query [self command]
    (cond
      (= command "where is the event card")
        (if (in board.id self.visited)
          (+ card.name " is at the " (text-name (get self.positions card.id)) ".")
          "You haven't seen the notice board yet.")
      (= command "when is the mending table")
        (if (in board.id self.visited) (+ "The card says " (event-time) ".") "Read the card first.")
      (= command "can kit read it from the steps")
        (if (in "read-from-steps" self.story)
          (if (= (get self.positions card.id) initial-slot)
            "Yes. The card is still by the steps." "He has to come up under the roof to read it now.")
          "Ask Kit how he reads the notice.")
      (= command "is the notice protected")
        (cond
          (not (in board.id self.visited)) "You haven't seen the notice board yet."
          (= (get self.positions card.id) safe-slot) "Yes. The roof protects the notice at the covered end."
          (= (.get self.positions sleeve) "around-card") "Yes. The clear sleeve is around the notice at the open end."
          True "Rain is still reaching the notice.")
      (= command "who owns the lead")
        (if (in home.id self.visited)
          (+ (. (get (village.linked lead.id "owner") 0) name) " owns " lead.name ".")
          "You haven't seen the lead yet."))))

(defn verify-route [use-sleeve]
  (setv session (AdventureSession (RainOnTheRail)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (if use-sleeve "--- Borrow a cover ---" "--- Move the notice ---"))
  (print (+ (session.look) "\n"))
  (turn "Where is the event card?" "haven't seen")
  (turn "Go to number four." (get home.fields "address"))
  (turn "Look." lead.name)
  (turn "Who owns the lead?" nora.name)
  (turn (+ "Go to " lane.name ".") (lane.attribute "light" context))
  (turn "Go to the hall." hall.name)
  (turn "Go to the notice board." board.name)
  (turn "Who is here?" (+ ida.name " and " kit.name))
  (turn "Examine Ida." (ida.attribute "coat" context))
  (turn "Where is the event card?" (text-name initial-slot))
  (turn "When is the mending table?" (event-time))
  (turn "Take the event card." "Visitors can read")
  (turn "Tell Kit about the rain." "cannot move")
  (turn "Tell Ida about the rain." "Ask how to help first")
  (turn "Is the notice protected?" "Rain is still reaching")
  (turn "Ask Ida how to help." "Which part of the rail")
  (turn "Ask Kit about the steps." "where Mum waits")
  (turn "Can Kit read it from the steps?" "still by the steps")
  (if use-sleeve
    (do
      (turn "Give the sleeve to Ida." "Bring the clear sleeve")
      (turn "Go to the hall." hall.name)
      (turn (+ "Go to " lane.name ".") lane.name)
      (turn (+ "Go to " home.name ".") home.name)
      (turn "Ask Nora for a cover." "tidy bag of rainwater")
      (turn "Take the clear sleeve." "You pick up")
      (assert (session.world.carried? sleeve))
      (turn (+ "Go to " lane.name ".") lane.name)
      (turn "Go to the hall." hall.name)
      (turn "Go to the notice board." board.name)
      (turn "Give the sleeve to Ida." "shut edge goes up")
      (assert (= (get session.world.positions sleeve) "around-card"))
      (assert (= (get session.world.positions card.id) initial-slot))
      (turn "Where is the event card?" (text-name initial-slot))
      (turn "Is the notice protected?" "clear sleeve")
      (turn "Can Kit read it from the steps?" "still by the steps"))
    (do
      (turn "Tell Ida about the rain." (text-name safe-slot))
      (assert (= (get session.world.positions card.id) safe-slot))
      (turn "Where is the event card?" (text-name safe-slot))
      (turn "Is the notice protected?" "roof protects")
      (turn "Can Kit read it from the steps?" "come up under the roof")))
  (turn "Examine the event card." (event-time))
  (turn "When is the mending table?" (event-time))
  (turn "What solved the problem?" (if use-sleeve "fitted the clear sleeve" "clipped the notice")))

(defn verify []
  (verify-route False)
  (verify-route True)
  (print "Checkpoint 001 passed both endings."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (play (AdventureSession (RainOnTheRail)) False)
    (verify)))
