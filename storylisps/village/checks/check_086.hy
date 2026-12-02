"The Round Before Rain, a Fernwick delivery that turns into a fitting or an escorted trip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ewan (village.fact "ewan-knox")
      ava (village.fact "ava-watt")
      joan (village.fact "joan-fox")
      ewan-home (village.one ewan.id "home")
      ava-home (village.one ava.id "home")
      joan-home (village.one joan.id "home")
      hill (village.one ewan-home.id "street")
      fern (village.one ava-home.id "street")
      cress (village.one joan-home.id "street")
      library (village.fact "cress-steps-library")
      ewan-hat (village.fact "ewan-knox-rain-hat")
      gloves (village.fact "ewan-knox-gloves")
      swish (village.fact "fernwick-swish")
      scoop (village.fact "fernwick-swish-feed-scoop")
      fern-mat (village.fact "fernwick-29-fern-road-doormat")
      strap (village.fact "ava-watt-parcel-strap")
      bag (village.fact "ava-watt-cloth-bag")
      pencil (village.fact "ava-watt-pencil")
      ava-hat (village.fact "ava-watt-rain-hat")
      cress-mat (village.fact "fernwick-31-cress-lane-doormat")
      run "watt-covered-hen-run"
      landing "fox-front-landing"
      library-bay "library-clear-parking-bay"
      replacement "fox-new-trolley-cover"
      old-cover "fox-old-trolley-cover"
      trolley "fox-shopping-trolley"
      books "fox-books-for-return")

(assert (= ava.id (swish.one "owner") (scoop.one "owner")))
(assert (= ava-home.id (swish.one "home")))
(assert (= swish.id (scoop.one "used-with")))
(assert (= "rattle" (swish.attribute "cue" "baseline")))
(assert (in joan.id (ava.targets "neighbor")))
(assert (and (in fern.id (hill.targets "joins")) (in cress.id (fern.targets "joins"))))
(assert (= cress.id (library.one "street")))
(for [[thing home] [[fern-mat ava-home] [cress-mat joan-home]]]
  (assert (= home.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id "floor")))
  (assert (not (get thing.fields "portable"))))
