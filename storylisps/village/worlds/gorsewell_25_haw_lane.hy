(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "gorsewell-25-haw-lane")
      lane (v.fact "haw-lane")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      usha (v.fact "usha-patel")
      patch "haw-paper-wet-patch"
      paper "haw-paper-sheet"
      card "haw-paper-card"
      board "haw-paper-board"
      tray "haw-paper-tray"
      clip "haw-paper-clip")

(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") lane.id)
             (in osman.id (home.targets "residents"))
             (in sena.id (home.targets "residents"))))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get usha.fields "pronouns") "she")))
(assert (and (= (lane.attribute "access") "open")
             (in "whitepath" (lane.targets "joins"))))
(assert (in usha.id (osman.targets "neighbor")))

(setv entry-room lane.id
      anchor-facts #("gorsewell-25-haw-lane" "haw-lane" "osman-yildiz"
                     "sena-yildiz" "usha-patel"))

(defn sheet-place [w]
  (at-item w paper))

(defn wet-history [w]
  (cond
    (in "lift-sheet" w.story)
      "The sheet came off the wet patch on the card. It is no longer on the paving."
    (in "notice-edge" w.story)
      "Sena found a wet edge under the sheet. It is still on the paving."
    True
      "Sena set the sheet on a patch made wet by the spilled water. It is still there."))

(defn sheet-marks [w]
  (cond
    (in "compare-marks" w.story)
      "The route note and the jumping squares are on opposite sides. Sena found that her arrow points toward the curb, not the front path."
    (in "turn-sheet" w.story)
      "The route note is on one side and Sena's jumping squares are on the other. The arrow still needs a closer look."
    True
      "Osman's route note is on the upper side. Sena says her jumping squares are underneath."))

(defn paper-plan [w]
  (cond
    (in "hand-sheet" w.story)
      "Sena holds the sheet loosely folded, with its damp ends apart."
    (in "fold-sheet" w.story)
      "You have folded the dry band. You still hold the sheet, with its damp ends apart."
    (in "clip-sheet" w.story)
      "The sheet is on the board, held by the clip, with the squares facing up."
    (in "board-sheet" w.story)
      "The sheet is on the board with the squares facing up. The clip is not on it yet."
    (in "choose-fold" w.story)
      "Sena chose a loose fold and will carry the sheet. You still hold it."
    (in "choose-board" w.story)
      "Sena chose the board. You still hold the sheet."
    (in "lift-sheet" w.story)
      "You hold the sheet on the card. Sena has not yet chosen what to do with it."
    True
      "The sheet is on the wet patch. Nobody has chosen where it should go."))

(defn arrow-state [w]
  (cond
    (in "compare-marks" w.story)
      "Sena saw that the arrow on her squares points toward the curb. She now points out the front path instead."
    (in "turn-sheet" w.story)
      "The arrow on the squares is visible, but Sena has not yet compared it with the front path."
    True
      "Sena's arrow is underneath the sheet and has not been compared with the front path."))

(defn clip-place [w]
  (at-item w clip))

