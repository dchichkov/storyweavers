"Rain reaches Sam Flint's notebook before it reaches the shelter."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "sam-flint-notebook")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-23-cress-lane")
      library (v.fact "cress-steps-library")
      lane (v.fact "cress-lane"))

(assert (and (= (notebook.one "owner") sam.id)
             (notebook.allowed? "shift" sam.id)))
(assert (= (notebook.attribute "base") "paper"))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (get library.fields "access") "public")))
(assert (and (= (lane.attribute "access") "open")
             (in sam.id (library.targets "stewards"))
             (= (hal.one "works-at") library.id)))

(setv entry-room lane.id
      anchor-facts #("sam-flint-notebook" "sam-flint" "lake-flint" "hal-amin"
                     "fernwick-23-cress-lane" "cress-steps-library" "cress-lane")
      shelter "sam-rain-shelter"
      sill "sam-rain-sill"
      ledge "sam-rain-ledge"
      verge "sam-rain-verge"
      crate "sam-rain-crate"
      box "sam-rain-box"
      sample "sam-rain-sample"
      wet "sam-rain-wet-mark")

(defn people-place [w]
  (if (in "verge-shelter" w.story)
    "Sam and Lake are together under the porch."
    (if (in "stack-shelter" w.story)
      "Sam and Lake are together under the porch."
      "Sam and Lake have not yet moved together under the porch.")))

(defn sample-state [w]
  (cond
    (in "save-sample" w.story)
      "The sample has a wet patch. Lake moved it from the sill to the sheltered ledge."
    (in "rain-test" w.story)
      "Rain made a wet patch on the sample while it lay on the sill."
    (in "set-sample" w.story)
      "The sample is on the sill. The rain has not reached it yet."
    True "Lake has a spare paper sample; it has not been used for the test."))

(defn arrangement [w]
  (cond
    (in "stack-book" w.story)
      "The box is on the crate, and Sam's notebook is on the box."
    (in "verge-book" w.story)
      "The crate is on the verge, and Sam's notebook is on the box under cover."
    (in "stack-move" w.story)
      "The box is on the crate. Sam has not yet set the notebook on it."
    (in "verge-move" w.story)
      "The crate is on the verge. Sam has not yet set the notebook on the box."
    (in "choose-stack" w.story)
      "The stack is the chosen plan; the box and crate have not been moved for it."
    (in "choose-verge" w.story)
      "The verge is the chosen plan; the crate has not been moved there yet."
    True "The crate and box are both under the porch. No plan has been chosen."))

(defn visible-places [w]
  (+ (at-item w notebook.id) " " (at-item w crate) " "
     (at-item w box) " " (at-item w sample) " "
     (people-place w)))

