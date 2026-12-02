"The Painted Mat. Mel helps decide what to do with a rabbit-shaped patch of paint."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      mel-hat (village.fact "mel-kent-rain-hat")
      satchel (village.fact "mel-kent-satchel")
      mel-gloves (village.fact "mel-kent-gloves")
      sprig (village.fact "eastgate-sprig")
      basket (village.fact "eastgate-sprig-hay-basket")
      mat (village.fact "eastgate-27-gravel-cross-doormat")
      comb (village.fact "bina-gray-paint-comb")
      bina-hat (village.fact "bina-gray-rain-hat")
      pencil (village.fact "bina-gray-pencil")
      bina-gloves (village.fact "bina-gray-gloves")
      mel (village.one satchel.id "owner")
      bina (village.one sprig.id "owner")
      nia (village.fact "nia-gray")
      home (village.one mel.id "home")
      gray-home (village.one bina.id "home")
      row (village.one home.id "street")
      cross (village.one gray-home.id "street")
      period "spring-afternoon"
      hook "gray-front-hook"
      mel-hook "kents-front-hook"
      desk "gray-pencil-desk"
      shelf "sprigs-hay-shelf"
      hutch "sprigs-hutch"
      feeding-side "sprigs-inner-compartment"
      window "gray-door-window"
      wall "gray-front-wall"
      bin "gray-waste-tin"
      paint "dried-paint-spot"
      drawing "rabbit-from-the-mat")

(assert (in cross.id (row.targets "joins")))
(assert (in bina.id (nia.targets "parent")))
(assert (= (sprig.one "home") gray-home.id))
(assert (= (basket.one "used-with") sprig.id))
(assert (= (get sprig.fields "species") "rabbit"))
(assert (= (get bina.fields "role") "painter"))
(assert (not (mat.allowed? "shift" bina.id)))
(for [[item owner building slot] [[mel-hat mel home "hook"] [satchel mel home "hook"]
                                  [mel-gloves mel home "hook"] [basket bina gray-home "shelf"]
                                  [mat gray-home gray-home "floor"] [comb bina gray-home "hook"]
                                  [bina-hat bina gray-home "hook"] [pencil bina gray-home "desk"]
                                  [bina-gloves bina gray-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot))))
(for [item [basket comb bina-hat pencil bina-gloves]]
  (assert (item.allowed? "shift" bina.id))
  (assert (not (item.allowed? "take" mel.id))))

(defn paint-answer [world]
  (if (= (.get world.positions paint) bin)
    "The coir mat is clear. The loose paint flakes are in the waste tin."
    "There is still a dry paint spot on the coir mat."))

(defn origin-answer [world]
  (if (in "hear-about-the-mark" world.story)
    "Bina left the paint by accident. Nia was the first to see a rabbit in it."
    "You haven't asked Bina how the mark got there."))