(setv story-type
  (connected-story
    "Sena's Arrow in the Water"
    lane.id
    "A splash reaches Sena's boots. The water bottle has tipped, and the sheet she put down to stop it blowing away is lying partly in the spill. Her jumping squares are underneath; Osman's route note is on top. Usha's empty tray stands nearby. On the paved edge of Haw Lane, Sena catches your hand before you pull at a curling corner."
    "Help Sena lift the sheet, work out what her arrow shows, and decide what happens to the paper."
    {"board-end" #("squares-on-board"
                   "The squares face the lane from the clipped sheet. The route note is underneath.")
     "fold-end" #("sheet-with-sena"
                  "Sena holds the loosely folded sheet. Its damp ends are apart, and the marks are out of sight.")}
    #(
      (Beat "try-corner" "try-corner" sena.id
        "You reach for the curled corner. Sena puts out a hand. ‘Wait! It's stuck there.’ You try a little lift, but the corner begins to tear and you let it settle. The sheet stays on the paving. Sena gives a short, disappointed laugh. ‘I thought putting it down would stop it blowing away. I didn't see the water until it was too late.’"
        "The first attempt failed; the sheet remains on the wet patch."
        :pattern "try lifting the sheet with ?thing")

      (Beat "notice-edge" "notice-edge" sena.id
        "Sena crouches beside you and points, without touching. A dark line runs under the edge of the paper; the rest of the paving around it is dry. ‘That's where the bottle went over,’ she says. The corner is caught at the wet line, not under a stone. She asks you to find something flat enough to reach under it."
        "Sena identified the wet edge and asked for something flat."
        :after #("try-corner")
        :pattern "trace the wet edge with ?thing")

      (Beat "suggest-cloth" "suggest-cloth" osman.id
        "You suggest rubbing the edge with a cloth. Osman shakes his head. ‘That may pull the paper about. I'd rather get it off the ground first.’ His voice is quiet, but he puts a boot beside the wet line to show you what he means. Usha points to the thin card on her tray. ‘That might slide under. It's yours to try.’"
        "Osman was against rubbing and Usha offered the card."
        :after #("notice-edge")
        :pattern "suggest a cloth to ?thing")

      (Beat "lift-sheet" "lift-sheet" sena.id
        "You slide Usha's card under the corner while Sena watches the wet line. The paper comes free without the corner tearing farther. You lift sheet and card together and hold them flat. A drop stays on the paving. ‘There,’ Sena says, letting out a breath. The route note is still on top, and the damp corner has gone soft."
        "The visitor lifted the actual sheet on the card."
        :after #("suggest-cloth")
        :reveal #(#(paper "pack") #(card "pack"))
        :pattern "slide the card with ?thing")

      (Beat "turn-sheet" "turn-sheet" osman.id
        "Osman steadies one dry edge while you turn the sheet over on the card. A row of pencilled squares appears, with an arrow at the end. ‘That's Sena's side,’ he says. ‘I wrote my route note on the back this morning.’ He wants the note to stay legible for his next drive. Sena wants Usha to see the squares she drew."
        "The visitor turned the sheet and exposed Sena's squares."
        :after #("lift-sheet")
        :pattern "turn the sheet with ?thing")

      (Beat "compare-marks" "compare-marks" sena.id
        "Sena follows the arrow with her finger in the air. Then she looks up at the green trim of the house and across at the curb. ‘Oh. I drew that facing the wrong way.’ She had turned the paper while adding the last square. Instead of following the arrow, she points to the front path. Usha grins. ‘Good thing we looked up.’"
        "Sena discovered that her arrow points toward the curb."
        :after #("turn-sheet")
        :pattern "compare the arrow with ?thing")

      (Beat "offer-ways" "offer-ways" usha.id
        "Usha points first to Osman's flat board and then to Sena's hands. ‘You could leave it open on the board, squares up. Or fold the dry band loosely and carry it, keeping the wet ends apart.’ Osman likes the board because the paper can dry flat. Sena likes carrying it because the wind won't have the whole sheet. She asks you to help her choose."
        "Usha offered a flat board or a loose fold."
        :after #("compare-marks")
        :pattern "consider the two ways with ?thing")

      (Beat "choose-board" "choose-board" sena.id
        "Sena studies the board and nods. ‘Let's use that. I want Usha to see the squares without turning the paper again.’ Osman offers the clip from Usha's tray, but he leaves it where it is for now. You still hold the sheet on the card. Sena points to the board's clear middle and asks you to leave the squares facing up."
        "Sena chose the board; the sheet has not moved."
        :after #("offer-ways")
        :group "paper-choice"
        :pattern "choose the board with ?thing")

      (Beat "board-sheet" "board-sheet" osman.id
        "You ease the sheet off the card and onto the board, squares on top. The damp corner lies flat without being rubbed. Osman holds the board steady against the paving while you withdraw the card. ‘I can read my note later,’ he says. For now it is against the board. Sena can see the arrow, and the wet patch is clear."
        "The visitor placed the sheet on the board."
        :after #("choose-board")
        :reveal #(#(paper board))
        :pattern "lay the sheet on the board with ?thing")

      (Beat "clip-sheet" "clip-sheet" usha.id
        "Usha passes you the clip from her tray. You fasten it over the dry edge of the sheet and the board. The paper lifts a little in the air, then settles again; the clip stays in place. ‘Much better than my hand all morning,’ Sena says. Usha leans down to see the squares, taking care not to cover the arrow."
        "The visitor moved the clip from the tray to the board."
        :after #("board-sheet")
        :reveal #(#(clip board))
        :pattern "fasten the dry edge with ?thing")

      (Beat "read-board" "read-board" sena.id
        "Sena stands at the end of the board and shows Usha how she meant the squares to lead toward the house. The drawn arrow points across that line instead. She uses her finger in the air to show the turn she wanted. ‘I can change the mark when it's dry,’ she says. Usha follows the air line and nods."
        "Sena showed Usha the intended turn without changing the wet drawing."
        :after #("clip-sheet")
        :pattern "follow the squares with ?thing")

      (Beat "board-end" "board-end" osman.id
        "Osman gives the board a little space on the paving, where the sheet can stay flat. Sena looks from the visible arrow to the actual front path and laughs at herself again, more easily this time. ‘I'll fix it later.’ Osman smiles. ‘And I'll keep my route in my head until then.’ Usha leaves the clip holding the dry edge."
        "The clipped sheet stays on the board with its squares visible."
        :after #("read-board")
        :pattern "leave the board with ?thing")

      (Beat "choose-fold" "choose-fold" sena.id
        "Sena holds her hands apart, showing how she wants to carry the paper. ‘A loose fold in the dry bit. I don't want the wet ends pressed together.’ Osman looks at his board, then at her hands. ‘All right. I can tell Usha the turn instead of showing her my note.’ You still hold the sheet on the card."
        "Sena chose a loose fold; the sheet has not moved."
        :after #("offer-ways")
        :group "paper-choice"
        :pattern "choose the loose fold with ?thing")

      (Beat "fold-sheet" "fold-sheet" sena.id
        "You bend the dry band of the sheet, leaving a broad loop rather than pressing a sharp fold. Sena holds a finger between the two damp ends while you draw the card away. The marks turn inward and out of view. ‘Don't squeeze it,’ she says, and then smiles. The paper is still in your hands, ready for her to take."
        "The visitor loosely folded the dry band while holding the sheet."
        :after #("choose-fold")
        :pattern "fold the dry band with ?thing")

      (Beat "hand-sheet" "hand-sheet" sena.id
        "You pass the folded sheet to Sena. She takes it by the dry band and holds the damp ends apart, just as she showed you. The card stays with you. The squares and route note are inside the fold, no longer available to read from where Usha stands. Sena looks at the board, then tucks her elbows close against the breeze."
        "Sena now holds the actual folded sheet."
        :after #("fold-sheet")
        :reveal #(#(paper sena.id))
        :pattern "hand the folded sheet to ?thing")

      (Beat "tell-turn" "tell-turn" osman.id
        "Without opening the sheet, Osman tells Usha about Sena's arrow. He points toward the curb, then turns his hand toward the front path. ‘She meant this way.’ Usha follows his hand rather than looking for marks she cannot see. ‘I see it now,’ she says. Sena keeps the paper loose and asks her to remember which way was wrong."
        "Osman showed Usha the intended turn by hand."
        :after #("hand-sheet")
        :pattern "show the turn with ?thing")

      (Beat "fold-end" "fold-end" sena.id
        "Sena keeps the folded sheet in her hands, the damp ends still separated. ‘I'll open it when I have somewhere to let it dry,’ she says. Usha points once toward the curb and then toward the front path. ‘That was the wrong one, and that's the right one.’ Sena gives her a quick smile. The board stays empty."
        "Sena keeps the sheet; the board remains empty."
        :after #("tell-turn")
        :pattern "finish the fold with ?thing")

      (Beat "square-story" "square-story" sena.id
        "Sena describes the squares she drew for a jumping game. She wanted the last one to point toward her front path, so someone reaching it would know which way to turn. ‘I moved the paper, but I didn't move the arrow in my head,’ she says. She makes the turn with one boot and stops short of the wet patch."
        "Sena explained why she drew the arrow."
        :after #("compare-marks")
        :pattern "ask ?thing about the squares")

      (Beat "route-story" "route-story" osman.id
        "Osman says he used the other side of the sheet for a route note. ‘There was space, and Sena said yes. I didn't think we'd need both sides at once.’ He is a driver, and he likes to have the next turn written down. He traces an imaginary line in his palm. ‘Today I can say the turn aloud as well.’"
        "Osman explained the note on the other side."
        :after #("compare-marks")
        :pattern "ask ?thing about his route")

      (Beat "tray-story" "tray-story" usha.id
        "Usha taps the rim of her empty tray. She brought it along after carrying bread and put the card and clip on it while she stopped to talk. ‘The card is thin enough to help; the tray isn't,’ she says. As a baker, she is used to watching a soft thing before picking it up. She leaves the tray beside the lane."
        "Usha explained why she had the tray and card."
        :after #("suggest-cloth")
        :pattern "ask ?thing about her tray")

      (Beat "curb-story" "curb-story" usha.id
        "Usha stands by you at the curb and looks back toward the house. The green trim is easy to see from here, but the wet line beside the paper was much harder to spot from above. ‘I saw the splash,’ she says, ‘not where it went.’ She bends a little to show you the lower view that let Sena find the water."
        "Usha distinguished the splash she saw from Sena's closer observation."
        :after #("notice-edge")
        :pattern "study the curb with ?thing")
    )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {osman.id lane.id sena.id lane.id usha.id lane.id}
    :props {patch lane.id paper patch card tray board lane.id tray lane.id clip tray}
    :local {patch (Entity "feature" "wet patch" #("patch")
                    "A little water lies on the paving where the bottle tipped.")
            paper (Entity "item" "sheet" #("paper" "sheet of paper")
                    "A thin sheet of paper, with marks on both sides.")
            card (Entity "item" "flat card" #("card")
                   "A thin, flat piece of card.")
            board (Entity "feature" "flat board" #("board")
                    "A flat board with room for one sheet.")
            tray (Entity "feature" "bread tray" #("tray")
                   "Usha's tray has a low rim.")
            clip (Entity "item" "paper clip" #("clip")
                   "A clip for holding a sheet against a board.")}
    :fixtures [patch paper card board tray clip]
    :open-holders {patch "on" board "on" tray "on"}
    :aliases {osman.id #("osman") sena.id #("sena") usha.id #("usha")}
    :answers {"where is the sheet" sheet-place
              "what happened at the water" wet-history
              "what is on the sheet" sheet-marks
              "what is the paper plan" paper-plan
              "what did sena find" arrow-state
              "where is the clip" clip-place}
    :village v))

