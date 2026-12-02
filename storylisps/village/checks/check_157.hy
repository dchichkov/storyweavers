"The Fold That Holds. Luka makes a carrier for Irma's paper pattern."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ruler (village.fact "aled-pond-pocket-ruler")
      satchel (village.fact "aled-pond-satchel")
      aled-pencil (village.fact "aled-pond-pencil")
      aled-gloves (village.fact "aled-pond-gloves")
      needles (village.fact "irma-pond-needle-case")
      bottle (village.fact "irma-pond-water-bottle")
      keys (village.fact "irma-pond-key-ring")
      irma-gloves (village.fact "irma-pond-gloves")
      beads (village.fact "luka-pond-tally-beads")
      pencil (village.fact "luka-pond-pencil")
      aled (village.one ruler.id "owner")
      irma (village.one keys.id "owner")
      luka (village.one beads.id "owner")
      home (village.one luka.id "home")
      basin (village.one home.id "street")
      table "pond-pattern-table"
      shelf "pond-hall-shelf"
      hooks "pond-hall-hooks"
      pattern-card "irma-paper-pattern"
      thread "irma-raised-thread-loop"
      sleeve "luka-flat-pattern-sleeve"
      tent "luka-raised-card-carrier"
      side-pocket "sleeve-side-pocket"
      test-note "luka-package-test-note"
      count-beads (get beads.fields "count"))

