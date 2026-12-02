"The Basket with a Handle. Sid helps Sami carry Frond's hay past the high step."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      hat (village.fact "lise-clay-rain-hat")
      lise-book (village.fact "lise-clay-notebook")
      gloves (village.fact "lise-clay-gloves")
      chalk (village.fact "sid-clay-chalk-box")
      pencil (village.fact "sid-clay-pencil")
      tin (village.fact "sid-clay-pocket-tin")
      sid-book (village.fact "sid-clay-notebook")
      frond (village.fact "maplefold-frond")
      basket (village.fact "maplefold-frond-hay-basket")
      mat (village.fact "maplefold-27-elm-turn-doormat")
      lise (village.one hat.id "owner")
      sid (village.one chalk.id "owner")
      sami (village.one basket.id "owner")
      tao (village.fact "tao-park")
      home (village.one sid.id "home")
      park-home (village.one sami.id "home")
      acorn (village.one home.id "street")
      elm (village.one park-home.id "street")
      period "winter-afternoon"
      hook "clay-hall-hook"
      desk "clay-measurement-desk"
      shelf "clay-chalk-shelf"
      hay-shelf "park-hay-shelf"
      high-step "park-front-step"
      rest-ledge "park-staging-ledge"
      hutch "frond-hutch"
      feeding "frond-inner-feeding-side"
      outline "sid-hand-outline"
      cloth-grip "broad-basket-grip"
      first-bundle "first-hay-portion"
      second-bundle "second-hay-portion"
      group-note "sid-handoff-note"
      grip-note "lise-grip-note")

(assert (in lise.id (sid.targets "housemate")))
(assert (= (tao.one "parent") sami.id))
(assert (= (frond.one "owner") sami.id))
(assert (= (frond.one "home") park-home.id))
(assert (= (basket.one "used-with") frond.id))
(assert (= (get frond.fields "species") "rabbit"))
(assert (= (park-home.attribute "step" period) "high"))
(assert (in elm.id (acorn.targets "joins")))
(for [[item owner building slot] [[hat lise home "hook"] [lise-book lise home "desk"]
                                  [gloves lise home "hook"] [chalk sid home "shelf"]
                                  [pencil sid home "desk"] [tin sid home "shelf"] [sid-book sid home "desk"]
                                  [basket sami park-home "shelf"] [mat park-home park-home "floor"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot))))
(assert (basket.allowed? "lend" sami.id))
(assert (not (basket.allowed? "take" sid.id)))

(defn carry-answer [world]
  (cond
    (and (= (.get world.positions cloth-grip) basket.id)
         (= (.get world.positions grip-note) lise-book.id)
         (= (.get world.positions first-bundle) (.get world.positions second-bundle) feeding))
      "Sami brought the whole basket with the broad grip while Sid kept the way clear."
    (and (= (.get world.positions group-note) sid-book.id)
         (= (.get world.positions basket.id) hay-shelf)
         (= (.get world.positions first-bundle) (.get world.positions second-bundle) feeding))
      "Sid passed the hay in two smaller portions while Tao held the door."
    True "You haven't finished bringing over the hay yet."))

(defn frond-answer [world]
  (if (= (.get world.positions frond.id) feeding)
    "Frond is eating on the inner side of its hutch."
    "Frond is waiting inside its hutch."))

