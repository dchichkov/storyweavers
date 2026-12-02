"The Front Mat, a window-trail story at the Bell household."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      period "autumn-afternoon"
      basil (village.fact "birchfield-basil")
      brush (village.fact "birchfield-basil-brush")
      mat (village.fact "birchfield-21-birch-walk-doormat")
      watch (village.fact "iona-bell-watch")
      cloth-bag (village.fact "iona-bell-cloth-bag")
      satchel (village.fact "iona-bell-satchel")
      hat (village.fact "iona-bell-rain-hat")
      ruler (village.fact "danny-bell-pocket-ruler")
      notebook (village.fact "danny-bell-notebook")
      gloves (village.fact "danny-bell-gloves")
      home (village.one basil.id "home")
      walk (village.one home.id "street")
      pavilion (village.fact "kite-field-pavilion")
      rise (village.one pavilion.id "street")
      iona (village.one basil.id "owner")
      danny (village.one notebook.id "owner")
      lee (village.fact "lee-bell")
      oona (village.one lee.id "sibling")
      tess (village.fact "tess-lark")
      picture "paper-street"
      chair "hall-chair"
      window "front-window"
      peg "hall-peg"
      board "drawing-board"
      note "window-note"
      observed-time "15:40")

(assert (= (set (lee.targets "parent")) #{iona.id danny.id}))
(assert (= (oona.one "home") home.id))
(assert (= (get basil.fields "species") "cat"))
(assert (in brush.id (basil.targets "equipment")))
(assert (= (brush.one "used-with") basil.id))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (get mat.fields "portable")))
(assert (and (in rise.id (walk.targets "joins")) (pavilion.allowed? "manage" danny.id)))
(for [[object owner use] [[brush iona "groom"] [watch iona "time"] [cloth-bag iona "shop"]
                          [satchel iona "carry"] [hat iona "wear"]
                          [ruler danny "measure"] [notebook danny "record"] [gloves danny "warm"]]]
  (assert (= (object.one "owner") owner.id))
  (assert (= (get object.fields "use") use))
  (assert (= (village.initial-placement object.id) #(home.id (if (= use "record") "desk" "hook"))))
  (assert (object.allowed? "shift" owner.id)))
(assert (satchel.allowed? "lend" iona.id))

(defn display-plan [world]
  (setv place (get world.positions picture))
  (cond
    (= place window) "The whole paper street is in the front window at 21 Birch Walk."
    (and (= place satchel.id) (= (get world.positions satchel.id) tess.id))
      "Tess has the folded paper street to show at Kite Field Pavilion."
    (= place satchel.id) "The paper street is folded in Iona's satchel for the pavilion."
    True "The paper street is on the drawing board. Nobody has chosen where to show it."))

(defn basil-spot [world]
  (if (and (= (get world.positions basil.id) cloth-bag.id)
           (= (get world.positions cloth-bag.id) chair))
    "Basil is on the folded cloth bag on the hall chair. The mat is free."
    "Basil is sitting on the front mat."))

(defn time-seen [world]
  (if (in "checked-watch" world.story)
    (+ "Iona's watch read " observed-time " when she checked it. The trail opens at four.")
    "Iona hasn't checked her watch yet."))

(defn recorded-note [world]
  (if (= (get world.positions note) window)
    "Danny put a note from his notebook in the window asking people to look from the pavement."
    "There's no window note up."))

(defn satchel-holder [world]
  (if (= (get world.positions satchel.id) peg)
    "Iona's satchel hangs on the hall peg."
    (at-item world satchel.id)))

(setv beats
  #((Beat "checked-watch" "check-trail" iona.id
       (+ "“Do you think we've missed Tess?” you ask. Iona slips her watch off the peg and "
          "turns the face until the little hand shows clear of the hall light. “" observed-time
          ". She'll be at the pavilion till the trail opens. We can bring it there, or put it where people can "
          "see it through our window. Either way, somebody needs to ask Oona what she wants.”\n"
          "A drop makes a dark dot on the stone outside. Iona looks at the rain hat on its peg. "
          "“Let's make up our minds while we still have both choices.”")
       "Iona checked the time and explained both ways to show Oona's picture."
       :pattern "ask ?thing when the trail opens" :reveal #(#(watch.id iona.id)))
    (Beat "cleared-mat" "make-room" iona.id
       (+ "Basil has put one paw farther across the " (mat.attribute "base" period)
          " mat since you last looked. “I need to get past that paw,” you say.\n"
          "Iona takes Basil's " (brush.attribute "base" period) " brush and sits on the lowest stair. "
          "Basil comes over to press one cheek against it. Iona folds her cloth bag on the chair, handles tucked under, "
          "and stops brushing before he gets cross. He jumps onto the bag as if the idea had been his all along. "
          "“There's your spare foot,” she says. “Don't use it to stand on his tail.”")
       "Iona used Basil's brush and her folded bag to settle him on the chair and clear the mat."
       :pattern "ask ?thing to settle basil" :after #("checked-watch")
       :reveal #(#(basil.id cloth-bag.id) #(brush.id iona.id) #(cloth-bag.id chair)))
    (Beat "measured-picture" "measure-paper" danny.id
       (+ "Danny puts his " (gloves.attribute "hue" period) " gloves on first. The catches on the "
          "front window sting your fingertips when it rains. He tries each catch and leans his "
          (ruler.attribute "base" period) " ruler upright against the glass. “It fits here with "
          "a finger to spare. People would see the whole street at once.” He folds the ruler down "
          "against Iona's satchel. “There are already lines in the paper. Fold along those and it'll fit in here, too.”")
       "Danny checked the window and the satchel with his pocket ruler."
       :pattern "ask ?thing to measure the picture" :after #("cleared-mat")
       :reveal #(#(ruler.id danny.id) #(gloves.id danny.id)))
    (Beat "asked-oona" "consult-artist" oona.id
       (+ "“Is it all right if we fold the street?”\n"
          "Oona flattens number twenty-one with the backs of both hands. “It was supposed to fold there. "
          "That's why I didn't draw a face on the line. But if it goes in the satchel, Tess has to open it "
          "all the way out, even the bit with the gutter.”\n"
          "She adds a dab of gray under Basil's tail. “If we keep it in the window, put something up "
          "that says people can stop. When I see things in other people's windows, I have to pretend I'm waiting for somebody before I have a good look.”")
       "Oona agreed to either display as long as people can see all of the picture."
       :pattern "ask ?thing about the picture" :after #("measured-picture"))
    (Beat "packed-for-tess" "pack-display" iona.id
       (+ "Iona holds the sides while you fold the paper into three panels. At the last crease, "
          "the drawn lamppost and the drawn postbox come neatly together. She lowers the picture into her "
          (satchel.attribute "hue" period) " satchel and turns the buckle in so it won't gouge the paper. "
          "“That's yours till Tess takes it,” she says. “I'll follow with Oona.” She takes her "
          (hat.attribute "hue" period) " rain hat off the peg and settles it over her hair.")
       "Iona packed the folded picture, lent you the satchel and put on her rain hat."
       :pattern "ask ?thing to pack the picture" :after #("asked-oona") :group "display-site"
       :reveal #(#(satchel.id "pack") #(picture satchel.id) #(hat.id iona.id)))
    (Beat "handed-to-tess" "deliver-display" tess.id
       (+ "Tess takes the satchel from you on the dry side of the pavilion. She draws up the picture "
          "by a fold just far enough for you to point out the gutter end, then lowers it again.\n"
          "“I'll put it where the people coming off the field can stop,” she says. "
          "She leaves the flap open a little so she can lift the picture out without pulling on its corner.")
       "Tess took the satchel and agreed to show the whole picture at the pavilion."
       :pattern "give the satchel to ?thing" :after #("packed-for-tess") :carry #(satchel.id)
       :reveal #(#(satchel.id tess.id)))
    (Beat "set-in-window" "hang-display" danny.id
       (+ "Danny cups the window catch in one gloved hand so it can't fall against the paper. "
          "You hold the street up flat and slide its corners into the frame. A fold stands up at number twenty-one "
          "for a moment. Oona coaxes it flat with two fingers.\n"
          "Danny opens his notebook on the sill. “Will ‘Have a look from the path’ do?” "
          "Oona asks him to write pavement instead. You slip the little note beside the picture, "
          "low enough to read from outside, and go back to the mat to see if it makes sense.")
       "You set the picture in the front window and displayed Danny's invitation to look from the pavement."
       :pattern "ask ?thing to display the picture here" :after #("asked-oona") :group "display-site"
       :reveal #(#(picture window) #(notebook.id danny.id) #(note window)))))

(setv FrontMat
  (connected-story "The Front Mat" home.id
    (+ "You are " lee.name ". At " (get home.fields "address")
       ", your sister Oona has drawn the whole street on a strip of paper wide enough to cover "
       "the washing machine. It is for today's window trail. She has even put Basil in the picture, "
       "just where the real cat is now, on the front mat with one paw across the only dry way through the door. "
       "Tess will take a display at the pavilion if you want to send it over. Iona keeps looking at the sky "
       "and saying there's time for one good plan.")
    "Choose where people should see Oona's street, then send it to Tess or set up the front window."
    {"handed-to-tess" #("sent-to-pavilion" "Between showers the pavilion door fills with wet sleeves and the smell of grass. Tess keeps a clear length of bench for Oona's street.")
     "set-in-window" #("stayed-in-window" "At the gate, two walkers slow down as they read the note. One points at the little paper house with the cat. Oona spots this from inside and smiles without showing her teeth.")}
    beats
    :rooms [home.id walk.id rise.id pavilion.id]
    :cast {iona.id home.id danny.id home.id oona.id home.id tess.id pavilion.id}
    :props {mat.id None basil.id mat.id brush.id peg watch.id peg cloth-bag.id peg satchel.id peg hat.id peg
            ruler.id peg notebook.id peg gloves.id peg board home.id chair home.id window home.id
            peg home.id picture board note None}
    :local {board (Entity "feature" "the drawing board" #("board") "The drawing board is just a flat piece of packing card. Oona has covered the bit with the delivery label.")
            chair (Entity "feature" "the hall chair" #("chair") "The chair is just clear of the doorway. The rail goes up behind it.")
            window (Entity "feature" "the front window" #("window") "The bottom of this window is at a child's eye level from the pavement.")
            peg (Entity "feature" "the hall peg" #("peg") "A hook on the hall rack holds Iona's things and a little bag with Danny's tools.")
            picture (Entity "feature" "the paper street" #("picture") "Every door has a different handle. The gutter at the far end has three leaves in it, each the shape of somebody's thumb.")
            note (Entity "feature" "the window note" #("note") "Danny's note says people can stop and look from the pavement.")}
    :details {home.id "The first part of the hall is narrow. It widens just enough for a chair before the glass and the old drawing board."
              walk.id "Birch Walk runs along the front gardens. The windows with something in them catch the light as you go by."
              rise.id "On Kite Rise the sky is coming apart in two colors. People are shaking the rain off their sleeves before going inside."
              pavilion.id "Tess is waiting by a long bench where the daylight comes through. A drip bucket stands under the far corner, safely out of the way."
              mat.id (+ "The " (mat.attribute "base" period) " mat stops the wet feet. It's one cat wide today.")
              basil.id "Basil is a young cat. He likes to occupy a whole corner when there are several people in a small room."
              iona.id "Iona is trying to watch Oona finish and watch the rain at the same time."
              danny.id "Danny has his hands out waiting to help, still as if someone might set something breakable in them."
              oona.id "Oona's black pencil has worn all the way through the silver lettering. She holds it with two fingers right at the end."
              tess.id "Tess moves steadily along the bench, making room for one more thing."}
    :aliases {iona.id #("Iona") danny.id #("Danny") oona.id #("Oona") tess.id #("Tess")
              satchel.id #("satchel") mat.id #("mat" "front mat")}
    :fixtures [mat.id brush.id watch.id cloth-bag.id hat.id ruler.id notebook.id gloves.id]
    :answers {"where will people see the picture" display-plan
              "where is basil" basil-spot
              "when did iona check the time" time-seen
              "who has the satchel" satchel-holder
              "what does the window note say" recorded-note}
    :village village))

(defn verify-route [ending]
  (setv session (AdventureSession (instance FrontMat)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (+ "PLAYTHROUGH " ending "\n\n" (session.look) "\n"))
  (turn "Where is Basil?" "sitting on the front mat")
  (turn "Examine the front mat." "one cat wide")
  (turn "Where will people see the picture?" "Nobody has chosen")
  (turn "When did Iona check the time?" "hasn't checked")
  (turn "Take Iona's satchel." "out of reach")
  (turn "Ask Danny to measure the picture." "to discover")
  (turn "Ask Iona when the trail opens." observed-time)
  (turn "When did Iona check the time?" "trail opens at four")
  (turn "Ask Iona to settle Basil." "as if the idea had been his")
  (turn "Where is Basil?" "The mat is free")
  (turn "Ask Danny to measure the picture." "fits here with a finger to spare")
  (turn "Ask Oona about the picture." "even the bit with the gutter")
  (if (= ending "sent-to-pavilion")
    (do
      (turn "Ask Iona to pack the picture." "I'll follow with Oona")
      (turn "Who has the satchel?" "You're carrying")
      (turn "Drop the satchel." "set down")
      (turn "Who has the satchel?" "at 21 Birch Walk")
      (turn "Take the satchel." "pick up")
      (turn "Where will people see the picture?" "folded in Iona's satchel")
      (turn "Ask Danny to display the picture here." "already made your choice")
      (turn "Go to Birch Walk." "front gardens")
      (turn "Go to Kite Rise." "shaking the rain")
      (turn "Go to 42 Kite Rise." "Tess is waiting")
      (turn "Give the satchel to Tess." "clear length of bench")
      (turn "Where will people see the picture?" "Tess has the folded")
      (turn "Who has the satchel?" "Tess Lark has")
      (turn "What does the window note say?" "no window note")
      (assert (= (get session.world.positions picture) satchel.id))
      (assert (= (get session.world.positions satchel.id) tess.id))
      (assert (= (get session.world.positions hat.id) iona.id)))
    (do
      (turn "Ask Danny to display the picture here." "two walkers slow down")
      (turn "Where will people see the picture?" "whole paper street is in the front window")
      (turn "What does the window note say?" "look from the pavement")
      (turn "Who has the satchel?" "hall peg")
      (assert (= (get session.world.positions picture) window))
      (assert (= (get session.world.positions note) window))
      (assert (= (get session.world.positions satchel.id) peg))
      (assert (= (get session.world.positions hat.id) peg))))
  (assert (= session.world.ending ending))
  (assert (= (get session.world.positions basil.id) cloth-bag.id))
  (assert (= (get session.world.positions cloth-bag.id) chair))
  (assert (= (get session.world.positions mat.id) home.id)))

(defn verify-sampler []
  (setv rng (random.Random 2342)
        results (Counter (gfor n (range 40)
          (get (sample-one FrontMat rng None "story") "ending"))))
  (assert (= (set results) #{"sent-to-pavilion" "stayed-in-window"}) results)
  (print (dict results)))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play-connected FrontMat)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (do (verify-route "sent-to-pavilion") (verify-route "stayed-in-window") (verify-sampler))))
