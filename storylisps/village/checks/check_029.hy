"The Loose Handle, a mending visit at the Birchfield and Coppermead boundary."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.checks.replay [run-story-check])
(import storylisps.village.connected [at-item connected-story])

(setv village (Village)
      period "autumn-afternoon"
      tess (village.fact "tess-lark")
      edna (village.fact "edna-marsh")
      tess-home (village.one tess.id "home")
      edna-home (village.one edna.id "home")
      walk (village.one tess-home.id "street")
      rise (village.one edna-home.id "street")
      bank (village.fact "orchard-bank")
      copper (village.fact "copper-way")
      green (village.fact "bell-green")
      hat (village.fact "tess-lark-rain-hat")
      bag (village.fact "tess-lark-cloth-bag")
      keys (village.fact "tess-lark-key-ring")
      mat (village.fact "birchfield-31-kite-rise-doormat")
      needles (village.fact "edna-marsh-needle-case")
      satchel (village.fact "edna-marsh-satchel")
      book (village.fact "edna-marsh-notebook")
      tin (village.fact "edna-marsh-pocket-tin")
      shelf "edna-mending-shelf"
      inside-hook "edna-inside-hook"
      hook "edna-door-hook"
      desk "edna-porch-desk"
      stool "edna-porch-stool"
      rail "green-sample-rail"
      tape "handle-tape"
      label "before-label"
      note "morning-note")

(assert (in edna.id (tess.targets "neighbor")))
(assert (in copper.id (bank.targets "joins")))
(assert (in green.id (copper.targets "joins")))
(for [[item owner home slot use]
      [[hat tess tess-home "hook" "wear"] [bag tess tess-home "hook" "shop"]
       [keys tess tess-home "hook" "unlock"] [needles edna edna-home "shelf" "store"]
       [satchel edna edna-home "hook" "carry"] [book edna edna-home "desk" "record"]
       [tin edna edna-home "shelf" "keep"]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= use (get item.fields "use")))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (item.allowed? "shift" owner.id)))
