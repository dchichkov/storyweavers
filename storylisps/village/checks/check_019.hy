"The Apple Tally, a Birchfield field-day story."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      period "autumn-afternoon"
      lee (village.fact "lee-bell")
      danny (village.fact "danny-bell")
      oona (village.fact "oona-bell")
      mae (village.fact "mae-cole")
      pavilion (village.fact "kite-field-pavilion")
      bench (village.fact "kite-field-pavilion-string-bench")
      brush (village.fact "kite-field-pavilion-string-bench-bench-brush")
      gate (village.fact "kite-field-pavilion-pitch-gate")
      pin (village.fact "kite-field-pavilion-pitch-gate-gate-pin")
      strip (village.fact "kite-field-pavilion-picnic-strip")
      strip-marker (village.fact "kite-field-pavilion-picnic-strip-location-marker")
      peg (village.fact "kite-field-pavilion-kit-score-peg")
      press (village.fact "orchard-press")
      chute (village.fact "orchard-press-apple-chute")
      chute-marker (village.fact "orchard-press-apple-chute-location-marker")
      crate-room (village.fact "orchard-press-crate-room")
      rise (village.one pavilion.id "street")
      fold (village.one press.id "street")
      lot (get peg.fields "count")
      lot-text (str lot)
      crate "field-day-crate"
      apples "field-day-apples"
      latch "gate-open-socket"
      tray "picnic-apple-tray")

(assert (and (in danny.id (lee.targets "parent")) (in oona.id (lee.targets "sibling"))))
(assert (pavilion.allowed? "manage" danny.id))
(assert (press.allowed? "manage" mae.id))
(assert (in fold.id (rise.targets "joins")))
(for [[fixture location owner steward use]
      [[brush bench pavilion danny "sweep"] [pin gate pavilion danny "secure"]
       [strip-marker strip pavilion danny "mark"] [peg pavilion pavilion danny "tally"]
       [chute-marker chute press mae "mark"]]]
  (assert (= (.one fixture "owner") owner.id))
  (assert (fixture.allowed? "shift" steward.id))
  (assert (= (get fixture.fields "use") use))
  (assert (= (get (village.initial-placement fixture.id) 0) location.id)))
(for [place [chute crate-room]]
  (assert (= (.one place "building") press.id))
  (assert (= (get place.fields "access") "staff")))

(defn apple-answer [world]
  (cond
    (= (get world.positions apples) tray)
      (+ "All " lot-text " apples are on the low tray at " strip.name ". The crate is empty.")
    (= (get world.positions crate) danny.id)
      (+ "All " lot-text " apples are in the crate with " danny.name " at " gate.name ".")
    (world.carried? crate)
      (+ "You're carrying all " lot-text " apples in the crate.")
    (in "fetched-crate" world.story)
      (+ "The crate still holds all " lot-text " apples. " (at-item world crate))
    True (+ "Mae has the crate in the press's " crate-room.name ".")))

(defn pin-answer [world]
  (if (= (get world.positions pin.id) latch)
    (+ "Yes. " danny.name " fitted the pin in the open socket.")
    (+ "The pin is still on the keeper's shelf at " gate.name ".")))

