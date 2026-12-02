"The Home Measure, a Market Walk puzzle with one set of paper counters."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ciro (village.fact "ciro-lane")
      enzo (village.one ciro.id "parent")
      home (village.one ciro.id "home")
      market (village.one home.id "street")
      wolf (village.fact "eastgate-wolf")
      lead (village.fact "eastgate-wolf-lead")
      mat (village.fact "eastgate-23-market-walk-doormat")
      ruler (village.fact "enzo-lane-pocket-ruler")
      bottle (village.fact "enzo-lane-water-bottle")
      keys (village.fact "enzo-lane-key-ring")
      tin (village.fact "enzo-lane-pocket-tin")
      book (village.fact "ciro-lane-puzzle-book")
      notebook (village.fact "ciro-lane-notebook")
      pencil (village.fact "ciro-lane-pencil")
      hat (village.fact "ciro-lane-rain-hat")
      desk "ciro-work-desk"
      ledge "lane-puzzle-ledge"
      grid "corner-grid"
      strips "corner-strips"
      sketch "corner-solution")

(assert (= home.id (enzo.one "home") (wolf.one "home")))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (mat.allowed? "shift" ciro.id)))
(for [[owner thing slot] [[enzo lead "hook"] [enzo ruler "hook"] [enzo bottle "shelf"] [enzo keys "hook"]
                         [enzo tin "shelf"] [ciro book "desk"] [ciro notebook "desk"] [ciro pencil "desk"]
                         [ciro hat "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))
(assert (= wolf.id (lead.one "used-with")))

(defn puzzle-answer [world]
  (cond
    (= (.get world.positions sketch) ledge)
      "There is a worked answer on the Market Walk ledge. The four paper strips are arranged in place."
    (= (.get world.positions grid) tin.id)
      "Enzo has the carry-along puzzle. The blank grid and four loose strips are in the tin, and the answer stayed at Ciro's desk."
    True "Ciro is still making the puzzle."))

(setv HomeMeasure
  (connected-story
    "The Home Measure" home.id
    "You are Ciro Lane at 23 Market Walk. Your puzzle book asks you to cover eight squares with four strips, each two squares long. You worked it out in your head walking home, then forgot which way one strip went. Faris asked what you were thinking about. You said you'd make him something he could try. Before the next shower, Enzo is taking Wolf round the block past his house."
    "Build a paper version of the puzzle. Decide whether to send the loose pieces with Enzo or leave a worked answer for Faris to see from your path."
    {"post-answer" #("the-answer-on-the-ledge" "From the path you can see exactly where the paper turns. You get back under the roof just as the light goes flat for rain.")
     "send-puzzle" #("four-strips-in-a-tin" "Enzo takes the tin without tilting it. From the hall you hear him tell Wolf they're ready, and the lead clips shut.")}
    #((Beat "read-grid" "read-problem" book.id
         "You read the line twice. The board starts as a square of three by three, and the top-left square is missing. A strip can turn to lie along a row or down a column. The eight remaining squares all need to be covered once. You open your notebook and put your pencil across it to mark the page."
         "Ciro found the eight-cell board and got his notebook and pencil ready at the desk."
         :reveal #(#(book.id desk) #(notebook.id desk) #(pencil.id desk))
         :pattern "open the problem in ?thing")
      (Beat "got-ruler" "measure-square" enzo.id
         "Enzo puts his keys beside his water bottle and offers you the short ruler from its hook. “Make a square the same width both ways. On the last one you tried to make the pieces fit your drawing after you cut them.” You draw a grid at the back of an old envelope, cross out the top-left square, and use the ruler again to cut four strips two squares long."
         "Enzo lent his ruler. Ciro made one blank board and four matching two-square strips."
         :after #("read-grid")
         :reveal #(#(keys.id desk) #(bottle.id desk) #(ruler.id "pack") #(grid desk) #(strips desk))
         :pattern "ask ?thing for a ruler")
      (Beat "worked-puzzle" "test-layout" desk
         "You cover the top row with one strip. On the remaining two rows, you set three strips upright, one in each column. They fit without crossing the missing square. You copy those four marks in pencil, tear the working drawing free and set it face down by the book."
         "The solution uses one horizontal strip and three vertical strips. Ciro has a separate answer drawing."
         :after #("got-ruler") :carry #(ruler.id) :reveal #(#(sketch desk))
         :pattern "try the four strips on ?thing")
      (Beat "checked-threshold" "check-space" mat.id
         "Enzo lifts Wolf's lead off its hook. You put on your rain hat and try the ledge with your ruler before he shuts the front door. The doormat stays exactly where it is. The ledge is wide enough under the roof for a flat board, as long as something holds the paper down. On the desk, Enzo's pocket tin is wide enough to take the grid folded once. There's only one stiff grid that the strips fit."
         "The ledge can take the worked board and the tin can take the same board folded for travel."
         :after #("worked-puzzle") :carry #(ruler.id)
         :reveal #(#(lead.id enzo.id) #(hat.id "pack"))
         :pattern "check the ledge past ?thing")
      (Beat "picked-display" "use-ledge" enzo.id
         "You ask Enzo if the bottle can hold the board down through the first shower. He says to leave most of the weight behind the lip. You hand him back his ruler and gather up the board, strips, and pencilled answer. He clips on Wolf's lead and pockets his keys."
         "Ciro chose a display. Enzo lent the bottle as a weight, took his keys, and took back his ruler."
         :after #("checked-threshold") :group "puzzle-form"
         :reveal #(#(bottle.id "pack") #(grid "pack") #(strips "pack") #(sketch "pack")
                   #(ruler.id home.id) #(keys.id enzo.id) #(enzo.id market.id) #(wolf.id enzo.id))
         :pattern "ask ?thing to help put out the answer")
      (Beat "post-answer" "share-answer" ledge
         "You tuck the grid into the lee of the wall and set the bottle on its blank edge. You lay the strips over the eight spaces and set the answer beside them. Anyone on the path can see how the top piece lies across and how the other three face. You lean back so Enzo can see it before he starts down the road."
         "The worked puzzle is laid out on the ledge, held down by Enzo's bottle."
         :after #("picked-display") :carry #(bottle.id grid strips sketch)
         :reveal #(#(bottle.id ledge) #(grid ledge) #(strips grid) #(sketch ledge))
         :pattern "lay the solved puzzle on ?thing")
      (Beat "picked-kit" "borrow-tin" enzo.id
         "You ask if Enzo can take the blank version to Faris instead. He sets the empty tin beside the notebook, slides the keys into his pocket, and hangs the ruler back up. “Fold the board away from the pencil mark. That way nothing rubs off on the pieces.” He's going past number 21 on the way round with Wolf."
         "Enzo lent his tin and took his keys and Wolf's lead for the walk. The answer remains at the desk."
         :after #("checked-threshold") :group "puzzle-form"
         :reveal #(#(tin.id desk) #(keys.id enzo.id) #(ruler.id home.id)
                   #(bottle.id home.id) #(enzo.id market.id) #(wolf.id enzo.id))
         :pattern "ask ?thing to carry the blank puzzle")
      (Beat "packed-puzzle" "pack-grid" desk
         "You fold the blank board once and put the loose strips under it in the tin. You leave the answer face down at your desk, put the pencil into the crease of your notebook, and hang up your rain hat before you carry the tin out."
         "The four strips and blank grid are packed. The answer and writing supplies stayed at Ciro's desk."
         :after #("picked-kit")
         :reveal #(#(tin.id "pack") #(grid tin.id) #(strips tin.id) #(hat.id home.id))
         :pattern "pack the puzzle at ?thing")
      (Beat "send-puzzle" "give-kit" enzo.id
         "You hand over the tin beyond the step. “If he says he doesn't have enough pieces, show him the square I crossed out.” Enzo repeats it once. He says he'll ask Faris for the tin back in the morning and steps clear of the doormat before Wolf follows."
         "Enzo has the experimental puzzle for Faris. Ciro kept the pencilled solution."
         :after #("packed-puzzle") :carry #(tin.id)
         :reveal #(#(tin.id enzo.id)) :pattern "give the puzzle tin to ?thing"))
    :rooms [home.id market.id]
    :cast {enzo.id home.id}
    :props {mat.id None lead.id None ruler.id None bottle.id None keys.id None tin.id None book.id None notebook.id None
            pencil.id None hat.id None wolf.id home.id desk home.id ledge market.id grid None strips None sketch None}
    :local {desk (Entity "feature" "Ciro's desk" #("desk") "There is space to try the grid beside the open puzzle book.")
            ledge (Entity "feature" "the Market Walk ledge" #("ledge") "A wide ledge under the roof, visible from the path.")
            grid (Entity "item" "the eight-square grid" #("grid") "Three rows of three drawn squares, with the first corner crossed out.")
            strips (Entity "item" "the four short strips" #("strips") "Each strip covers two neighboring squares.")
            sketch (Entity "item" "the answer drawing" #("answer") "One horizontal mark and three upright ones.")}
    :aliases {enzo.id #("enzo") mat.id #("doormat")}
    :fixtures [mat.id lead.id ruler.id bottle.id keys.id tin.id book.id notebook.id pencil.id hat.id]
    :open-holders {desk "on" ledge "on" grid "on" tin.id "in"}
    :answers {"where is the puzzle" puzzle-answer
              "where is the answer" (fn [world] (at-item world sketch))
              "where are the strips" (fn [world] (at-item world strips True))
              "where is the bottle" (fn [world] (at-item world bottle.id))
              "where is the lead" (fn [world] (at-item world lead.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check HomeMeasure
    {"post-answer" [["Where is the puzzle?" "worked answer on the Market Walk ledge"]
                    ["Where is the answer?" "on the Market Walk ledge"]
                    ["Where are the strips?" "on the eight-square grid"]
                    ["Where is the bottle?" "on the Market Walk ledge"]
                    ["Where is the lead?" "Enzo Lane has"]]
     "send-puzzle" [["Where is the puzzle?" "Enzo has the carry-along puzzle"]
                    ["Where is the answer?" "on Ciro's desk"]
                    ["Where are the strips?" "in Enzo's pocket tin"]
                    ["Where is the bottle?" "at 23 Market Walk"]
                    ["Where is the lead?" "Enzo Lane has"]]}))
