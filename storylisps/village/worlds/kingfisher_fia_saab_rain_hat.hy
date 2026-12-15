"Fia's hat and Sue's lesson on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "fia-saab-rain-hat")
      fia (v.fact "fia-saab")
      sue (v.fact "sue-hale")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      road (v.one home.id "street")
      patch "hat-lesson-patch"
      gutter "hat-lesson-gutter"
      board "hat-lesson-board"
      stand "hat-lesson-stand"
      sheet "hat-lesson-sheet"
      strip "hat-lesson-strip")

(assert (and (= (hat.one "owner") fia.id)
             (= (hat.one "kept-at") home.id)
             (hat.allowed? "shift" fia.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "blue")
             (= (hat.attribute "join") "seam")))
(assert (and (= (get fia.fields "pronouns") "she")
             (= (get sue.fields "pronouns") "she")))
(assert (and (in fia.id (beni.targets "child"))
             (in beni.id (sue.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= road.id "kingfisher-way")
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("fia-saab-rain-hat" "fia-saab" "sue-hale"
                     "beni-saab" "kingfisher-21-kingfisher-way" "kingfisher-way"))

(defn hat-place [w] (at-item w hat.id))
(defn sheet-place [w] (at-item w sheet))
(defn strip-place [w] (at-item w strip))

(defn first-try [w]
  (cond
    (in "try-air" w.story)
    "Fia first waved the sheet to move air over her hat. The sheet slipped into the gutter."
    (in "try-seam" w.story)
    "Fia first slid the sheet beside her hat to compare its straight edge with the curved seam."
    True "Fia hasn't tried either idea yet."))

(defn paper-news [w]
  (cond
    (in "screen-end" w.story)
    "The sheet that slipped into the gutter now stands on the small stand, beside Fia's hat."
    (in "match-paper" w.story)
    "The sheet is on the board, with a fold for comparing it with the hat's seam."
    (in "lift-sheet" w.story)
    "You lifted the sheet out of the gutter and set it on the board. Its edge has a dusty mark."
    (in "try-air" w.story)
    "Fia's first wave sent the sheet into the dry gutter. Its edge picked up dust."
    (in "try-seam" w.story)
    "Fia slid the sheet onto the patch beside her hat."
    (in "set-lesson" w.story)
    "Sue's sheet is on the board. Fia hasn't tried it yet."
    True "Sue hasn't brought out her sheet yet."))

(defn teaching-news [w]
  (cond
    (in "screen-end" w.story)
    "Sue taught Fia to use a still sheet as a screen. Fia's hat and the sheet are on the stand."
    (in "seam-end" w.story)
    "Sue taught Fia to compare a straight edge with a curved seam. Fia is wearing her hat."
    (in "try-air" w.story)
    "Sue is helping Fia work out how a sheet can shelter the hat without being waved."
    (in "try-seam" w.story)
    "Sue is helping Fia follow the hat's curved seam with a paper edge."
    (in "set-lesson" w.story)
    "Sue has offered Fia a sheet for a first try. Fia can choose what to test."
    (in "invite-sue" w.story)
    "Sue has agreed to teach; she hasn't set out the sheet yet."
    True "Sue hasn't been asked to teach yet."))

(setv story-type
  (connected-story
    "Sue's Sheet and Fia's Blue Hat"
    road.id
    "On Kingfisher Way, Fia's blue rain hat tips out of her hand. She makes a quick grab, but the round edge is already turning toward the curb. Sue, her soft voice almost lost under the sound of steps, stops beside her. ‘Oh,’ says Fia. ‘I was only going to show you the seam.’"
    "Give Sue a turn to teach, and help Fia make something of her first try."
    {"screen-end" #("hat-by-screen"
                    "Fia stays beside the stand, looking at the little shelter she and Sue made.")
     "seam-end" #("hat-on-fia"
                  "Fia wears her hat, with the paper fold left on the board for another look.")}
    #(
      (Beat "watch-fall" "watch-fall" fia.id
        "The hat rolls out of Fia's reach and settles on a clear patch by the curb. Its blue nylon gives a soft sound against the ground. Fia stops after one step. ‘I thought I had it,’ she says. Sue bends to look, then waits for Fia rather than reaching for the hat herself. The gray trim is still easy to see."
        "Fia's hat fell onto the patch."
        :reveal #(#(hat.id patch))
        :pattern "watch the hat with ?thing")

      (Beat "invite-sue" "invite-sue" sue.id
        "Sue looks at the hat, then at Fia. ‘May I show you something? I brought a sheet of paper.’ Her voice is soft, but Fia turns at once. ‘Please do. I want to know why the edge turns like that.’ Sue smiles. ‘Then you can try something first, and I'll teach from what we see.’ She keeps her hands clear of the hat."
        "Sue offered to teach from Fia's first try."
        :after #("watch-fall")
        :pattern "invite ?thing to teach")

      (Beat "set-lesson" "set-lesson" sue.id
        "Sue sets a small board and a low stand beside the patch, then lays her sheet on the board. ‘You might try moving air with it, or compare its edge with your hat,’ she says. Fia looks from the straight paper to the curved blue edge. ‘I get to choose?’ ‘You do,’ says Sue. The hat remains where it fell."
        "Sue set out a sheet and offered Fia two first tries."
        :after #("invite-sue")
        :reveal #(#(board road.id) #(stand road.id) #(sheet board))
        :pattern "set out the lesson with ?thing")

      (Beat "try-air" "try-air" fia.id
        "‘Let's see if the paper can keep air off it,’ Fia says. She lifts the sheet and gives it a quick wave over the hat. Instead of making a shelter, she loses her grip. The paper slides into the dry gutter, picking up a dusty mark along one edge. Fia looks at the paper. Sue doesn't laugh. ‘That's given us something to work with.’"
        "Fia waved the sheet; it slipped into the gutter."
        :after #("set-lesson")
        :group "first-try"
        :reveal #(#(sheet gutter))
        :pattern "suggest a wave to ?thing")

      (Beat "lift-sheet" "lift-sheet" sheet
        "You lift the sheet by its clean edge and set it back on Sue's board. The dusty line is narrow but clear. Fia leans close. ‘I made it go the wrong way.’ Sue says, ‘You made it move. Now we can try keeping it still.’ Fia puts one finger near the mark, without rubbing it away."
        "You returned the dusty sheet to the board."
        :after #("try-air")
        :reveal #(#(sheet board))
        :pattern "lift ?thing from the gutter")

      (Beat "learn-screen" "learn-screen" sue.id
        "Sue holds her hands apart like two sides of a little wall. ‘A wave pushes the air. A still sheet can stand between the air and a thing.’ Fia copies the shape with her hands, then turns them so the open side faces away. ‘Like this?’ Sue nods. ‘Let's give your hat a place beside it.’"
        "Sue showed Fia how a still screen differs from a wave."
        :after #("lift-sheet")
        :pattern "practice a screen with ?thing")

      (Beat "stand-hat" "stand-hat" fia.id
        "Fia picks up her hat from the patch and sets it on the low stand. She turns the gray trim toward the open side, leaving room beside it for Sue's sheet. ‘It looks very small up there,’ she says. Sue crouches to see from the same height. The hat is no longer on the ground, but the sheet is still on the board."
        "Fia moved her hat from the patch to the stand."
        :after #("learn-screen")
        :reveal #(#(hat.id stand))
        :pattern "place the hat with ?thing")

      (Beat "screen-end" "screen-end" sheet
        "You bring the sheet from the board and set it upright on the stand beside the hat. Fia steadies its lower edge until it stays. ‘No waving,’ she says, with a smile. Sue moves her hand past the open side; the sheet stays between her hand and the blue hat. The dusty edge remains visible. Fia stays by her hat."
        "The sheet shelters Fia's hat on the stand."
        :after #("stand-hat")
        :reveal #(#(sheet stand))
        :pattern "raise ?thing as a screen")

      (Beat "try-seam" "try-seam" fia.id
        "‘The paper has a straight edge,’ Fia says. ‘My hat doesn't.’ She slides the sheet from the board onto the patch beside the hat, lining one corner up with the gray trim. The paper reaches away from the curve. ‘I thought it would match all the way,’ she admits. Sue kneels beside her. ‘Good. Now we can see where it parts.’"
        "Fia placed the sheet beside the hat and found the edges parted."
        :after #("set-lesson")
        :group "first-try"
        :reveal #(#(sheet patch))
        :pattern "suggest a seam test to ?thing")

      (Beat "show-strip" "show-strip" sue.id
        "Sue brings out a narrow strip and lays it on the patch beside the sheet. ‘A short edge is easier to turn a little at a time,’ she says. Fia follows the curve in the air with one finger. ‘So I don't have to make the whole straight edge fit at once?’ ‘That's what I'd try,’ says Sue."
        "Sue brought out a narrow strip for the curved seam."
        :after #("try-seam")
        :reveal #(#(strip patch))
        :pattern "ask ?thing for a shorter edge")

      (Beat "board-hat" "board-hat" fia.id
        "Fia lifts her hat from the patch and sets it on Sue's board. She turns it until the seam is easy to see. ‘There,’ she says. ‘I can follow it without leaning over the curb.’ Sue points along a short part of the join but leaves the hat in Fia's care. The sheet and strip are still on the patch."
        "Fia moved her hat onto the board for the seam lesson."
        :after #("show-strip")
        :reveal #(#(hat.id board))
        :pattern "bring the hat to the board with ?thing")

      (Beat "match-paper" "match-paper" sheet
        "You lift the sheet from the patch and place it on the board. Sue shows Fia how to make a small fold, then turn the paper a little and compare that short edge with the seam. Fia tries it herself. ‘It meets here, not all the way around.’ The narrow strip remains on the patch; the hat remains on the board."
        "The sheet is folded on the board for comparison with the seam."
        :after #("board-hat")
        :reveal #(#(sheet board))
        :pattern "fold ?thing for the seam")

      (Beat "seam-end" "seam-end" fia.id
        "Fia lifts her hat from the board and puts it on. The gray trim sits above her eyes. ‘I kept trying to make a straight edge be round,’ she says. Sue smiles. ‘You found a short bit that met it instead.’ Fia turns toward her so she can see the fit. The folded sheet stays on the board."
        "Fia put on her hat after the seam lesson."
        :after #("match-paper")
        :reveal #(#(hat.id fia.id))
        :pattern "finish the seam lesson with ?thing")

      (Beat "sue-voice" "sue-voice" sue.id
        "‘I don't always get my words out first,’ Sue says. ‘I like having a moment to see what someone is trying.’ Fia answers, ‘I like knowing I can try before I know the answer.’ Sue gives her a quick smile. ‘You may have to wait for me to find the right words, though.’ Fia says she can wait."
        "Sue explained why she likes to watch a first try."
        :after #("invite-sue")
        :pattern "ask ?thing about teaching")

      (Beat "fia-hat" "fia-hat" fia.id
        "Fia describes her hat without needing to reach for it. ‘It's blue, and the trim is gray. I like the round edge because I can feel where it is.’ She touches the air above her forehead to show you. ‘It isn't a big heavy hat, either.’ Sue says she can picture it from that description alone."
        "Fia described the color and edge of her hat."
        :after #("invite-sue")
        :pattern "ask ?thing to describe her hat")

      (Beat "sue-paper" "sue-paper" sue.id
        "Sue holds her hands apart to show the width of her sheet. ‘Paper can show you an edge without making a mark on the thing you're studying,’ she says. ‘But it doesn't behave like nylon. It's worth watching both.’ Fia rubs a finger and thumb together. ‘One can be stiff while the other bends,’ she says. Sue agrees."
        "Sue compared paper with nylon."
        :after #("set-lesson")
        :pattern "ask ?thing about paper")

      (Beat "fia-seam" "fia-seam" fia.id
        "‘A seam is a join,’ Fia says, drawing a short line in the air. ‘I wanted to see how this one goes around my hat.’ She makes the line curve, then stops. ‘My finger can turn, but a straight edge can't turn in the same way.’ Sue says that looking at a short part can make a long curve easier to understand."
        "Fia explained what interested her about the seam."
        :after #("set-lesson")
        :pattern "ask ?thing about the seam")

      (Beat "sue-hands" "sue-hands" sue.id
        "Sue spreads her fingers. ‘I use my hands when I can't find a word quickly. Sometimes a shape says it first.’ Fia makes a little oval with her own hands, and Sue answers with a larger one. ‘Now we have two sizes,’ Fia says. Sue laughs softly. ‘And neither of us had to draw on your hat.’"
        "Sue showed how she uses her hands to describe a shape."
        :after #("invite-sue")
        :pattern "ask ?thing about hand shapes")

      (Beat "fia-choice" "fia-choice" fia.id
        "Fia says, ‘I like getting to say what I want to try. If it goes wrong, I still want to know what happened.’ Sue nods. ‘Then tell me what you notice, even if it's not what you wanted.’ Fia thinks for a moment. ‘Then most of all,’ she says. ‘Otherwise you might teach me the wrong part.’"
        "Fia said she wants her observations to guide the lesson."
        :after #("set-lesson")
        :pattern "ask ?thing about choosing")

      (Beat "sue-edge" "sue-edge" sue.id
        "Sue draws a curve in the air, stopping at a point and beginning again. ‘I can look at a long edge in little bits,’ she says. ‘That doesn't make it straight. It just gives my eyes somewhere to start.’ Fia traces an even smaller curve beside it. ‘And I can tell you where mine stops,’ she says."
        "Sue described looking at a curve in short parts."
        :after #("set-lesson")
        :pattern "ask ?thing about curves")

      (Beat "fia-care" "fia-care" fia.id
        "‘It's my hat,’ Fia says. ‘I can move it when I need to. I'd rather you ask before taking it.’ She gives you a quick smile. ‘You can still help with Sue's paper, though.’ Sue agrees that Fia can decide where her own hat goes. She points out that a dusty paper edge can be kept away from the blue nylon."
        "Fia explained that she decides who handles her hat."
        :after #("invite-sue")
        :pattern "ask ?thing about her hat")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {fia.id road.id sue.id road.id}
    :props {hat.id fia.id
            patch road.id gutter road.id
            board None stand None sheet None strip None}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the curb.")
      gutter (Entity "feature" "the dry gutter" #("gutter")
                     "A dry gutter with a little dust at its edge.")
      board (Entity "feature" "Sue's small board" #("board")
                    "A small board with room for a hat and a sheet.")
      stand (Entity "feature" "the low stand" #("stand")
                    "A low stand with room for a hat and a sheet beside it.")
      sheet (Entity "feature" "Sue's sheet" #("sheet" "paper")
                    "A sheet of paper with a straight edge.")
      strip (Entity "feature" "the narrow strip" #("strip")
                    "A narrow strip with a short edge.")
    }
    :fixtures [hat.id patch gutter board stand sheet strip]
    :open-holders {patch "on" gutter "in" board "on" stand "on"}
    :aliases {fia.id #("fia") sue.id #("sue") hat.id #("hat" "rain hat")}
    :answers {
      "where is fias hat" hat-place
      "where is sues sheet" sheet-place
      "where is the narrow strip" strip-place
      "what did fia try" first-try
      "what happened to the paper" paper-news
      "what is sue teaching" teaching-news
    }
    :village v))

