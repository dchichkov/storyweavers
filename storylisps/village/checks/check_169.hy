"The Turn on the Puzzle Page. Tariq tests a paper solution at a real gate."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ruler (village.fact "farah-bakr-pocket-ruler")
      gloves (village.fact "farah-bakr-gloves")
      keys (village.fact "farah-bakr-key-ring")
      hat (village.fact "farah-bakr-rain-hat")
      puzzle (village.fact "tariq-bakr-puzzle-book")
      bag (village.fact "tariq-bakr-cloth-bag")
      pencil (village.fact "tariq-bakr-pencil")
      notebook (village.fact "tariq-bakr-notebook")
      dog (village.fact "primrose-huff")
      lead (village.fact "primrose-huff-lead")
      farah (village.one ruler.id "owner")
      tariq (village.one puzzle.id "owner")
      dian (village.one dog.id "owner")
      home (village.one tariq.id "home")
      webb-home (village.one dian.id "home")
      meadow (village.one home.id "street")
      violet (village.one webb-home.id "street")
      period "winter-afternoon"
      hook "bakr-puzzle-hook"
      desk "bakr-puzzle-desk"
      webb-hook "huffs-lead-hook-for-puzzle"
      dog-mat "huffs-indoor-mat-for-puzzle"
      gate "violet-row-gate"
      wide "wide-waiting-place"
      ledge "violet-row-gate-ledge"
      model "tariqs-paper-puzzle-copy"
      mark-one "first-waiting-square"
      mark-two "second-waiting-square"
      crossing "tariqs-shared-crossing-result"
      handoff "tariqs-gate-handoff-result")

(assert (= (tariq.one "parent") farah.id))
(assert (= (dog.one "home") webb-home.id))
(assert (= (lead.one "used-with") dog.id))
(assert (= (lead.one "owner") dian.id))
(assert (lead.allowed? "shift" dian.id))
(assert (not (lead.allowed? "take" tariq.id)))
(assert (in violet.id (meadow.targets "joins")))
(for [[item owner place slot] [[ruler farah home "hook"] [gloves farah home "hook"]
                               [keys farah home "hook"] [hat farah home "hook"]
                               [puzzle tariq home "desk"] [bag tariq home "hook"]
                               [pencil tariq home "desk"] [notebook tariq home "desk"]
                               [lead dian webb-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot))))

(defn trial-answer [world]
  (cond
    (and (= (.get world.positions crossing) notebook.id)
         (= (.get world.positions mark-one) wide) (= (.get world.positions mark-two) gate)
         (= (.get world.positions farah.id) webb-home.id) (= (.get world.positions dian.id) violet.id))
      "Farah and Dian swapped sides. They used the extra waiting square to keep the way clear."
    (and (= (.get world.positions handoff) notebook.id) (= (.get world.positions bag.id) dian.id)
         (= (.get world.positions dian.id) webb-home.id) (= (.get world.positions farah.id) violet.id))
      "They passed the bag at the ledge. Farah and Dian stayed on their own sides of the gate."
    True "You haven't tested the puzzle with people and a real bag yet."))

