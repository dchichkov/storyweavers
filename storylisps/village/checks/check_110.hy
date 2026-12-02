"The Count Without a Clack. Santi finds a time or a surface for all eight beads."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      inez-tin (village.fact "inez-vega-pocket-tin")
      ruler (village.fact "lena-vega-pocket-ruler")
      lena-pencil (village.fact "lena-vega-pencil")
      gloves (village.fact "lena-vega-gloves")
      hat (village.fact "lena-vega-rain-hat")
      beads (village.fact "santi-vega-tally-beads")
      satchel (village.fact "santi-vega-satchel")
      pencil (village.fact "santi-vega-pencil")
      tin (village.fact "santi-vega-pocket-tin")
      brass (village.fact "hazelcross-brass")
      inez (village.one inez-tin.id "owner")
      lena (village.one ruler.id "owner")
      santi (village.one beads.id "owner")
      huw (village.one brass.id "owner")
      origin (village.one santi.id "home")
      home (village.one brass.id "home")
      crescent (village.one origin.id "street")
      clock-lane (village.one home.id "street")
      amount (get beads.fields "count")
      desk "lang-low-counting-table"
      porch "lang-covered-porch"
      cat-bed "brass-box-bed"
      pegs "lena-coat-pegs"
      pad "santi-felt-counting-strip"
      measure "lena-tally-guide"
      result "santi-count-page")

