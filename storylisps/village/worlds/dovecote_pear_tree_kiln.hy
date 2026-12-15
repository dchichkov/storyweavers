"A board makes two journeys between Church Spinney and Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      kiln (v.fact "pear-tree-kiln")
      street (v.fact "church-spinney")
      road (v.fact "dove-street")
      tari (v.fact "tari-okoro")
      hamid (v.fact "hamid-reed"))

(assert (and (= (get kiln.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (in hamid.id (kiln.targets "stewards")))
(assert (in kiln.id (tari.targets "works-at")))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get hamid.fields "pronouns") "he")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("pear-tree-kiln" "church-spinney" "dove-street" "tari-okoro" "hamid-reed")
      board "kiln-turn-board"
      stand "kiln-turn-stand"
      mat "kiln-turn-mat"
      patch "kiln-turn-patch"
      card "kiln-turn-card"
      sheet "kiln-turn-sheet"
      far-rest "kiln-turn-rest"
      paper "kiln-turn-paper")

(defn board-place [w]
  (at-item w board))

(defn card-place [w]
  (at-item w card))

(defn tari-work [w]
  (if (or (in "near-lay" w.story) (in "near-set-last" w.story))
    (+ "Tari pressed her pattern flat on the board. " (at-item w sheet))
    "Tari hasn't pressed her pattern on the board yet."))

(defn hamid-work [w]
  (if (or (in "far-set" w.story) (in "far-set-first" w.story))
    (+ "Hamid marked his paper on the board. " (at-item w paper))
    "Hamid hasn't marked his paper on the board yet."))

(defn promise-state [w]
  (cond
    (and (in "near-lay" w.story) (in "far-set" w.story))
      "You gave Tari her turn first and Hamid his turn afterward."
    (and (in "far-set-first" w.story) (in "near-set-last" w.story))
      "You gave Hamid his turn first and Tari her turn afterward."
    (in "near-choice" w.story)
      "You chose Tari's turn first; Hamid still needs his turn afterward."
    (in "far-choice" w.story)
      "You chose Hamid's turn first; Tari still needs her turn afterward."
    (in "ask-hamid" w.story)
      "You promised each of them a turn. You haven't chosen the order."
    (in "ask-tari" w.story)
      "Tari has asked for a turn. You haven't yet heard Hamid's request."
    True
      "You haven't heard either request yet."))

