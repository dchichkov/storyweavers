"Two endings on Pond Walk, and one small blue way to choose."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "copper-key-box-cutting-desk-location-marker")
      box (v.fact "copper-key-box")
      desk (v.fact "copper-key-box-cutting-desk")
      road (v.fact "pond-walk")
      zaki (v.fact "zaki-ames")
      mika (v.fact "mika-north")
      zaki-pronouns (get zaki.fields "pronouns")
      mika-pronouns (get mika.fields "pronouns")
      box-access (get box.fields "access")
      desk-access (get desk.fields "access")
      road-access (road.attribute "access"))

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")))
(assert (and (= (marker.one "owner") box.id)
             (= (marker.one "kept-at") desk.id)))
(assert (and (marker.allowed? "shift" zaki.id)
             (marker.allowed? "lend" zaki.id)))
(assert (and (= box-access "staff") (= desk-access "staff")
             (= road-access "open")))
(assert (and (= zaki-pronouns "he") (= mika-pronouns "they")
             (in mika.id (zaki.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("copper-key-box-cutting-desk-location-marker"
                     "copper-key-box" "copper-key-box-cutting-desk"
                     "pond-walk" "zaki-ames" "mika-north")
      board "ending-board"
      start-place "ending-start-place"
      measure-place "ending-measure-place"
      word-place "ending-word-place"
      first-card "ending-first-card"
      measure-paper "ending-measure-paper"
      word-strips "ending-word-strips")

(defn marker-place [w]
  (at-item w marker.id))

(defn card-place [w]
  (at-item w first-card))

(defn ending-place [w]
  (cond
    (in "sort-words" w.story)
      (+ (at-item w word-strips) " " (at-item w measure-paper))
    (in "measure-paper" w.story)
      (+ (at-item w measure-paper) " " (at-item w word-strips))
    True
      "Zaki has the paper for his ending. Mika has the strips for theirs."))

(defn choice-state [w]
  (cond
    (in "word-marker" w.story)
      "You slid the marker to the word place. Mika's ending is the one to make."
    (in "measure-marker" w.story)
      "You slid the marker to the measuring place. Zaki's ending is the one to make."
    (in "choose-words" w.story)
      "You chose Mika's words, but the marker has not been slid to the word place."
    (in "choose-measure" w.story)
      "You chose Zaki's measured ending, but the marker has not been slid to the measuring place."
    (in "explain-choice" w.story)
      "You can choose either ending. The marker is waiting on the board."
    True
      "The two endings have not yet been set out for a choice."))

(defn mistake-state [w]
  (cond
    (in "correct-card" w.story)
      "Zaki first set the opening card at the end. Mika read it, and he moved it to the start."
    (in "read-card" w.story)
      "Mika read the card Zaki set at the end. It begins the story; it does not end it."
    (in "wrong-card" w.story)
      "Zaki set the fallen card at the end, thinking it was the last card. Nobody has read it aloud yet."
    True
      "The card fell before Zaki could set it on the board."))

(defn voice-state [w]
  (cond
    (in "measure-end" w.story)
      "Zaki told his ending, with the folded paper beside the marker."
    (in "word-end" w.story)
      "Mika told their ending, with the word strips beside the marker."
    (in "word-marker" w.story)
      "Mika will tell the ending you chose; they are still making it."
    (in "measure-marker" w.story)
      "Zaki will tell the ending you chose; he is still making it."
    True
      "Zaki and Mika each want to tell an ending. Neither has told the chosen one yet."))

(defn paper-state [w]
  (cond
    (in "fold-paper" w.story)
      "Zaki folded the measured paper to make a little doorway."
    (in "measure-paper" w.story)
      "Zaki set his paper at the measuring place and measured it. It is not folded yet."
    True
      "Zaki has not set out the paper for his ending."))

(defn words-state [w]
  (cond
    (in "trade-words" w.story)
      "Mika changed the order of the strips. They now read here together."
    (in "sort-words" w.story)
      "Mika set out the strips. Their first order reads together here."
    True
      "Mika has not set out the strips for their ending."))

(setv story-type
  (connected-story
    "Zaki, Mika, and the Blue Ending"
    road.id
    "A card slides over the paving and stops against your shoe. On Pond Walk, Zaki reaches for it just as Mika calls, ‘Wait, that's not the last one!’ Beside them is a little board with three places for cards. They have been making a story for you to hear, but they want different endings. The card by your shoe is face down; neither of them can read it yet."
    "Help Zaki and Mika find the beginning, then choose and make one ending."
    {"measure-end" #("measured-ending" "The blue marker rests beside Zaki's folded doorway.")
     "word-end" #("word-ending" "The blue marker rests beside Mika's two word strips.")}
    #(
      (Beat "hear-zaki" "hear-zaki" zaki.id
        "Zaki gives a quick smile, though his hand is still out for the card. ‘I thought I had the ending on top. Mika says I didn't.’ He points to the little board. ‘I want our last page to make a shape you can see. Mika wants the last words to do the work.’ Mika folds their arms, then smiles too. ‘The words can make a shape in your head.’"
        "Zaki and Mika want different kinds of ending."
        :pattern "hear the plan from ?thing")

      (Beat "wrong-card" "set-fallen-card" zaki.id
        "At your nod, Zaki picks up the fallen card and sets it at the far end of the board, face up. ‘There,’ he says, ‘the last page can go here while we find the others.’ The card catches the light. Mika leans close, then puts a finger beside the first line. ‘Can I read that before you make any more places for it?’"
        "Zaki set the fallen card at the end, thinking it was last."
        :after #("hear-zaki")
        :reveal #(#(first-card word-place))
        :pattern "set the fallen card with ?thing")

      (Beat "read-card" "read-fallen-card" mika.id
        "Mika reads, ‘A little oval came to a door and found no place to wait.’ They stop and look at Zaki. ‘That sounds like the start, not the end.’ Zaki bends down to read it for himself. ‘Oh. I had it the wrong way round.’ The card is still at the end of the board, but now both of them know where the story begins."
        "Mika found that the card begins the story."
        :after #("wrong-card")
        :pattern "read the fallen card with ?thing")

      (Beat "correct-card" "shift-opening-card" zaki.id
        "Zaki lifts the card from the far end and sets it at the start of the board. ‘I made a place before I read what needed it,’ he says. He leaves a good space after the card. Mika reads the line again, this time from left to right, and the little oval has somewhere to begin its walk. The two ending places remain empty."
        "Zaki moved the opening card to the start."
        :after #("read-card")
        :reveal #(#(first-card start-place))
        :pattern "shift the opening card with ?thing")

      (Beat "hear-endings" "hear-two-endings" mika.id
        "Mika holds up two fingers. ‘At my end, another little shape comes along. The last words are about where they stand together.’ Zaki makes a doorway in the air with his hands. ‘At mine, the oval finds a place that fits. I want to fold the paper so you can see it.’ Mika looks at you. ‘We'll make one, not both. You get to choose.’"
        "Mika and Zaki offered a word ending and a folded ending."
        :after #("correct-card")
        :pattern "hear the endings from ?thing")

      (Beat "fetch-marker" "fetch-blue-marker" zaki.id
        "Zaki glances toward the Copper Key Box. ‘There's a small blue location marker at the Cutting Desk. I'm allowed to shift it and lend it. It could show which ending you chose.’ He goes inside alone and returns with the oval in his hand. Its wood is blue and its edge is round. ‘I'll bring it back to its shelf after our story,’ he says."
        "Zaki fetched the Cutting Desk marker for a short loan."
        :after #("hear-endings")
        :reveal #(#(marker.id zaki.id))
        :pattern "invite ?thing to fetch the marker")

      (Beat "lend-marker" "lend-blue-marker" zaki.id
        "Zaki sets the marker in the middle of the board. ‘You can slide it to either place for this choice,’ he says. ‘It belongs to the Copper Key Box, so I'll take it back afterward.’ The plain blue face gives nothing away. Mika points out the two empty places on either side. The marker has not chosen one; it sits between them."
        "Zaki lent the marker to be slid on the board."
        :after #("fetch-marker")
        :reveal #(#(marker.id board))
        :pattern "borrow the marker from ?thing")

      (Beat "explain-choice" "explain-blue-choice" mika.id
        "Mika touches the edge of the board, not the marker. ‘Tell one of us which ending you want, then slide the blue oval to that place. That's how we'll know you mean it.’ Zaki points to the measuring place. Mika points to the word place. Neither place has an ending in it yet. ‘We'll make the one you pick,’ Mika says, ‘and the one who tells it gets the last line.’"
        "Mika explained how the visitor can choose who tells the story."
        :after #("lend-marker")
        :pattern "learn the choice from ?thing")

      (Beat "choose-measure" "choose-folded-ending" zaki.id
        "‘The folded one, please,’ you tell Zaki. He holds his hands apart as if measuring a gap that can't be seen. ‘Good. I want the little oval to find a door that fits, not a door that merely looks big enough.’ Mika gives him a small bow. The blue marker is still in the middle of the board; Zaki waits for you to slide it before he starts."
        "The visitor chose Zaki's ending without moving the marker."
        :after #("explain-choice")
        :group "ending-choice"
        :pattern "choose the folded ending with ?thing")

      (Beat "measure-marker" "slide-to-measure" marker.id
        "You slide the blue oval across the board to the measuring place. It makes a soft wooden sound against the card beneath it. Zaki follows its movement with one finger in the air, then takes his hand away. ‘That's my place,’ he says. Mika reads the opening line once more, giving him time to bring out his paper. The word place stays empty."
        "The visitor moved the marker to the measuring place."
        :after #("choose-measure")
        :reveal #(#(marker.id measure-place))
        :pattern "slide ?thing to the measuring place")

      (Beat "measure-paper" "measure-ending-paper" zaki.id
        "Zaki brings out his paper and lays it beside the marker. He uses the width of the blue oval to judge the space for a doorway, holding the paper flat while you point to the two edges. ‘A little room on either side,’ he says. ‘The oval shouldn't have to squeeze.’ He presses a small crease where the first fold will go."
        "Zaki measured his paper and set it beside the marker."
        :after #("measure-marker")
        :reveal #(#(measure-paper measure-place))
        :pattern "measure the ending with ?thing")

      (Beat "fold-paper" "fold-ending-door" zaki.id
        "You hold one edge while Zaki folds at the crease. The paper stands up as a little doorway, with a gap wide enough for the blue oval. He tries the view from the other side and grins. ‘I was going to make the gap much narrower. Your finger showed me where the edge would fall.’ The doorway remains beside the marker, ready for his last line."
        "Zaki folded the measured paper into a doorway."
        :after #("measure-paper")
        :pattern "fold the doorway with ?thing")

      (Beat "measure-end" "tell-folded-ending" zaki.id
        "Zaki reads the opening, then sets a finger beside the paper doorway. ‘The little oval found a door with room on both sides. It didn't have to turn or squeeze. It went through and found a place to wait.’ Mika looks through the gap. ‘I can see the place,’ they say. Zaki lets you have the last look before he closes his hands around nothing at all."
        "Zaki told the ending with the folded doorway."
        :after #("fold-paper")
        :pattern "hear the folded ending from ?thing")

      (Beat "choose-words" "choose-word-ending" mika.id
        "‘The word ending,’ you tell Mika. Their quiet voice gets a little quicker. ‘I want the oval to find someone, not just a place. I have two words that can turn the last line around.’ Zaki nods and rests his paper against his arm. The marker remains in the middle of the board. Mika waits for you to slide it to their place."
        "The visitor chose Mika's ending without moving the marker."
        :after #("explain-choice")
        :group "ending-choice"
        :pattern "choose the word ending with ?thing")

      (Beat "word-marker" "slide-to-words" marker.id
        "You slide the blue oval across the board to the word place. It stops with its round end beside the empty space. Mika follows it with their eyes. ‘That's where my words go,’ they say, and open their hand for the little strips they have been holding. Zaki reads the first line softly while Mika makes room. The measuring place stays empty."
        "The visitor moved the marker to the word place."
        :after #("choose-words")
        :reveal #(#(marker.id word-place))
        :pattern "slide ?thing to the word place")

      (Beat "sort-words" "sort-ending-words" mika.id
        "Mika lays two strips beside the blue marker. One says ‘together’ and the other says ‘here’. They put together first and read the pair aloud. Zaki listens. ‘That sounds as if the shapes were together before they found the place.’ Mika tilts their head. ‘I meant the place to come first. Can you help me try it the other way?’"
        "Mika set out the strips in their first order."
        :after #("word-marker")
        :reveal #(#(word-strips word-place))
        :pattern "sort the ending words with ?thing")

      (Beat "trade-words" "trade-ending-words" mika.id
        "You point to ‘here’, and Mika moves that strip in front of ‘together’. They read the words slowly: ‘Here, together.’ Zaki tries the line too, with a little pause between the words. ‘Now I can hear them arrive,’ he says. Mika smiles at the two strips. ‘And I can hear the second shape make room.’ The strips stay beside the blue oval."
        "Mika changed the strips to read here together."
        :after #("sort-words")
        :pattern "trade the word order with ?thing")

      (Beat "word-end" "tell-word-ending" mika.id
        "Mika reads the opening, then points to each strip. ‘A second little shape came to the door. It stood beside the oval and said, Here, together.’ Mika lets the last word sit for a moment. Zaki puts his folded hands on the edge of the board. ‘I wanted to see a door,’ he says, ‘but I can hear them standing there.’ Mika gives you a quick smile."
        "Mika told the ending with the two word strips."
        :after #("trade-words")
        :pattern "hear the word ending from ?thing")

      (Beat "marker-history" "ask-marker-history" zaki.id
        "‘That marker is for the Cutting Desk,’ Zaki says. ‘It was on the high shelf when I fetched it. Both faces are plain, and I don't need to write on it for our choice.’ He turns his hand palm up, showing how small the oval is. ‘Afterward I'll take it back. For now it can show a place without becoming part of the paper story.’"
        "Zaki described where he fetched the marker and how he will return it."
        :after #("fetch-marker")
        :pattern "ask ?thing about the blue oval")

      (Beat "card-memory" "ask-card-memory" mika.id
        "Mika smiles at the opening line. ‘When Zaki first set that card down, he thought it was the last one. I only knew to ask because I could see the first few words.’ They read the arrival of the little oval again, giving the word ‘door’ a long pause. ‘I'm glad we read it before making an ending for it. A beginning needs space after it.’"
        "Mika remembered seeing the first words on the card in the wrong place."
        :after #("correct-card")
        :pattern "ask ?thing about the first words")

      (Beat "voice-wish" "ask-voice-wish" mika.id
        "‘Zaki likes to let a shape do some of the telling,’ Mika says. ‘I like the sound when two words sit next to each other. We can listen to whichever one you pick, even if we wanted the other.’ They tap the side of the board. ‘You don't have to tell us which idea is best for every story. Just choose the ending you want for this one.’"
        "Mika explained why the two people telling the story want different endings."
        :after #("explain-choice")
        :pattern "ask ?thing about the two voices")
    )
    :rooms [road.id box.id desk.id]
    :closed [box.id desk.id]
    :cast {zaki.id road.id mika.id road.id}
    :props {marker.id desk.id
            board road.id
            start-place board
            measure-place board
            word-place board
            first-card road.id
            measure-paper zaki.id
            word-strips mika.id}
    :local {board (Entity "feature" "the story board" #("board")
                    "A small board with a place for the opening and two places for an ending.")
            start-place (Entity "feature" "the start place" #("start place")
                          "The place at the beginning of the board.")
            measure-place (Entity "feature" "the measuring place" #("measuring place")
                            "A place on the board for Zaki's folded ending.")
            word-place (Entity "feature" "the word place" #("word place")
                         "A place on the board for Mika's word ending.")
            first-card (Entity "feature" "the opening card" #("opening card" "card")
                         "A card with the beginning of the story of the little oval on one side.")
            measure-paper (Entity "feature" "the ending paper" #("ending paper" "paper")
                            "A piece of paper Zaki can measure and fold.")
            word-strips (Entity "feature" "the word strips" #("word strips" "strips")
                          "Two small strips, each with a word on it.")}
    :details {marker.id "A small, light blue wooden oval with a gray edge. Its faces are plain."
              road.id "Pond Walk is paved, with the Copper Key Box beside the public street."
              box.id "The Copper Key Box has a wide window and a wooden door."
              desk.id "The Cutting Desk is inside the Copper Key Box."}
    :aliases {zaki.id #("zaki")
              mika.id #("mika")
              marker.id #("marker" "blue marker" "blue oval")}
    :fixtures [marker.id board start-place measure-place word-place
               first-card measure-paper word-strips]
    :open-holders {board "on" start-place "on" measure-place "on" word-place "on"}
    :answers {"where is the marker" marker-place
              "where is the opening card" card-place
              "where are the endings" ending-place
              "what is the choice" choice-state
              "what went wrong" mistake-state
              "who tells the ending" voice-state
              "what happened to the paper" paper-state
              "what do the strips say" words-state}
    :village v))

(setv common
  #("hear the plan from zaki"
    "what went wrong"
    "set the fallen card with zaki"
    "what went wrong"
    "read the fallen card with mika"
    "shift the opening card with zaki"
    "where is the opening card"
    "hear the endings from mika"
    "invite zaki to fetch the marker"
    "where is the marker"
    "borrow the marker from zaki"
    "where is the marker"
    "learn the choice from mika"))

(setv walkthroughs
  {"measure-end"
    (+ common
       #("choose the folded ending with zaki"
         "what is the choice"
         "slide marker to the measuring place"
         "what is the choice"
         "where is the marker"
         "measure the ending with zaki"
         "what happened to the paper"
         "fold the doorway with zaki"
         "what happened to the paper"
         "hear the folded ending from zaki"))
   "word-end"
    (+ common
       #("choose the word ending with mika"
         "what is the choice"
         "slide marker to the word place"
         "what is the choice"
         "where is the marker"
         "sort the ending words with mika"
         "what do the strips say"
         "trade the word order with mika"
         "what do the strips say"
         "hear the word ending from mika"))})

(setv optional-walkthroughs
  {"word-end"
    (+ common
       #("ask zaki about the blue oval"
         "ask mika about the first words"
         "ask mika about the two voices"
         "choose the word ending with mika"
         "slide marker to the word place"
         "sort the ending words with mika"
         "where are the endings"
         "trade the word order with mika"
         "who tells the ending"
         "hear the word ending from mika"))})
