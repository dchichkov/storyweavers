"An unfinished story on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ned-lloyd-pencil")
      ned (v.fact "ned-lloyd")
      jem (v.fact "jem-nash")
      home (v.fact "eastgate-31-market-walk")
      street (v.fact "market-walk")
      sheet "king-tale-sheet"
      tray "king-tale-tray"
      ground "king-tale-ground"
      stage "king-tale-stage"
      river "king-tale-river")

(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.one "owner") ned.id)))
(assert (and (pencil.allowed? "lend" ned.id)
             (pencil.allowed? "shift" ned.id)))
(assert (and (= (get ned.fields "pronouns") "he")
             (= (get jem.fields "pronouns") "they")))
(assert (and (in jem.id (ned.targets "neighbor"))
             (= (home.one "street") street.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("ned-lloyd-pencil" "ned-lloyd" "jem-nash"
                     "eastgate-31-market-walk" "market-walk"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-history [w]
  (cond
    (in "launch-boat" w.story)
      "The sheet is folded into a boat on the blue cloth."
    (in "fold-boat" w.story)
      "The sheet is folded into a boat on the tray."
    (in "show-door" w.story)
      "The sheet has a red door on it and stands on the little stage."
    (in "draw-door" w.story)
      "A red door has been drawn on the sheet; it is still on the tray."
    (in "rescue-sheet" w.story)
      "The sheet fell when Jem tipped the tray. You lifted it back."
    (in "tip-tray" w.story)
      "Jem tipped the tray and the sheet slid onto the ground."
    True
      "The sheet has Ned's picture of a king and a river on it."))

(defn ending-state [w]
  (cond
    (in "door-end" w.story)
      "The king went through the red door to tea. The baker had his trousers on her head."
    (in "boat-end" w.story)
      "The king crossed in the paper boat and found his trousers on the far bank."
    (in "show-door" w.story)
      "The red door is standing up. Ned has not yet finished that ending."
    (in "launch-boat" w.story)
      "The paper boat is on the blue cloth. Ned has not yet finished that ending."
    (in "choose-door" w.story)
      "You chose a door for the king. The ending is still being made."
    (in "choose-boat" w.story)
      "You chose a boat for the king. The ending is still being made."
    (in "continue-tale" w.story)
      "The king is at the river, with no trousers and no way across yet."
    True
      "Ned has not reached the end of the king's story."))

(defn jem-memory [w]
  (if (in "tip-tray" w.story)
    "Jem saw the sheet slide off when they tipped the tray. They had thought the raised edge would hold it."
    "Jem has not yet tipped the tray."))

(defn pencil-history [w]
  (cond
    (in "door-end" w.story)
      "Ned lent his pencil for the door and has it back."
    (in "borrow-pencil" w.story)
      "Ned lent his pencil for drawing the door."
    (in "fetch-pencil" w.story)
      "Ned brought his pencil from home. He has not lent it for the story."
    True
      "Ned's pencil is kept at his home. He has not brought it out for the story."))

(setv story-type
  (connected-story
    "Ned and the King with No Trousers"
    street.id
    "‘The king has lost his trousers!’ Jem calls across Market Walk. Ned goes red, then laughs. A sheet with his picture of a little king lies on a tray between them. Jem wants a great ending for the story; Ned wants one that makes sense. Neither has noticed how close the sheet is to the edge."
    "Help the listeners give Ned's king a way to reach his tea."
    {"door-end" #("king-through-door" "The red door stands on the little stage, and Ned has his pencil back.")
     "boat-end" #("king-in-boat" "The paper boat rests on the blue cloth, and Ned keeps his pencil.")}

    #((Beat "catch-joke" "catch-joke" jem.id
       "Jem points at the little king in Ned's picture. ‘He was wearing trousers when I last saw him. I remember because they were purple and much too big.’ Ned gives a quick smile. ‘You haven't heard this one before.’ Jem leans closer. ‘Then it must be another king. Is there a whole street of them?’"
       "Jem wants to hear the king's story."
       :pattern "ask ?thing about the king")

      (Beat "begin-tale" "begin-tale" ned.id
       "Ned speaks in a low voice. ‘The king was invited to tea. He put on his best coat, his best hat and one boot. Then he remembered his trousers.’ He pauses. ‘They weren't where he had left them.’ Jem puts a hand over their mouth. Ned watches you both, then adds, ‘The other boot wasn't there either.’"
       "Ned began the story of the king's lost clothes."
       :after #("catch-joke") :pattern "ask ?thing for the tale")

      (Beat "tip-tray" "tip-tray" jem.id
       "Jem lifts one edge of the tray. ‘A little hill will make the king look great.’ The sheet slides straight past the raised edge and lands on the paving. Jem looks at their empty hands. ‘I thought that edge would hold it.’ Ned bends to see; the picture is face up, with one corner against the curb."
       "Jem tipped the tray and the sheet fell."
       :after #("begin-tale") :reveal #(#(sheet ground))
       :pattern "watch ?thing test the tray")

      (Beat "rescue-sheet" "rescue-sheet" sheet
       "You lift the sheet by its clear corner and set it flat on the tray. The little king's hat is still above his head, and the river still runs across the page. Jem puts the tray level. ‘A very short hill,’ they say. Ned checks the corner with a finger and finds only a little dust."
       "You returned the fallen sheet to the tray."
       :after #("tip-tray") :reveal #(#(sheet tray))
       :pattern "lift ?thing clear")

      (Beat "continue-tale" "continue-tale" ned.id
       "‘The king looked under his chair, inside his hat and in the bread bin,’ Ned says. ‘In the bin he found a loaf, which was a surprise to nobody but the king.’ Jem laughs aloud. Ned points to the river in the picture. ‘He went this far in his coat and one boot. Now tea is on the other side.’"
       "The king reached the river without his trousers."
       :after #("rescue-sheet") :pattern "ask ?thing to continue")

      (Beat "fetch-pencil" "fetch-pencil" ned.id
       "Ned goes to his home and comes back with his red wooden pencil. He holds it up in the soft light. ‘I keep this on my desk. I could lend it if you want to draw something for the king.’ Jem squints at the river. ‘Or we could make him a boat. His coat might get wet, but he does have one.’"
       "Ned brought his pencil outside and offered a possible loan."
       :after #("continue-tale") :reveal #(#(pencil.id ned.id))
       :pattern "ask ?thing to fetch his pencil")

      (Beat "compare-endings" "compare-endings" jem.id
       "Jem sets a little stage beside the tray and spreads a blue cloth nearby. ‘A door could take him straight to tea,’ they say. ‘You'd need to draw it, then stand the picture up. Or fold the sheet into a boat and send him across the cloth.’ Ned likes both ideas. The sheet stays flat while you decide."
       "Jem offered a drawn door or a folded boat."
       :after #("fetch-pencil") :pattern "compare endings with ?thing")

      (Beat "choose-door" "choose-door" ned.id
       "You tell Ned you would like to draw a door. He looks at the river in his picture and nods. ‘A door in the middle of a river? That's just the sort of door a king would expect to find.’ Jem asks whether it will have a bell. Ned says that depends on the person with the pencil."
       "You chose to make a door; nothing has moved yet."
       :after #("compare-endings") :group "king-ending"
       :pattern "choose a door with ?thing")

      (Beat "borrow-pencil" "borrow-pencil" ned.id
       "Ned places his pencil in your hand. ‘Please bring it back when you've finished the door,’ he says. The wood feels light, and the red pencil sits firmly between your fingers. Jem holds the tray level this time, with both hands on its edges. ‘No hills,’ they promise, looking at the sheet rather than at Ned."
       "Ned lent you his pencil for the drawing."
       :after #("choose-door") :reveal #(#(pencil.id "pack"))
       :pattern "ask ?thing to lend the pencil")

      (Beat "draw-door" "draw-door" sheet
       "You draw a red door beside the river, tall enough for the little king and his hat. A small round handle goes on the side nearest him. Jem asks for a bell, so you add one above the handle. ‘Now he can be polite before he walks in,’ Ned says. The sheet remains flat on the tray."
       "You drew a red door and bell on the sheet."
       :after #("borrow-pencil") :carry #(pencil.id)
       :pattern "draw a door on ?thing")

      (Beat "show-door" "show-door" sheet
       "You lift the picture from the tray and stand it on the little stage. The red door faces Ned and Jem; the king looks as if he is about to knock. Jem gives the bell a tiny sound: ‘Clink.’ Ned tries it in a deep voice. ‘CLANK.’ Jem nearly tips the tray again, but catches it in time."
       "You stood the picture with its new door on the stage."
       :after #("draw-door") :reveal #(#(sheet stage))
       :pattern "stand ?thing on the stage")

      (Beat "door-end" "door-end" ned.id
       "You hand the pencil back. Ned finishes in his low voice: ‘The king opened the door and found the baker at tea. She was wearing his trousers on her head.’ Jem asks why. ‘She thought they were a very unusual hat,’ Ned says. ‘The king asked for them back. She asked for her hat back first.’"
       "Ned took back his pencil and finished the door ending."
       :after #("show-door") :carry #(pencil.id)
       :reveal #(#(pencil.id ned.id))
       :pattern "return the pencil to ?thing")

      (Beat "choose-boat" "choose-boat" jem.id
       "You choose the boat. Jem makes a small wave with one hand, then stops before touching the tray. ‘A great crossing,’ they say. Ned looks at the sheet. ‘You can fold the picture itself. The king might have to sit on his own hat, but I don't think he'll mind.’ Nothing has been folded yet."
       "You chose to make a boat; nothing has moved yet."
       :after #("compare-endings") :group "king-ending"
       :pattern "choose a boat with ?thing")

      (Beat "fold-boat" "fold-boat" sheet
       "You bring the corners of the sheet together, press a firm crease, and open the middle into a small boat. The king's hat peeps over one folded edge. Jem holds the tray level while you finish. Ned turns his head to find the king's one boot in the folds. ‘He's packed very lightly,’ he says."
       "You folded the sheet into a boat on the tray."
       :after #("choose-boat") :pattern "fold ?thing into a boat")

      (Beat "launch-boat" "launch-boat" sheet
       "You lift the folded boat from the tray and set it on the blue cloth. It stands with its points clear of the cloth, though the little king has turned partly out of sight. Jem bends to look. ‘He's sitting down at last.’ Ned finds the king's hat at the edge and taps the air beside it."
       "You set the paper boat on the blue cloth."
       :after #("fold-boat") :reveal #(#(sheet river))
       :pattern "sail ?thing across the cloth")

      (Beat "boat-sound" "boat-sound" jem.id
       "Jem makes a soft sound of water, then a much louder one. ‘That was a very small wave followed by a very large duck.’ Ned considers it. ‘The duck wants tea too.’ Jem makes a third sound, somewhere between a duck call and a cough. The boat stays on the cloth while they try not to laugh."
       "Jem gave the crossing a duck and a splash."
       :after #("launch-boat") :pattern "make waves with ?thing")

      (Beat "boat-end" "boat-end" ned.id
       "Ned points beyond the blue cloth. ‘On the far bank the king found his trousers. A duck had been using them as a blanket.’ Jem makes a duck call, as if bothered. ‘He said thank you to the duck, put them on and went to tea. He forgot his other boot, but the duck said it made an excellent cup.’"
       "Ned finished the boat ending with the trousers found."
       :after #("boat-sound") :pattern "finish the crossing with ?thing")

      (Beat "king-voice" "king-voice" jem.id
       "Jem says they first imagined the king speaking in a very great voice. ‘Then Ned gave him one boot, and I changed my mind. I think he sounds like someone trying not to wake a duck.’ They try a careful whisper: ‘Sorry, have you seen my trousers?’ Ned's quick smile comes back."
       "Jem offered a voice for the king."
       :after #("catch-joke") :pattern "ask ?thing for the kings voice")

      (Beat "tale-origin" "tale-origin" ned.id
       "Ned says the first part came to him when he was looking for a boot of his own. ‘Mine was under the chair. I thought a king ought to have a harder time of it.’ He gives Jem a sideways look. ‘And I thought he ought to have someone to laugh at him, too.’"
       "Ned explained where the story began."
       :after #("begin-tale") :pattern "ask ?thing how the tale began")

      (Beat "tray-memory" "tray-memory" jem.id
       "Jem holds a hand at an angle to show how they tipped the tray earlier. ‘I thought the edge would stop the paper. I hadn't noticed which way it was sliding.’ They flatten their hand again. ‘Next time I'll make the hill in the story, not under the story.’ Ned says that sounds much easier on the king."
       "Jem explained their mistake with the tray."
       :after #("tip-tray") :pattern "ask ?thing about the hill")

      (Beat "pencil-memory" "pencil-memory" ned.id
       "Ned says that when he brought his pencil out, he wanted to have it ready in case the story needed a picture. ‘It's a writing pencil, but it can make a door well enough.’ Jem asks whether a pencil can make tea. ‘Only a picture of it,’ Ned says. ‘And that would be very little use to the king.’"
       "Ned explained why he brought his pencil."
       :after #("fetch-pencil") :pattern "ask ?thing why he brought the pencil"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ned.id street.id jem.id street.id}
    :props {pencil.id home.id
            sheet tray
            tray street.id
            ground street.id
            stage street.id
            river street.id}
    :local {sheet (Entity "feature" "the story sheet" #("sheet" "picture")
                    "A sheet of paper with Ned's little king and river on it.")
            tray (Entity "feature" "the story tray" #("tray")
                   "A small tray with a raised edge.")
            ground (Entity "feature" "the clear paving" #("paving")
                     "A clear patch of paving beside the curb.")
            stage (Entity "feature" "the little stage" #("stage")
                    "A little support where a sheet can stand.")
            river (Entity "feature" "the blue cloth" #("cloth")
                    "A blue cloth spread flat beside the tray.")}
    :details {pencil.id "Ned's pencil is red and made of wood. Its face is plain."
              street.id "The paved walk bends past Ned's home. A tray and a little stage stand beside the path."}
    :aliases {ned.id #("ned") jem.id #("jem") pencil.id #("pencil")}
    :fixtures [sheet tray ground stage river]
    :open-holders {tray "on" ground "on" stage "on" river "on"}
    :answers {"where is neds pencil" pencil-place
              "where is the story sheet" sheet-place
              "what happened to the sheet" sheet-history
              "what ending is taking shape" ending-state
              "what did jem see" jem-memory
              "what did ned do with the pencil" pencil-history}
    :village v))

(setv common
  #("ask jem about the king"
    "ask ned for the tale"
    "where is the story sheet"
    "watch jem test the tray"
    "where is the story sheet"
    "lift the story sheet clear"
    "where is the story sheet"
    "ask ned to continue"
    "where is neds pencil"
    "ask ned to fetch his pencil"
    "where is neds pencil"
    "compare endings with jem"))

(setv door-route
  #("choose a door with ned"
    "where is neds pencil"
    "ask ned to lend the pencil"
    "where is neds pencil"
    "what happened to the sheet"
    "draw a door on the story sheet"
    "what happened to the sheet"
    "where is the story sheet"
    "stand the story sheet on the stage"
    "where is the story sheet"
    "where is neds pencil"
    "return the pencil to ned"
    "where is neds pencil"))

(setv boat-route
  #("choose a boat with jem"
    "what happened to the sheet"
    "fold the story sheet into a boat"
    "what happened to the sheet"
    "where is the story sheet"
    "sail the story sheet across the cloth"
    "where is the story sheet"
    "make waves with jem"
    "finish the crossing with ned"))

(setv walkthroughs
  {"door-end" (+ common door-route)
   "boat-end" (+ common boat-route)})

(setv optional-walkthroughs
  {"door-end"
   (+ common
      #("ask jem for the kings voice"
        "ask ned how the tale began"
        "ask jem about the hill"
        "ask ned why he brought the pencil"
        "what did jem see"
        "what did ned do with the pencil")
      door-route)})
