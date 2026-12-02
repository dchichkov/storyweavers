"The Tray with Two Counts. Zo arranges the same six rolls for two different kinds of gathering."

(import collections [Counter])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      pencil (village.fact "ella-webb-pencil")
      beads (village.fact "zo-webb-tally-beads")
      notebook (village.fact "zo-webb-notebook")
      gloves (village.fact "zo-webb-gloves")
      bag (village.fact "zo-webb-cloth-bag")
      bun (village.fact "primrose-bun")
      brush (village.fact "primrose-bun-brush")
      mat (village.fact "primrose-27-rose-bend-doormat")
      card (village.fact "tari-day-dough-card")
      tari-bag (village.fact "tari-day-cloth-bag")
      ella (village.one pencil.id "owner")
      zo (village.one beads.id "owner")
      tari (village.one card.id "owner")
      home (village.one zo.id "home")
      tari-home (village.one tari.id "home")
      violet (village.one home.id "street")
      rose (village.one tari-home.id "street")
      count (get beads.fields "count")
      period "spring-morning"
      hook "webb-bead-hook"
      desk "webb-counting-desk"
      tari-hook "tari-bag-and-brush-hook"
      cushion "buns-window-cushion"
      tray "taris-six-roll-tray"
      bare-shelf "rose-bend-pickup-shelf"
      table "rose-bend-serving-table"
      pair-a "first-paper-pair"
      pair-b "second-paper-pair"
      pair-c "third-paper-pair"
      row-a "first-serving-row"
      row-b "second-serving-row"
      pair-note "zos-takeaway-count"
      row-note "zos-table-count"
      rolls #("roll-one" "roll-two" "roll-three" "roll-four" "roll-five" "roll-six"))