(for [[thing owner home slot] [[ewan-hat ewan ewan-home "hook"] [gloves ewan ewan-home "hook"]
                               [scoop ava ava-home "shelf"] [strap ava ava-home "hook"] [bag ava ava-home "hook"]
                               [pencil ava ava-home "desk"] [ava-hat ava ava-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn round-answer [world]
  (cond
    (= (.get world.positions trolley) library-bay)
      "Joan rolled the trolley to the library with its old cover held down by Ava's strap. The new cover will be fitted later."
    (= (.get world.positions replacement) trolley)
      "Joan can use the new cover without the strap. The trolley and library books are still by her door."
    True "Joan's trolley still needs a cover that will stay down."))

(setv RoundBeforeRain
  (connected-story
    "The Round Before Rain" ewan-home.id
    "You are Ewan Knox. Ava is bringing Joan a new cover for her shopping trolley. You said you'd help her test the fit. Joan has books she'd like to take to the library today. From your hallway you can see daylight down the middle of Fern Road and a dark lump of cloud over the roofs beyond it."
    "Cross to Ava's, then help Joan choose between fitting the new cover and making it to the library with the old one."
    {"finish-fitting" #("fitted-at-number-31" "Joan rolls the trolley through a little arc to see the empty space the old cover used to take. This time the new edge comes with it.")
     "finish-library" #("books-in-before-the-rain" "Rain comes on while straightening the cover would still have been only half done. Joan reaches under the strap for the books and finds the top one dry.")}
    #((Beat "chose-weather-kit" "gather-rain-kit" ewan-hat.id
         "You take your hat and gloves from their hooks. The gloves are still dry from the last time out. You put them in your pocket for the straps and save the hat for the first drops."
         "Ewan took his rain hat and gloves on the round."
         :reveal #(#(ewan-hat.id "pack") #(gloves.id "pack"))
         :pattern "get your gloves and ?thing")
      (Beat "waited-for-swish" "watch-feeding" ava.id
         "Ava wipes her boots at number 29 before lifting the scoop from its shelf. Swish comes in at the rattle and starts scratching for grain under the roof. Ava puts the scoop back. “Now I can take my time at Joan's,” she says, pulling the brim of her own rain hat down."
         "Ava fed Swish in the covered run and returned its scoop before putting on her own hat."
         :after #("chose-weather-kit")
         :reveal #(#(swish.id run) #(scoop.id ava-home.id) #(ava-hat.id ava.id))
         :pattern "ask ?thing to finish before the round")
      (Beat "packed-cover" "check-cover" ava.id
         "Ava puts the folded cover in her cloth bag. The parcel strap holds the roll still without making a new crease. With her pencil she marks the top edge of the wrapping with an arrow. “I fitted it at my place with an empty trolley. Joan needs to be able to undo it with the books in.” She gives it a tug and folds the end of the strap back."
         "Ava packed and secured the new cover and marked its front edge."
         :after #("waited-for-swish") :reveal #(#(bag.id ava.id) #(strap.id bag.id) #(replacement bag.id) #(pencil.id ava.id))
         :pattern "ask ?thing how the cover is packed")
      (Beat "checked-trolley" "test-old-cover" joan.id
         "Joan has the trolley backed onto her mat at 31 Cress Lane, loaded with library books. You put your gloves on and help her pull the old cover down. The corner rises as soon as the trolley rolls off the ridge of the mat. “I'm tired of catching that bit with my thumb,” she says. Ava sets the cloth bag on the landing."
         "The old cover lifts while the trolley moves. Joan wants to use both hands on the handle."
         :after #("packed-cover") :carry #(gloves.id)
         :reveal #(#(ava.id cress.id) #(bag.id landing))
         :pattern "test the loose corner with ?thing")
      (Beat "asked-time" "pick-round" ava.id
         "A drop lands on your hat. Ava puts her pencil point where the new cover would fold behind the handle. “If we fit this one now, Joan can do the corner herself next time. The library might be another day. I can also strap the old cover down for one trip and help her undo it indoors before we come back for the fitting.”"
         "Ava can fit the permanent cover here, or lend the strap and accompany Joan on the shorter trip."
         :after #("checked-trolley") :carry #(ewan-hat.id)
         :pattern "ask ?thing what will fit before the rain")
      (Beat "laid-new-cover" "fit-cover" joan.id
         "You open the cloth bag and show Joan where the arrow is. Ava holds the trolley upright while you bring the cover over the handle without the strap. Joan hooks the corners down and tries both in turn. You roll it just off the mat and back. The front edge stays where she put it."
         "Joan fitted the new cover and tested it at the threshold. Ava has the strap back."
         :after #("asked-time") :group "weather-round"
         :reveal #(#(replacement trolley) #(old-cover landing) #(strap.id ava.id))
         :pattern "fit the new cover with ?thing")
      (Beat "finish-fitting" "try-cover-lift" landing
         "Joan opens the new cover by herself without letting go of the trolley. She closes it and turns both wheels round on the mat. “I can get the books out with my thumb now,” she says. “I'll take them when it clears.” Ava puts her gear back in the bag while you hold the trolley still."
         "The new cover works for Joan at home. The books and trolley stayed with her."
         :after #("laid-new-cover")
         :reveal #(#(trolley landing) #(bag.id ava.id)) :pattern "try the new corner at ?thing")
      (Beat "secured-old-cover" "strap-for-trip" ava.id
         "Ava threads the strap over the old cover. You keep the loose end clear of the axle with your gloved hand while Joan turns the wheels on the mat. The replacement stays wrapped in the cloth bag. “I'll walk beside you,” Ava tells Joan. “We can lift this off together at the library.”"
         "The temporary strap holds the old cover for the walk. The new cover stays folded in Ava's bag."
         :after #("asked-time") :group "weather-round"
         :reveal #(#(strap.id trolley) #(bag.id ava.id)) :pattern "ask ?thing to strap down the old cover")
      (Beat "finish-library" "roll-inside" library-bay
         "Joan keeps both hands on the handle all the way to the library. You go in ahead to make sure the bay beside the wall is free. Ava stops level with her and helps lift one end of the strap. Joan can hand in her own books now. Ava still has the folded cover to fit with her on the walk back."
         "Joan and the books reached the library dry. Ava will fit the new cover later."
         :after #("secured-old-cover")
         :reveal #(#(trolley library-bay) #(joan.id library.id) #(ava.id library.id) #(books joan.id))
         :pattern "wheel the trolley to ?thing"))
    :rooms [ewan-home.id ava-home.id joan-home.id hill.id fern.id cress.id library.id]
    :cast {ava.id fern.id joan.id cress.id}
    :props {ewan-hat.id None gloves.id None swish.id ava-home.id scoop.id None fern-mat.id None strap.id None
            bag.id None pencil.id None ava-hat.id None cress-mat.id None run ava-home.id landing cress.id
            library-bay library.id trolley landing old-cover trolley replacement None books trolley}
    :local {run (Entity "feature" "the covered run" #("run") "Grain stays dry here while Swish scratches for it.")
            landing (Entity "feature" "Joan's front landing" #("landing") "There is room for the trolley by the mat.")
            library-bay (Entity "feature" "the library wall bay" #("bay") "A little space to stop, clear of the library entrance.")
            trolley (Entity "feature" "Joan's trolley" #("trolley") "Joan uses both hands on the handle when it is loaded.")
            replacement (Entity "item" "the folded new cover" #("new cover") "A weather cover with a flap Joan can lift while holding the handle.")
            old-cover (Entity "item" "the old cover" #("old cover") "The front corner has started to lift.")
            books (Entity "item" "the library books" #("books") "The books Joan brought to the door.")}
    :aliases {ava.id #("ava") joan.id #("joan") ewan-hat.id #("your rain hat")}
    :fixtures [ewan-hat.id gloves.id scoop.id fern-mat.id strap.id bag.id pencil.id ava-hat.id cress-mat.id replacement old-cover books]
    :closed [ava-home.id joan-home.id]
    :open-holders {run "in" landing "on" library-bay "in" trolley "on" bag.id "in"}
    :answers {"how did the trolley round finish" round-answer
              "where is the strap" (fn [world] (at-item world strap.id))
              "where is the new cover" (fn [world] (at-item world replacement))
              "where are the library books" (fn [world]
                (if (= (.get world.positions books) trolley)
                  "The library books are in Joan's trolley."
                  (at-item world books True)))
              "where is swish" (fn [world] (at-item world swish.id))
              "where is the feed scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check RoundBeforeRain
    {"finish-fitting" [["How did the trolley round finish?" "can use the new cover without the strap"]
                       ["Where is the strap?" "Ava Watt has"]
                       ["Where is the new cover?" "on Joan's trolley"]
                       ["Where are the library books?" "in Joan's trolley"]
                       ["Where is Swish?" "in the covered run"]
                       ["Where is the feed scoop?" "at 29 Fern Road"]]
     "finish-library" [["How did the trolley round finish?" "rolled the trolley to the library"]
                       ["Where is the strap?" "on Joan's trolley"]
                       ["Where is the new cover?" "in Ava's cloth bag"]
                       ["Where are the library books?" "Joan Fox has"]
                       ["Where is Swish?" "in the covered run"]
                       ["Where is the feed scoop?" "at 29 Fern Road"]]}))
