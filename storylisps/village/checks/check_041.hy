"The Empty Label, a Coppermead story about leaving room for a second look."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      zaki (village.fact "zaki-ames")
      safa (village.one zaki.id "child")
      home (village.one safa.id "home")
      walk (village.one home.id "street")
      mat (village.fact "coppermead-27-nettle-end-doormat")
      north (village.one mat.id "kept-at")
      lane (village.one north.id "street")
      mika (village.fact "mika-north")
      bag (village.fact "safa-ames-cloth-bag")
      labels (village.fact "safa-ames-plant-labels")
      tin (village.fact "safa-ames-pocket-tin")
      book (village.fact "safa-ames-notebook")
      satchel (village.fact "zaki-ames-satchel")
      pencil (village.fact "zaki-ames-pencil")
      father-tin (village.fact "zaki-ames-pocket-tin")
      dog (village.fact "coppermead-snap")
      lead (village.fact "coppermead-snap-lead")
      gate "north-side-gate" tray "two-pots" note "water-note" sill "ames-sill")

(assert (in mika.id (zaki.targets "neighbor")))
(assert (= (dog.one "owner") mika.id))
(assert (= (lead.one "used-with") dog.id))
(assert (= (mika.one "home") north.id))
(assert (= (village.initial-placement mat.id) #(north.id "floor")))
(assert (not (get mat.fields "portable")))
(for [[object owner slot use] [[bag safa "hook" "shop"] [labels safa "shelf" "name"]
                               [tin safa "shelf" "keep"] [book safa "desk" "record"]
                               [satchel zaki "hook" "carry"] [pencil zaki "desk" "write"]
                               [father-tin zaki "shelf" "keep"] [lead mika "hook" "walk"]]]
  (assert (= (object.one "owner") owner.id))
  (assert (= (village.initial-placement object.id) #((owner.one "home") slot)))
  (assert (= (get object.fields "use") use))
  (assert (object.allowed? "shift" owner.id)))

(defn care-answer [world]
  (cond
    (and (= (.get world.positions labels.id) tray) (= (.get world.positions note) mika.id))
      "Mika is keeping the two pots. The labels mark the left and right pots so Safa can compare the leaves on her next visit."
    (and (= (.get world.positions tray) sill) (= (.get world.positions note) tin.id))
      "Safa is keeping the pots by the kitchen window. Her note in the tin tells her which ones she checked today."
    True "Safa has yet to decide where she wants to watch the leaves."))

(setv EmptyLabel
  (connected-story
    "The Empty Label" home.id
    (+ "You are " safa.name ". You have two spare plant labels and can just fit your name on one with Dad's pencil. "
       "The little pots you left with Mika have come up. Dad said one was a bean, but you remember him pointing before the pots were switched. "
       "He says you can still write something useful, even if you can't name either plant today.")
    "Help keep track of the two pots without guessing what they are. Agree a way to check them with Mika or find them a place at home."
    {"stored-together" #("two-pots-at-nettle-end"
                        "Mika puts the pots out with enough space between. You rub out the word BEAN in your book. There's still plenty left on the page.")
     "watched-at-home" #("second-look-at-pond-walk"
                        "At the window the leaves look almost the same color. You put the pencil to your notebook and draw the gap between the two.") }
    #((Beat "made-list" "ask-for-pot-note" zaki.id
        (+ "“Can you remember which one was the bean?” you ask. Zaki opens his "
           (father-tin.attribute "hue" period) " tin and puts a folded paper on the desk. "
           "“I remember where they were. Draw that much first. Then you'll have something to check.” "
           "He gives you his pencil and tells you to leave the tin shut when you're done.")
        "Zaki gave Safa a blank note and lent his pencil before she went to see the plants."
        :reveal #(#(note "pack") #(pencil.id "pack")) :pattern "ask ?thing about the seedlings")
      (Beat "packed-care-kit" "make-pot-kit" home.id
        (+ "You mark two pots on the note and leave a gap the width of your thumb between them. Zaki puts his pencil back in his "
           (satchel.attribute "hue" period) " satchel so you can have both hands. "
           "You pack the spare labels and your notebook in your own bag. You keep the folded note in your tin so the creases stay sharp.")
        "Safa drew a note and packed her notebook, labels and tin after Zaki took the pencil back."
        :after #("made-list") :carry #(note pencil.id)
        :reveal #(#(bag.id "pack") #(note tin.id) #(tin.id bag.id) #(labels.id bag.id)
                  #(book.id bag.id) #(pencil.id satchel.id))
        :pattern "pack the plant kit at ?thing")
      (Beat "met-snap" "ask-about-step" mika.id
        (+ "At the edge of the " (mat.attribute "base" period) " mat, Snap stretches its nose toward your bag. "
           "Mika takes the " (lead.attribute "base" period) " lead off the hook and clips it on. "
           "“Give me a second,” they say. They wait for Snap to look up before stepping back through the side gate. "
           "Snap follows. Mika stands there holding the lead while you crouch far enough from the mat to see the leaves.")
        "Mika walked Snap to the side gate and held the lead, leaving the two pots undisturbed."
        :after #("packed-care-kit") :carry #(bag.id)
        :reveal #(#(dog.id gate) #(lead.id mika.id))
        :pattern "ask ?thing to clear the step")
      (Beat "noticed-switch" "compare-pot-drawing" tray
        (+ "“This one has three leaves,” you say. You look at your drawing, then back down at the pot. "
           "The darker one could be on either side. The interesting thing is the tiny gap under the third leaf. "
           "You put a dot in your notebook where you can find it again. You can ask Mika to watch the same gap, or take the pots home and see it from your window.")
        "Safa picked a feature she could use to compare the plants again."
        :after #("met-snap") :carry #(bag.id) :pattern "compare the leaves at ?thing")
      (Beat "stored-together" "agree-next-visit" mika.id
        (+ "“Can I come see which one has changed?” you ask. Mika turns the pots so both can be seen without moving them. "
           "You press a left and a right label into the tray and hand Mika the folded note. "
           "“Shall I write BEAN on it when I know?” they ask. “Can you leave a space for me?” you say. You tuck the notebook into your bag.")
        "Safa marked the tray at 27 Nettle End and left the comparison note with Mika."
        :after #("noticed-switch") :carry #(bag.id) :group "care-choice"
        :reveal #(#(labels.id tray) #(note mika.id)) :pattern "agree a next visit with ?thing")
      (Beat "agreed-home" "arrange-pot-move" mika.id
        (+ "You ask if the tray can go by your kitchen window. Mika waits while you put the bag over your shoulder. "
           "“One hand under each end. If you want to talk to Snap, put the tray down first.” Snap wags in place as you move past the gate. "
           "Your note stays folded away in your tin, so you can remember the leaf you meant to check.")
        "Mika agreed to let Safa carry the tray back and kept hold of Snap."
        :after #("noticed-switch") :carry #(bag.id) :group "care-choice"
        :reveal #(#(tray "pack")) :pattern "arrange to watch at home with ?thing")
      (Beat "watched-at-home" "set-pots-by-window" sill
        (+ "You set the tray on the sill. Dad puts a plate under it. "
           "“Left and right,” you tell him. “I didn't use the names.” You fasten the labels to the edge of the tray yourself and leave the notebook open. "
           "Dad draws the pencil out of his satchel to set beside it. You close your tin on the note so tomorrow you can find what you meant.")
        "Safa set the tray on her sill with both labels and kept her comparison note."
        :after #("agreed-home") :carry #(tray bag.id)
        :reveal #(#(tray sill) #(labels.id tray) #(book.id sill) #(pencil.id sill))
        :pattern "set the pots by ?thing"))
    :rooms [home.id walk.id lane.id north.id]
    :cast {zaki.id home.id mika.id north.id}
    :props {bag.id None labels.id None tin.id None book.id None satchel.id None pencil.id None father-tin.id None
            dog.id north.id lead.id None mat.id None gate north.id tray north.id note None sill home.id}
    :local {gate (Entity "feature" "the side gate" #("gate") "The gate opens just far enough for Mika and Snap to stand clear of the step.")
            tray (Entity "item" "the seedling tray" #("tray" "pots") "Two little pots stand a thumb's width apart on the tray.")
            note (Entity "item" "the comparison note" #("note") "Two little pots drawn side by side, with room to add a word.")
            sill (Entity "feature" "the kitchen sill" #("sill" "window") "A wide low sill with room for both pots.")}
    :details {home.id "The desk is close to the window. You can see the sill from Zaki's chair."
              walk.id "Pond Walk turns past the low edge of the pond. The corner toward Nettle End is beginning to dry."
              lane.id "The pavement at Nettle End dips in front of the Norths' gate."
              north.id "Mika has set two little pots beyond the corner of the doormat."
              dog.id (+ dog.name " is a " (dog.attribute "species" period) " and looks up at every movement of a hand.")}
    :fixtures [labels.id tin.id book.id father-tin.id satchel.id pencil.id lead.id mat.id tray]
    :open-holders {bag.id "in" tin.id "in" satchel.id "in" sill "on" tray "on"}
    :answers {"who is watching the pots" care-answer
              "where is the note" (fn [world] (at-item world note))
              "where is the lead" (fn [world] (at-item world lead.id))
              "where are the labels" (fn [world] (at-item world labels.id :plural True))
              "where is the tray" (fn [world] (at-item world tray))
              "where is the notebook" (fn [world] (at-item world book.id))}
    :village village))

(setv questions
  {"stored-together" [["Who is watching the pots?" "Mika is keeping the two pots"]
                      ["Where is the note?" "Mika North has"]
                      ["Where are the labels?" "on the seedling tray"]
                      ["Where is the tray?" "at 27 Nettle End"]
                      ["Where is the lead?" "Mika North has"]]
   "watched-at-home" [["Who is watching the pots?" "Safa is keeping the pots"]
                      ["Where is the note?" "in Safa's pocket tin"]
                      ["Where is the tray?" "on the kitchen sill"]
                      ["Where is the notebook?" "on the kitchen sill"]
                      ["Where is the lead?" "Mika North has"]]})

(when (= __name__ "__main__") (run-story-check EmptyLabel questions))