(assert (= (aled.one "home") (irma.one "home") home.id))
(assert (= (luka.one "parent") aled.id))
(assert (= (luka.one "grandparent") irma.id))
(assert (= (aled.one "parent") irma.id))
(assert (= (get luka.fields "age") 8))
(assert (= (get aled.fields "role") "postman"))
(assert (= count-beads 6))
(for [[item owner slot use] [[ruler aled "hook" "measure"] [satchel aled "hook" "carry"]
                            [aled-pencil aled "desk" "write"] [aled-gloves aled "hook" "warm"]
                            [needles irma "shelf" "store"] [bottle irma "shelf" "drink"]
                            [keys irma "hook" "unlock"] [irma-gloves irma "hook" "warm"]
                            [beads luka "hook" "count"] [pencil luka "desk" "write"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= (get item.fields "use") use)))

(defn parcel-answer [world]
  (cond
    (and (= (.get world.positions pattern-card) sleeve)
         (= (.get world.positions thread) side-pocket)
         (= (.get world.positions sleeve) satchel.id))
      "Aled has the paper flat in a stiff sleeve in his satchel. The thread loop travels separately in the sleeve's side pocket."
    (and (= (.get world.positions pattern-card) tent)
         (= (.get world.positions thread) pattern-card)
         (= (.get world.positions tent) irma.id))
      "Irma carries the raised cover in her hands. The thread loop is still on the paper and has room to stand up."
    True "Luka hasn't finished testing the carrier yet."))

(defn test-answer [world]
  (if (and (= (.get world.positions test-note) table)
           (= (.get world.positions beads.id) hooks))
    f"Luka slid all {count-beads} beads to check the folds and put the cord back on its hook. He left the result at the table."
    "Luka still has to check what the folds do under a light load."))

(setv FoldThatHolds
  (connected-story
    "The Fold That Holds" home.id
    "You're Luka Pond. Irma has drawn a pattern for a mended cuff and put a loose thread loop through the middle to show how it should stand. You made a quick copy and folded it to fit Aled's satchel. The corners came up neatly, but there is a crease right across your pencil line."
    "Find a way for the pattern and its thread to arrive intact."
    {"carry-the-flat-sleeve" #("the-line-stays-flat" "Aled puts a gloved thumb across the outside without pressing a line into the paper. “I'll show them how the loop goes back.” You leave your pencil mark beside the right hole for him.")
     "carry-the-raised-cover" #("room-for-the-loop" "Irma makes you walk three steps beside her before she will look. The loop is still standing when she tips the cover toward you. You put your hands out to show how high it stayed.")}
    #((Beat "ask-what-must-stay" "show-the-crease" irma.id
        "Irma lifts the corner you folded and turns the paper to the light. She tucks the needle she used back in its case. “The drawn line matters. The bit of thread matters if I want to show it from the side.” She takes a drink from her bottle and puts it back on the shelf. “There's room on the table if we try before we take either one out.”"
        "Irma said the paper and the example loop could be preserved together or carried apart."
        :reveal #(#(needles.id shelf) #(bottle.id shelf)) :pattern "ask ?thing what must stay flat")
      (Beat "fit-two-possible-folds" "measure-the-flat-pocket" aled.id
        "Aled opens his satchel on the table and measures its flat pocket with his ruler. He marks the width on a piece of stiff card with his pencil. With yours you put a short stroke where the loose loop has to go back through the paper. Aled creases a flat sleeve and stands another piece up in two folds. “Here's one that will fit the bag and one with room above the loop.”"
        "Aled measured the satchel and Luka marked the reference point for either carrier."
        :after #("ask-what-must-stay")
        :reveal #(#(ruler.id table) #(aled-pencil.id table) #(pencil.id table) #(satchel.id table)
                   #(sleeve table) #(tent table) #(side-pocket sleeve))
        :pattern "measure both carriers with ?thing")
      (Beat "try-the-two-covers" "count-the-fold-test" beads.id
        "You take the bead cord down. You slide all six beads first over the closed sleeve with a scrap inside, then over the other cover. On the flat one the scrap stays uncreased between the stiff sides. On the raised one you can still see daylight under the peak. You make six little marks on a test note with your pencil. Aled keeps his hand by the open ends so the beads stay on their cord."
        "Luka used his six-bead cord to test both folds with scrap material."
        :after #("fit-two-possible-folds")
        :reveal #(#(beads.id table) #(test-note table)) :pattern "test the shapes with ?thing")
      (Beat "ready-the-front-door" "ask-how-they-will-carry-it" irma.id
        "Irma gets her keys and unlocks the front door so you can look out together. She pulls on her gloves, and Aled puts his on too. He slings the satchel back over his shoulder. “The sleeve can go next to my letters. If Irma wants the loop already standing, she'll need to hold the taller one level.”"
        "Irma opened the door and both adults prepared to carry the trial outside."
        :after #("try-the-two-covers")
        :reveal #(#(keys.id irma.id) #(irma-gloves.id irma.id) #(aled-gloves.id aled.id) #(satchel.id aled.id))
        :pattern "ask ?thing to try them at the door")
      (Beat "put-the-paper-in-flat" "fit-the-flat-sleeve" aled.id
        "“Take it flat, but show the thread too.” Irma slips the thread out without bending the paper. Aled lets you put the loop in the side pocket, then slides the paper between the stiff leaves and puts the sleeve in his satchel. You hang the bead cord back up before you go after him."
        "Aled packed the flat sleeve with the loop protected separately."
        :after #("ready-the-front-door") :group "parcel-choice"
        :reveal #(#(pattern-card sleeve) #(thread side-pocket) #(sleeve satchel.id)
                   #(beads.id hooks) #(aled.id basin.id))
        :pattern "fit the flat sleeve for ?thing")
      (Beat "carry-the-flat-sleeve" "check-the-flat-walk" aled.id
        "At the end of the path Aled stops and opens the sleeve. Your short mark beside the hole is still sharp. You run your fingertip along the place where the first fold had gone wrong. This time it is flat. He closes the stiff leaves and puts the sleeve back in the satchel."
        "Aled's flat package kept the drawing crisp through a short walk."
        :after #("put-the-paper-in-flat") :pattern "check the flat parcel with ?thing")
      (Beat "put-the-cover-over-the-loop" "fit-the-raised-cover" irma.id
        "“Can it come out with the loop still there?” Irma holds the paper level while you fit the raised cover round it. The fold takes the weight at the edges instead of on the middle. She carries it in both hands so it can't tip. You put the bead cord away and follow her to the gate."
        "Irma took the assembled pattern in a raised cover that clears the loop."
        :after #("ready-the-front-door") :group "parcel-choice"
        :reveal #(#(pattern-card tent) #(tent irma.id) #(beads.id hooks) #(irma.id basin.id))
        :pattern "fit the raised cover for ?thing")
      (Beat "carry-the-raised-cover" "check-the-standing-loop" irma.id
        "At the gate Irma rests the carrier level and opens one end. You can see the thread still standing with daylight underneath it. You close the fold again for her. The whole example can come straight out of the cover when she wants to show it."
        "Irma's cover preserved the full shape of the thread example on the walk."
        :after #("put-the-cover-over-the-loop") :pattern "check the raised parcel with ?thing"))
    :rooms [home.id basin.id]
    :cast {irma.id home.id aled.id home.id}
    :props {ruler.id None satchel.id None aled-pencil.id None aled-gloves.id None needles.id None bottle.id None
            keys.id hooks irma-gloves.id None beads.id hooks pencil.id None table home.id shelf home.id hooks home.id
            pattern-card table thread pattern-card sleeve None tent None side-pocket None test-note None}
    :local {table (Entity "feature" "the pattern table" #("table") "Luka can lay out both folds here.")
            shelf (Entity "feature" "the hall shelf" #("shelf") "Irma puts her closed case and bottle here.")
            hooks (Entity "feature" "the hall hooks" #("hooks") "The bead cord can hang by the door.")
            pattern-card (Entity "item" "Irma's paper pattern" #("pattern") "A pencil mark shows where the loop goes.")
            thread (Entity "item" "the loose thread loop" #("loop") "It can stand on the pattern or be slipped off.")
            sleeve (Entity "item" "the stiff flat sleeve" #("sleeve") "Two flat leaves keep the paper from creasing.")
            tent (Entity "item" "the raised card cover" #("cover") "The two folds leave room above the paper.")
            side-pocket (Entity "feature" "the sleeve's side pocket" #("pocket") "The thread can be carried here separately.")
            test-note (Entity "item" "Luka's fold test" #("note") "Six marks show the beads passed.")}
    :open-holders {table "on" shelf "on" hooks "on" pattern-card "on" sleeve "in" tent "in"
                   side-pocket "in" satchel.id "in"}
    :fixtures [ruler.id satchel.id aled-pencil.id aled-gloves.id needles.id bottle.id keys.id irma-gloves.id
               beads.id pencil.id pattern-card thread sleeve tent test-note]
    :details {home.id "The Ponds have left both folds on the table at 27 Basin Edge."
              basin.id "At the end of the Pond path there is room to stop and check a parcel."}
    :answers {"how is the pattern travelling" parcel-answer
              "what did luka test" test-answer
              "where is irma's needle case" (fn [world] (at-item world needles.id))
              "where is the loop" (fn [world] (at-item world thread))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FoldThatHolds
    {"carry-the-flat-sleeve" [["How is the pattern travelling?" "flat in a stiff sleeve in his satchel"]
                              ["What did Luka test?" "slid all 6 beads"]
                              ["Where is Irma's needle case?" "on the hall shelf"]
                              ["Where is the loop?" "in the sleeve's side pocket"]]
     "carry-the-raised-cover" [["How is the pattern travelling?" "The thread loop is still on the paper"]
                               ["What did Luka test?" "put the cord back on its hook"]
                               ["Where is Irma's needle case?" "on the hall shelf"]
                               ["Where is the loop?" "on Irma's paper pattern"]]}))