(setv common #("watch the hat with fia"
               "invite sue to teach"
               "set out the lesson with sue")
      screen-route #("suggest a wave to fia"
                     "lift sheet from the gutter"
                     "practice a screen with sue"
                     "place the hat with fia"
                     "raise sheet as a screen")
      seam-route #("suggest a seam test to fia"
                   "ask sue for a shorter edge"
                   "bring the hat to the board with fia"
                   "fold sheet for the seam"
                   "finish the seam lesson with fia")
      extra #("ask sue about teaching"
              "ask fia to describe her hat"
              "ask sue about paper"
              "ask fia about the seam"
              "ask sue about hand shapes"
              "ask fia about choosing"
              "ask sue about curves"
              "ask fia about her hat"))

(setv walkthroughs {
  "screen-end" (+ common screen-route)
  "seam-end" (+ common seam-route)
})

(setv optional-walkthroughs {
  "screen-end" (+ common extra
    #("where is fias hat"
      "where is sues sheet"
      "what did fia try"
      "suggest a wave to fia"
      "where is sues sheet"
      "what did fia try"
      "lift sheet from the gutter"
      "where is sues sheet"
      "practice a screen with sue"
      "place the hat with fia"
      "where is fias hat"
      "raise sheet as a screen"))
  "seam-end" (+ common extra
    #("where is fias hat"
      "where is sues sheet"
      "what did fia try"
      "suggest a seam test to fia"
      "where is sues sheet"
      "what did fia try"
      "ask sue for a shorter edge"
      "where is the narrow strip"
      "bring the hat to the board with fia"
      "where is fias hat"
      "fold sheet for the seam"
      "where is sues sheet"
      "finish the seam lesson with fia"))
})