(setv TurnOnThePuzzlePage
  (connected-story
    "The Turn on the Puzzle Page" home.id
    "You're Tariq Bakr. In your puzzle book, two people can swap places if one stands on a square off to the side. Farah wants to drop a bag of clean game tiles at Dian's after Huff's walk. You think you know how they can pass by the gate. She asks if either of the people in your puzzle has anything in their hands."
    "Try the puzzle at the Violet Row gate and find a way to get the tile bag through."
    {"try-the-waiting-square" #("room-for-the-two-walkers" "Farah comes back through once more so you can see where she thinks the waiting square starts. This time you put the pencil line where her feet went.")
     "try-the-ledge-handoff" #("the-bag-can-do-the-crossing" "Dian swings the bag once by the handles with nobody else beside it. “Now I don't have to ask you to step back,” she says. You write that in the space where the arrow used to go.")}
    #((Beat "copy-the-turn" "draw-the-puzzle-squares" puzzle.id
        (+ "You open the " (puzzle.attribute "hue" period) " puzzle book and draw its narrow passage in your notebook with your pencil. "
           "On the wide bit you move a blank card out of the way of the other one. "
           "You put both cards with the drawing and take your cloth bag of game tiles.")
        "Tariq made a portable copy of the puzzle and took his own bag and writing things."
        :reveal #(#(notebook.id "pack") #(pencil.id "pack") #(bag.id "pack") #(model notebook.id))
        :pattern "copy the turn from ?thing")
      (Beat "compare-a-person-and-a-card" "check-the-width-with-farah" farah.id
        (+ "Farah puts on her " (hat.attribute "hue" period) " rain hat and picks up her keys. "
           "With her gloves on, she tries holding the bag close where the card goes. She lends you her "
           (ruler.attribute "base" period) " pocket ruler. “Don't measure just me,” she says. “Measure all of this.” "
           "She spreads the handles apart by pulling her hands away from each other.")
        "Farah lent Tariq a ruler and showed how the bag changes a person's usable width."
        :after #("copy-the-turn")
        :reveal #(#(ruler.id "pack") #(hat.id farah.id) #(gloves.id farah.id) #(keys.id farah.id) #(farah.id violet.id))
        :pattern "check the bag width with ?thing")
      (Beat "wait-out-huffs-walk" "give-dian-the-walking-line" dian.id
        (+ "On Violet Row Dian keeps Huff on its own " (lead.attribute "hue" period) " lead until they reach her gate. "
           "You hold both paper squares under your notebook. She passes through with Huff at her side, gets it settled on its mat, and hangs the lead back up. "
           "“Now you can see if we fit without the dog having to wait for us,” she says.")
        "Dian finished Huff's walk and put the dog and lead back in their own places."
        :after #("compare-a-person-and-a-card")
        :reveal #(#(dog.id dog-mat) #(lead.id webb-hook) #(dian.id webb-home.id))
        :pattern "wait for ?thing to finish the dog walk")
      (Beat "measure-the-real-turn" "check-the-gate-and-ledge" gate
        "You line up Farah's ruler along the wide place beside the gate. Farah can wait there with the bag. Dian could also stay inside and take it across the flat ledge without either of them having to pass. You draw the ledge on your puzzle copy. There wasn't one in the printed picture."
        "Tariq found a wider waiting area and a ledge that made a second solution possible."
        :after #("wait-out-huffs-walk") :carry #(ruler.id notebook.id)
        :reveal #(#(ruler.id farah.id)) :pattern "check the real turn at ?thing")
      (Beat "lay-two-waiting-marks" "keep-the-book-solution" wide
        "You hold one paper square at the place Farah can wait and another at the turn Dian will use. She tries stepping out while Farah holds still at the wide bit. You shift one square the width of Farah's hand so the bag will have enough room as well."
        "Tariq adapted the puzzle to a real two-person pass with two marked places."
        :after #("measure-the-real-turn") :group "gate-method"
        :reveal #(#(mark-one wide) #(mark-two gate) #(bag.id farah.id))
        :pattern "set the waiting square at ?thing")
      (Beat "try-the-waiting-square" "test-the-two-walkers" gate
        "Dian walks out first. Farah holds the handles in and waits at the paper square until Dian reaches the street. Only then does she go through with the bag. You write the order in your notebook. The square that mattered was the one where somebody could stop."
        "Farah and Dian swapped sides, using the marked order to bring the bag through."
        :after #("lay-two-waiting-marks")
        :reveal #(#(crossing notebook.id) #(dian.id violet.id) #(farah.id webb-home.id))
        :pattern "test both walkers at ?thing")
      (Beat "set-the-flat-handoff" "use-the-ledge-in-the-drawing" ledge
        "You ask Farah to stay on the street side. Dian holds both hands clear of the ledge while Farah sets the bag down. You point to the handles that will be nearest Dian when she lifts it. Nobody needs a second square in this version."
        "Tariq set up a stable handoff between two standing people."
        :after #("measure-the-real-turn") :group "gate-method"
        :reveal #(#(bag.id ledge)) :pattern "set the bag for a handoff at ?thing")
      (Beat "try-the-ledge-handoff" "pass-the-bag-without-crossing" dian.id
        "Dian lifts the bag straight from the ledge. Farah keeps both feet on the other side. You draw a tiny line for the bag and leave both people where they were on the page. Dian says she'll put it inside after she gives you time to write that part."
        "The bag crossed while both people stood still, and Tariq recorded that separate solution."
        :after #("set-the-flat-handoff")
        :reveal #(#(bag.id dian.id) #(handoff notebook.id)) :pattern "test the bag handoff with ?thing"))
    :rooms [home.id meadow.id violet.id webb-home.id]
    :cast {farah.id home.id dian.id violet.id dog.id violet.id}
    :props {ruler.id hook gloves.id hook keys.id hook hat.id hook puzzle.id desk bag.id hook
            pencil.id desk notebook.id desk lead.id dian.id hook home.id desk home.id webb-hook webb-home.id
            dog-mat webb-home.id gate webb-home.id wide violet.id ledge webb-home.id model None
            mark-one None mark-two None crossing None handoff None}
    :local {hook (Entity "feature" "Farah's hall hook" #("hook") "Gloves, keys and the ruler have a place here.")
            desk (Entity "feature" "Tariq's puzzle desk" #("desk") "The puzzle book lies beside his notebook.")
            webb-hook (Entity "feature" "Huff's lead hook" #("lead hook") "Dian returns the lead here after their walk.")
            dog-mat (Entity "feature" "Huff's indoor mat" #("dog mat") "Huff can stay away from the moving bag here.")
            gate (Entity "feature" "the Webb gate" #("gate") "The space beside it fits one person standing still.")
            wide (Entity "feature" "the wide waiting place" #("waiting place") "There is room to wait here with a bag.")
            ledge (Entity "feature" "the flat gate ledge" #("ledge") "A bag can sit here while two people keep their footing.")
            model (Entity "item" "the copied puzzle" #() "Two people could swap using one extra square.")
            mark-one (Entity "item" "the wide-side square" #() "Wait here before the other walker comes through.")
            mark-two (Entity "item" "the turn square" #() "The first walker turns here.")
            crossing (Entity "item" "the two-walker result" #() "Dian comes out first. Farah waits, then goes in with the bag.")
            handoff (Entity "item" "the bag-only result" #() "Both people stay put. The bag passes over the ledge.")}
    :aliases {farah.id #("farah" "mum") dian.id #("dian")}
    :details {webb-home.id "At 25 Violet Row, Dian has offered her gate and ledge to test the puzzle."}
    :fixtures [ruler.id gloves.id keys.id hat.id puzzle.id bag.id pencil.id notebook.id lead.id model
               mark-one mark-two crossing handoff]
    :open-holders {hook "on" desk "on" webb-hook "on" dog-mat "on" gate "on" wide "on" ledge "on" notebook.id "in"}
    :answers {"what worked at the gate" trial-answer
              "where is huff's lead" (fn [world] (at-item world lead.id))
              "where is the game bag" (fn [world] (at-item world bag.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TurnOnThePuzzlePage
    {"try-the-waiting-square" [["What worked at the gate?" "Farah and Dian swapped sides"]
                               ["Where is Huff's lead?" "on Huff's lead hook"]
                               ["Where is the game bag?" "Farah Bakr has"]]
     "try-the-ledge-handoff" [["What worked at the gate?" "They passed the bag at the ledge"]
                               ["Where is Huff's lead?" "on Huff's lead hook"]
                               ["Where is the game bag?" "Dian Webb has"]]}))
