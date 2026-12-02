"The Stitch Before Dusk, a Low Meadow notebook prepared for an evening reading."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      abel (village.fact "abel-nunn")
      blythe (village.fact "blythe-pope")
      bag (village.fact "abel-nunn-cloth-bag")
      abel-gloves (village.fact "abel-nunn-gloves")
      keys (village.fact "abel-nunn-key-ring")
      mat (village.fact "primrose-31-low-meadow-doormat")
      needles (village.fact "blythe-pope-needle-case")
      satchel (village.fact "blythe-pope-satchel")
      notebook (village.fact "blythe-pope-notebook")
      blythe-gloves (village.fact "blythe-pope-gloves")
      abel-home (village.one abel.id "home")
      blythe-home (village.one blythe.id "home")
      primrose (village.one abel-home.id "street")
      meadow (village.one blythe-home.id "street")
      side-table "pope-porch-table"
      evening-bench "pope-evening-seat"
      old-marker "blythe-short-bookmark"
      fabric "abel-spare-cloth-strip"
      loop "blythe-soft-bookmark-loop"
      cue "blythe-shared-reading-cue")

(assert (= [59 83] (lfor person [abel blythe] (get person.fields "age"))))
(assert (= ["he" "she"] (lfor person [abel blythe] (get person.fields "pronouns"))))
(assert (= ["watchmaker" "retiree"] (lfor person [abel blythe] (get person.fields "role"))))
(assert (in blythe.id (abel.targets "neighbor")))
(assert (= blythe-home.id (mat.one "owner")))
(assert (= (village.initial-placement mat.id) #(blythe-home.id "floor")))
(assert (not (mat.allowed? "shift" abel.id)))
(assert (in meadow.id (primrose.targets "joins")))
(for [[thing owner home slot] [[bag abel abel-home "hook"] [abel-gloves abel abel-home "hook"]
                               [keys abel abel-home "hook"] [needles blythe blythe-home "shelf"]
                               [satchel blythe blythe-home "hook"] [notebook blythe blythe-home "desk"]
                               [blythe-gloves blythe blythe-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn reading-answer [world]
  (cond
    (in "read-with-loop" world.story)
      "Blythe opened the notebook herself with the sewn cloth loop. The book is on the bench with the loop above the right page."
    (in "read-together" world.story)
      "The short marker stayed flat. Abel holds the notebook open while Blythe reads, and her cue is in the satchel pocket."
    True "Blythe and Abel are still working out how to find the page after dark."))

(setv StitchBeforeDusk
  (connected-story
    "The Stitch Before Dusk" abel-home.id
    "You are Abel Nunn. Blythe is reading a few lines from her notebook aloud at her front bench this evening. Her bookmark used to stick out. Now it has worn short and she can't feel the end through her gloves. She asked if you could bring the cloth scrap you mentioned. The light is already going from the far end of Primrose Road."
    "See how Blythe wants to find her place. Try a little fitting together or set up the reading so you can share the work."
    {"read-with-loop" #("a-loop-above-the-page" "Blythe opens the book and moves over on the bench. The next person to come up Low Meadow has somewhere to sit before she begins.")
     "read-together" #("one-reader-one-page-turner" "Blythe reads until she reaches the gap she told you about. You turn the page in that space, and she goes on.")}
    #((Beat "packed-for-blythe" "gather-cloth" bag.id
         "You put the spare strip in your cloth bag and pull on your gloves. The strip is soft enough to fold without taking the shape of your pocket. You lock your own door with the key ring and leave the cloth end sticking up so you can show it to Blythe."
         "Abel brought his own bag, gloves, and key ring, with one cloth strip for the fitting."
         :reveal #(#(bag.id "pack") #(abel-gloves.id "pack") #(keys.id "pack") #(fabric bag.id))
         :pattern "pack the spare cloth in ?thing")
      (Beat "opened-for-reading" "ask-about-notebook" blythe.id
         "Blythe wipes her shoes on the mat at number 31 before she brings the satchel out. She puts the notebook and her needle case on the small table to the side. “I thought I'd have it ready before the lamp came on,” she says. “What I want is the page with the first light going up in the houses.”"
         "Blythe brought her notebook and sewing things outside without using the doormat as a work surface."
         :after #("packed-for-blythe")
         :reveal #(#(satchel.id side-table) #(notebook.id side-table) #(needles.id side-table) #(old-marker notebook.id))
         :pattern "ask ?thing which page she wants")
      (Beat "tried-the-gloves" "test-short-marker" side-table
         "Blythe puts on her gloves and closes the notebook. She feels along the top where the short marker ends. You try with your own gloves and get hold of two pages at once. You keep your keys away from the paper and take the cloth out of your bag. A fold of it is tall enough to feel without looking."
         "The old marker was too short to find easily with gloves. The folded scrap is long enough to reach."
         :after #("opened-for-reading") :carry #(abel-gloves.id keys.id)
         :reveal #(#(blythe-gloves.id blythe.id) #(fabric side-table))
         :pattern "try the short marker at ?thing")
      (Beat "heard-two-ways" "plan-reading" blythe.id
         "Blythe folds the strip over two fingers. “If I sew it to the marker, I can open the book without calling you back. If you'd like to hold it while I read, leave the marker flat and I'll put a big cue in the satchel pocket. You can turn to the right place before the others get here.” You both try how far the fold would stick out."
         "Blythe can make a loop she can find herself or a large cue for Abel to help run the reading."
         :after #("tried-the-gloves") :pattern "ask ?thing how she wants to begin")

      (Beat "sewed-the-loop" "fit-loop" blythe.id
         "You hold the fold while Blythe slips off one glove and takes a needle from her case. She stitches the fold to the old marker. The loop rises above the edge when the book shuts. She puts the needle back and rubs the new end once through her glove. “Let's try it where I mean to read,” she says."
         "Blythe stitched a soft pull loop onto the marker. Her needle is back in its case."
         :after #("heard-two-ways") :group "reading-setup"
         :reveal #(#(fabric old-marker) #(loop old-marker) #(needles.id blythe-home.id) #(notebook.id evening-bench))
         :pattern "fit a cloth loop with ?thing")
      (Beat "read-with-loop" "prove-loop-fit" evening-bench
         "Blythe sits on the bench and puts both gloves on. She finds the cloth loop by feel, lifts it, and opens straight to her first line. You close the book for her and she does it a second time. “We counted the kitchen windows one at a time as the lamps came on.” She checks that you heard and leaves the book on the bench for when the others arrive."
         "Blythe checked the loop twice with her gloves on. The loop marks the reading page on the bench."
         :after #("sewed-the-loop") :pattern "try opening from ?thing")
      (Beat "made-the-cue" "write-reading-cue" blythe.id
         "You say you'll hold the notebook. Blythe takes her needle case back inside. She keeps the short marker flat in the book and writes the first words in big letters on a cue slip. The strip of cloth goes back in your bag. She shows you where she'll keep the cue in her satchel so either of you can find it next week."
         "Blythe made a large cue without changing the short marker. Abel kept his spare cloth."
         :after #("heard-two-ways") :group "reading-setup"
         :reveal #(#(cue satchel.id) #(fabric bag.id) #(needles.id blythe-home.id) #(notebook.id "pack"))
         :pattern "write a cue for a shared reading with ?thing")
      (Beat "read-together" "hold-the-page" evening-bench
         "At the bench you read the cue from the open satchel and find the same words on the page. Blythe keeps her gloves on. “We counted the kitchen windows one at a time as the lamps came on,” she reads. You hold the book so she can see the next lines. “That's a good place to turn,” she says, when you both reach the blank bit."
         "Abel checked the written cue against the page and held the notebook while Blythe read."
         :after #("made-the-cue") :carry #(notebook.id)
         :pattern "try the shared reading at ?thing"))
    :rooms [abel-home.id primrose.id meadow.id blythe-home.id]
    :cast {blythe.id meadow.id}
    :props {bag.id None abel-gloves.id None keys.id None mat.id None needles.id None satchel.id None notebook.id None
            blythe-gloves.id None side-table meadow.id evening-bench meadow.id old-marker None fabric None loop None cue None}
    :local {side-table (Entity "feature" "the porch side table" #("table") "A flat surface away from the doormat at number 31.")
            evening-bench (Entity "feature" "the evening bench" #("bench") "There is room to sit shoulder to shoulder.")
            old-marker (Entity "item" "the short bookmark" #("bookmark") "The end wears close to the top of the closed notebook.")
            fabric (Entity "item" "the spare cloth strip" #("cloth") "A soft scrap Abel saved for Blythe.")
            loop (Entity "feature" "the sewn cloth loop" #("loop") "Wide enough to find through a glove.")
            cue (Entity "item" "the large reading cue" #("cue") "The first words written large for the person holding the notebook.")}
    :aliases {blythe.id #("blythe")}
    :fixtures [bag.id abel-gloves.id keys.id mat.id needles.id satchel.id notebook.id blythe-gloves.id old-marker fabric cue]
    :closed [blythe-home.id]
    :open-holders {bag.id "in" satchel.id "in" notebook.id "in" old-marker "on" side-table "on" evening-bench "on"}
    :answers {"how did the reading begin" reading-answer
              "where is the notebook" (fn [world] (at-item world notebook.id))
              "where is the cloth" (fn [world] (at-item world fabric))
              "where is the cue" (fn [world] (at-item world cue))
              "where is the needle case" (fn [world] (at-item world needles.id))
              "where is abel's key ring" (fn [world] (at-item world keys.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check StitchBeforeDusk
    {"read-with-loop" [["How did the reading begin?" "opened the notebook herself with the sewn cloth loop"]
                       ["Where is the notebook?" "on the evening bench"]
                       ["Where is the cloth?" "on the short bookmark"]
                       ["Where is the cue?" "haven't found"]
                       ["Where is the needle case?" "at 31 Low Meadow"]
                       ["Where is Abel's key ring?" "You're carrying"]]
     "read-together" [["How did the reading begin?" "Abel holds the notebook open"]
                      ["Where is the notebook?" "You're carrying"]
                      ["Where is the cloth?" "in Abel's cloth bag"]
                      ["Where is the cue?" "in Blythe's satchel"]
                      ["Where is the needle case?" "at 31 Low Meadow"]
                      ["Where is Abel's key ring?" "You're carrying"]]}))
