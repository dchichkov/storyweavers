"The Mark That Stays. Sena finds a way to keep the jump after its practice marks go."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      osman-pencil (village.fact "osman-yildiz-pencil")
      rope (village.fact "sena-yildiz-jump-rope")
      sena-pencil (village.fact "sena-yildiz-pencil")
      tin (village.fact "sena-yildiz-pocket-tin")
      notebook (village.fact "sena-yildiz-notebook")
      jelly (village.fact "gorsewell-jelly")
      bowl (village.fact "gorsewell-jelly-hay-bowl")
      mat (village.fact "gorsewell-27-whitepath-doormat")
      shuttle (village.fact "eva-piper-thread-shuttle")
      eva-pencil (village.fact "eva-piper-pencil")
      sena (village.one rope.id "owner")
      osman (village.one osman-pencil.id "owner")
      eva (village.one jelly.id "owner")
      ott (village.fact "ott-piper")
      home (village.one sena.id "home")
      eva-home (village.one eva.id "home")
      haw (village.one home.id "street")
      white (village.one eva-home.id "street")
      period "autumn-afternoon"
      hook "sena-front-hook"
      shelf "sena-tin-shelf"
      desk "yildiz-front-desk"
      eva-desk "eva-work-desk"
      eva-hook "eva-shuttle-hook"
      side "the-dry-whitepath-side"
      paved "haw-lane-practice-paving"
      cloth "damp-chalk-cloth"
      hutch "jelly-open-hutch"
      feeding "jellys-feeding-mat"
      original "sena-original-foot-marks"
      first-sketch "sena-first-memory-sketch"
      tied-strip "two-weaving-bands"
      paper-footwork "sena-two-footwork-frames")

(assert (= (sena.one "parent") osman.id))
(assert (= (ott.one "parent") eva.id))
(assert (= (jelly.one "home") eva-home.id))
(assert (= (bowl.one "used-with") jelly.id))
(assert (= (get eva.fields "role") "weaver"))
(assert (in white.id (haw.targets "joins")))
(assert (not (mat.allowed? "shift" eva.id)))
(for [[item owner building slot] [[osman-pencil osman home "desk"] [rope sena home "hook"]
                                  [sena-pencil sena home "desk"] [tin sena home "shelf"]
                                  [notebook sena home "desk"] [bowl eva eva-home "feeding-mat"]
                                  [mat eva-home eva-home "floor"] [shuttle eva eva-home "hook"]
                                  [eva-pencil eva eva-home "desk"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot)))
  (when (!= owner.id sena.id)
    (assert (not (item.allowed? "take" sena.id)))))

(defn sequence-answer [world]
  (cond
    (and (= (.get world.positions tied-strip) side) (in "test-the-woven-beats" world.story))
      "Ott used a flat band for the step and a knotted band for the two-foot hop."
    (and (= (.get world.positions paper-footwork) notebook.id) (in "test-the-drawn-beats" world.story))
      "Sena kept two pencil views. The first shows one foot, the second shows both feet together."
    (= (.get world.positions first-sketch) tin.id)
      "The rough sketch says one foot and then both, but it doesn't tell you where to pause."
    True "You haven't copied the foot marks yet."))

(defn practice-answer [world]
  (cond
    (in "test-the-woven-beats" world.story)
      "Ott tried the low step and hop while Sena kept the count."
    (in "test-the-drawn-beats" world.story)
      "Sena tried the move from the drawing while Ott checked and called out the pause."
    True "No one has used the new guide yet."))