(setv AppleTally
  (connected-story
    "The Apple Tally" pavilion.id
    (+ "You are Lee Bell. The last kite comes down over " rise.name " with a snap like someone shaking out a sheet. "
       "Inside the pavilion, your dad Danny holds a hook steady with his thumb. It has the peg they use to count teams, "
       "and today the same number is the count on the apples Mae has set aside at " press.name ". "
       "Your sister Oona has been on her feet since lunch. She told you earlier that she could eat an apple if only "
       "nobody made her go through the crowd to ask for one.")
    "Fetch the field-day apples from Mae. Decide where to serve them before everyone goes home."
    {"served-at-gate" #("gate-pickup"
        (+ "A rider who was already pushing his bicycle home catches sight of the open gate and turns back. "
           "Danny turns the box so the apples are easy to reach. People can take one without going through the field again."))
     "shared-at-strip" #("picnic-sharing"
        (+ "Oona calls the two smallest runners over and moves her knees so they can sit. "
           "Now that nobody has to reach into a deep box, she can offer them apples herself."))}
    #((Beat "read-tally" "read-tally" danny.id
        (+ "“The score peg goes up to " lot-text " this time,” Dad says. “That is what Mae set aside for our field day. "
           "She's at " (get press.fields "address") ". We'll have the whole crate. The riders are about to leave, "
           "so the gate would make an easy pickup. Oona keeps pointing to the PICNIC sign, though. Ask her what she means.”")
        (+ danny.name " read the tally beside the pavilion peg and sent you to Mae for " lot-text " apples.")
        :pattern "ask ?thing about the tally")
      (Beat "fetched-crate" "fetch-crate" mae.id
        (+ "“The " (chute-marker.attribute "base" period) " marker by the " chute.name " is for the pressing queue,” Mae says. "
           "“Yours came out of the " crate-room.name ". I counted them twice. The deep crate saves us looking for stray apples on the hill.” "
           "She sets the crate by your shoes. “You only need this one, Lee. I'll fetch anything else from inside.”")
        (+ mae.name " brought the crate out from the staff-only " crate-room.name " herself.")
        :after #("read-tally") :reveal #(#(crate "here")) :pattern "ask ?thing for the apples")
      (Beat "chose-gate" "pick-gate" danny.id
        (+ "“Let's serve at the gate,” you say. “The riders were all saying they only had a minute.” "
           "Dad folds the list of team names and slips it into his pocket. “Good. Bring them straight there. "
           "I'll go ahead and hold it open. Nobody should have to work the latch with a bicycle in one hand.”")
        "You and Danny agreed that the riders could pick up apples as they left."
        :after #("read-tally") :reveal #(#(danny.id gate.id)) :group "distribution"
        :pattern "ask ?thing to serve at the gate")
      (Beat "pinned-gate" "pin-open" danny.id
        (+ "“Could you hold the gate open, Dad?” He gives it a little lift, takes the pin from the keeper's shelf, "
           "and seats it in the eye by the hinge. With the gate held back, the edge doesn't swing across the path.")
        (+ "The " pin.name " is in the gate's open socket.")
        :after #("chose-gate") :reveal #(#(pin.id latch)) :pattern "ask ?thing to pin the gate open")
      (Beat "served-at-gate" "serve-gate" danny.id
        (+ "You pass him the crate by its cutout handles. “That's my whole tally,” he says. "
           "“I'll hand them out from here. Find Oona before you join the rush. She can have hers without queuing.”")
        (+ "You gave Danny the crate with all " lot-text " apples at the pinned-open gate.")
        :after #("pinned-gate" "fetched-crate") :carry #(crate) :reveal #(#(crate danny.id))
        :pattern "give the apple crate to ?thing")
      (Beat "heard-oona" "ask-about-strip" oona.id
        (+ "Oona points down from the " (strip-marker.attribute "base" period) " picnic marker to the grass. "
           "“This is where the little runners sit,” she says. “I can pass apples around if we have something lower "
           "than Mae's crate. I don't want to put my whole arm in and touch everybody's.”")
        "Oona showed you where the younger runners were waiting and asked for a tray they could reach."
        :after #("read-tally") :pattern "ask ?thing about the picnic")
      (Beat "chose-strip" "pick-strip" danny.id
        (+ "“Oona can hand them out on the strip,” you tell Dad. “Could we use the low tray?” "
           "He looks towards the short queue by the gate, then towards the grass. “Let's use the tray. "
           "It was under the String Bench while we fixed a kite. Meet me there, and I'll brush the scraps off.”")
        "You arranged to use the low tray so Oona could serve the younger runners herself."
        :after #("heard-oona") :reveal #(#(danny.id bench.id)) :group "distribution"
        :pattern "ask ?thing to serve at the picnic")
      (Beat "ready-tray" "prepare-tray" danny.id
        (+ "“The kite tail got chopped here,” Dad says. He brushes away the little triangles, "
           "checks the tray for splinters, and puts the brush back. “Good now. I'll set it next to Oona on the grass.”")
        "Danny used the String Bench brush and took the clean tray to the picnic strip."
        :after #("chose-strip") :reveal #(#(tray strip.id) #(danny.id strip.id))
        :pattern "ask ?thing to clean the apple tray")
      (Beat "shared-at-strip" "serve-strip" oona.id
        (+ "“Let's put the apples on your tray,” you say. You lower the crate to the grass and Danny tips it gently. "
           "Oona stops the first apple with her open hand. “I want to do the giving out,” she says. "
           "She counts one for each person who is already sitting, then leaves the rest in the middle.")
        (+ "You left the empty crate at the picnic strip and Oona took charge of all " lot-text " apples on the low tray.")
        :after #("ready-tray" "fetched-crate") :carry #(crate)
        :reveal #(#(crate "here") #(apples tray)) :pattern "unpack the apples with ?thing"))
    :rooms [pavilion.id bench.id gate.id strip.id rise.id fold.id press.id chute.id crate-room.id]
    :cast {danny.id pavilion.id oona.id strip.id mae.id fold.id}
    :props {brush.id None pin.id None strip-marker.id None peg.id None chute-marker.id None
            crate crate-room.id apples crate latch gate.id tray bench.id}
    :local {crate (Entity "item" "the apple crate" #("crate") "A deep wooden crate with two handles cut into the ends.")
            apples (Entity "feature" "the field-day apples" #("apples") (+ lot-text " apples put aside for the field day."))
            latch (Entity "feature" "the open socket" #("socket") "A socket by the hinge holds the gate flat against the fence.")
            tray (Entity "feature" "the apple tray" #("tray") "A shallow tray with a lip low enough for a small hand.")}
    :details {pavilion.id (+ "Long tails of spare kite paper are still pinned above the hooks. The tally is at the right end. "
                             "Through the open door you can see the emptying field.")
              bench.id (+ "The String Bench is inside, where you can lay out the whole length of a kite line. "
                          "Someone has left a scatter of paper triangles on the wooden tray.")
              gate.id (+ "The gate is at the street end of the pitch. Riders gather their bags here, "
                          "because the path beyond it is just wide enough to walk a bicycle beside a friend.")
              strip.id (+ "Families sit in the grass just past the " strip-marker.name ". "
                           "Here the small runners can hear one another over the wind.")
              rise.id "The pavilion door knocks once in the wind. A gust lifts a corner of the taped-down notice under the eaves."
              fold.id (+ mae.name " is waiting outside " (get press.fields "address")
                         ". The press keeps rumbling between her sentences. A tacky drop of apple juice has gone dark by the threshold.")
              brush.id (+ "The " (brush.attribute "base" period) " brush is on the String Bench keeper's shelf.")
              pin.id "The pin fits either socket beside the gate hinge. It stays on the keeper's shelf until needed."
              strip-marker.id "The marker tells families where they can leave their bags without blocking the pitch."
              peg.id (+ "Today's tally on the pavilion peg is " lot-text ".")
              chute-marker.id "The marker identifies fruit headed for the apple chute."}
    :aliases {danny.id #("danny" "dad") oona.id #("oona") mae.id #("mae")
              peg.id #("score peg") brush.id #("brush") pin.id #("gate pin")}
    :fixtures [brush.id pin.id strip-marker.id peg.id chute-marker.id]
    :closed [press.id chute.id crate-room.id]
    :answers {"where are the apples" apple-answer "is the pitch gate pinned open" pin-answer
              "where is the apple crate" (fn [world] (at-item world crate))
              "who is giving out the apples" (fn [world]
                (cond (= (get world.positions crate) danny.id) (+ danny.name " is giving out apples at " gate.name ".")
                      (= (get world.positions apples) tray) (+ oona.name " is giving out apples at " strip.name ".")
                      True "Nobody is serving the apples yet."))
              "how many apples were promised" (fn [world]
                (if (in "read-tally" world.story) (+ lot-text " apples were promised.")
                    "Ask Danny to read the tally first."))}
    :village village))

(defn verify-route [ending]
  (setv session (AdventureSession (instance AppleTally)))
  (defn relay [command expected]
    (setv answer (session.turn command))
    (assert (in expected answer) #(command expected answer))
    (print (+ "> " command "\n" answer "\n")))
  (print (+ "## " (if (= ending "gate-pickup") "Pickup at Pitch Gate" "Sharing on Picnic Strip")
            "\n\n" (session.look) "\n"))
  (relay "Where are the apples?" crate-room.name)
  (relay "Examine the score peg." lot-text)
  (relay "Take the score peg." "belongs where it is")
  (relay "Ask Danny about the tally." lot-text)
  (relay "How many apples were promised?" (+ lot-text " apples"))
  (relay "Go to Kite Rise." "pavilion door")
  (relay "Go to Lime Fold." (get press.fields "address"))
  (relay "Go to 44 Lime Fold." "closed to visitors")
  (relay "Ask Mae for the apples." "pressing queue")
  (relay "Take the apple crate." "pick up")
  (relay "Where are the apples?" "You're carrying")
  (relay "Go to Kite Rise." "pavilion door")
  (relay "Go to Kite Field Pavilion." "tally")
  (if (= ending "gate-pickup")
    (do
      (relay "Ask Danny to serve at the gate." "hold it open")
      (relay "Go to Pitch Gate." "Riders")
      (relay "Is the pitch gate pinned open?" "keeper's shelf")
      (relay "Give the apple crate to Danny." "something to discover")
      (assert (session.world.carried? crate))
      (relay "Ask Danny to pin the gate open." "seats it in the eye")
      (relay "Give the apple crate to Danny." "by its cutout handles")
      (relay "Is the pitch gate pinned open?" "Yes")
      (relay "Where are the apples?" danny.name)
      (relay "Who is giving out the apples?" danny.name)
      (relay "What solved the problem?" "pinned-open gate")
      (assert (= (get session.world.positions crate) danny.id))
      (assert (= (get session.world.positions apples) crate))
      (assert (= (get session.world.positions pin.id) latch)))
    (do
      (relay "Go to Picnic Strip." "small runners")
      (relay "Ask Oona about the picnic." "something lower")
      (relay "Unpack the apples with Oona." "something to discover")
      (assert (session.world.carried? crate))
      (relay "Go to Kite Field Pavilion." "tally")
      (relay "Ask Danny to serve at the picnic." "low tray")
      (relay "Go to String Bench." "paper triangles")
      (relay "Ask Danny to clean the apple tray." "splinters")
      (relay "Go to Kite Field Pavilion." "tally")
      (relay "Go to Picnic Strip." "small runners")
      (relay "Unpack the apples with Oona." "stops the first apple")
      (relay "Is the pitch gate pinned open?" "keeper's shelf")
      (relay "Where are the apples?" "The crate is empty")
      (relay "Who is giving out the apples?" oona.name)
      (relay "What solved the problem?" "Oona took charge")
      (assert (= (get session.world.positions crate) strip.id))
      (assert (= (get session.world.positions apples) tray))
      (assert (= (get session.world.positions pin.id) gate.id))))
  (assert (= session.world.ending ending)))

(defn verify-sampler []
  (setv results (Counter (gfor seed (range 48)
                         (get (sample-one AppleTally (random.Random seed) None "story") "ending"))))
  (assert (= (set results) #{"gate-pickup" "picnic-sharing"}))
  (assert (= (sum (.values results)) 48))
  (print (dict results)))

(when (= __name__ "__main__")
  (match (cut sys.argv 1 None)
    ["--play"] (play-connected AppleTally)
    ["--check-sampler"] (verify-sampler)
    _ (do (verify-route "gate-pickup") (verify-route "picnic-sharing"))))