(assert (= (village.initial-placement mat.id) #(edna-home.id "floor")))
(assert (not (get mat.fields "portable")))
(assert (needles.allowed? "lend" edna.id))
(assert (satchel.allowed? "lend" edna.id))

(defn handle-answer [world]
  (cond
    (= (get world.positions tape) bag.id) "A strip of tape now backs the handle seam. The handle has been mended."
    (= (get world.positions bag.id) rail) "The handle is still torn. You left it that way so visitors could see where the old seam gave out."
    True "One edge of the handle has pulled loose. It will come away if you put weight on it."))

(defn meeting-answer [world]
  (cond
    (= (.get world.positions note) book.id)
       "Edna's notebook says to bring the repaired bag to Bell Green tomorrow morning. Edna is keeping the original note."
    (= (.get world.positions label) rail)
       "The bag is on today's sample rail at Bell Green with the label showing what still needs mending."
    True "Tess and Edna haven't settled what to show the group."))

(defn bag-answer [world]
  (if (= (get world.positions bag.id) satchel.id)
    "Your bag is inside Edna's satchel."
    (at-item world bag.id)))

(defn satchel-answer [world]
  (if (= (get world.positions satchel.id) inside-hook)
    "Edna's satchel is still on the inside hook."
    (at-item world satchel.id)))

(setv LooseHandle
  (connected-story
    "The Loose Handle" tess-home.id
    (+ "You are Tess Lark. Just as you lift your " (bag.attribute "hue" period)
       " shopping bag at " tess-home.name ", one end of the handle peels away with a sound like paper tearing. "
       "You set it down before the bottom tips. Edna asked you to bring an example of everyday sewing to the gathering "
       "on Bell Green. You were going to take the bag because you made it yourself. "
       "You hadn't meant to show anyone this particular seam.")
    "Ask Edna what to show the mending group. You can fix the handle with her or take the torn seam over as an example."
    {"saved-till-morning" #("mended-for-morning"
      "Edna pulls her front door almost shut, leaving room for the bag on the peg. You tug the handle once from the outside. It holds.")
     "left-for-today" #("shared-the-torn-seam"
      "From the path you can see the bag, the lifted strip of cloth, and your notice. You turn toward home with the satchel over both shoulders and your hands free.")}
    #(
      (Beat "brought-gear" "gather-gear" bag.id
        (+ "You take the bag by its bottom this time. Your "
           (hat.attribute "hue" period) " rain hat goes in one coat pocket and the " (keys.attribute "base" period)
           " key ring in the other. You lock up and lift the bag again without pulling on the handle.")
        "You brought the hat and keys and carried the bag by its bottom to protect the torn seam."
        :carry #(bag.id hat.id keys.id) :pattern "get ?thing ready for the walk")
      (Beat "asked-about-handle" "ask-about-handle" edna.id
        (+ "You stop on Edna's " (mat.attribute "base" period) " mat and show her the loose end. "
           "“I did that side after supper,” you say. “I kept telling myself it would do.” "
           "Edna follows the old stitches with one finger. “It did do, for quite a long time. "
           "We could patch it on the stool and show them how tomorrow. Or bring it over torn, with a label. "
           "People come with good things they can't quite bring themselves to mend. They could start with yours.”")
        "Edna offered to help mend the handle or lend a satchel so the torn bag could reach Bell Green today."
        :after #("brought-gear") :carry #(bag.id) :pattern "ask ?thing about the handle")
      (Beat "chose-to-mend" "choose-mending" edna.id
        (+ "“I'd like to see if I can get the two edges flat,” you say. Edna puts the needle case in your hand. "
           "The " (needles.attribute "base" period) " feels warm where she was holding it. She lifts a strip of tape out of the pocket tin. "
           "“Wide enough to catch the good cloth on either side,” she says. “Use the stool. I'll hold the other end while you pin it.”")
        "Edna lent the case and supplied tape to strengthen the handle seam."
        :after #("asked-about-handle") :group "mending-plan" :reveal #(#(needles.id "pack") #(tape "pack"))
        :pattern "ask ?thing to help mend it")
      (Beat "stitched-the-handle" "stitch-handle" stool
        (+ "Edna leans her wrist on the stool so the bag can't travel with the needle. You pull the first stitch too tight, "
           "undo it, and leave just enough slack for the cloth to lie flat. “Like that,” she says. "
           "You lay the tape over the join and stitch through the sound cloth. Then you pass her the closed needle case. "
           "She sets it back on the shelf beside the tin.")
        "You backed the seam with tape and returned Edna's needle case to its shelf."
        :after #("chose-to-mend") :carry #(bag.id needles.id tape)
        :reveal #(#(tape bag.id) #(needles.id shelf)) :pattern "mend the handle on ?thing")
      (Beat "saved-till-morning" "save-for-morning" edna.id
        (+ "“Let's take it over in the morning,” you say. Edna opens her "
           (book.attribute "hue" period) " notebook on the little desk and tucks in the slip: BELL GREEN, AFTER BREAKFAST. "
           "You hang the bag beside her front door. “I'll go with you,” she says. “If anyone asks about the neat seam, "
           "you can tell them about the stitch you had to take out.”")
        "The repaired bag is ready by Edna's door, and she has written down when you will take it over together."
        :after #("stitched-the-handle") :carry #(bag.id) :reveal #(#(bag.id hook) #(note book.id))
        :pattern "leave the bag until morning with ?thing")
      (Beat "chose-before-example" "choose-before" edna.id
        (+ "“Could we show them the tear as it is?” you ask. Edna sorts through the little slips in her "
           (tin.attribute "hue" period) " tin and finds one with a clean back. You write BEFORE across it. "
           "“Underline the rough edge with your finger when you set it out,” she says. “Some of them will want to see where the cloth wore thin.” "
           "She sets her satchel on the mat and holds it open. You slide your bag inside and fasten the buckle. "
           "“Take the satchel. Leave the needles here.”")
        "Edna lent you the satchel containing the torn bag and its label."
        :after #("asked-about-handle") :carry #(bag.id) :group "mending-plan"
        :reveal #(#(satchel.id "pack") #(bag.id satchel.id) #(label satchel.id))
        :pattern "ask ?thing for a before label")
      (Beat "crossed-dry" "check-crossing" copper.id
        (+ "Water runs off Orchard Bank and across the edge of " copper.name ". You stop with both straps on, "
           "so neither bag has to touch the pavement. An old drip lands on the back of your "
           (hat.attribute "hue" period) " hat as you hold it over the satchel buckle. The crossing itself is dry. "
           "You can see the rail on Bell Green from here.")
        "You checked the dry crossing from Copper Way to Bell Green before opening the carrying bag."
        :after #("chose-before-example") :carry #(satchel.id hat.id) :pattern "check the crossing at ?thing")
      (Beat "left-for-today" "hang-the-example" rail
        (+ "You open Edna's satchel and lift your bag out by both bottom corners. On the rail you spread it flat with the loose handle forward. "
           "You tuck the BEFORE label under the clip, beside the place it is meant to point to. At home you'd turn that edge away from the light. "
           "Here you turn it out so the next person can see the whole row of little holes.")
        "The torn bag and label are on Bell Green's sample rail for today's gathering. The borrowed satchel stays with you."
        :after #("crossed-dry") :carry #(satchel.id) :reveal #(#(bag.id rail) #(label rail))
        :pattern "set out the before example at ?thing"))
    :rooms [tess-home.id walk.id rise.id edna-home.id bank.id copper.id green.id]
    :cast {edna.id edna-home.id}
    :props {hat.id None keys.id None bag.id None mat.id None needles.id shelf tin.id shelf
            satchel.id inside-hook book.id desk shelf edna-home.id inside-hook edna-home.id
            hook edna-home.id desk edna-home.id
            stool edna-home.id rail green.id tape None label None note None}
    :local {shelf (Entity "feature" "Edna's inside shelf" #("inside shelf")
                        "The shelf is just inside the door. Edna keeps the needle case and tin there.")
            inside-hook (Entity "feature" "Edna's inside hook" #("inside hook")
                                 "Edna's satchel hangs just inside the door, out of your reach.")
            hook (Entity "feature" "Edna's door hook" #("door hook")
                         "There's room out here for a bag with a sound handle.")
            desk (Entity "feature" "Edna's porch desk" #("porch desk") "Edna's notebook lies open where she keeps track of visits.")
            stool (Entity "feature" "the mending stool" #("stool") "The worn seat is wide enough to spread the bottom of a bag.")
            rail (Entity "feature" "the mending group's sample rail" #("sample rail" "rail")
                         "The group has set a short rail and a clip out for examples at the edge of the path.")
            tape (Entity "item" "the strip of tape" #("tape") "It's wide enough to reach the strong cloth on both sides of the tear.")
            label (Entity "feature" "the before label" #("label") "Edna has left room to write what people should look for.")
            note (Entity "feature" "the morning note" #("note") "BELL GREEN, AFTER BREAKFAST, in Edna's handwriting.")}
    :details {tess-home.id "A row of hooks under the porch shelters anything left hanging by your door."
              walk.id (+ "The " (walk.attribute "surface" period) " on Birch Walk shows where the last shower ran off.")
              rise.id "The pavement narrows on Kite Rise. A thin thread of water runs below the front steps."
              edna-home.id "Edna has moved a stool beside the mat so you can stand out of the rain."
              bank.id "At the end of Orchard Bank the pavements meet. You can keep going straight onto Copper Way."
              copper.id (+ "You're across the district line, on " copper.name ". The " (copper.attribute "sign" period)
                           " sign at the far end points toward " green.name ".")
              green.id (+ "People are beginning to gather on " green.name
                          ". A wooden rail by the path has one empty clip at a height where children can see it.")
              bag.id (+ "You made this " (bag.attribute "base" period) " bag yourself. Its handle has come loose at one end.")
              edna.id "Edna carries herself carefully on the step. When she bends over a seam, her fingers move much faster than her feet."}
    :aliases {edna.id #("edna") bag.id #("my bag" "cloth bag") hat.id #("my hat" "rain hat")
              needles.id #("case" "needle case") satchel.id #("satchel") tin.id #("tin") book.id #("notebook")}
    :fixtures [mat.id book.id tin.id]
    :open-holders {rail "on" hook "on" desk "on" book.id "in"}
    :answers {"what happened to the handle" handle-answer
              "what did you arrange with edna" meeting-answer
              "where is my bag" bag-answer
              "where is edna's satchel" satchel-answer}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LooseHandle
    {"saved-till-morning" [["What happened to the handle?" "The handle has been mended"]
                           ["Where is my bag?" "on Edna's door hook"]
                           ["What did you arrange with Edna?" "tomorrow morning"]
                           ["Where is Edna's satchel?" "on the inside hook"]]
     "left-for-today" [["What happened to the handle?" "The handle is still torn"]
                       ["Where is my bag?" "on the mending group's sample rail"]
                       ["What did you arrange with Edna?" "today's sample rail"]
                       ["Where is Edna's satchel?" "You're carrying"]]}))