(assert (= (get zo.fields "age") 9))
(assert (in ella.id (zo.targets "grandparent")))
(assert (= (get tari.fields "role") "baker"))
(assert (= (bun.one "owner") tari.id))
(assert (= (bun.one "home") tari-home.id))
(assert (= (brush.one "used-with") bun.id))
(assert (in rose.id (violet.targets "joins")))
(assert (= count (len rolls)))
(for [[item owner address slot] [[pencil ella home "desk"] [beads zo home "hook"]
                                [notebook zo home "desk"] [gloves zo home "hook"] [bag zo home "hook"]
                                [brush tari tari-home "hook"] [mat tari-home tari-home "floor"]
                                [card tari tari-home "hook"] [tari-bag tari tari-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(address.id slot))))
(assert (pencil.allowed? "lend" ella.id))
(assert (not (brush.allowed? "take" zo.id)))

(defn count-answer [world]
  (setv places (Counter (gfor roll rolls (.get world.positions roll))))
  (cond
    (and (= (.get world.positions pair-note) notebook.id)
         (= (get places pair-a) (get places pair-b) (get places pair-c) 2))
      "Six rolls altogether. There are three separate parcels with two rolls in each."
    (and (= (.get world.positions row-note) notebook.id)
         (= (get places row-a) (get places row-b) 3))
      "Six rolls altogether. There are two rows with three rolls in each."
    True "There are six rolls on the tray and you haven't grouped them yet."))

(setv TrayWithTwoCounts
  (connected-story
    "The Tray with Two Counts" home.id
    "You're Zo Webb. Tari has a tray of rolls to share after the neighbors finish clearing the little path. He asked you to count how many portions he should get ready. You count six beads and say six. Ella asks if he's going to need a whole bag for each roll, or if you'll ask how people are having them first."
    "Count the rolls with Tari and show him a grouping that matches how people will take them."
    {"tie-three-pairs" #("three-parcels-for-three-stops" "Tari puts one hand behind the first parcel as you point to it. He sets each parcel on the shelf as you count it. You never have to ask which two rolls he means.")
     "serve-two-rows" #("two-rows-for-the-table" "Ella asks where the next one comes from. You point along her row. There is still room in yours and she can see you haven't lost count.")}
    #((Beat "borrow-a-pencil-and-count" "set-up-the-six-beads" ella.id
        (+ "You pull on your " (gloves.attribute "hue" period) " gloves and put the notebook in your bag. "
           f"You slide all {count} beads across to check none of them stays stuck at the end. "
           "Ella lends you her pencil. “Write down what you're counting before you write how many,” she says. She comes with you so she can see what you choose.")
        "Zo took their six beads, notebook and bag, and borrowed Ella's pencil."
        :reveal #(#(beads.id "pack") #(notebook.id bag.id) #(gloves.id "pack") #(bag.id "pack")
                  #(pencil.id "pack") #(ella.id tari-home.id))
        :pattern "count the beads with ?thing")
      (Beat "clear-buns-corner" "give-tari-a-minute-at-the-door" mat.id
        (+ "At Rose Bend you wipe your shoes on the " (mat.attribute "base" period) " mat. "
           "Tari waits until Bun comes back to the window cushion. He brushes the cat there and returns the brush to the hook before putting the tray on the other side of the room. "
           "You take your notebook out of the bag and help Ella keep it away from the cushion.")
        "Tari brushed Bun at its own cushion and kept the food tray separate."
        :after #("borrow-a-pencil-and-count")
        :reveal #(#(bun.id cushion) #(brush.id tari-hook) #(notebook.id "pack")) :pattern "keep the tray clear beside ?thing")
      (Beat "match-one-bead-to-one-roll" "make-the-first-count" card.id
        (+ "Tari holds the straight edge of his " (card.attribute "base" period) " dough card where you can see the last roll. "
           "He moves it along while you slide one bead for each piece the edge passes. The tray holds six. You put six rolls in your notebook before you come to the next line.")
        "Zo counted one bead per roll and recorded the total before grouping."
        :after #("clear-buns-corner") :carry #(beads.id notebook.id pencil.id)
        :pattern "count one roll at a time by ?thing")
      (Beat "ask-who-is-taking-the-rolls" "hear-the-two-use-cases" tari.id
        "Tari takes three paper wraps from his cloth bag. Some people are going straight home, he says. Others want to sit at the table. Ella asks you to show what both choices would look like while the tray is still in front of you. Tari sets the cloth bag where you can reach the papers without moving the tray."
        "Tari explained when three take-home pairs or two serving rows would be useful."
        :after #("match-one-bead-to-one-roll") :reveal #(#(tari-bag.id bare-shelf))
        :pattern "ask ?thing how the rolls will be shared")
      (Beat "arrange-three-pairs" "give-each-packet-a-pair" tray
        "You leave a finger between the first two beads and the next two. With Tari's help you put two rolls into each paper wrap. Ella asks which part of the count tells her how many stops he'll make. You push the three groups farther apart so she can see the spaces between them."
        "Zo grouped the six rolls into three separate takeaway parcels."
        :after #("ask-who-is-taking-the-rolls") :group "roll-groups"
        :reveal (+ #(#(pair-a bare-shelf) #(pair-b bare-shelf) #(pair-c bare-shelf))
                   (tuple (zip rolls [pair-a pair-a pair-b pair-b pair-c pair-c])))
        :pattern "group the rolls into pairs from ?thing")
      (Beat "tie-three-pairs" "verify-the-parcels-by-two" tari.id
        "You have Tari point to one wrapped parcel at a time. “One parcel, two rolls,” you tell him, until he reaches the last. Ella takes back her pencil after you write the two numbers next to each other in the notebook. Tari leaves all three parcels where he can pick them up."
        "Zo verified the three parcels and wrote down two rolls in each."
        :after #("arrange-three-pairs")
        :reveal #(#(pair-note notebook.id) #(pencil.id ella.id))
        :pattern "check the three parcels with ?thing")
      (Beat "arrange-two-rows" "keep-the-table-portions-equal" tray
        "You put three beads against your thumb and leave three along the cord. Tari lays out one row while you lay out the other. Ella looks from the end and asks whether the nearest one is a spare. You push the two rows level so she can see where each begins and ends."
        "Zo arranged two equal serving rows of three rolls."
        :after #("ask-who-is-taking-the-rolls") :group "roll-groups"
        :reveal (+ #(#(row-a table) #(row-b table))
                   (tuple (zip rolls [row-a row-b row-a row-b row-a row-b])))
        :pattern "group the rolls into rows from ?thing")
      (Beat "serve-two-rows" "verify-that-both-sides-match" table
        "Tari stands at one end of the table and Ella at the other. You show them how to count from their own end. Both stop at three. Ella lets you finish that line in the notebook before she asks for her pencil. Tari leaves each row where the person on that side can reach it."
        "Zo verified that both ends offered three rolls and recorded the serving arrangement."
        :after #("arrange-two-rows")
        :reveal #(#(row-note notebook.id) #(pencil.id ella.id))
        :pattern "check both serving rows at ?thing"))
    :rooms [home.id violet.id rose.id tari-home.id]
    :cast {ella.id home.id tari.id tari-home.id bun.id tari-home.id}
    :props (| {pencil.id desk beads.id hook notebook.id desk gloves.id hook bag.id hook
               brush.id tari-hook mat.id None card.id tari-hook tari-bag.id tari-hook hook home.id desk home.id
               tari-hook tari-home.id cushion tari-home.id tray tari-home.id bare-shelf tari-home.id table tari-home.id
               pair-a None pair-b None pair-c None row-a None row-b None pair-note None row-note None}
              (dfor roll rolls roll tray))
    :local (| {hook (Entity "feature" "the Webb hall hook" #() "Zo hangs their beads beside the bag.")
               desk (Entity "feature" "the counting desk" #("desk") "Ella can reach her pencil beside the notebook.")
               tari-hook (Entity "feature" "Tari's work hook" #() "Bun's brush has a place away from the rolls.")
               cushion (Entity "feature" "Bun's window cushion" #("cushion") "Tari waits for Bun to settle here.")
               tray (Entity "feature" "the roll tray" #("tray") "There are six spaces for the rolls before they are grouped.")
               bare-shelf (Entity "feature" "the clean pickup shelf" #("shelf") "Each paper parcel can wait here.")
               table (Entity "feature" "the sharing table" #("table") "The two ends have room for the same number of rolls.")
               pair-a (Entity "item" "the first parcel" #() "One place for two rolls.")
               pair-b (Entity "item" "the second parcel" #() "One place for two rolls.")
               pair-c (Entity "item" "the third parcel" #() "One place for two rolls.")
               row-a (Entity "feature" "the first serving row" #() "Three rolls can be reached from this end.")
               row-b (Entity "feature" "the second serving row" #() "Three rolls can be reached from this end.")
               pair-note (Entity "item" "Zo's parcel count" #() "Three parcels, two in each.")
               row-note (Entity "item" "Zo's serving count" #() "Two rows, three in each.")}
              (dfor [index roll] (enumerate rolls :start 1)
                roll (Entity "item" f"roll {index}" #() "One of the six rolls Tari set out.")))
    :aliases {ella.id #("ella") tari.id #("tari")}
    :details {tari-home.id "Tari has invited Zo to the front room at 27 Rose Bend. Bun's window is away from the tray."}
    :fixtures (+ #(pencil.id beads.id notebook.id gloves.id bag.id brush.id mat.id card.id tari-bag.id
                   pair-a pair-b pair-c pair-note row-note) rolls)
    :open-holders {hook "on" desk "on" tari-hook "on" cushion "on" tray "on" bare-shelf "on" table "on"
                   pair-a "in" pair-b "in" pair-c "in" row-a "on" row-b "on" notebook.id "in"}
    :answers {"how many rolls are in each group" count-answer
              "where is bun" (fn [world] (at-item world bun.id))
              "who has the borrowed pencil" (fn [world] (at-item world pencil.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TrayWithTwoCounts
    {"tie-three-pairs" [["How many rolls are in each group?" "three separate parcels with two rolls in each"]
                         ["Where is Bun?" "on Bun's window cushion"]
                         ["Who has the borrowed pencil?" "Ella Webb has"]]
     "serve-two-rows" [["How many rolls are in each group?" "two rows with three rolls in each"]
                        ["Where is Bun?" "on Bun's window cushion"]
                        ["Who has the borrowed pencil?" "Ella Webb has"]]}))
