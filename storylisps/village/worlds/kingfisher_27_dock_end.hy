"A strip of paper gives the Fay family a very large measurement."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      vik (v.fact "vik-crow")
      stall (v.fact "dock-tea-stall"))

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") road.id))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (= (get vik.fields "pronouns") "he")))
(assert (and (in zora.id (vik.targets "neighbor"))
             (stall.allowed? "manage" vik.id)))

(setv entry-room road.id
      anchor-facts #("kingfisher-27-dock-end" "dock-end" "zora-fay"
                     "eli-fay" "vik-crow" "dock-tea-stall")
      board "fay-measure-board"
      ruler "fay-measure-ruler"
      paper "fay-measure-paper"
      wrong-mark "fay-measure-forty-mark"
      boat-mark "fay-measure-boat-mark"
      route-mark "fay-measure-route-mark"
      dot "fay-measure-dot")

(defn paper-place [w]
  (at-item w paper))

(defn paper-shape [w]
  (cond
    (in "fold-boat" w.story)
    "The strip has been folded into a little paper boat."
    (in "mark-tab" w.story)
    "The strip is flat, with a dark tab marked at one end."
    True
    "The strip is still flat and has no tab or boat fold."))

(defn reading [w]
  (cond
    (in "check-zero" w.story)
    "The first reading was forty centimetres. Starting at twenty and ending at forty gives a length of twenty centimetres."
    (in "repeat-reading" w.story)
    "The same start and end gave forty again. Eli has marked that reading on the board, but nobody has checked the start yet."
    (in "read-ruler" w.story)
    "Eli read forty at the far end. They haven't repeated the measurement yet."
    True
    "Eli has called out forty centimetres, but the strip has not yet been laid out for another reading."))

(defn choice [w]
  (cond
    (in "boat-end" w.story) "Eli chose the boat, and the visitor gave it to him."
    (in "tab-end" w.story) "Zora chose the route tab, and the visitor gave it to her."
    (in "choose-boat" w.story) "Eli's boat was chosen; the choice itself did not move the paper."
    (in "choose-tab" w.story) "Zora's route tab was chosen; the choice itself did not move the paper."
    True "Nobody has chosen what to make from the strip."))

(defn board-state [w]
  (cond
    (in "test-boat" w.story)
    "A chalk forty and a little boat drawing are visible on Vik's board."
    (in "test-tab" w.story)
    "A chalk forty and a dark tab drawing are visible on Vik's board."
    (in "repeat-reading" w.story)
    "Eli's chalk forty is visible on Vik's board."
    True
    "Vik's board has no forty, boat, or tab drawing on it yet."))

(defn wishes [w]
  (cond
    (in "boat-end" w.story)
    "Eli wanted a boat and now has the folded strip. Zora wanted a tab for her route pad."
    (in "tab-end" w.story)
    "Zora wanted a tab for her route pad and now has the marked strip. Eli wanted a boat."
    True
    "Eli wants a paper boat. Zora wants a tab she can find in her route pad. They have one strip between them."))