(setv BasketWithAHandle
  (connected-story
    "The Basket with a Handle" home.id
    "You're Sid Clay. Sami says the narrow handle on Frond's hay basket slips when he changes hands at the step. Lise thinks a wider grip would help. Tao says his dad could leave the whole basket where it is if somebody helped with the hay. You want to see what both ideas need before you ask Sami to change anything."
    "Try the handle at Sami's step and help him get both portions of hay to Frond."
    {"bring-the-hay-in-one-trip" #("the-whole-basket-in-one-hand" "Sami holds up his free hand after he's put the hay down. “I forgot to look for a place to put the basket,” he says. You haven't heard him say that before.")
     "pass-the-two-portions" #("two-handoffs-at-the-step" "Tao closes the door and asks what he ought to do with his hands next time. You show him the bit under his name where you wrote wait. He reads it once before either of you moves.")}
    #((Beat "try-the-grip-at-home" "draw-two-hand-widths" chalk.id
        (+ "You open the " (chalk.attribute "hue" period) " chalk box and ask Lise to curl her hand over the edge of a piece of cloth. "
           "Her " (gloves.attribute "base" period) " gloves make the outline much bigger. She checks the two sizes in her notebook before you put the chalk away. "
           "“Take the wide outline,” she says. “We can look at it with the real basket.”")
        "Sid compared a bare and gloved grip, and Lise recorded both widths."
        :reveal #(#(outline lise-book.id)) :pattern "draw the two grips with ?thing")
      (Beat "pack-the-dry-tools" "get-ready-for-elm-turn" lise.id
        (+ "Lise pulls on her " (hat.attribute "hue" period) " rain hat and takes the notebook. "
           "You put two fastenings for the cloth in your pocket tin. You take your own notebook and pencil for the things you couldn't tell at the desk.")
        "Lise and Sid packed the two records and Sid's tin of dry fastenings."
        :after #("try-the-grip-at-home")
        :reveal #(#(hat.id lise.id) #(gloves.id lise.id) #(lise-book.id lise.id)
                  #(tin.id "pack") #(sid-book.id "pack") #(pencil.id "pack") #(lise.id park-home.id))
        :pattern "pack both records with ?thing")
      (Beat "see-the-step-sami-uses" "look-where-sami-changes-hands" mat.id
        (+ "At Elm Turn you wipe your shoes on the " (mat.attribute "base" period) " mat. "
           "From below the high step you can see where Sami stops with the basket. He has one hand on the handle and wants the other at the door. "
           "Tao shows you a ledge high enough to keep two small bundles dry.")
        "Sid saw why the high step called for a wider grip or two shorter handoffs."
        :after #("pack-the-dry-tools") :carry #(sid-book.id pencil.id)
        :pattern "check the carry beside ?thing")
      (Beat "ask-whose-hay-it-is" "wait-by-the-hutch" sami.id
        "Sami brings the basket from its shelf. Frond shifts on the inner side of the hutch without coming out. “I need both portions,” Sami says. “If you want to shift the basket, show me the grip first. If you pass me the hay, I'll put it where Frond can find it.”"
        "Sami agreed to either supervised routine, retaining responsibility for the basket and feeding."
        :after #("see-the-step-sami-uses") :reveal #(#(basket.id high-step))
        :pattern "ask ?thing what frond needs")
      (Beat "fit-the-wide-grip" "wrap-the-handle" sami.id
        "You take the fastenings out of the tin and give him the cloth. Sami wraps the wider end around the handle where the reed usually presses into his fingers. Lise checks the fit against her drawing. When Sami lifts, the handle still turns, but the cloth doesn't slip through his hand."
        "Sami fitted a broad cloth grip and Lise kept the matching width note."
        :after #("ask-whose-hay-it-is") :group "carry-method" :carry #(tin.id)
        :reveal #(#(cloth-grip basket.id) #(grip-note lise-book.id)) :pattern "prepare the wide grip with ?thing")
      (Beat "bring-the-hay-in-one-trip" "use-the-handle-at-the-step" sami.id
        "Sami takes the full basket over the high step. You hold the path clear and watch him carry it straight to the hutch. He transfers both portions to the inside feeding place, then puts the basket back on its shelf. Frond comes across to the hay after the door shuts."
        "Sami carried both portions in the adapted basket and fed Frond."
        :after #("fit-the-wide-grip")
        :reveal #(#(first-bundle feeding) #(second-bundle feeding) #(basket.id hay-shelf) #(frond.id feeding))
        :pattern "try the whole carry with ?thing")
      (Beat "set-out-two-portions" "use-the-ledge-instead" tao.id
        "Sami sets the basket back on its shelf and brings out two wrapped portions. You set them on the dry ledge in the order he'll need them. Tao takes the door. You leave a space between the two on your sketch so you remember to wait for Sami to finish with the first one."
        "Sami prepared two portions, Tao took the doorway and Sid drew the handoff order."
        :after #("ask-whose-hay-it-is") :group "carry-method"
        :reveal #(#(basket.id hay-shelf) #(first-bundle rest-ledge) #(second-bundle rest-ledge) #(group-note sid-book.id))
        :pattern "prepare the two handoffs with ?thing")
      (Beat "pass-the-two-portions" "wait-for-both-handoffs" tao.id
        "Tao holds the door while you hand Sami one bundle. You wait until he has put it down before you lift the next. When he has brought his hand back for the second time, Tao shuts the door. Frond comes over as soon as the last rustle has stopped."
        "Sid and Tao helped Sami feed Frond without carrying the basket over the step."
        :after #("set-out-two-portions")
        :reveal #(#(first-bundle feeding) #(second-bundle feeding) #(frond.id feeding))
        :pattern "pass both bundles with ?thing"))
    :rooms [home.id acorn.id elm.id park-home.id]
    :cast {lise.id home.id sami.id park-home.id tao.id park-home.id frond.id hutch}
    :props {hat.id hook gloves.id hook lise-book.id desk chalk.id shelf pencil.id desk tin.id shelf sid-book.id desk
            basket.id hay-shelf mat.id None hook home.id desk home.id shelf home.id hay-shelf park-home.id
            high-step park-home.id rest-ledge park-home.id hutch park-home.id feeding hutch outline None
            cloth-grip None first-bundle basket.id second-bundle basket.id group-note None grip-note None}
    :local {hook (Entity "feature" "the Clays' hall hook" #() "Lise can pick up her hat on the way out.")
            desk (Entity "feature" "the Clays' desk" #("desk") "Two notebooks can stay open together.")
            shelf (Entity "feature" "Sid's chalk shelf" #("chalk shelf") "The pocket tin and chalk box fit here.")
            hay-shelf (Entity "feature" "Sami's hay shelf" #("hay shelf") "The basket stays dry here between feeds.")
            high-step (Entity "feature" "the high Elm Turn step" #("step") "Sami changes his hold before going up.")
            rest-ledge (Entity "feature" "the dry ledge" #("ledge") "There is room for two small bundles.")
            hutch (Entity "feature" "Frond's hutch" #("hutch") "Frond waits inside while Sami brings the hay.")
            feeding (Entity "feature" "the feeding side" #("feeding side") "The inner side of the hutch is quiet.")
            outline (Entity "item" "the two grip outlines" #() "One hand is drawn bare and the other with a glove.")
            cloth-grip (Entity "feature" "the broad handle wrap" #() "A wider piece of cloth covers the narrow reed.")
            first-bundle (Entity "item" "the first portion of hay" #() "Sami gives this to Frond with the other portion.")
            second-bundle (Entity "item" "the second portion of hay" #() "A separate bundle can fit through the door after the first.")
            group-note (Entity "item" "the handoff order" #() "Tao holds the door. Sid passes one portion at a time. Wait until Sami reaches back.")
            grip-note (Entity "item" "the matching width note" #() "Use a broad wrap and carry with one free hand.")}
    :aliases {lise.id #("lise") sami.id #("sami") tao.id #("tao")}
    :details {park-home.id "The high step at 27 Elm Turn is beside the path to Frond's hutch."}
    :fixtures [hat.id gloves.id lise-book.id chalk.id pencil.id tin.id sid-book.id basket.id mat.id
               first-bundle second-bundle group-note grip-note]
    :open-holders {hook "on" shelf "on" desk "on" hay-shelf "on" high-step "on" rest-ledge "on" hutch "in"
                   feeding "on" basket.id "in" lise-book.id "in" sid-book.id "in"}
    :answers {"how did we bring the hay" carry-answer
              "where is frond" frond-answer
              "where is the hay basket" (fn [world] (at-item world basket.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BasketWithAHandle
    {"bring-the-hay-in-one-trip" [["How did we bring the hay?" "Sami brought the whole basket"]
                                  ["Where is Frond?" "eating on the inner side"]
                                  ["Where is the hay basket?" "on Sami's hay shelf"]]
     "pass-the-two-portions" [["How did we bring the hay?" "Sid passed the hay in two smaller portions"]
                              ["Where is Frond?" "eating on the inner side"]
                              ["Where is the hay basket?" "on Sami's hay shelf"]]}))
