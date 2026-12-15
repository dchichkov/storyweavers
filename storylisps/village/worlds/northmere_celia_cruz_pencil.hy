"Bea learns where a line can stop."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "celia-cruz-pencil")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-21-northmere-lane")
      greenhouse (v.fact "northmere-greenhouse")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      sheet "celia-line-sheet"
      patch "celia-line-patch"
      board "celia-line-board"
      tray "celia-line-tray")

(assert (and (= (pencil.one "owner") celia.id)
             (pencil.allowed? "lend" celia.id)
             (pencil.allowed? "shift" celia.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (get greenhouse.fields "access") "staff")))
(assert (and (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")
             (in celia.id (bea.targets "parent"))))
(assert (and (= (lane.attribute "access") "open")
             (in turn.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("celia-cruz-pencil" "celia-cruz" "bea-cruz"
                     "northmere-21-northmere-lane" "northmere-greenhouse"
                     "northmere-lane" "mirror-turn"))

(defn sheet-place [w] (at-item w sheet))
(defn pencil-place [w] (at-item w pencil.id))

(defn promise-state [w]
  (cond
    (in "return-flat" w.story)
    "Celia lent the pencil after Bea showed the stopping place. You returned it to Celia."
    (in "return-fold" w.story)
    "Celia lent the pencil after Bea showed the stopping place. You returned it to Celia."
    (in "lend-pencil" w.story)
    "Celia lent the pencil after Bea showed the stopping place."
    (in "remember-promise" w.story)
    "Celia promised to lend the pencil only after Bea could show where the line should stop."
    True
    "Celia has not yet told you about her promise."))

(defn trial-state [w]
  (if (in "try-finger" w.story)
    "Bea tried to follow a line with her finger. The sheet slipped off the patch before she reached the end."
    "Bea has not yet tried to follow a line."))

(defn choice-state [w]
  (cond
    (in "choose-flat" w.story)
    "Bea chose a flat sheet on the board. Her choice alone did not move the sheet."
    (in "choose-fold" w.story)
    "Bea chose a folded sheet in the tray. Her choice alone did not move the sheet."
    True
    "Bea has not yet chosen a way to hold the sheet."))

(defn line-state [w]
  (cond
    (in "draw-flat" w.story)
    "A short pencil line stops before the far edge of the flat sheet."
    (in "draw-fold" w.story)
    "A short pencil line stops at the fold in the sheet."
    True
    "There is no new pencil line on the sheet yet."))

(setv story-type
 (connected-story
  "Celia and the Running Corner"
  lane.id
  "A sheet of paper lifts at one corner on Northmere Lane. Bea catches it with her boot, but her finger is still chasing a line that isn't there. Celia stands beside her with a red pencil she brought from her desk. A little board and a shallow tray wait nearby. Bea wants to learn where a line should end; Celia has an idea, and a promise to remember."
  "Help Bea learn from her first try, then follow her directions for a line."
  {"flat-end" #("line-on-board" "The flat sheet stays on the board, with its short line visible.")
   "fold-end" #("line-in-tray" "The folded sheet stays in the tray, with its short line visible.")}
  #(
   (Beat "hear-bea" "hear-bea" bea.id
    "Bea lifts her boot from the paper. ‘I thought I could follow it without making a mark,’ she says, looking at the corner. ‘Then I could tell where to stop before we use the pencil.’ Her voice is low, but she looks straight at you. Celia's quick smile disappears as the paper lifts again. She waits for Bea to try."
    "Bea wants to find the stopping place before drawing."
    :pattern "hear the idea from ?thing")

   (Beat "try-finger" "try-finger" bea.id
    "Bea sets one finger on the paper and slides it toward the far edge. The sheet runs away from her finger, off the dry patch and onto the paving. ‘Oh! I was following the paper, not a line.’ She catches the edge before it can travel farther. Celia starts to speak, then waits while Bea looks at the empty space under her hand."
    "Bea's first try failed and the sheet slipped onto the paving."
    :after #("hear-bea") :reveal #(#(sheet lane.id))
    :pattern "try the first line with ?thing")

   (Beat "remember-promise" "remember-promise" celia.id
    "Celia touches the red pencil in her hand. ‘I promised Bea I'd lend this only after she could show me where her line would stop. I nearly forgot when the paper moved.’ Bea nods. ‘You can lend it to our visitor when I show you. Then I want to tell them what to do.’ Celia keeps the pencil for now."
    "Celia remembered the condition of her promise."
    :after #("try-finger") :pattern "ask ?thing about her promise")

   (Beat "quiet-lesson" "quiet-lesson" celia.id
    "Celia crouches beside the paper. Her voice is soft enough that Bea leans closer. ‘The paper moved, so let's give your finger an end it can find. You could leave a space before the edge, or fold an edge to meet it.’ Bea tries both movements in the air. ‘The fold would give me something to feel,’ she says. Celia lets her finish."
    "Celia adapted her lesson to the moving sheet."
    :after #("remember-promise") :pattern "listen to the lesson from ?thing")

   (Beat "show-stop" "show-stop" bea.id
    "Bea points near the far side of the sheet without dragging her finger over it. ‘Here. Not all the way off.’ She moves her hand back and points again, this time more slowly. Celia follows the movement with her eyes. ‘I can see your stopping place,’ she says. Bea asks whether you will draw when she gives you the direction."
    "Bea showed Celia where a line could stop."
    :after #("quiet-lesson") :pattern "find the stopping place with ?thing")

   (Beat "lend-pencil" "lend-pencil" celia.id
    "Celia offers you her pencil, and you take it. The wood is light, with a dull red finish; its round edge rests easily in your hand. ‘Bea showed me,’ she says. ‘You may use it for her line, and then please give it back to me.’ Bea watches the pencil rather than reaching for it. The sheet stays where it fell."
    "Celia lent her pencil to the visitor for Bea's line."
    :after #("show-stop") :reveal #(#(pencil.id "pack"))
    :pattern "ask ?thing to lend the pencil")

   (Beat "choose-flat" "choose-flat" bea.id
    "Bea looks from the board to the tray. ‘Let's keep the paper flat. I can see the space before the edge better that way.’ She points to the board and asks you to set the sheet there, then wait for her signal before drawing. She has chosen a way to work, but the sheet is still on the paving."
    "Bea chose the board without moving the sheet."
    :after #("lend-pencil") :group "sheet-choice"
    :pattern "choose the flat sheet with ?thing")

   (Beat "place-flat" "place-flat" sheet
    "You lift the sheet by its near corners and lay it flat on the little board. The board holds it clear of the paving. Bea presses the near edge with two fingers, away from the place she has chosen for the line. ‘Start here,’ she says, tapping once. Celia watches Bea's hand and leaves room for yours."
    "The visitor placed the sheet on the board."
    :after #("choose-flat") :reveal #(#(sheet board))
    :pattern "settle ?thing on the board")

   (Beat "draw-flat" "draw-flat" bea.id
    "‘A little farther. Now stop,’ Bea says. You draw a short line and lift the pencil before the far edge. There is a clear space between the end of the line and the edge of the paper. Bea bends close, then grins at Celia. ‘It didn't have to go all the way across.’ Celia answers, ‘You gave the signal just in time.’"
    "The visitor drew a line that stops before the edge of the flat sheet."
    :after #("place-flat") :carry #(pencil.id)
    :pattern "draw the open space with ?thing")

   (Beat "return-flat" "return-flat" celia.id
    "You give the pencil back to Celia. She takes it by the middle and looks at Bea's line without touching the paper. ‘I like that space at the end,’ she says. Bea takes her fingers off the near edge to show that the sheet can stay on the board for the moment. The pencil is in Celia's hand again."
    "The visitor returned the pencil to Celia."
    :after #("draw-flat") :carry #(pencil.id)
    :reveal #(#(pencil.id celia.id))
    :pattern "return the pencil after the flat line to ?thing")

   (Beat "flat-end" "flat-end" bea.id
    "Bea puts one finger beside the end of the line, careful not to cover it. ‘I can see where to stop even without a fold,’ she says. Celia bends beside her, and for a moment neither speaks. Then Bea points to the clear space again. ‘Next time I could make it wider.’ The flat sheet stays on its board."
    "Bea can see the stopping space on the board."
    :after #("return-flat") :pattern "leave the flat line with ?thing")

   (Beat "choose-fold" "choose-fold" bea.id
    "Bea touches the rim of the shallow tray. ‘I'd like the fold. I can feel it, even if I'm looking at the start of the line.’ She asks you to fold the far edge of the sheet and set it in the tray. Then she will tell you where to draw. For now the sheet remains on the paving."
    "Bea chose the tray without moving the sheet."
    :after #("lend-pencil") :group "sheet-choice"
    :pattern "choose the folded sheet with ?thing")

   (Beat "place-fold" "place-fold" sheet
    "You lift the sheet, fold a narrow strip along its far edge, and lay it in the shallow tray. Bea runs a finger over the raised fold. ‘There it is. I can find it without chasing the whole sheet.’ She holds the near corner while you keep the pencil ready. The tray keeps the folded paper together in one place."
    "The visitor folded the sheet and placed it in the tray."
    :after #("choose-fold") :reveal #(#(sheet tray))
    :pattern "settle ?thing in the tray")

   (Beat "draw-fold" "draw-fold" bea.id
    "‘Start here, and come toward the fold,’ Bea says. You draw while she watches the pencil point. ‘Now stop.’ The short line meets the fold without going over it. Bea runs her fingertip beside the line and feels the raised edge. ‘That's different from the first try. The paper stayed where I could find it.’ Celia smiles at her."
    "The visitor drew a line up to the folded edge."
    :after #("place-fold") :carry #(pencil.id)
    :pattern "draw up to the fold with ?thing")

   (Beat "return-fold" "return-fold" celia.id
    "You give the pencil back to Celia. She takes it by the middle while Bea lifts her hand from the folded paper. Celia bends to see the line meet the raised edge. ‘You could feel where to stop,’ she says. Bea nods and touches the fold again. The sheet stays in the tray, and the pencil is in Celia's hand."
    "The visitor returned the pencil to Celia."
    :after #("draw-fold") :carry #(pencil.id)
    :reveal #(#(pencil.id celia.id))
    :pattern "return the pencil after the folded line to ?thing")

   (Beat "fold-end" "fold-end" bea.id
    "Bea follows the line with a finger beside it, stopping when she feels the fold. ‘I know where it ends,’ she says. Celia asks if she wants the fold opened. ‘Not yet. I want to show someone how it feels first.’ Celia leaves the sheet as Bea has asked. The raised edge and the short line remain in the tray."
    "Bea kept the folded edge for someone else to feel."
    :after #("return-fold") :pattern "leave the folded line with ?thing")

   (Beat "remember-slip" "remember-slip" bea.id
    "Bea holds her hand in the air and repeats her first movement. ‘I thought my finger was going straight, but the paper was going with it. I didn't notice until it left the patch.’ She laughs at her own surprise. ‘I want to notice sooner next time.’ Celia says she saw the corner start to lift before Bea's finger moved."
    "Bea described what she learned from the slip."
    :after #("try-finger") :pattern "ask ?thing about her first try")

   (Beat "ask-pencil" "ask-pencil" celia.id
    "‘It's my pencil,’ Celia says. ‘I keep it at my desk, and I brought it out with me.’ She turns her hand as if showing its oval shape. ‘The wood is light, so a small movement is enough for a short line.’ Bea says she likes the red outside. Celia smiles. ‘It's easy for me to find, too.’"
    "Celia described her pencil and why she brought it."
    :after #("remember-promise") :pattern "ask ?thing about the red pencil")

   (Beat "ask-air" "ask-air" celia.id
    "Celia holds one finger over the paving and moves it through the air. ‘I could see Bea's hand better when it wasn't pressing the paper. That gave us time to talk about the end of the line.’ She lowers her hand. ‘I don't always find my words quickly. Bea gives me time to find them.’ Bea gives her a quick smile."
    "Celia explained why she asked Bea to practise in the air."
    :after #("quiet-lesson") :pattern "ask ?thing about the air lesson")

   (Beat "ask-signal" "ask-signal" bea.id
    "‘I'll say stop,’ Bea tells you. ‘If I say it too soon, the line will be short. That's all right; I can look at it and decide what I'd like to try next.’ She puts her finger down and lifts it again to show the little pause she means. Celia repeats the word softly, and Bea nods."
    "Bea explained the signal she wanted to use."
    :after #("show-stop") :pattern "ask ?thing about the signal")

   (Beat "ask-tools" "ask-tools" bea.id
    "Bea points first to the board, then to the tray. ‘The board gives the paper a flat place. The tray has a rim, so a folded edge can stay inside it.’ She moves her finger from one to the other. ‘I don't need both for one line. I want to choose the one that helps me see or feel the end.’"
    "Bea compared the board and the tray."
    :after #("lend-pencil") :pattern "compare the places with ?thing")
   )
  :rooms [lane.id turn.id home.id greenhouse.id]
  :closed [home.id greenhouse.id]
  :cast {celia.id lane.id bea.id lane.id}
  :props {pencil.id celia.id sheet patch patch lane.id board lane.id tray lane.id}
  :local {sheet (Entity "feature" "the practice sheet" #("sheet" "paper")
                        "A sheet of paper for Bea's line.")
          patch (Entity "feature" "the dry patch" #("patch")
                        "A dry patch beside the paving.")
          board (Entity "feature" "the writing board" #("board")
                        "A small flat board with room for a sheet.")
          tray (Entity "feature" "the shallow tray" #("tray")
                       "A shallow tray with a low rim.")}
  :fixtures [sheet patch board tray]
  :open-holders {patch "on" board "on" tray "in"}
  :aliases {celia.id #("celia") bea.id #("bea") pencil.id #("pencil")}
  :answers {"where is the sheet" sheet-place
            "where is the pencil" pencil-place
            "what is the promise" promise-state
            "what has bea tried" trial-state
            "what did bea choose" choice-state
            "what is on the sheet" line-state}
  :village v))

(setv common
  #("hear the idea from bea"
    "where is the sheet"
    "try the first line with bea"
    "where is the sheet"
    "ask celia about her promise"
    "listen to the lesson from celia"
    "find the stopping place with bea"
    "where is the pencil"
    "ask celia to lend the pencil"
    "where is the pencil"))

(setv flat-route
  #("where is the sheet"
    "choose the flat sheet with bea"
    "where is the sheet"
    "settle sheet on the board"
    "where is the sheet"
    "what is on the sheet"
    "draw the open space with bea"
    "what is on the sheet"
    "where is the pencil"
    "return the pencil after the flat line to celia"
    "where is the pencil"
    "leave the flat line with bea"))

(setv fold-route
  #("where is the sheet"
    "choose the folded sheet with bea"
    "where is the sheet"
    "settle sheet in the tray"
    "where is the sheet"
    "what is on the sheet"
    "draw up to the fold with bea"
    "what is on the sheet"
    "where is the pencil"
    "return the pencil after the folded line to celia"
    "where is the pencil"
    "leave the folded line with bea"))

(setv longer
  (+ common
     #("ask bea about her first try"
       "ask celia about the red pencil"
       "ask celia about the air lesson"
       "ask bea about the signal"
       "compare the places with bea"
       "what is the promise"
       "what has bea tried")))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"flat-end" (+ longer flat-route)
   "fold-end" (+ longer fold-route)})