(setv PaintedMat
  (connected-story
    "The Painted Mat" home.id
    "You're Mel Kent. Nia's asked you to come see something at her door before Bina cleans up. “It's got ears if you stand by the wall,” she said, as if your first thought might be to stand somewhere else. Now you've got a fine rain coming down on Milk Row and no idea what you promised to look at."
    "Find out how the shape got on the mat and help Nia and Bina decide what to keep."
    {"keep-the-mark" #("a-rabbit-at-the-door" "On the way out you stand where Nia stood. The mat is just a mat till you look back from the wall. Through the glass, you can see the three lines you took down before it started to rain.")
     "hang-up-the-copy" #("a-rabbit-on-paper" "The door opens and shuts twice that evening. Both times you turn to check, and the two ears are still there.")}
    #((Beat "pack-for-gravel-cross" "get-your-rain-things" satchel.id
        (+ "You take the " (mel-hat.attribute "hue" period) " rain hat, pull the "
           (mel-gloves.attribute "base" period) " gloves over your cold fingers, and make room in the satchel. "
           "Nia had said before the rain if you could. You settle for before the rain gets any harder.")
        "Mel took their hat, gloves and satchel from the hook at home."
        :reveal #(#(mel-hat.id "pack") #(mel-gloves.id "pack") #(satchel.id "pack"))
        :pattern "pack ?thing for gravel cross")
      (Beat "find-the-ears" "look-from-nias-side" nia.id
        (+ "Nia stands on a heel mark by the wall. You follow her finger down to the " (mat.attribute "base" period)
           " mat. A short white stroke curves into two long ones, just where the front of a shoe would land. "
           "“Now you're standing there,” she says, “I can't remember what it looked like before I saw the rabbit.”")
        "Nia showed Mel exactly where to stand to see her rabbit."
        :after #("pack-for-gravel-cross") :carry #(satchel.id) :pattern "study the mark with ?thing")
      (Beat "hear-about-the-mark" "ask-about-the-white-stroke" bina.id
        (+ "Bina takes off her " (bina-hat.attribute "hue" period) " cap, then tugs the "
           (bina-gloves.attribute "hue" period) " gloves from her wrists. The paint has been there since she set down a damp paintbrush after making the house number. "
           "“I was pleased the seven came out level,” she says, “and forgot to look down.” She rinses the brush she's just used and straightens its bristles with the comb. "
           "Nia waits until she has put the comb back before asking what she's going to do to the mat.")
        "Bina explained the house-number brush mark and put her work things back."
        :after #("find-the-ears") :reveal #(#(bina-hat.id hook) #(bina-gloves.id hook) #(comb.id hook))
        :pattern "ask ?thing how the mark got there")
      (Beat "move-sprig-away" "give-sprig-his-hay" bina.id
        (+ "Bina takes Sprig's " (basket.attribute "base" period) " hay basket from the shelf. "
           "A thump comes from the hutch. She puts a fresh handful of hay on the inner side and waits for Sprig to hop behind the divider. "
           "“We can talk by the door once it's settled there,” she says, returning the basket.")
        "Bina gave Sprig hay and returned its basket to the shelf."
        :after #("hear-about-the-mark") :reveal #(#(sprig.id feeding-side) #(basket.id shelf))
        :pattern "ask ?thing to settle sprig first")
      (Beat "copy-the-three-lines" "borrow-the-pencil" bina.id
        "Bina brings her pencil from the desk. You take off the damp gloves, tuck them in your satchel, and mark three lines on a dry scrap Nia holds for you. “Bina with the brush. Nia with the eyes,” you say. Nia tells you to write that down underneath, exactly like that."
        "Bina lent Mel her pencil. Mel and Nia copied the mark and wrote down both contributions."
        :after #("move-sprig-away") :carry #(satchel.id)
        :reveal #(#(pencil.id "pack") #(mel-gloves.id satchel.id) #(drawing "pack"))
        :pattern "borrow a pencil from ?thing")
      (Beat "keep-the-mark" "leave-the-rabbit-here" window
        "“It can stay if we still wipe our shoes properly,” Bina says. You slip the signed drawing under the inner clip on the glass. Nia checks the view from her place by the wall, then asks Bina to go out and see it without being told where the ears are. You set Bina's pencil back on her desk."
        "The paint stayed on the mat and the drawing went inside the door glass."
        :after #("copy-the-three-lines") :carry #(drawing pencil.id) :group "keep-or-clean"
        :reveal #(#(drawing window) #(pencil.id desk)) :pattern "keep the rabbit and put the drawing at ?thing")
      (Beat "lift-the-mark" "brush-away-the-old-paint" mat.id
        "“I'll see the rabbit on the paper, now,” says Nia. Bina holds a tin along the side of the mat and loosens the dried flakes with a stiff brush. You slide the drawing flat into your satchel where rain won't reach it and give Bina back her pencil. Nia moves off her heel mark to hold the door for you."
        "Bina brushed the paint off the mat with Nia's agreement and Mel packed the signed copy."
        :after #("copy-the-three-lines") :carry #(satchel.id drawing pencil.id) :group "keep-or-clean"
        :reveal #(#(paint bin) #(drawing satchel.id) #(pencil.id desk)) :pattern "brush away the old paint from ?thing")
      (Beat "hang-up-the-copy" "hang-up-the-satchel" home.id
        "At home you hang up the satchel with the drawing sticking out an inch. It's just enough to see the top of the two ears. You pull it out a little farther so you can read what you said about the brush and the eyes."
        "Mel took the copy home and hung their satchel on the hook."
        :after #("lift-the-mark") :carry #(satchel.id) :reveal #(#(satchel.id mel-hook))
        :pattern "hang up the satchel at ?thing"))
    :rooms [home.id row.id cross.id gray-home.id]
    :cast {bina.id gray-home.id nia.id gray-home.id sprig.id hutch}
    :props {mel-hat.id None satchel.id None mel-gloves.id None basket.id shelf mat.id None comb.id hook
            bina-hat.id bina.id pencil.id desk bina-gloves.id bina.id hook gray-home.id desk gray-home.id
            shelf gray-home.id hutch gray-home.id feeding-side hutch window gray-home.id wall gray-home.id
            bin gray-home.id paint mat.id drawing None mel-hook home.id}
    :local {mel-hook (Entity "feature" "the Milk Row hook" #() "Your things hang behind the front door.")
            hook (Entity "feature" "the front hook" #("hook") "A hook where Bina hangs her outdoor things and clean comb.")
            desk (Entity "feature" "Bina's desk" #("desk") "The pencil doesn't roll if you leave it in the shallow groove.")
            shelf (Entity "feature" "the hay shelf" #("shelf") "A ledge for the blue basket.")
            hutch (Entity "feature" "Sprig's hutch" #("hutch") "A place to stay out of everyone's way.")
            feeding-side (Entity "feature" "the inner side of the hutch" #("feeding side") "The hay is tucked behind a divider.")
            window (Entity "feature" "the door glass" #("glass") "A clip inside the door holds paper where people can see it outside.")
            wall (Entity "feature" "the wall by the door" #("wall") "Nia has scuffed a little heel mark in the gravel beside it.")
            bin (Entity "feature" "the waste tin" #("tin") "A little tin to keep dry flakes from flying across the threshold.")
            paint (Entity "feature" "the dry white paint" #("mark") "Three strokes look like a rabbit from Nia's side of the door.")
            drawing (Entity "item" "the signed drawing" #("drawing" "copy") "Bina with the brush. Nia with the eyes.")}
    :details {gray-home.id "At 27 Gravel Cross, the coir mat sits by the door. Nia points to a place beside the wall."}
    :aliases {bina.id #("bina") nia.id #("nia") mat.id #("coir mat" "mat")}
    :fixtures [mel-hat.id satchel.id mel-gloves.id basket.id mat.id comb.id bina-hat.id pencil.id bina-gloves.id drawing]
    :open-holders {mel-hook "on" hook "on" desk "on" shelf "on" hutch "in" feeding-side "on"
                   window "on" bin "in" mat.id "on" satchel.id "in"}
    :answers {"who made the rabbit" origin-answer
              "is there paint on the mat" paint-answer
              "where is the drawing" (fn [world] (at-item world drawing))
              "where is sprig" (fn [world] (at-item world sprig.id))
              "where is the borrowed pencil" (fn [world] (at-item world pencil.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PaintedMat
    {"keep-the-mark" [["Who made the rabbit?" "Nia was the first to see a rabbit"]
                      ["Is there paint on the mat?" "still a dry paint spot"]
                      ["Where is the drawing?" "on the door glass"]
                      ["Where is Sprig?" "the inner side of the hutch"]
                      ["Where is the borrowed pencil?" "on Bina's desk"]]
     "hang-up-the-copy" [["Who made the rabbit?" "Bina left the paint by accident"]
                      ["Is there paint on the mat?" "coir mat is clear"]
                      ["Where is the drawing?" "in Mel's satchel"]
                      ["Where is Sprig?" "the inner side of the hutch"]
                      ["Where is the borrowed pencil?" "on Bina's desk"]]}))
