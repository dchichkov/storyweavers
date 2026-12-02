"The Reach from the Step. Mo finds out where a hand can actually put a note."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      scoop (village.fact "kingfisher-bob-feed-scoop")
      mat (village.fact "kingfisher-23-leat-road-doormat")
      ruler (village.fact "liv-aster-pocket-ruler")
      bag (village.fact "liv-aster-cloth-bag")
      gloves (village.fact "liv-aster-gloves")
      pencil (village.fact "liv-aster-pencil")
      chalk (village.fact "mo-aster-chalk-box")
      hat (village.fact "mo-aster-rain-hat")
      satchel (village.fact "mo-aster-satchel")
      notebook (village.fact "mo-aster-notebook")
      liv (village.one ruler.id "owner")
      mo (village.one chalk.id "owner")
      bob (village.one scoop.id "used-with")
      home (village.one mo.id "home")
      period "autumn-morning"
      hook "aster-front-hook-for-note-lesson"
      shelf "aster-feed-shelf-for-note-lesson"
      desk "aster-notebook-desk-for-note-lesson"
      yard "bobs-feeding-side"
      high "aster-high-message-pocket"
      low "aster-low-message-pocket"
      rail "aster-front-wall-rail"
      paving "aster-paving-below-step"
      tread "aster-top-tread"
      mo-mark "mo-reach-tick"
      liv-mark "liv-reach-tick"
      sample "aster-sample-note"
      chart "aster-note-height-chart"
      lesson "mo-two-starting-places-page")

(assert (= (mo.one "parent") liv.id))
(assert (= (get liv.fields "role") "instructor"))
(assert (= (bob.one "home") home.id))
(assert (= (bob.one "owner") liv.id))
(assert (= (get bob.fields "species") "hen"))
(for [[item owner slot] [[scoop liv "shelf"] [mat home "floor"] [ruler liv "hook"] [bag liv "hook"]
                         [gloves liv "hook"] [pencil liv "desk"] [chalk mo "shelf"] [hat mo "hook"]
                         [satchel mo "hook"] [notebook mo "desk"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot))))
(assert (not (scoop.allowed? "take" mo.id)))
(assert (not (mat.allowed? "shift" liv.id)))

(defn reach-answer [world]
  (if (and (= (.get world.positions mo-mark) paving)
           (= (.get world.positions liv-mark) tread))
    "Liv measured from the tread. Mo started on the paving and had room to touch the old pocket but couldn't put the note in."
    "You haven't compared where both people were standing yet."))

(defn guide-answer [world]
  (cond
    (and (= (.get world.positions low) rail)
         (= (.get world.positions sample) low)
         (= (.get world.positions chart) rail))
      "Liv hung a low pocket and posted Mo's chart. Mo put a note inside from the paving."
    (and (= (.get world.positions lesson) notebook.id)
         (= (.get world.positions notebook.id) satchel.id)
         (= (.get world.positions sample) high))
      "Mo taught two starting places and drew the lesson in their book. The old pocket stayed where it was."
    True "The size of the new pocket or the teaching plan is still open."))