(assert (= amount 8))
(assert (= (get santi.fields "age") 3))
(assert (= (get brass.fields "species") "cat"))
(assert (= (santi.one "parent") lena.id))
(assert (= (santi.one "grandparent") inez.id))
(assert (= (huw.one "home") home.id))
(assert (in clock-lane.id (crescent.targets "joins")))
(for [[item owner slot use] [[inez-tin inez "shelf" "keep"] [ruler lena "hook" "measure"]
                            [lena-pencil lena "desk" "write"] [gloves lena "hook" "warm"] [hat lena "hook" "wear"]
                            [beads santi "hook" "count"] [satchel santi "hook" "carry"]
                            [pencil santi "desk" "write"] [tin santi "shelf" "keep"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(origin.id slot)))
  (assert (= (get item.fields "use") use)))

(defn count-answer [world]
  (cond
    (and (= (.get world.positions beads.id) pad)
         (= (.get world.positions result) desk))
      f"Santi slid all {amount} beads across the felt. Each pencil mark on the table page stands for one bead."
    (and (= (.get world.positions beads.id) tin.id)
         (= (.get world.positions tin.id) porch)
         (= (.get world.positions result) satchel.id))
      f"Santi counted all {amount} beads in his tin on the porch after Huw finished. The tally page is in Santi's satchel."
    True "Santi hasn't done a complete count since he changed the plan."))

(defn cat-answer [world]
  (if (= (.get world.positions brass.id) cat-bed)
    "Brass has its own box bed. Huw let the cat go there when it was ready, away from the counting."
    "Brass is watching from the room near Huw."))

(setv CountWithoutAClack
  (connected-story
    "The Count Without a Clack" origin.id
    "You're Santi Vega. You have eight beads on one cord. If you pull them one at a time over the side of your tin, they go CLACK. You want to show Huw that you can do all eight without anyone saying a number for you. Inez asks if you can make the clack as small as the number."
    "Find a way to finish a count at Clock Lane while Huw works and Brass can settle."
    {"count-on-felt" #("eight-without-a-clack" "At the end Inez holds up eight fingers and waits. You count the marks again before you look at her hands. They came out the same.")
     "count-after-the-work" #("eight-after-the-last-page" "The last bead makes an extra little sound when the cord goes down. You count the pencil marks and leave it at eight. Huw is finally free to say, “I heard every one.”")}
    #((Beat "pack-for-huw" "bring-the-two-tins" inez.id
        "Inez opens her own pocket tin. She takes out a small piece of felt she keeps under her buttons and closes the tin again. “Bring your tin and the felt. You can see which one helps.” You pack your tin and beads in your satchel and slide your pencil in beside them."
        "Inez lent the felt from her tin, while Santi packed his own counting tin, beads and pencil."
        :reveal #(#(pad "pack") #(tin.id satchel.id) #(beads.id satchel.id) #(pencil.id satchel.id) #(satchel.id "pack"))
        :pattern "ask ?thing what to take for the count")
      (Beat "make-a-counting-guide" "ask-for-one-line-each" lena.id
        "Lena puts her ruler beside your bead cord. You stretch it as far as it will go. She marks a line that long on a strip of paper with her pencil. “Put the beads at this end. We'll make one mark every time the next bead comes over.” She puts her gloves and rain hat on to walk with you."
        "Lena used her ruler and own pencil to make a guide the same length as the bead cord."
        :after #("pack-for-huw") :carry #(satchel.id)
        :reveal #(#(measure "pack") #(ruler.id lena.id) #(hat.id lena.id) #(gloves.id lena.id)
                   #(inez.id home.id) #(lena.id home.id))
        :pattern "ask ?thing to mark the length")
      (Beat "listen-at-the-table" "try-one-clack" huw.id
        "At number 23 Huw lets you try one bead while he presses a crease into a clean page. The tin makes a hard little sound on the table. Brass lifts its head and walks to its box bed without waiting to see the next bead. Huw starts folding again. “I still have a few pages to do. Would you try your felt, or save the tin sound for when I can come out to listen?”"
        "Huw offered a quiet count now or an audible count after his work. Brass chose its box bed."
        :after #("make-a-counting-guide") :carry #(satchel.id)
        :reveal #(#(brass.id cat-bed) #(tin.id desk) #(beads.id tin.id) #(measure desk))
        :pattern "try the first sound with ?thing")
      (Beat "lay-out-the-felt" "line-the-guide-with-felt" lena.id
        "Lena takes her gloves off and leaves them under her hat on the coat pegs. She sets the ruler against the guide and helps you lay the felt down where the line is. You move the string onto it. The beads are still the same size. The first one slides instead of falling."
        "Lena and Santi set the felt under the whole measured counting line."
        :after #("listen-at-the-table") :carry #(pad) :group "count-choice"
        :reveal #(#(pad desk) #(beads.id pad) #(ruler.id desk) #(gloves.id pegs) #(hat.id pegs))
        :pattern "make a quiet counting strip with ?thing")
      (Beat "count-on-felt" "slide-all-the-beads" pad
        "You slide one bead and take your pencil out. Then you slide another and put the second mark just beside the first. The marks are close and crooked. Inez keeps a finger at the last mark when you need both hands for the cord. At the end there are no beads left on the starting side."
        "Santi counted every bead with felt under the cord and recorded each movement in pencil."
        :after #("lay-out-the-felt")
        :reveal #(#(pencil.id desk) #(result desk)) :pattern "count the beads on ?thing")
      (Beat "wait-for-the-porch" "ask-to-count-afterwards" huw.id
        "“I like my clack.” Huw puts the first fold down and says he can listen as soon as his last page lies flat. You close your tin for that bit. When he sets the finished stack aside, Lena pulls her rain hat lower and takes you onto the covered porch with your satchel. You set the tin and her guide on the bench."
        "The family waited until Huw finished, then set up the tin under the covered porch away from Brass."
        :after #("listen-at-the-table") :carry #(satchel.id) :group "count-choice"
        :reveal #(#(tin.id porch) #(measure porch) #(huw.id porch) #(lena.id porch) #(inez.id porch))
        :pattern "ask ?thing to listen when the pages are done")
      (Beat "count-after-the-work" "clack-all-the-beads" porch
        "You tip each bead down into the tin and put one mark on a scrap next to Lena's line. Some marks take longer than others. Nobody says the next number while you're writing. When the cord is empty on one side, you pick it up to see all the beads together."
        "Santi counted all the beads by sound on the porch and put his pencilled result away."
        :after #("wait-for-the-porch")
        :reveal #(#(result satchel.id)) :pattern "count into the tin on ?thing"))
    :rooms [origin.id crescent.id clock-lane.id home.id]
    :cast {inez.id origin.id lena.id origin.id huw.id home.id brass.id home.id}
    :props {inez-tin.id None ruler.id None lena-pencil.id None gloves.id None hat.id None
            beads.id None satchel.id None pencil.id None tin.id None desk home.id porch home.id cat-bed home.id
            pegs home.id pad None measure None result None}
    :local {desk (Entity "feature" "the low table" #("table") "There is room beside Huw for the whole count.")
            porch (Entity "feature" "the covered porch" #("porch") "You can see rain without getting the bench wet.")
            cat-bed (Entity "feature" "the box bed" #("box") "Brass can get in and out of it without help.")
            pegs (Entity "feature" "the coat pegs" #("pegs") "Lena's rain things can dry here.")
            pad (Entity "feature" "the felt strip" #("felt") "It is long enough for the cord.")
            measure (Entity "item" "the counting guide" #("guide") "A single line follows the length of the cord.")
            result (Entity "item" "Santi's tally page" #("page") "Small pencil marks fit side by side.")}
    :open-holders {desk "on" porch "on" cat-bed "in" pegs "on" pad "on" satchel.id "in" tin.id "in"}
    :fixtures [inez-tin.id ruler.id lena-pencil.id gloves.id hat.id beads.id satchel.id pencil.id tin.id measure result]
    :details {home.id "Huw has let you in at 23 Clock Lane. He has a few pages still to fold."}
    :answers {"how many beads did santi count" count-answer
              "where did brass go" cat-answer
              "where is the tally page" (fn [world] (at-item world result))
              "where are lena's gloves" (fn [world] (at-item world gloves.id :plural True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check CountWithoutAClack
    {"count-on-felt" [["How many beads did Santi count?" "all 8 beads across the felt"]
                     ["Where did Brass go?" "Brass has its own box bed"]
                     ["Where is the tally page?" "on the low table"]
                     ["Where are Lena's gloves?" "on the coat pegs"]]
     "count-after-the-work" [["How many beads did Santi count?" "all 8 beads in his tin on the porch"]
                              ["Where did Brass go?" "away from the counting"]
                              ["Where is the tally page?" "in Santi's satchel"]
                              ["Where are Lena's gloves?" "Lena Vega has Lena's gloves"]]}))
