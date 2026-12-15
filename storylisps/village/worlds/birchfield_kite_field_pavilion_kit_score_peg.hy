"An arrow, a song, and the pavilion score peg."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "kite-field-pavilion-kit-score-peg")
      pavilion (v.fact "kite-field-pavilion")
      road (v.fact "kite-rise")
      walk (v.fact "birch-walk")
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      hook "song-peg-hook"
      board "song-peg-board"
      strip "song-peg-strip"
      card "song-peg-card"
      tray "song-peg-tray"
      ground "song-peg-ground")

(assert (= (peg.one "owner") pavilion.id))
(assert (peg.allowed? "shift" danny.id))
(assert (= (peg.attribute "base") "wood"))
(assert (= (get lee.fields "pronouns") "they"))
(assert (in walk.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("kite-field-pavilion-kit-score-peg"
                     "kite-field-pavilion" "kite-rise" "birch-walk"
                     "danny-bell" "lee-bell"))

(defn peg-place [w]
  (at-item w peg.id))

(defn card-place [w]
  (at-item w card))

(defn danny-knowledge [w]
  (cond
    (in "explain-arrow" w.story)
      "Danny knows that Lee wants to show him where to stand for a surprise. He has not been told about the song."
    (in "ask-purpose" w.story)
      "Danny knows Lee wants to use the peg, but not whether it is meant to count a score."
    True
      "Danny has not yet heard Lee's plan for the peg."))

(defn lee-plan [w]
  (cond
    (in "choose-score" w.story)
      "Lee chose to let the peg start a real score. The song is still a surprise for Danny."
    (in "choose-arrow" w.story)
      "Lee chose to use the card as an arrow and return the peg to its hook. The song is still a surprise for Danny."
    (in "explain-arrow" w.story)
      "Lee has told Danny what he needs to know about the arrow, but not about the song. They have not chosen where the peg will go."
    True
      "Lee wants to sing for Danny without telling him the song first."))

(defn card-history [w]
  (if (in "card-falls" w.story)
    "Lee moved the card too close to the edge of the board. It fell when the breeze caught it."
    "The card has not fallen."))

(defn score-state [w]
  (cond
    (in "start-score" w.story)
      "Danny set the peg at zero on the score strip. The game has not begun."
    (in "return-peg" w.story)
      "Danny returned the peg to its hook; it is not marking a score outside."
    (in "set-peg" w.story)
      "Danny put the peg on the board, but it is not yet marking a score."
    True
      "The peg is not marking a score outside."))

(setv story-type
  (connected-story
    "The Arrow That Would Not Stay"
    road.id
    "A blue card slips across a little board on Kite Rise. Lee catches it against their sleeve and looks quickly at Danny. ‘Don't ask him yet,’ they whisper. Danny is outside the pavilion, watching the card and the empty score strip. He looks as if he has a question of his own."
    "Help Lee give Danny enough information, then settle the peg and the card without giving away the song."
    {"score-end" #("score-ready"
                   "The peg rests at zero. Lee gives you a quick smile, and Danny waits for the game to begin.")
     "arrow-end" #("arrow-ready"
                   "The arrow points across the board. Danny follows it with his eyes, and Lee takes a breath.")}

    #((Beat "hear-lee" "hear-lee" lee.id
        "Lee draws you aside, keeping the blue card between their hands. ‘I'm going to sing Danny a song. I want him to stand in just the right place, but I don't want him to know why yet.’ They glance at the board. ‘I thought the pavilion peg could hold the place. Will you help me ask?’"
        "Lee shared the song and asked for help."
        :pattern "call ?thing aside")

      (Beat "ask-purpose" "ask-purpose" danny.id
        "Danny follows your glance to the board. ‘The little wooden peg is for a tally,’ he says quietly. ‘I can shift it, but I need to know what we're counting.’ Lee opens their mouth, then closes it. Danny doesn't press them for a song or a secret; he simply waits for an answer about the peg."
        "Danny asked what the peg would count."
        :after #("hear-lee") :pattern "ask ?thing about the peg")

      (Beat "bring-peg" "bring-peg" danny.id
        "Danny goes into the pavilion and brings the score peg out from its hook. It is small and light in his hand, tan wood with a gray edge. ‘I'll show you,’ he says. Lee leans close, then remembers to keep the card turned away from him. Danny holds the peg rather than passing it over."
        "Danny brought the peg from its hook."
        :after #("ask-purpose") :reveal #(#(peg.id danny.id))
        :pattern "invite ?thing to bring the peg")

      (Beat "set-peg" "set-peg" danny.id
        "You point to a clear part of the board. Danny sets the peg there, away from the spaces on the score strip. It makes a small wooden sound. ‘There,’ he says. ‘It's not counting anything yet.’ Lee looks less worried to see it, though they keep one hand over the arrow on the card."
        "Danny set the peg on the board."
        :after #("bring-peg") :reveal #(#(peg.id board))
        :pattern "show ?thing the clear board")

      (Beat "card-falls" "card-falls" lee.id
        "Lee tries to turn the card without showing Danny its arrow. They leave it too near the edge. A little breeze lifts one corner, and the card slides off onto the clear patch below. ‘Oh! I thought it would stay flat,’ they say. The peg remains on the board; the card has landed face up."
        "Lee put the card in the wrong place and it fell."
        :after #("set-peg") :reveal #(#(card ground))
        :pattern "watch ?thing turn the card")

      (Beat "count-question" "count-question" danny.id
        "Danny bends to see the arrow on the fallen card, but he doesn't pick it up. ‘Is the peg supposed to be a score, or a place to stand?’ he asks. ‘If someone sees it on a number, they'll think that number is the score.’ Lee studies the strip. ‘I hadn't thought of that,’ they say."
        "Danny explained why the peg's position matters."
        :after #("card-falls") :pattern "ask ?thing why the count matters")

      (Beat "explain-arrow" "explain-arrow" lee.id
        "You suggest telling Danny what the arrow is for, without telling him the surprise. Lee nods. ‘It points to where I'd like you to stand. I'm not asking you to count anything with it.’ Danny smiles. ‘That helps. I can keep the tally clear, and you can keep the rest to yourself.’ Lee's shoulders drop."
        "Lee told Danny the arrow's purpose but kept the song secret."
        :after #("count-question") :pattern "help ?thing explain the arrow")

      (Beat "choose-score" "choose-score" lee.id
        "Lee looks from the strip to Danny. ‘Could we start our little game first? Then the peg really would be a score, and I can sing afterward.’ Danny likes that idea. He points to zero on the strip. The peg is still on the board, and the blue card is still where it fell."
        "Lee chose a real score before the song."
        :after #("explain-arrow") :group "song-plan"
        :pattern "offer ?thing the scoring game")

      (Beat "start-score" "start-score" danny.id
        "At your request, Danny moves the peg onto zero on the score strip. ‘No points yet,’ he says, tapping beside it rather than moving it again. Lee looks at the peg without a smile. ‘I'll try to get one or more.’ Danny laughs. The game has not started, and the peg now has a real job to do."
        "Danny set the peg at zero for the game."
        :after #("choose-score") :reveal #(#(peg.id strip))
        :pattern "ask ?thing to start the score")

      (Beat "card-to-tray" "card-to-tray" card
        "You lift the card from the patch and lay it on the small tray beside the board. The arrow faces up, but Danny has already seen it. Lee presses a corner flat with one finger. ‘It can wait there while we play,’ they say. The score strip is clear except for the peg at zero."
        "You moved the card from the patch to the tray."
        :after #("start-score") :reveal #(#(card tray))
        :pattern "lift ?thing onto the tray")

      (Beat "score-end" "score-end" lee.id
        "Lee takes a place beside the board and gives Danny a bright, steady look. ‘A game first,’ they say. ‘Then I'll show you something.’ Danny holds out his hand for the first turn, and Lee shakes it. The card stays on the tray; neither of them needs to move the peg before play starts."
        "Lee and Danny are ready to play before the song."
        :after #("card-to-tray") :pattern "begin the game with ?thing")

      (Beat "choose-arrow" "choose-arrow" lee.id
        "Lee points at the blue card. ‘The arrow can show him where to stand all by itself. We don't need the peg for that.’ Danny agrees that he can return the peg to its hook. Nobody moves either object yet. Lee looks down at the card and asks you to help set it straight afterward."
        "Lee chose the card as an arrow and the hook for the peg."
        :after #("explain-arrow") :group "song-plan"
        :pattern "offer ?thing the arrow plan")

      (Beat "return-peg" "return-peg" danny.id
        "Danny picks up the peg from the board and takes it into the pavilion. A moment later he comes back outside. ‘It's on its hook,’ he says, brushing his hands together. There is no peg on the score strip or the board now. Lee looks at the fallen card. ‘My turn to do better,’ they say."
        "Danny returned the peg to its pavilion hook."
        :after #("choose-arrow") :reveal #(#(peg.id hook))
        :pattern "ask ?thing to return the peg")

      (Beat "card-to-board" "card-to-board" card
        "You lift the card from the patch and place it in the middle of the board. Lee turns it a little, pointing the blue arrow toward a clear place beside the path. This time the card is well away from the edge. Danny follows the arrow with his eyes and takes one short step in that direction."
        "You moved the card onto the board as an arrow."
        :after #("return-peg") :reveal #(#(card board))
        :pattern "set ?thing straight on the board")

      (Beat "arrow-end" "arrow-end" lee.id
        "Lee waits until Danny reaches the place the arrow shows. ‘Now shut your eyes for a moment,’ they say. He does, with a little smile, and keeps his feet where they are. Lee turns toward him, ready to sing. The card stays in the middle of the board, with the peg back inside on its hook."
        "Danny followed the arrow and Lee is ready to sing."
        :after #("card-to-board") :pattern "follow the arrow with ?thing")

      (Beat "ask-song" "ask-song" lee.id
        "Lee leans close enough for only you to hear. ‘It's a song Danny used to sing when I was small. I've changed one line, but I want him to hear it, not read it on the card.’ They press their lips together to stop a laugh. ‘Please don't tell him which song. He'll guess the line.’"
        "Lee shared a little more about the song."
        :after #("explain-arrow") :pattern "ask ?thing about the song")

      (Beat "ask-fall" "ask-fall" lee.id
        "‘I was watching Danny instead of the edge,’ Lee says. ‘I thought if I kept the arrow turned away, everything would be all right.’ They show you the width of the board with their hands. ‘Next time I'll look at where I'm putting it too.’ Their voice is bright again, though each cheek is warm."
        "Lee described the mistake that let the card fall."
        :after #("card-falls") :pattern "ask ?thing about the fall")

      (Beat "ask-count" "ask-count" danny.id
        "Danny traces an imaginary line of numbers in the air. ‘A peg can show a score without anyone saying a word,’ he says. ‘That's useful until it means something else to the person who set it there.’ He gives Lee a quick smile. ‘An arrow is a good way to show me a place instead.’"
        "Danny explained how a tally can be read."
        :after #("explain-arrow") :pattern "ask ?thing how a tally works"))

    :rooms [road.id walk.id pavilion.id]
    :cast {danny.id road.id lee.id road.id}
    :props {peg.id hook hook pavilion.id board road.id strip board
            card board tray road.id ground road.id}
    :local {hook (Entity "feature" "the pavilion hook" #("hook")
                   "A hook for the pavilion score peg.")
            board (Entity "feature" "the small board" #("board")
                    "A small board beside the public path.")
            strip (Entity "feature" "the score strip" #("strip")
                    "A strip with spaces for a score, starting at zero.")
            card (Entity "feature" "the blue card" #("card")
                   "A blue card with an arrow on one face.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray beside the board.")
            ground (Entity "feature" "the clear patch" #("patch")
                     "A clear patch below the board.")}
    :fixtures [peg.id hook board strip card tray ground]
    :open-holders {hook "on" board "on" strip "on" tray "on" ground "on"}
    :aliases {danny.id #("danny") lee.id #("lee") peg.id #("score peg" "peg")}
    :answers {"where is the score peg" peg-place
              "where is the blue card" card-place
              "what does danny know" danny-knowledge
              "what is lees plan" lee-plan
              "what happened to the card" card-history
              "what is the score" score-state}
    :village v))

(setv common
  #("call lee aside"
    "ask danny about the peg"
    "where is the score peg"
    "invite danny to bring the peg"
    "where is the score peg"
    "show danny the clear board"
    "where is the score peg"
    "where is the blue card"
    "watch lee turn the card"
    "where is the blue card"
    "ask danny why the count matters"
    "help lee explain the arrow"))

(setv walkthroughs
  {"score-end"
   (+ common #("offer lee the scoring game"
               "where is the score peg"
               "ask danny to start the score"
               "where is the score peg"
               "where is the blue card"
               "lift blue card onto the tray"
               "where is the blue card"
               "begin the game with lee"))
   "arrow-end"
   (+ common #("offer lee the arrow plan"
               "where is the score peg"
               "ask danny to return the peg"
               "where is the score peg"
               "where is the blue card"
               "set blue card straight on the board"
               "where is the blue card"
               "follow the arrow with lee"))})

(setv optional-walkthroughs
  {"arrow-end"
   (+ common #("ask lee about the song"
               "ask lee about the fall"
               "ask danny how a tally works"
               "go to birch walk"
               "go to kite rise"
               "offer lee the arrow plan"
               "where is the score peg"
               "ask danny to return the peg"
               "where is the score peg"
               "where is the blue card"
               "set blue card straight on the board"
               "where is the blue card"
               "follow the arrow with lee"))})