(setv MarkThatStays
  (connected-story
    "The Mark That Stays" home.id
    "You're Sena Yildiz. You drew two marks at the edge of the front path where your feet went when you learned a new jump. You promised to show Ott. Dad has just pointed out the rain making a dark line along the paving. You have time to copy something, if you can decide which part of it mattered."
    "Keep enough of the practice marks to teach or repeat the jump after the rain."
    {"test-the-woven-beats" #("a-jump-you-can-feel-first" "Ott presses the knot again after his turn. “Can I make it wait here for everybody?” he asks. You let him pick which bit of the strip faces the door.")
     "test-the-drawn-beats" #("two-frames-and-a-pause" "Ott opens your notebook and reads the two feet to you in the wrong order on purpose. You put a dot in the blank space between them. He reads it correctly the next time, including the silence.")}
    #((Beat "borrow-a-dark-line" "ask-dad-to-copy-the-dark-mark" osman.id
        (+ "Dad lends you his " (osman-pencil.attribute "hue" period) " pencil for the outline and puts your own notebook into your hands. "
           "“If you draw feet,” he says, “draw the one that's on the ground.” You collect your own pencil and the rope. You take your pocket tin, too, in case the sketch needs somewhere dry.")
        "Osman lent his pencil and Sena collected her own things before copying the marks."
        :reveal #(#(osman-pencil.id "pack") #(sena-pencil.id "pack") #(notebook.id "pack") #(rope.id "pack") #(tin.id "pack"))
        :pattern "ask ?thing to lend a pencil for the foot marks")
      (Beat "copy-the-ground-marks" "transfer-the-first-two-marks" paved
        "You draw the heel shape before the rain eats its far end. Beside it you leave two small dents to show where both feet went. Dad takes his pencil back and wipes the remaining chalk off the paving so you won't mistake it for the start mark later. You fold the rough sketch and tuck it in your tin."
        "Sena captured the outline before Osman cleared the wet marks."
        :after #("borrow-a-dark-line") :carry #(osman-pencil.id notebook.id tin.id)
        :reveal #(#(first-sketch tin.id) #(original cloth) #(osman-pencil.id desk))
        :pattern "copy the foot marks beside ?thing")
      (Beat "keep-the-front-clear" "let-eva-feed-jelly" eva.id
        (+ "At 27 Whitepath you wipe your shoes on the " (mat.attribute "base" period) " mat and keep the wet rope low by your side. "
           "Eva puts fresh hay in Jelly's " (bowl.attribute "base" period) " bowl and leaves it on the feeding mat. "
           "Jelly pokes its nose out of its hutch before you speak. “Use the dry side over there,” Eva says. “I can see both of you from here.”")
        "Eva fed Jelly at the right mat and offered a dry practice place away from the hutch."
        :after #("copy-the-ground-marks") :carry #(rope.id)
        :reveal #(#(jelly.id feeding) #(bowl.id feeding)) :pattern "ask ?thing for somewhere to practice")
      (Beat "show-ott-the-difference" "find-the-pause-in-the-jump" ott.id
        "You let Ott see the little sketch before you unfold the rope. “Why have you got two feet there?” he asks. You start to show him with the rope, then leave it across the bench. “One foot first,” you tell him. You pause. “Then both.” He says the words while looking straight at your shoes."
        "Sena showed Ott how a pause separates the first step from the two-foot hop."
        :after #("keep-the-front-clear") :carry #(tin.id rope.id)
        :reveal #(#(rope.id side)) :pattern "show the step and the hop to ?thing")
      (Beat "weave-the-waiting-place" "choose-the-touch-guide" eva.id
        (+ "Eva takes her " (shuttle.attribute "hue" period) " shuttle down and pushes a spare strand through two bands on her small frame. "
           "One band lies flat. You hold the second one still while she ties a small knot in it. You leave a finger's width between the two on the practice side. "
           "Eva returns the shuttle. “Let him find the knot before he tries the move,” she says.")
        "Eva made a flat band and a knotted band that Ott could read by touch."
        :after #("show-ott-the-difference") :group "practice-guide"
        :reveal #(#(tied-strip side) #(shuttle.id eva-hook))
        :pattern "ask ?thing for a flat band and a knot")
      (Beat "test-the-woven-beats" "let-ott-try-the-step" ott.id
        "Ott feels both bands. You keep hold of the rope on the bench so it can't slip to the ground. He steps beside the flat band and stops without you saying stop. When he gets to the knot, he makes one small hop and lands with both feet. You leave the strip where he can use it again when the paving is dry."
        "Ott learned the low step and hop from the woven guide and Sena's count."
        :after #("weave-the-waiting-place")
        :pattern "help ?thing try the woven beats")
      (Beat "draw-the-two-frames" "make-two-pencil-views" eva.id
        (+ "Eva lends her " (eva-pencil.attribute "base" period) " pencil for the outline, then returns it to the desk when you're done. "
           "You darken the foot that stays on the ground with your own pencil. Ott tells you to leave a blank width between the two pictures. "
           "“That's when I stopped talking,” he says. He holds the notebook so the second picture can't cover up the first.")
        "Sena and Ott drew the move in two frames separated by a visible pause."
        :after #("show-ott-the-difference") :group "practice-guide" :carry #(notebook.id sena-pencil.id)
        :reveal #(#(paper-footwork notebook.id) #(eva-pencil.id eva-desk))
        :pattern "ask ?thing for a pencil to draw two frames")
      (Beat "test-the-drawn-beats" "follow-the-drawn-pause" ott.id
        "You have Ott hold up the notebook where you can see both pictures. He reads the first foot. Then he reads nothing for a second. You use that second to stop moving before the hop. He puts a pencil line by the space that worked, while you coil the rope back up for the walk home."
        "Sena tested the drawn version herself, with Ott calling the pause."
        :after #("draw-the-two-frames")
        :reveal #(#(rope.id "pack")) :pattern "ask ?thing to call the drawn steps"))
    :rooms [home.id haw.id white.id eva-home.id]
    :cast {osman.id home.id eva.id eva-home.id ott.id eva-home.id jelly.id hutch}
    :props {osman-pencil.id desk rope.id hook sena-pencil.id desk tin.id shelf notebook.id desk
            bowl.id feeding mat.id None shuttle.id eva-hook eva-pencil.id eva-desk hook home.id shelf home.id
            desk home.id eva-desk eva-home.id eva-hook eva-home.id side eva-home.id paved home.id
            cloth home.id hutch eva-home.id feeding eva-home.id original paved first-sketch None
            tied-strip None paper-footwork None}
    :local {hook (Entity "feature" "Sena's front hook" #("hook") "The rope comes off in one loose coil.")
            shelf (Entity "feature" "Sena's shelf" #("shelf") "The pocket tin sits beside the notebooks.")
            desk (Entity "feature" "the Haw Lane desk" #("desk") "Both pencils have a place here.")
            eva-hook (Entity "feature" "Eva's shuttle hook" #("shuttle hook") "A safe place for the shuttle when she's finished.")
            eva-desk (Entity "feature" "Eva's desk" #("drawing desk") "The spare pencil stays beside the frame.")
            side (Entity "feature" "the dry side bench" #("bench") "The bench is off the walking line and away from Jelly's hutch.")
            paved (Entity "feature" "the edge of the practice paving" #("paving") "The rain reaches the outside mark first.")
            cloth (Entity "feature" "the wet wiping cloth" #("cloth") "It picked up the last of the chalk.")
            hutch (Entity "feature" "Jelly's hutch" #("hutch") "Jelly can come out if it feels quiet.")
            feeding (Entity "feature" "Jelly's feeding mat" #("feeding mat") "The hay bowl fits here on the level.")
            original (Entity "feature" "the original foot marks" #("marks") "The shape goes from one foot to two.")
            first-sketch (Entity "item" "the folded outline" #("sketch") "It remembers the marks but leaves out the pause.")
            tied-strip (Entity "item" "the two marker bands" #("bands") "One is flat and one has a knot you can feel.")
            paper-footwork (Entity "item" "the two pencil frames" #("frames") "A blank space lets one move end before the next begins.")}
    :aliases {osman.id #("dad" "osman") eva.id #("eva") ott.id #("ott")}
    :details {home.id "The practice paving is just inside the front gate on Haw Lane."
              eva-home.id "Eva is by the doorstep at 27 Whitepath. The dry side bench sits away from the feeding area."}
    :fixtures [osman-pencil.id rope.id sena-pencil.id tin.id notebook.id bowl.id mat.id shuttle.id eva-pencil.id
               first-sketch tied-strip paper-footwork]
    :open-holders {hook "on" shelf "on" desk "on" eva-desk "on" eva-hook "on" side "on" paved "on"
                   hutch "in" feeding "on" tin.id "in" notebook.id "in"}
    :answers {"what did we keep from the jump" sequence-answer
              "who practiced the jump" practice-answer
              "where is jelly's bowl" (fn [world] (at-item world bowl.id))
              "where is the rope" (fn [world] (at-item world rope.id))
              "where is dad's pencil" (fn [world] (at-item world osman-pencil.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check MarkThatStays
    {"test-the-woven-beats" [["What did we keep from the jump?" "flat band for the step"]
                             ["Who practiced the jump?" "Ott tried the low step"]
                             ["Where is Jelly's bowl?" "on Jelly's feeding mat"]
                             ["Where is the rope?" "on the dry side bench"]
                             ["Where is Dad's pencil?" "on the Haw Lane desk"]]
     "test-the-drawn-beats" [["What did we keep from the jump?" "Sena kept two pencil views"]
                             ["Who practiced the jump?" "Ott checked and called out the pause"]
                             ["Where is Jelly's bowl?" "on Jelly's feeding mat"]
                             ["Where is the rope?" "You're carrying"]
                             ["Where is Dad's pencil?" "on the Haw Lane desk"]]}))