(setv story-type
  (connected-story
    "The Board at the Bend"
    street.id
    "A small card slides toward the edge of a long board outside Pear Tree Kiln. Tari catches the board before the card falls. ‘Wait,’ she says. ‘I thought I could reach both ends from here.’ Down Dove Street, Hamid is waiting for the same board. The bend puts him out of sight."
    "Keep your promise to give Tari and Hamid each a turn with the board."
    {"far-end" #("board-at-dove-street" "Hamid's marked paper rests on the board at Dove Street.")
     "near-end" #("board-at-church-spinney" "Tari's pattern rests on the board at Church Spinney.")}
    #(
      (Beat "ask-tari" "hear-tari" tari.id
        "Tari steadies the long board on a low stand. ‘I've a paper pattern that keeps curling up. I need a flat place to press it for a moment.’ She points along the bend. ‘Hamid needs this board too. Would you ask him what he needs, and make sure we both get a turn?’ You promise to ask."
        "Tari asked for a turn and for Hamid to have one too."
        :pattern "ask ?thing about the board")
      (Beat "slip-card" "test-reach" tari.id
        "Tari tries to push the board a little farther along the stand. ‘I can reach,’ she says, stretching one arm. The sample card moves with the wood, tips over the end and falls onto the paving with a dry clap. She stops the board. ‘Oh. I was watching my hand, not the other end.’"
        "Tari's push sent the sample card onto the paving."
        :after #("ask-tari")
        :reveal #(#(card patch))
        :pattern "watch ?thing test the reach")
      (Beat "recover-card" "rescue-card" tari.id
        "You lift the sample card from the paving and set it beside the board on the stand. Its corner is bent, but the little patch of blue on it is clear. Tari touches the corner with a finger. ‘That's better off the board while we move it. I don't want to lose my sample.’"
        "The sample card is on the stand, clear of the board."
        :after #("slip-card")
        :reveal #(#(card stand))
        :pattern "rescue the card with ?thing")
      (Beat "ask-hamid" "hear-hamid" hamid.id
        "At the other end of the bend, Hamid holds a folded piece of paper. ‘I need to mark a straight edge on this,’ he says softly. ‘The board would do. I can wait a little, but I can't reach it from here.’ You promise him a turn as well. He points out a low rest beside him."
        "Hamid asked for a turn to mark his paper."
        :after #("recover-card")
        :pattern "ask ?thing about his paper")
      (Beat "plan" "plan-turns" tari.id
        "You tell Tari what Hamid needs. She looks from the board to the bend. ‘We can't both use it at once, and calling round the corner won't move it.’ She shows you a clear mat near her. You can give her the first turn, or carry the board to Hamid first and bring it back."
        "Both turns need the one board; the order is still open."
        :after #("ask-hamid")
        :pattern "plan the two turns with ?thing")

      (Beat "near-choice" "choose-tari-first" tari.id
        "‘Let me go first,’ Tari says when you suggest it. ‘I'll press the pattern, then you can take the board to Hamid.’ She holds the rolled paper against her coat. The board is still on the stand; choosing an order hasn't shifted it. She points to the mat and waits for you to help."
        "Tari will use the board before Hamid."
        :after #("plan") :group "turn-order"
        :pattern "choose the first turn for ?thing")
      (Beat "near-lay" "lay-for-tari" tari.id
        "Together you lift the board from the stand and lay it on the mat. Tari unrolls her pattern on the wood, smooths the curling corners and presses them with her palms. ‘There. Now I can see the whole shape.’ The sample card stays on the stand, well away from the moving board."
        "The board and Tari's pattern are on the mat."
        :after #("near-choice")
        :reveal #(#(board mat) #(sheet board))
        :pattern "lay the board for ?thing")
      (Beat "near-lift" "carry-after-tari" tari.id
        "Tari lifts her flattened pattern and holds it against her coat. You raise the board from the mat and turn it lengthwise for the bend. ‘Tell Hamid it has a clear side,’ she says. The sample card remains beside the empty stand. With both hands on the board, you start toward Dove Street."
        "You carry the board after Tari's turn."
        :after #("near-lay")
        :reveal #(#(sheet tari.id) #(board "pack"))
        :pattern "carry the board after ?thing")
      (Beat "far-set" "set-for-hamid" hamid.id
        "Hamid steps aside as you lower the board onto the rest. He unfolds his paper on it, draws a straight line and checks the edge against the wood. ‘That's what I needed,’ he says, with a quick smile. His paper stays on the board while he looks at the line in the soft light."
        "Hamid marked his paper on the board at Dove Street."
        :after #("near-lift") :carry #(board)
        :reveal #(#(board far-rest) #(paper board))
        :pattern "set the board for ?thing")
      (Beat "far-end" "finish-with-hamid" hamid.id
        "Hamid runs a finger just above the line. ‘Tari had her turn, then I had mine. Thank you for bringing it round.’ He leaves his paper on the board for another look. From here the bend hides the kiln and Tari's mat, but the board and his new line are plain to see."
        "Both turns are complete; the board remains with Hamid's paper."
        :after #("far-set")
        :pattern "finish the turn with ?thing")

      (Beat "far-choice" "choose-hamid-first" tari.id
        "‘Hamid can go first,’ Tari says when you suggest it. ‘My pattern can stay rolled a little longer.’ She holds the paper against her coat and looks toward the bend. The board is still on the stand. She waits while you make room to lift it without catching the sample card."
        "Hamid will use the board before Tari."
        :after #("plan") :group "turn-order"
        :pattern "choose the later turn for ?thing")
      (Beat "far-lift" "carry-to-hamid" tari.id
        "You lift the board from the stand and turn it lengthwise. Tari keeps her hands on the stand until the far end is clear of the sample card. ‘I'll wait here with the pattern,’ she says. You carry the board toward the bend; the card stays beside the now empty place on the stand."
        "You carry the board toward Hamid."
        :after #("far-choice")
        :reveal #(#(board "pack"))
        :pattern "carry the board from ?thing")
      (Beat "far-set-first" "mark-with-hamid" hamid.id
        "You lower the board onto the rest beside Hamid. He unfolds his paper on the wood and draws a straight line along the edge. ‘Good,’ he says, bending close to check it. ‘I was trying to hold the paper against my knee, and the edge kept moving.’ The marked paper lies on the board."
        "Hamid marked his paper before Tari's turn."
        :after #("far-lift") :carry #(board)
        :reveal #(#(board far-rest) #(paper board))
        :pattern "mark the paper with ?thing")
      (Beat "far-lift-again" "return-from-hamid" hamid.id
        "Hamid picks up his marked paper and holds it by the dry edge. You lift the board from the rest. ‘Tari's still waiting,’ he says. ‘Give her my thanks for letting me go first.’ He steps back as you turn the board lengthwise again, leaving the low rest empty behind you."
        "Hamid holds his paper and you carry the board back."
        :after #("far-set-first")
        :reveal #(#(paper hamid.id) #(board "pack"))
        :pattern "carry the board back from ?thing")
      (Beat "near-set-last" "finish-tari-work" tari.id
        "Tari comes to meet the end of the board. Together you lower it onto the mat, and she spreads her pattern on the wood. Her palms run from the middle to the curling corners. ‘I can see it all now,’ she says. The pattern stays open on the board; the sample card is on the stand."
        "Tari pressed her pattern after Hamid's turn."
        :after #("far-lift-again") :carry #(board)
        :reveal #(#(board mat) #(sheet board))
        :pattern "spread the pattern with ?thing")
      (Beat "near-end" "finish-with-tari" tari.id
        "Tari follows the edge of her pattern with one finger. ‘Hamid got his line, and I got my flat place. I'll leave this open a moment.’ Beyond the bend, Hamid has his paper and the rest is empty. Here, the pattern lies in full view on the board beside the kiln."
        "Both turns are complete; the board remains under Tari's pattern."
        :after #("near-set-last")
        :pattern "finish the pattern with ?thing")

      (Beat "witness" "hear-witness" tari.id
        "‘I thought the board was short enough for me to watch both ends,’ Tari says of her first attempt. ‘Then I heard the card hit the paving.’ She smiles at the memory, though she rubs the back of her hand. ‘I was glad you saw where it went. That blue patch is my sample.’"
        "Tari described the earlier fall of the sample card."
        :after #("slip-card")
        :pattern "ask ?thing what she saw")
      (Beat "bend-talk" "hear-bend" tari.id
        "Tari looks along the paving. ‘From this stand I can't see Hamid round the bend. I thought I could just push the board along until he could reach it, but that card showed me how much I was missing.’ She holds her hands apart. ‘Turn the board lengthwise when you carry it. It's longer than it looks.’"
        "Tari explained why the board needs carrying round the bend."
        :after #("plan")
        :pattern "ask ?thing about the bend")
    )
    :rooms [street.id road.id kiln.id]
    :closed [kiln.id]
    :cast {tari.id street.id hamid.id road.id}
    :props {board stand stand street.id mat street.id patch street.id
            card board sheet tari.id far-rest road.id paper hamid.id}
    :local {
      board (Entity "item" "the long board" #("board")
        "A long, flat wooden board with a clear side.")
      stand (Entity "feature" "the low stand" #("stand")
        "A low stand beside the kiln.")
      mat (Entity "feature" "the clear mat" #("mat")
        "A clear mat beside the public path.")
      patch (Entity "feature" "the paving patch" #("patch")
        "A patch of paving beside the stand.")
      card (Entity "feature" "the sample card" #("card")
        "A small card with a blue patch on it.")
      sheet (Entity "feature" "Tari's pattern" #("pattern")
        "A paper pattern with curling corners.")
      far-rest (Entity "feature" "the low rest" #("rest")
        "A low wooden rest beside Dove Street.")
      paper (Entity "feature" "Hamid's paper" #("paper")
        "A piece of paper for Hamid's straight line.")}
    :details {kiln.id "The brick kiln has a tile roof, low eaves and a wide window. Its wooden door is shut."
              street.id "Paving rises around a bend by the brick kiln."
              road.id "Dove Street meets Church Spinney beyond the bend."}
    :aliases {tari.id #("tari") hamid.id #("hamid")}
    :fixtures [board stand mat patch card sheet far-rest paper]
    :open-holders {stand "on" mat "on" patch "on" far-rest "on" board "on"}
    :answers {"what is the boards position" board-place
              "what is the sample cards position" card-place
              "what has tari done" tari-work
              "what has hamid done" hamid-work
              "what was promised" promise-state}
    :village v))

(setv opening-commands
  #("ask tari about the board"
    "what is the sample cards position"
    "watch tari test the reach"
    "what is the sample cards position"
    "rescue the card with tari"
    "what is the sample cards position")
  common
  (+ opening-commands
     #("go to dove street"
       "ask hamid about his paper"
       "go to church spinney"
       "plan the two turns with tari"
       "what is the boards position"))
  tari-first
  #("choose the first turn for tari"
    "what is the boards position"
    "lay the board for tari"
    "what is the boards position"
    "carry the board after tari"
    "what is the boards position"
    "go to dove street"
    "set the board for hamid"
    "what is the boards position"
    "finish the turn with hamid")
  hamid-first
  #("choose the later turn for tari"
    "what is the boards position"
    "carry the board from tari"
    "what is the boards position"
    "go to dove street"
    "mark the paper with hamid"
    "what is the boards position"
    "carry the board back from hamid"
    "what is the boards position"
    "go to church spinney"
    "spread the pattern with tari"
    "what is the boards position"
    "finish the pattern with tari"))

(setv walkthroughs
  {"far-end" (+ common tari-first)
   "near-end" (+ common hamid-first)})

(setv optional-walkthroughs
  {"far-end"
    (+ opening-commands
       #("ask tari what she saw"
         "go to dove street"
         "ask hamid about his paper"
         "go to church spinney"
         "plan the two turns with tari"
         "ask tari about the bend"
         "what is the boards position")
       tari-first)
   "near-end"
    (+ opening-commands
       #("ask tari what she saw"
         "go to dove street"
         "ask hamid about his paper"
         "go to church spinney"
         "plan the two turns with tari"
         "ask tari about the bend"
         "what is the boards position")
       hamid-first)})