(setv ReachFromTheStep
  (connected-story
    "The Reach from the Step" home.id
    "You're Mo Aster. You asked Liv if you could put a note in the pocket by the front door. She came down one step, put her arm out, and said it was low enough. You can only touch the bottom of it. Liv says to show her where your shoes were when you tried. You take your notebook so you can make her a picture."
    "Compare the two reaches. Use what you learn to make a message pocket or teach somebody how to check their own."
    {"put-the-note-in-low" #("a-pocket-at-mos-height" "Liv sees your fingers come out empty and asks if you want to do it again. You put another note halfway in, wait for her to look, and push it in the rest of the way.")
     "teach-where-to-start" #("a-picture-of-where-you-stand" "Liv asks where her shoes go in the first picture. You show her. She asks again on the way in, and this time you let her get there with just the picture.")}
    #((Beat "make-room-for-bob" "watch-the-morning-feed" liv.id
        (+ "Liv pops out in her " (gloves.attribute "base" period) " gloves to check Bob's yard. "
           "On the way back she takes the " (scoop.attribute "base" period) " feed scoop and puts the grain down on the quiet side. "
           "Bob follows it away from the step. Liv hangs up her gloves and puts the scoop back. The front path has room for two pairs of shoes.")
        "Liv fed Bob on the quiet side and returned her gloves and feed scoop."
        :reveal #(#(bob.id yard) #(gloves.id hook) #(scoop.id shelf))
        :pattern "ask ?thing to feed bob before measuring")
      (Beat "get-mo-ready" "take-the-drawing-things" satchel.id
        (+ "You put on your " (hat.attribute "hue" period) " hat, slide the chalk box into your "
           (satchel.attribute "hue" period) " satchel and take the notebook in your hands. "
           "When you wipe your shoes on the mat, you look down and try to remember which bit of the paving you stood on yesterday.")
        "Mo packed their drawing things and found a place to start below the step."
        :after #("make-room-for-bob")
        :reveal #(#(hat.id "pack") #(satchel.id "pack") #(chalk.id satchel.id) #(notebook.id "pack"))
        :pattern "pack the chalk in ?thing")
      (Beat "check-livs-height" "ask-where-livs-shoes-were" liv.id
        (+ "Liv takes her " (ruler.attribute "base" period) " ruler and puts it against the wall. "
           "Standing on the top tread, she can reach over the lip of the old pocket. She marks where her feet are with the point of her pencil in your open book. "
           "Then she asks you to try from the place you stood yesterday.")
        "Liv measured from the top tread and marked her standing place."
        :after #("get-mo-ready")
        :reveal #(#(liv-mark tread) #(ruler.id rail)) :pattern "watch ?thing measure from the tread")
      (Beat "check-mos-height" "show-the-reach-from-below" mat.id
        (+ "You put both feet on the paving below the " (mat.attribute "base" period) " mat. "
           "You can touch the pocket but can't curl a finger over its lip to slide the paper in. You use your chalk to draw a small tick where the grip would work from here. "
           "Liv puts the paper to the tick and asks you to try taking it without moving a foot.")
        "Mo measured an actual working reach from the paving, using a chalk tick below the old pocket."
        :after #("check-livs-height") :carry #(satchel.id notebook.id)
        :reveal #(#(mo-mark paving)) :pattern "show where your feet go beside ?thing")
      (Beat "make-the-two-pictures" "compare-the-standing-places" liv.id
        "Liv sets her shopping bag down and brings out a spare paper pocket. You draw the two steps in your notebook. With her pencil she draws a line from each pair of shoes to the pocket. “That one starts higher up,” you tell her. She draws the shoes a little bigger and asks which picture you want somebody to use."
        "Mo and Liv drew both standing places and considered a new pocket or a portable lesson."
        :after #("check-mos-height")
        :reveal #(#(bag.id rail) #(pencil.id desk)) :pattern "draw both starting places with ?thing")
      (Beat "choose-a-low-pocket" "hang-one-within-reach" liv.id
        "You ask Liv to hang the spare pocket where anybody your size can get a note past its lip. She holds it near your chalk tick while you check it twice. You put the chart on the rail beside the pocket. Liv writes from the paving under your picture so the next grownup knows which mark you meant."
        "Liv installed a note pocket at Mo's tested reach and posted the measurement chart."
        :after #("make-the-two-pictures") :group "what-to-teach"
        :reveal #(#(low rail) #(chart rail) #(ruler.id hook)) :pattern "ask ?thing to hang the lower pocket")
      (Beat "put-the-note-in-low" "try-a-complete-delivery" low
        "You take the note in two fingers with both feet below the mat. The paper goes over the lip and all the way into the pocket. You leave it there and draw a little down line on the chart to show that putting it in goes farther than touching."
        "Mo tested the new pocket with a complete note delivery from the paving."
        :after #("choose-a-low-pocket")
        :reveal #(#(sample low)) :pattern "try the note from the paving at ?thing")
      (Beat "choose-the-standing-lesson" "keep-the-two-starts" liv.id
        "You ask Liv to leave the old pocket for now. You try to show her the two measures with your shoes. She bends down to see the lower line and asks you to tell her when the paper would go in. You add a small arrow from each set of shoes to the hand in the picture."
        "Mo chose to teach the difference between the two starts and recorded it in the notebook."
        :after #("make-the-two-pictures") :group "what-to-teach"
        :reveal #(#(lesson notebook.id)) :pattern "ask ?thing to use the two starts for a lesson")
      (Beat "teach-where-to-start" "let-liv-try-the-picture" liv.id
        "You show Liv just the drawing. She bends her knees until her shoulder is level with the line you drew. She tries the reach from the paving, then again with the tread beneath her feet. When she puts the sample note into the old pocket, she asks you to point to the change that made it work. You put the notebook in your satchel. Now you can show the picture at another door."
        "Liv followed Mo's pictures, confirmed the tread reach and left the lesson for Mo to take along."
        :after #("choose-the-standing-lesson")
        :reveal #(#(sample high) #(notebook.id satchel.id) #(ruler.id hook))
        :pattern "teach the reach lesson to ?thing"))
    :rooms [home.id]
    :cast {liv.id home.id bob.id home.id}
    :props {scoop.id shelf mat.id None ruler.id hook bag.id hook gloves.id hook pencil.id desk chalk.id shelf
            hat.id hook satchel.id hook notebook.id desk hook home.id shelf home.id desk home.id yard home.id
            high rail low None rail home.id paving home.id tread home.id mo-mark None liv-mark None
            sample desk chart None lesson None}
    :local {hook (Entity "feature" "the front hook" #("hook") "Liv's ruler and gloves have a place here.")
            shelf (Entity "feature" "the feed shelf" #("shelf") "The scoop and chalk each have room.")
            desk (Entity "feature" "the desk by the door" #("desk") "There is a spare note here for checking the pocket.")
            yard (Entity "feature" "Bob's quiet side of the yard" #("yard") "The feeding place is away from the front step.")
            rail (Entity "feature" "the front wall rail" #("rail") "A strip with room for two paper pockets.")
            paving (Entity "feature" "the paving below the step" #("paving") "The lower place where Mo stood.")
            tread (Entity "feature" "the top tread" #("tread") "Liv started measuring here.")
            high (Entity "feature" "the old message pocket" #("old pocket") "Its lip is high above the paving.")
            low (Entity "feature" "the low note pocket" #("low pocket") "Mo can put a paper all the way inside while standing below the mat.")
            mo-mark (Entity "feature" "Mo's chalk tick" #("chalk tick") "Taken with both shoes on the paving.")
            liv-mark (Entity "feature" "Liv's first mark" #("first mark") "Taken from the tread instead.")
            sample (Entity "item" "the sample note" #("note") "A folded paper for testing the pocket.")
            chart (Entity "item" "the low-pocket chart" #("chart") "Mark the place where a hand can put the note in, from the paving.")
            lesson (Entity "item" "Mo's two-start lesson" #("lesson") "The two pictures show what changes when the start is a step higher.")}
    :aliases {liv.id #("liv") satchel.id #("my satchel")}
    :details {home.id "At 23 Leat Road, the mat is on the tread and the message pocket hangs on a wall rail."}
    :fixtures [scoop.id mat.id ruler.id bag.id gloves.id pencil.id chalk.id hat.id satchel.id notebook.id sample chart lesson]
    :open-holders {hook "on" shelf "on" desk "on" yard "in" rail "on" paving "on" tread "on"
                   high "in" low "in" satchel.id "in" notebook.id "in"}
    :answers {"why did we reach different heights" reach-answer
              "what did we do with the measurement" guide-answer
              "where is the sample note" (fn [world] (at-item world sample))
              "where is bob's scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ReachFromTheStep
    {"put-the-note-in-low" [["Why did we reach different heights?" "Mo started on the paving"]
                             ["What did we do with the measurement?" "Liv hung a low pocket"]
                             ["Where is the sample note?" "in the low note pocket"]
                             ["Where is Bob's scoop?" "on the feed shelf"]]
     "teach-where-to-start" [["Why did we reach different heights?" "Liv measured from the tread"]
                             ["What did we do with the measurement?" "Mo taught two starting places"]
                             ["Where is the sample note?" "in the old message pocket"]
                             ["Where is Bob's scoop?" "on the feed shelf"]]}))