(setv story-type
  (connected-story
    "Eli's Forty Centimetre Boat"
    road.id
    "‘Forty centimetres!’ Eli calls from the paved edge of Dock End. He holds his hands apart, then looks at the much shorter paper strip in Zora's hand. Vik has stopped beside his board, a long ruler balanced across it. Zora laughs softly. ‘That strip was twenty at home. Has it grown on the way out?’ Eli wants to find out before anyone folds it."
    "Repeat the surprising measurement, find the mistake, and make something from the strip for Eli or Zora."
    {"boat-end" #("paper-boat" "Eli has the little boat. Its chalk picture remains on Vik's board.")
     "tab-end" #("route-tab" "Zora has the marked tab. Its chalk picture remains on Vik's board.")}
    #(
      (Beat "notice" "notice-surprise" zora.id
        "Zora holds the strip beside her hand. ‘I cut it to twenty centimetres for my route pad,’ she says. Eli puts his hands apart again. ‘But the ruler said forty. I saw the four and the zero.’ Vik looks from the strip to his long ruler. ‘Let's make it say that again before we call it a growing strip.’"
        "Zora and Eli want to repeat the surprising reading."
        :pattern "notice the surprise with ?thing")

      (Beat "spread" "spread-paper" zora.id
        "Zora lays the strip on Vik's board, where all three of you can see it. The paper makes a dry little sound against the wood. She sets one end beside the twenty on the ruler; the other end reaches the forty. ‘There,’ says Eli. ‘That's how it was.’ Zora keeps her fingers clear so you can see both ends."
        "Zora placed the strip on the board."
        :after #("notice")
        :reveal #(#(paper board))
        :pattern "spread the paper with ?thing")

      (Beat "read-ruler" "read-ruler" eli.id
        "You follow the strip to the far end of the ruler. Eli leans close. ‘Forty! I didn't make that up.’ The number is forty, and the strip ends beside it. Vik sets a finger next to the number without covering it. ‘That's where it ends,’ he says. ‘Let's see whether the same start gives us the same answer.’"
        "Eli read forty at the far end of the strip."
        :after #("spread")
        :pattern "read the ruler with ?thing")

      (Beat "repeat-reading" "repeat-reading" eli.id
        "You line up the strip as before, with its near end at twenty. Eli reads the far end again: ‘Forty!’ He writes a large chalk 40 on the board, well away from the paper. ‘Twice,’ he says, pleased. Vik smiles but keeps one finger beside the start. ‘Same hands, same numbers. Now let's look at both ends.’"
        "Eli repeated the reading and wrote forty on the board."
        :after #("read-ruler")
        :reveal #(#(wrong-mark board))
        :pattern "repeat the reading with ?thing")

      (Beat "check-zero" "check-zero" zora.id
        "Zora points to the near end. ‘We started at twenty, not zero.’ Together you count from twenty to forty: twenty centimetres. Eli looks at the chalk number, then at the strip. ‘I counted the bit of ruler before the paper, too.’ Zora nods. ‘I set it there for you. We both looked at the far end first.’"
        "They found that the strip is twenty centimetres long, not forty."
        :after #("repeat-reading")
        :pattern "check the starting number with ?thing")

      (Beat "compare" "compare-lengths" vik.id
        "Vik points to the distance from zero to twenty on the ruler, then to the strip between twenty and forty. They are the same length. ‘A forty centimetre strip would reach from one end of this ruler to the other,’ he says. Eli stretches his hands to match the whole ruler. ‘Oh. That would be a very big boat.’"
        "Vik compared the strip with the whole ruler."
        :after #("check-zero")
        :pattern "compare the lengths with ?thing")

      (Beat "consider" "consider-paper" eli.id
        "Eli wants to fold the strip into a boat with a sharp little bow. Zora would like to mark one end and use it as a tab in her route pad. ‘I can make another tab later,’ she says, ‘but this is the strip I brought.’ Vik offers his chalk for a picture on the board. He waits while you and the Fay family decide."
        "Eli wants a boat; Zora wants a route tab."
        :after #("compare")
        :pattern "consider the paper with ?thing")

      (Beat "choose-boat" "choose-boat" eli.id
        "‘A boat, please,’ Eli says. You agree to make one for him. Zora gives the strip another look and smiles. ‘I can find another piece for my pad. Make the bow pointed enough for Eli to tell which end is which.’ The strip remains flat on the board. Eli holds his hands ready, but nobody has lifted it yet."
        "The boat was chosen; the strip is still on the board."
        :after #("consider") :group "paper-choice"
        :pattern "choose a boat with ?thing")

      (Beat "lift-boat-paper" "lift-boat-paper" eli.id
        "Zora offers you the strip, and you lift it from the board to carry it. Eli watches the ends rather than reaching across you. ‘Can it have a little place in the middle?’ he asks. The chalk 40 is left on the board beside the ruler. The paper is still flat in your hand; the boat needs to be made."
        "The visitor lifted the strip for Eli's boat."
        :after #("choose-boat")
        :reveal #(#(paper "pack"))
        :pattern "lift the boat paper with ?thing")

      (Beat "fold-boat" "fold-boat" eli.id
        "With Eli pointing out the middle, you fold the strip into a small boat. The paper creases under your thumbs; the two ends come up to make a bow and a stern. Eli gives a low, pleased laugh. ‘It looks much faster than forty centimetres.’ You keep hold of it while he looks at the little open space inside."
        "The visitor folded the carried strip into a boat."
        :after #("lift-boat-paper") :carry #(paper)
        :pattern "fold the boat with ?thing")

      (Beat "test-boat" "test-boat" vik.id
        "You open the middle a little wider and balance the boat in your palm. It stays open when you lift a finger. Vik draws a small chalk boat beside the 40 on his board. ‘Now the number has company,’ he says. Eli studies the drawing and points to the paper bow. ‘That end goes first.’ You still hold the boat."
        "The boat stays open; Vik drew it on the board."
        :after #("fold-boat") :carry #(paper)
        :reveal #(#(boat-mark board))
        :pattern "balance the boat with ?thing")

      (Beat "boat-end" "give-boat" eli.id
        "You offer the boat to Eli, and he takes it carefully by the sides. He holds it in front of him, bow first, and walks a few steps along the paving. ‘It can go to the end of the ruler and back,’ he says. Zora watches him and smiles. The chalk boat and the large 40 remain on Vik's board."
        "The visitor gave the folded boat to Eli."
        :after #("test-boat") :carry #(paper)
        :reveal #(#(paper eli.id))
        :pattern "give the boat to ?thing")

      (Beat "choose-tab" "choose-tab" zora.id
        "Zora chooses the tab for her route pad, and you agree to make it. Eli gives the strip a long look. ‘Could we draw the boat instead?’ Vik raises his chalk. ‘There's room on the board for a picture another day.’ The strip remains flat beside the ruler; choosing a tab has not moved or marked it."
        "The route tab was chosen; the strip is still on the board."
        :after #("consider") :group "paper-choice"
        :pattern "choose a route tab with ?thing")

      (Beat "lift-tab-paper" "lift-tab-paper" zora.id
        "Zora offers you the strip, and you lift it from the board to carry it. She shows you with a finger how much of one end she wants to see above the pages of her pad. Eli looks at the empty place beside the ruler. ‘Leave the forty there,’ he says. ‘I want to remember where I started.’"
        "The visitor lifted the strip for Zora's tab."
        :after #("choose-tab")
        :reveal #(#(paper "pack"))
        :pattern "lift the tab paper with ?thing")

      (Beat "mark-tab" "mark-route-tab" zora.id
        "You use Vik's chalk to darken one end of the strip. Zora watches the mark grow under your hand. ‘A little wider, please. I want to see it when the pages are together.’ You add a few short strokes. The rest of the paper stays flat and pale. Eli touches the chalk dust on his own finger and makes a tiny face."
        "The visitor marked one end of the carried strip."
        :after #("lift-tab-paper") :carry #(paper)
        :pattern "mark the tab with ?thing")

      (Beat "test-tab" "test-route-tab" vik.id
        "You hold the strip against the closed edge of Zora's pad without putting it inside. The dark end shows beyond the pages. ‘I can find that,’ she says. Vik draws a short dark tab beside the 40 on his board. Eli points at the drawing. ‘That end sticks out.’ You keep the marked strip until Zora is ready to take it."
        "The marked end showed beyond the pad; Vik drew it on the board."
        :after #("mark-tab") :carry #(paper)
        :reveal #(#(route-mark board))
        :pattern "test the tab with ?thing")

      (Beat "tab-end" "give-route-tab" zora.id
        "You offer Zora the strip, and she takes it by the pale end. She holds it beside her route pad with the dark tab showing above the pages. ‘That'll be easy to find,’ she says. Eli points once more to the chalk 40 and then to Vik's little tab drawing. Zora lets him show her where the first reading began."
        "The visitor gave the marked strip to Zora."
        :after #("test-tab") :carry #(paper)
        :reveal #(#(paper zora.id))
        :pattern "give the tab to ?thing")

      (Beat "eli-memory" "hear-eli-memory" eli.id
        "‘I saw the four and the zero at the end,’ Eli says. He points to the chalk number he wrote when you repeated the measurement. ‘I didn't look at the number under the other end first.’ He holds his hands twenty centimetres apart, then makes them much wider. ‘The big one is what I thought I had.’"
        "Eli described the reading he saw earlier."
        :after #("repeat-reading")
        :pattern "hear the first reading from ?thing")

      (Beat "zora-pad" "hear-zora-pad" zora.id
        "Zora opens her route pad just enough to show a line of writing. ‘I want to find a page quickly, not keep turning pages while I'm trying to read,’ she says. She closes it again with a soft tap. ‘A dark end on a strip would do. Eli's boat would use the same paper, though, so we can't make both from it.’"
        "Zora explained what she wants from a tab."
        :after #("consider")
        :pattern "hear about the pad from ?thing")

      (Beat "vik-ruler" "hear-vik-ruler" vik.id
        "Vik runs a finger along the ruler without shifting it. ‘The number at an end tells you where that end is,’ he says. ‘For a length, you need the distance between the two ends.’ He taps twenty, then forty. ‘If we start at zero, the far number happens to give us the length. Starting somewhere else shows the difference.’"
        "Vik explained why the starting number matters."
        :after #("check-zero")
        :pattern "hear about the ruler from ?thing")

      (Beat "chalk-dot" "make-chalk-dot" vik.id
        "Vik offers you his chalk. You make a small dot at the zero end of the ruler on his board, away from the large 40. ‘A place to start next time,’ Eli says. Vik tilts his head. ‘Or a place to check before we start somewhere else.’ The dot stays on the board when you return the chalk to him."
        "The visitor marked zero with a chalk dot."
        :after #("check-zero")
        :reveal #(#(dot board))
        :pattern "mark the zero with ?thing")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zora.id road.id eli.id road.id vik.id road.id}
    :props {board road.id ruler board paper zora.id
            wrong-mark None boat-mark None route-mark None dot None}
    :local {
      board (Entity "feature" "Vik's board" #("board")
              "A small wooden board Vik has set beside the paved street.")
      ruler (Entity "feature" "the long ruler" #("ruler")
              "A ruler marked from zero to forty centimetres.")
      paper (Entity "item" "the paper strip" #("strip" "paper")
              "A single strip of paper, first cut to twenty centimetres.")
      wrong-mark (Entity "feature" "the chalk forty" #("forty")
                   "Eli's large chalk 40 marks the reading he repeated.")
      boat-mark (Entity "feature" "the chalk boat" #("boat drawing")
                  "Vik's little chalk drawing of a boat.")
      route-mark (Entity "feature" "the chalk tab" #("tab drawing")
                   "Vik's chalk drawing of a dark tab.")
      dot (Entity "feature" "the zero dot" #("dot")
            "A small chalk dot at the zero end of the ruler.")}
    :fixtures [board ruler paper wrong-mark boat-mark route-mark dot]
    :open-holders {board "on"}
    :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik")}
    :answers {
      "where is the paper" paper-place
      "what shape is the paper" paper-shape
      "what did eli read" reading
      "what was chosen" choice
      "what is on the board" board-state
      "what do they want" wishes}
    :village v))