(setv story-type
  (connected-story
    "Sam's Notebook and the Narrow Porch"
    lane.id
    "A sudden shower of rain rattles on the library roof. Sam Flint pulls a green notebook against their coat as Lake catches a loose scrap of paper. The little porch is crowded by a crate and a box. Sam and Lake both want to get under it; Hal, nearby on Cress Lane, looks at the open footway and the rain blowing across the sill."
    "Find room for Sam and Lake and a place for Sam's notebook."
    {"verge-end" #("crate-on-verge"
                    "Rain taps the crate on the grass. Under the porch, the notebook rests on the box beside Sam and Lake.")
     "stack-end" #("box-on-crate"
                    "The box stays on the crate under the porch. Sam and Lake have room beside it, and the notebook rests on top.")}
    #(
      (Beat "hear-sam" "hear-sam" sam.id
        "Sam looks up at the sudden rattle and calls, ‘Could you give us a hand? Lake and I can't both get under there with those in the way.’ They hold the notebook close. Lake points at the porch and then at the dark line of rain coming across the lane. Hal steps aside to give everyone a view of the crowded space."
        "Sam asked for help making room under the porch."
        :pattern "call ?thing over")

      (Beat "suggest-sill" "suggest-sill" sam.id
        "You suggest the wide sill for the notebook. Sam shakes their head. ‘It's paper, and the rain's coming sideways. I don't want to find out with my book.’ Lake holds up a spare scrap. ‘We could try this one instead.’ Sam smiles. ‘That I can agree to. Keep the notebook with me for now.’"
        "Sam declined the sill for the notebook and agreed to a paper test."
        :after #("hear-sam") :pattern "suggest the sill to ?thing")

      (Beat "set-sample" "set-sample" lake.id
        "Lake passes you the scrap, and you lay it flat on the sill. A corner lifts and settles in the breeze. ‘It looks all right from here,’ Lake says, leaning forward to see. Sam keeps their notebook against their coat. Hal watches the rain beyond the edge of the roof rather than reaching for the scrap."
        "The visitor placed Lake's sample on the sill."
        :after #("suggest-sill") :reveal #(#(sample sill))
        :pattern "set the sample on the sill with ?thing")

      (Beat "rain-test" "rain-test" sam.id
        "A gust sends a fine line of drops across the sill. One lands on the scrap, then another; the paper darkens around them. Lake blinks. ‘Oh. I thought the roof was wider.’ Sam points to the wet patch, not to Lake. ‘I couldn't see that from where we were standing either.’ The notebook is still in Sam's hand."
        "Rain wet the test paper, not Sam's notebook."
        :after #("set-sample") :reveal #(#(wet sample))
        :pattern "watch the rain with ?thing")

      (Beat "measure-space" "measure-space" hal.id
        "Hal crouches by the porch and puts a hand beside the crate. ‘The box and crate each have a place on the floor,’ he says. ‘That's why there isn't much left.’ He points to the grass beyond the footway, then to the top of the crate. ‘Either might take one of them. I'd like to keep the walking space clear.’"
        "Hal identified the two objects taking space and the clear footway."
        :after #("rain-test") :pattern "measure the cover with ?thing")

      (Beat "compare-plans" "compare-plans" lake.id
        "Lake stands beside the box and tries a sideways step. Their boot reaches the edge of the rain. ‘We could slide the crate onto the grass,’ they say, ‘or lift the box onto the crate.’ Sam checks the top of the crate with a hand. Hal says he can stay outside while you help make the space; Sam asks which plan you want to try."
        "Lake found two ways to make space without using the wet sill."
        :after #("measure-space") :pattern "compare the places with ?thing")

      (Beat "choose-verge" "choose-verge" sam.id
        "You point to the grass beyond the footway. Sam nods. ‘The crate can get wet. The book can't.’ Lake makes room for you to reach it, and Hal looks along the path before you start. Nothing has moved yet. Sam keeps hold of the notebook while you work out which end of the crate to slide first."
        "The visitor chose the verge; the crate remains under the porch."
        :after #("compare-plans") :group "space-choice"
        :pattern "choose the verge with ?thing")

      (Beat "verge-move" "verge-move" sam.id
        "You and Sam slide the crate out from under the porch and across the clear footway to the grass. Its bottom catches for a moment, then comes free with a scrape. Rain spots its top. Lake steps back to let you pass, and Hal sees that the footway is clear again once the crate reaches the verge."
        "The visitor and Sam moved the crate onto the verge."
        :after #("choose-verge") :reveal #(#(crate verge))
        :pattern "slide the crate with ?thing")

      (Beat "verge-book" "verge-book" sam.id
        "Sam puts their green notebook on the box that remains under the porch. They draw it back from the outer edge, where the rain might reach. ‘There,’ they say, taking their hand away. Lake looks at the clear patch of floor where the crate stood. The notebook is visible on the box, not in Sam's hand."
        "Sam placed the notebook on the sheltered box."
        :after #("verge-move") :reveal #(#(notebook.id box))
        :pattern "settle the book beside ?thing")

      (Beat "verge-shelter" "verge-shelter" lake.id
        "Lake steps into the space the crate left and waves Sam in beside them. Sam turns sideways around the box; there is room for both. A drop falls from the roof beyond Lake's boot. ‘Just in time,’ Lake says. Hal stays near the edge of the footway, where he can see both the verge and the porch."
        "Sam and Lake moved together under the porch."
        :after #("verge-book") :reveal #(#(sam.id shelter) #(lake.id shelter))
        :pattern "make room under cover with ?thing")

      (Beat "verge-end" "verge-end" sam.id
        "Sam looks past the box at the rain on the crate. ‘I'll bring that back when the rain stops,’ they say. Lake presses a boot against the dry floor and grins at you. Hal gives the grass a last glance: the crate is beyond the walking space. Sam leaves the notebook where they placed it."
        "The crate is on the verge and the notebook is under cover."
        :after #("verge-shelter") :pattern "finish by the verge with ?thing")

      (Beat "choose-stack" "choose-stack" sam.id
        "You point to the crate top. ‘The box could go there,’ you suggest. Sam presses the crate with their palm and finds it steady. ‘Let's try. We can leave the grass clear and keep both things under cover.’ Lake holds their hands ready, but the box and crate stay where they are until you start lifting."
        "The visitor chose to stack the box; neither object has moved yet."
        :after #("compare-plans") :group "space-choice"
        :pattern "choose the stack with ?thing")

      (Beat "stack-move" "stack-move" sam.id
        "You lift one end of the box while Sam lifts the other. Together you set it squarely on the crate. Lake watches the bottom edges. ‘A little this way,’ they say, and you slide the box until it sits flat. The floor where the box stood is now open. The crate and box both remain under the porch."
        "The visitor and Sam placed the box on the crate."
        :after #("choose-stack") :reveal #(#(box crate))
        :pattern "stack the box with ?thing")

      (Beat "stack-book" "stack-book" sam.id
        "Sam lays the notebook on top of the box and takes their hand away. Its green cover stands out against the brown surface. Lake peers at it from the side. ‘Not the sill,’ they say. ‘Not the sill,’ Sam agrees with a smile. The box is steady on the crate, and the notebook is visible above them."
        "Sam placed the notebook on the stacked box."
        :after #("stack-move") :reveal #(#(notebook.id box))
        :pattern "rest the book above ?thing")

      (Beat "stack-shelter" "stack-shelter" lake.id
        "Lake steps into the place where the box stood and signals Sam to come alongside. Sam turns a shoulder to pass the stack, then stands beside Lake under the roof. ‘We fit,’ Lake says, and stretches out one hand without touching the notebook. Hal stays outside and looks along the open footway; the stack has not made it narrower."
        "Sam and Lake moved together into the space beside the stack."
        :after #("stack-book") :reveal #(#(sam.id shelter) #(lake.id shelter))
        :pattern "stand beside the stack with ?thing")

      (Beat "stack-end" "stack-end" sam.id
        "Sam gives the box a light tap. It stays square on the crate. ‘I can reach my book from here,’ they say. Lake listens to the rain and asks whether the scrap will dry with its dark patch. Hal smiles at the question. The grass stays clear, and the box, crate and notebook remain under the porch."
        "The stacked box and notebook remain under cover beside Sam and Lake."
        :after #("stack-shelter") :pattern "finish by the stack with ?thing")

      (Beat "save-sample" "save-sample" lake.id
        "Lake lifts the sample carefully by a dry corner and puts it on a little ledge under the roof. The wet patch is still there; moving the paper has not made it dry. ‘I want to see what the mark looks like later,’ they say. The sill is left empty, with rain still reaching its outer edge."
        "Lake moved the wet sample from the sill to the sheltered ledge."
        :after #("rain-test") :reveal #(#(sample ledge))
        :pattern "save the sample with ?thing")

      (Beat "book-talk" "book-talk" sam.id
        "Sam describes the notebook as their place for a record. They run a finger around an oval in the air. ‘It's light enough to carry, but the paper won't thank me for a wet sill.’ The green cover has a plain face. Sam is happy to explain the book, but hasn't offered to lend it."
        "Sam described their paper notebook and kept control of it."
        :after #("hear-sam") :pattern "ask ?thing about the notebook")

      (Beat "roof-talk" "roof-talk" hal.id
        "Hal points up to the small library porch. ‘The roof gives a little cover, but it doesn't stop rain coming in from the side.’ He has spent enough time at the library to notice how the wind changes there. ‘I'd rather use the space we have than guess that the sill will stay dry,’ he says."
        "Hal explained the limits of the porch roof."
        :after #("measure-space") :pattern "ask ?thing about the roof")

      (Beat "test-talk" "test-talk" lake.id
        "Lake remembers seeing the scrap darken. ‘I thought the sill would be dry because it was under the roof. Then the drops went across.’ They hold a finger and thumb a little way apart to show how small the first wet mark looked. ‘It got bigger when the next drops came.’"
        "Lake described the earlier rain test."
        :after #("rain-test") :pattern "ask ?thing about the drops")

      (Beat "space-talk" "space-talk" sam.id
        "Sam considers the two plans Lake named. ‘The crate can stand on the grass for a while, or the box can go on top of it. I want Lake and me under the roof, with the notebook where I can reach it.’ They glance toward Hal. ‘And he wants people to get past without a box in their way.’"
        "Sam described the hopes behind the two plans."
        :after #("compare-plans") :pattern "ask ?thing about the space")
      )
    :rooms [lane.id library.id home.id]
    :closed [home.id]
    :cast {sam.id lane.id lake.id lane.id hal.id lane.id}
    :props {notebook.id sam.id
            shelter lane.id sill lane.id ledge lane.id verge lane.id
            crate shelter box shelter sample lake.id wet None}
    :local {shelter (Entity "feature" "the library porch" #("porch" "shelter")
                      "A small space under the library roof, beside the public footway.")
            sill (Entity "feature" "the wide sill" #("sill")
                   "The wide outer sill of the library window.")
            ledge (Entity "feature" "the sheltered ledge" #("ledge")
                    "A little ledge farther under the porch roof.")
            verge (Entity "feature" "the grassy verge" #("verge" "grass")
                    "Grass beyond the paved footway.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate with a flat top.")
            box (Entity "feature" "the brown box" #("box")
                  "A brown box with a flat top.")
            sample (Entity "feature" "the paper sample" #("sample" "scrap")
                     "A small scrap of paper for trying the sill.")
            wet (Entity "feature" "the wet patch" #("patch" "wet mark")
                  "A dark patch made by rain on the sample.")}
    :details {notebook.id "Sam's green, plain notebook has paper pages and a rounded edge."}
    :aliases {sam.id #("sam") lake.id #("lake") hal.id #("hal")
              notebook.id #("notebook" "book")}
    :fixtures [notebook.id shelter sill ledge verge crate box sample wet]
    :open-holders {shelter "in" sill "on" ledge "on" verge "on"
                   crate "on" box "on" sample "on"}
    :answers {"what is where" visible-places
              "where is sams notebook" (fn [w] (at-item w notebook.id))
              "where is the crate" (fn [w] (at-item w crate))
              "where is the sample" (fn [w] (at-item w sample))
              "what happened to the sample" sample-state
              "how are the things arranged" arrangement
              "who is under the porch" people-place}
    :village v))

(setv view "what is where"
      common #("call sam over"
               "what is where"
               "suggest the sill to sam"
               "what is where"
               "set the sample on the sill with lake"
               "what is where"
               "watch the rain with sam"
               "what is where"
               "measure the cover with hal"
               "what is where"
               "compare the places with lake"
               "what is where")
      verge-route #("choose the verge with sam"
                    "what is where"
                    "slide the crate with sam"
                    "what is where"
                    "settle the book beside sam"
                    "what is where"
                    "make room under cover with lake"
                    "what is where"
                    "finish by the verge with sam")
      stack-route #("choose the stack with sam"
                    "what is where"
                    "stack the box with sam"
                    "what is where"
                    "rest the book above sam"
                    "what is where"
                    "stand beside the stack with lake"
                    "what is where"
                    "finish by the stack with sam")
      extra #("save the sample with lake"
              "what is where"
              "ask sam about the notebook"
              "ask hal about the roof"
              "ask lake about the drops"
              "ask sam about the space"
              "what is where")
      walkthroughs {"verge-end" (+ common verge-route)
                    "stack-end" (+ common stack-route)}
      optional-walkthroughs {"verge-end" (+ common extra verge-route)
                             "stack-end" (+ common extra stack-route)})
