"A damp edge at Eva's deep porch gives Jemal's hat a new job."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "jemal-kade-rain-hat")
      jemal (v.fact "jemal-kade")
      eva (v.fact "eva-piper")
      home (v.fact "gorsewell-29-gorse-way")
      road (v.fact "gorse-way")
      laundry (v.fact "gorsewell-laundry")
      board "hat-edge-board"
      ledge "hat-edge-ledge"
      sheet "hat-edge-sheet"
      dry-strip "hat-edge-dry-strip"
      wet-strip "hat-edge-wet-strip")

(assert (= (hat.one "owner") jemal.id))
(assert (and (hat.allowed? "shift" jemal.id) (= (hat.attribute "base") "nylon")))
(assert (and (= (get jemal.fields "pronouns") "he") (= (get eva.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (in "well-steps" (road.targets "joins"))
             (laundry.allowed? "manage" eva.id)
             (= (laundry.attribute "porch") "deep")))

(setv entry-room road.id
      anchor-facts #("jemal-kade-rain-hat" "jemal-kade" "eva-piper"
                     "gorsewell-29-gorse-way" "gorse-way" "gorsewell-laundry"
                     "well-steps"))

(defn hat-place [w] (at-item w hat.id))
(defn sheet-place [w] (at-item w sheet))

(defn water-story [w]
  (cond
    (in "read-drops" w.story)
      "A drop fell from the folded awning onto the strip on the ledge. The strip on the board stayed dry during that wait."
    (in "wait-strips" w.story)
      "The strip on the ledge has a dark spot. The strip on the board moved in the wind but stayed pale."
    (in "set-strips" w.story)
      "Eva has set one strip on the ledge and one on the board. They have not waited for the result yet."
    (in "spot-sheet" w.story)
      "There are dark spots on the sheet. Jemal and Eva have not yet seen what put them there."
    (in "slide-sheet" w.story)
      "The sheet is under the awning, but nobody has checked its edge yet."
    True "The sheet is on the board. Nobody has tested the ledge under the awning."))

(defn wind-story [w]
  (cond
    (in "hat-test" w.story)
      "The wind lifted the free edge of the sheet, but Jemal's hat kept the sheet on the board during that gust."
    (in "lift-sheet" w.story)
      "The wind moved the loose strip on the board. Jemal now holds the sheet, so its edge is not on the board."
    (in "wait-strips" w.story)
      "The strip on the board fluttered in the wind and stayed dry during the wait."
    True "The board is in the open. No one has yet watched a test strip there."))

(defn plan-story [w]
  (cond
    (in "hat-test" w.story)
      "Jemal's hat is on the sheet on the board. Eva can read the sheet there."
    (in "weight-sheet" w.story)
      "Jemal has set his hat on the sheet, but they have not yet watched it in another gust."
    (in "choose-hat" w.story)
      "Jemal has offered his hat as a weight. He has not set it on the sheet yet."
    (in "lift-sheet" w.story)
      "Jemal holds the sheet and his hat. Eva can read the sheet while he holds it."
    (in "choose-hand" w.story)
      "Jemal has offered to hold the sheet. It is still on the board."
    (in "compare-plans" w.story)
      "Jemal can weight the sheet with his hat, or hold the sheet himself. Neither has been chosen."
    True "Eva wants to read the sheet; they have not settled on a way to keep it still."))

(defn edge-story [w]
  (cond
    (in "read-hand" w.story)
      "Eva read the sheet while Jemal held it. Its edge with spots was still visible to her."
    (in "hat-test" w.story)
      "The edge with spots lifted in the gust, but the sheet stayed on the board under the hat."
    (in "rescue-sheet" w.story)
      "The edge with spots is back on the board. The marks have not been wiped away."
    (in "spot-sheet" w.story)
      "There are dark spots along the edge on the ledge."
    True "The edge has not yet been checked under the awning."))

(setv story-type
  (connected-story
    "Jemal's Hat and the Dripping Shade"
    road.id
    "A corner of Eva's sheet jumps off a board outside Gorsewell Laundry. Jemal catches it with one hand and laughs, but the wind keeps pulling. Eva wants to read her writing before they go on. Jemal has brought his cream rain hat from its hook at home and holds it in his other hand. The laundry's deep porch offers shade; a narrow ledge sits beneath its folded awning."
    "Help Eva read her sheet without letting it blow away, and find out what happens beneath the awning."
    {"hat-end" #("hat-on-sheet" "The hat stays on the sheet while Eva reads.")
     "hand-end" #("sheet-in-hand" "Jemal holds the sheet while Eva reads.")}
    #(
      (Beat "catch-edge" "catch-edge" eva.id
        "Eva presses the sheet back onto her small board. ‘I only need to read these lines,’ she says, low and quick. ‘I don't want the edge to fly across the road.’ Jemal keeps his hat in his hand and looks toward the shaded ledge. A breeze lifts one corner again. Eva asks you to suggest somewhere the sheet might stay still."
        "Eva wants to read her sheet without losing it."
        :pattern "catch ?thing at the edge")

      (Beat "slide-sheet" "slide-sheet" sheet
        "You suggest the shade and slide the sheet onto the narrow ledge beneath the folded awning. Its edge stops flapping. ‘There,’ you say. Eva leans closer, then holds back. ‘Still isn't the same as dry,’ she says. Jemal smiles at your answer but looks up at the awning. The sheet lies flat on the ledge; nobody has lifted it to check."
        "The visitor moved the sheet from the board to the shaded ledge."
        :after #("catch-edge") :reveal #(#(sheet ledge))
        :pattern "slide ?thing beneath the awning")

      (Beat "spot-sheet" "spot-sheet" jemal.id
        "Jemal points to three dark spots spreading along the edge of the sheet. ‘Oh. I thought the shade would do it too.’ Eva touches the ledge beside the paper and finds it damp. She doesn't say the wind put the water there, or that it came from above. Jemal wants to lift the sheet at once; Eva asks for a moment to look."
        "The sheet got dark spots on the damp ledge."
        :after #("slide-sheet")
        :pattern "show ?thing the spotted edge")

      (Beat "propose-test" "propose-test" eva.id
        "‘Let's use two little strips,’ Eva says. Her voice is quiet, but she has already folded a spare piece of paper in half. ‘One here, one out on the board. We can watch both.’ Jemal stops reaching for the sheet. ‘And look up as well,’ he says. Eva tears along the fold, making two narrow strips with clean white edges."
        "Eva proposed comparing the ledge with the open board."
        :after #("spot-sheet")
        :pattern "plan the strips with ?thing")

      (Beat "set-strips" "set-strips" eva.id
        "At your suggestion, Eva sets one paper strip beside the sheet on the ledge and the other on the board. She leaves both uncovered. Jemal holds his hat clear of the test and steps back with you. The two strips start pale and dry. A little air moves between the porch and the road; Eva watches the ledge while Jemal watches the board."
        "Eva placed a dry strip at each position."
        :after #("propose-test")
        :reveal #(#(wet-strip ledge) #(dry-strip board))
        :pattern "set the strips with ?thing")

      (Beat "wait-strips" "wait-strips" jemal.id
        "The strip on the board flutters and turns a little, but stays pale. On the ledge, a dark round spot appears on the other strip. Jemal points up. A drop hangs from a fold of the awning, grows heavy and falls beside the spot. ‘There's our water,’ he says. Eva looks from the moving strip to the wet one, then nods."
        "The open strip moved in wind; drops reached the ledge."
        :after #("set-strips")
        :pattern "watch the strips with ?thing")

      (Beat "read-drops" "read-drops" wet-strip
        "You touch the dark spot on the ledge strip. Your fingertip comes away wet. Another drop falls from the folded awning onto the same strip, making a fresh dark circle. Eva touches the strip on the board: it is still dry. ‘I was wrong to call the shade dry,’ Jemal says. ‘The wind and the water aren't the same trouble here.’"
        "A falling drop made a fresh wet spot on the ledge strip."
        :after #("wait-strips")
        :pattern "touch ?thing at the spot")

      (Beat "rescue-sheet" "rescue-sheet" sheet
        "You lift Eva's sheet from the ledge and lay it back on the board. Its edge with spots is damp, but the writing farther in is still clear. Eva holds a corner down as the breeze returns. ‘I can read it,’ she says, ‘if it stays long enough.’ The wet test strip remains on the ledge, and the dry one rests on the board."
        "The visitor returned the sheet with spots to the board."
        :after #("read-drops") :reveal #(#(sheet board))
        :pattern "return ?thing to the board")

      (Beat "compare-plans" "compare-plans" jemal.id
        "Jemal holds up his cream hat. ‘It's light, but it might keep the sheet down for a moment. I'll set it there myself if you want to try.’ Eva looks at the moving corner. ‘Or you could hold the sheet up for me,’ she says. ‘Then the damp edge won't be against the board.’ Jemal waits for your choice, hat still in hand."
        "Jemal offered his hat or his hand to steady the sheet."
        :after #("rescue-sheet")
        :pattern "weigh the plans with ?thing")

      (Beat "choose-hat" "choose-hat" jemal.id
        "You choose to try the hat on the board. Jemal turns it in his hand, showing its plain cream top and gray trim. ‘Let's see what this little thing can do,’ he says. Eva keeps a fingertip on the sheet for now. Jemal has not set the hat down yet; he waits until you can point to a place clear of the writing."
        "The visitor chose the hat plan; the hat is still with Jemal."
        :after #("compare-plans") :group "sheet-plan"
        :pattern "choose the hat with ?thing")

      (Beat "weight-sheet" "weight-sheet" jemal.id
        "You point to a blank part of the sheet. Jemal sets his own hat there, round edge down, and Eva takes her finger away. The writing remains visible beside it. A breath of wind moves the dry test strip but hasn't yet lifted the sheet. ‘It's not a heavy hat,’ Jemal says in a bright voice. ‘Let's wait for a better gust before Eva reads.’"
        "Jemal placed his hat on the sheet."
        :after #("choose-hat") :reveal #(#(hat.id sheet))
        :pattern "place the hat with ?thing")

      (Beat "hat-test" "hat-test" sheet
        "You watch the sheet with Eva. A gust lifts its edge with spots, then lets it settle. The hat stays where Jemal put it, and the sheet doesn't leave the board. Eva puts her hand near the edge without touching it. ‘That was enough for this gust,’ she says. Jemal grins. The loose strip makes a small dry sound against the board."
        "The hat held the sheet on the board during a gust."
        :after #("weight-sheet")
        :pattern "watch ?thing under the hat")

      (Beat "hat-end" "hat-end" eva.id
        "Eva bends to read the lines beside the hat. She moves her head rather than the paper, and her low voice carries the last words to Jemal. ‘There. I wanted to be sure I'd written them as I meant them.’ Jemal leaves his hat in place while she reads once more. The damp spots and both test strips remain where everyone can see them."
        "Eva read the sheet on the board under Jemal's hat."
        :after #("hat-test")
        :pattern "read beside the hat with ?thing")

      (Beat "choose-hand" "choose-hand" jemal.id
        "You choose Jemal's offer to hold the sheet. ‘My hand's bigger than my hat,’ he says, spreading his fingers and making Eva smile. She points to a blank part at the top, where he can grip without covering her writing. He still holds his hat, and the sheet is still on the board. He waits for you to give him room."
        "The visitor chose the hand plan; the sheet is still on the board."
        :after #("compare-plans") :group "sheet-plan"
        :pattern "choose the hand with ?thing")

      (Beat "lift-sheet" "lift-sheet" jemal.id
        "You make room and Jemal lifts the sheet by its blank top edge. He holds his hat in his other hand. The edge with spots hangs free, away from the board. Eva comes around to face the writing. A breeze bends the lower corner toward her, and Jemal turns the sheet a little so she can see without taking it from him."
        "Jemal lifted and holds the sheet."
        :after #("choose-hand") :reveal #(#(sheet jemal.id))
        :pattern "lift the sheet with ?thing")

      (Beat "read-hand" "read-hand" eva.id
        "Eva follows the lines with her finger in the air. The edge with spots moves each time the breeze catches it, but Jemal's grip keeps the words before her. ‘A little higher, please,’ she says. He raises his hand and she reads the last line. She can still see the dark spots; holding the paper up has not made them disappear."
        "Eva read the held sheet and saw its edge with spots."
        :after #("lift-sheet")
        :pattern "read the held sheet with ?thing")

      (Beat "hand-end" "hand-end" eva.id
        "‘That's the line I wanted,’ Eva says. Jemal keeps holding the sheet while she checks one word again. His hat remains in his other hand, its gray trim against his sleeve. The board is clear of the sheet, though the dry test strip is still there. Eva looks toward the wet strip on the ledge and gives it a small nod as she thinks."
        "Eva finished reading while Jemal held the sheet."
        :after #("read-hand")
        :pattern "finish the held reading with ?thing")

      (Beat "hat-detail" "hat-detail" jemal.id
        "Jemal tells you the hat is his. ‘Small, isn't it? I brought it out from my hook because the sky looked doubtful.’ He turns his head toward the porch, where the light is soft. ‘The cream part is nylon, and I can wipe it if it needs it.’ He likes the hat, though he laughs at calling it a great piece of equipment."
        "Jemal described his own nylon rain hat."
        :after #("catch-edge")
        :pattern "ask ?thing about his hat")

      (Beat "writing-detail" "writing-detail" eva.id
        "Eva explains that the sheet carries lines she wants to read aloud. ‘I can see the words better when the paper isn't jumping,’ she says. She likes to hear how a line sounds, not just see how it looks. Jemal offers to listen without correcting her. Eva gives him a quick smile and says that is exactly the sort of help she wants."
        "Eva wants to hear her own lines aloud."
        :after #("catch-edge")
        :pattern "ask ?thing about her lines")

      (Beat "hut-detail" "hut-detail" jemal.id
        "Jemal says he visits Haw Garden Hut and helps look after it. ‘I like a place where people can stop and talk,’ he says. Eva asks if he ever gets a quiet moment there. ‘Sometimes. Then somebody brings a question, and it gets interesting again.’ He speaks with a bright voice, and Eva laughs before he can add another word."
        "Jemal spoke about the hut he helps manage."
        :after #("catch-edge")
        :pattern "ask ?thing about the hut")

      (Beat "drop-detail" "drop-detail" eva.id
        "Eva remembers watching the first dark circle appear on the ledge strip. ‘Then we saw a drop fall from the fold,’ she says. She had expected the porch shade to be a good place to read, but the test changed her mind about that ledge. She leaves open the question of what another part of the porch might be like."
        "Eva recalled the drop that reached the test strip."
        :after #("read-drops")
        :pattern "ask ?thing about the first drop")
     )
    :rooms [road.id "well-steps" home.id]
    :closed [home.id]
    :cast {jemal.id road.id eva.id road.id}
    :props {hat.id jemal.id board road.id ledge road.id sheet board
            dry-strip None wet-strip None}
    :local {board (Entity "feature" "the reading board" #("board")
                    "A small board on a stand outside the laundry.")
            ledge (Entity "feature" "the porch ledge" #("ledge")
                    "A narrow ledge under the folded awning.")
            sheet (Entity "feature" "the sheet" #("sheet")
                    "Eva's sheet carries lines of writing.")
            dry-strip (Entity "feature" "the board strip" #("board strip")
                    "A narrow strip of plain paper.")
            wet-strip (Entity "feature" "the ledge strip" #("ledge strip")
                    "A narrow strip of plain paper.")}
    :fixtures [hat.id board ledge sheet dry-strip wet-strip]
    :open-holders {board "on" ledge "on" sheet "on"}
    :aliases {jemal.id #("jemal") eva.id #("eva") hat.id #("hat" "rain hat")}
    :answers {"where is jemals hat" hat-place
              "where is the sheet" sheet-place
              "what made the sheet wet" water-story
              "what did the wind do" wind-story
              "what is the plan" plan-story
              "what happened to the edge" edge-story}
    :village v))

(setv common
  #("catch eva at the edge"
    "slide sheet beneath the awning"
    "show jemal the spotted edge"
    "plan the strips with eva"
    "set the strips with eva"
    "watch the strips with jemal"
    "touch ledge strip at the spot"
    "return sheet to the board"
    "weigh the plans with jemal"))

(setv walkthroughs
  {"hat-end"
    (+ common #("choose the hat with jemal"
                "place the hat with jemal"
                "watch sheet under the hat"
                "read beside the hat with eva"))
   "hand-end"
    (+ common #("choose the hand with jemal"
                "lift the sheet with jemal"
                "read the held sheet with eva"
                "finish the held reading with eva"))})

(setv optional-walkthroughs
  {"hat-end"
    (+ common #("ask jemal about his hat"
                "ask eva about her lines"
                "ask jemal about the hut"
                "ask eva about the first drop"
                "choose the hat with jemal"
                "place the hat with jemal"
                "watch sheet under the hat"
                "read beside the hat with eva"))
   "hand-end"
    (+ common #("choose the hand with jemal"
                "lift the sheet with jemal"
                "read the held sheet with eva"
                "ask jemal about his hat"
                "ask eva about her lines"
                "ask jemal about the hut"
                "ask eva about the first drop"
                "finish the held reading with eva"))})