(setv common
  #("notice the surprise with zora"
    "spread the paper with zora"
    "read the ruler with eli"
    "repeat the reading with eli"
    "check the starting number with zora"
    "compare the lengths with vik"
    "consider the paper with eli"))

(setv walkthroughs
  {"boat-end"
   (+ common #("choose a boat with eli"
               "lift the boat paper with eli"
               "fold the boat with eli"
               "balance the boat with vik"
               "give the boat to eli"))
   "tab-end"
   (+ common #("choose a route tab with zora"
               "lift the tab paper with zora"
               "mark the tab with zora"
               "test the tab with vik"
               "give the tab to zora"))})

(setv optional-walkthroughs
  {"boat-end"
   (+ common #("hear the first reading from eli"
               "hear about the pad from zora"
               "hear about the ruler from vik"
               "mark the zero with vik"
               "choose a boat with eli"
               "lift the boat paper with eli"
               "fold the boat with eli"
               "balance the boat with vik"
               "give the boat to eli"))
   "tab-end"
   (+ common #("hear the first reading from eli"
               "hear about the pad from zora"
               "hear about the ruler from vik"
               "mark the zero with vik"
               "choose a route tab with zora"
               "lift the tab paper with zora"
               "mark the tab with zora"
               "test the tab with vik"
               "give the tab to zora"))})