(setv common
  #("try lifting the sheet with sena"
    "trace the wet edge with sena"
    "suggest a cloth to osman"
    "where is the sheet"
    "slide the card with sena"
    "where is the sheet"
    "turn the sheet with osman"
    "compare the arrow with sena"
    "consider the two ways with usha"
    "where is the sheet"))

(setv walkthroughs
  {"board-end"
    (+ common #("choose the board with sena"
                "where is the sheet"
                "lay the sheet on the board with osman"
                "where is the sheet"
                "where is the clip"
                "fasten the dry edge with usha"
                "where is the clip"
                "follow the squares with sena"
                "leave the board with osman"))
   "fold-end"
    (+ common #("choose the loose fold with sena"
                "where is the sheet"
                "fold the dry band with sena"
                "where is the sheet"
                "hand the folded sheet to sena"
                "where is the sheet"
                "show the turn with osman"
                "finish the fold with sena"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common #("ask sena about the squares"
                "ask osman about his route"
                "ask usha about her tray"
                "study the curb with usha"
                "what did sena find"
                "choose the board with sena"
                "where is the sheet"
                "lay the sheet on the board with osman"
                "where is the sheet"
                "fasten the dry edge with usha"
                "follow the squares with sena"
                "what is the paper plan"
                "leave the board with osman"))
   "fold-end"
    (+ common #("choose the loose fold with sena"
                "where is the sheet"
                "fold the dry band with sena"
                "where is the sheet"
                "hand the folded sheet to sena"
                "where is the sheet"
                "ask sena about the squares"
                "ask osman about his route"
                "ask usha about her tray"
                "study the curb with usha"
                "show the turn with osman"
                "what is the paper plan"
                "finish the fold with sena"))})
