(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      kit (v.fact "kit-vale")
      mei (v.fact "mei-vale")
      ida (v.fact "ida-vale")
      board (v.fact "alderbank-notice-board")
      hall (v.fact "alderbank-hall"))

(assert (and (= (get home.fields "access") "family")
             (in kit.id (home.targets "residents"))))
(assert (and (= (lane.attribute "access") "open")
             (in "alder-close" (lane.targets "joins"))))
(assert (and (= (get kit.fields "pronouns") "he")
             (= (get mei.fields "pronouns") "she")
             (= (get ida.fields "pronouns") "she")))
(assert (and (= (get board.fields "access") "public")
             (= (board.one "street") lane.id)))
(assert (hall.allowed? "post-notice" ida.id))

(setv entry-room lane.id
      anchor-facts #("four-wren-lane" "wren-lane" "kit-vale" "mei-vale"
                     "ida-vale" "alderbank-notice-board" "alderbank-hall")
      card "wren-pattern-card"
      mat "wren-pattern-mat"
      tray "wren-pattern-tray"
      stand "wren-pattern-stand")

(defn card-place [w]
  (at-item w card))

(defn card-face [w]
  (cond
    (in "stand-card" w.story)
      "The card is open on the little stand, with four red dots facing out."
    (in "turn-card" w.story)
      "The card is open on the mat, with its blank back facing up."
    (in "fold-card" w.story)
      "The card is folded on the mat. Its blank outside faces up; the dots are inside the fold."
    (in "unfold" w.story)
      "The card is open on the tray, with four red dots facing up."
    True
      "The folded card is on the mat. Its blank outside faces up; the inside is not visible."))

(defn prediction [w]
  (cond
    (in "unfold" w.story)
      "You predicted that the dots were gone. Opening the fold showed all four inside."
    (in "predict" w.story)
      "You predicted that the dots were gone. The fold has not been opened yet."
    True
      "You have not made a prediction about the dots yet."))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "The folded card stays on the mat for the little show."
    (in "turn-end" w.story)
      "The open card stands with its dots facing out for the little show."
    (in "fold-card" w.story)
      "You chose a folded surprise, and the card has been folded."
    (in "turn-card" w.story)
      "You chose a turning show, and the blank back is up."
    (in "choose-fold" w.story)
      "You chose a folded surprise. The choice itself did not move the card."
    (in "choose-turn" w.story)
      "You chose a turning show. The choice itself did not move the card."
    (in "discuss" w.story)
      "The folded surprise and the turning show are both possible; neither has been chosen."
    True
      "The little show has not been planned yet."))

(defn kit-thought [w]
  (cond
    (in "unfold" w.story)
      "Kit thought the dots had gone when he folded the card. He saw them again when you opened it."
    (in "notice" w.story)
      "Kit says he folded the card and then could not see the dots."
    True
      "Kit is looking at the folded card. He has not yet told you what he thought."))

(defn show-words [w]
  (cond
    (in "fold-line" w.story)
      "Kit has practiced a line for the folded surprise: the dots may be hiding."
    (in "stand-card" w.story)
      "The dots face out on the stand; Mei can show how the card turns."
    (in "turn-view" w.story)
      "Kit has looked at the blank back. The dots have not yet been turned toward the stand."
    (in "fold-view" w.story)
      "Kit has looked at the blank fold and is ready to try his line."
    True
      "Kit has not yet practiced a line for either show."))

(setv story-type
  (connected-story
    "Kit and the Four Hiding Dots"
    lane.id
    "‘They've gone!’ Kit says. On a mat outside 4 Wren Lane, a folded card shows a blank white face. He touches one edge, then stops. Mei crouches beside him; Ida has a small tray and a little stand on the pavement. Kit says there were four red dots on the card a moment ago. Ida had hoped they could make a little show for anyone passing along the lane."
    "Find out what happened to the dots, then help Kit, Mei and Ida make a little show."
    {"fold-end" #("folded-surprise"
                   "The folded card remains on the mat, ready for Kit's surprise.")
     "turn-end" #("turning-show"
                   "The open card remains on the stand, its four dots facing out.")}
    #(
      (Beat "notice" "notice-dots" kit.id
        "Kit points at the white card without touching it again. ‘I folded it once, and now there's nothing there. I didn't mean to make them go.’ His voice is quiet, but his finger makes a quick circle over the blank face. Mei leans closer. ‘You saw four before the fold?’ she asks. Kit nods. Ida waits with the tray beside her boot."
        "Kit says the dots disappeared from view after his fold."
        :pattern "notice the missing dots with ?thing")
      (Beat "predict" "predict-gone" kit.id
        "You tell Kit your prediction: the dots have gone, even inside the fold. He looks glad that someone else can imagine it, then uncertain. ‘What if we open it and they're not there?’ Mei puts one finger beside the card, not on it. ‘Then we'll see a blank inside too. Let's find out instead of guessing twice.’"
        "You predicted that the dots were gone from inside the fold."
        :after #("notice")
        :pattern "predict the dots are gone with ?thing")
      (Beat "unfold" "unfold-pattern" card
        "You lift the free edge and open the card, then slide it onto Ida's tray. Four red dots appear in a row. Kit gives a small laugh. ‘There you are.’ Mei points to the crease: the dots were facing each other inside the fold. Your prediction was wrong, but now all three of you can see what the fold did."
        "You opened the fold and found four dots inside."
        :after #("predict")
        :reveal #(#(card tray))
        :pattern "lift the fold of ?thing")
      (Beat "trace" "trace-row" card
        "You follow the row with a finger, counting without covering the dots. One, two, three, four. Kit counts too, a little faster, then starts again at your pace. The red circles are not marks on the mat or the tray; they are on one face of this card. Mei smiles. ‘So we can make the same dots hard to see again.’"
        "You counted the four dots on the open card."
        :after #("unfold")
        :pattern "trace the row on ?thing")
      (Beat "discuss" "weigh-show" mei.id
        "Mei holds her hands apart like two sides of a card. ‘We could fold the dots inside and let people guess what's there. Or turn the open card so they see the blank back first, then the dots.’ Kit likes the first surprise; Ida wants people to see the pattern at the end. Mei asks you to choose which show to prepare."
        "Mei offered a folded surprise and a turning show."
        :after #("trace")
        :pattern "weigh the two shows with ?thing")

      (Beat "choose-fold" "choose-folded" kit.id
        "You choose Kit's folded surprise. He grins and keeps his hands at his sides while you look at the card. ‘They can guess before we open it,’ he says. Ida would still like the dots shown later, but she agrees that a blank fold makes a good beginning. For now the card remains open on the tray; choosing has not folded it."
        "You chose the folded surprise without moving the card."
        :after #("discuss") :group "show-choice"
        :pattern "choose the folded surprise with ?thing")
      (Beat "fold-card" "fold-surprise" card
        "You lift the card from the tray, fold the dotted face inward along the crease and set it on the mat. The white outside is on top. Kit bends until his eyes are level with the edge. ‘I know they're in there now,’ he says, ‘but I still can't see them.’ The tray is empty and the folded card stays on the mat."
        "You folded the dots inside and moved the card to the mat."
        :after #("choose-fold")
        :reveal #(#(card mat))
        :pattern "fold ?thing for a surprise")
      (Beat "fold-view" "check-fold-view" kit.id
        "Kit takes a step back and looks from the place a passerby might stand. ‘Just white,’ he says. He tries leaning sideways, but the closed fold keeps the dots between its sides. Mei asks whether he can tell how many dots are inside just by looking now. Kit shakes his head. ‘Only because I counted them before.’"
        "Kit checked the folded card from the audience side."
        :after #("fold-card")
        :pattern "check the folded view with ?thing")
      (Beat "fold-line" "practise-fold-line" kit.id
        "Kit clears his throat. ‘Four dots were here. Where might they be hiding?’ He says it once so softly that Ida cups a hand to her ear. He tries again, and this time his words carry along the pavement. Mei suggests leaving a pause after the question. Kit does, watching her face until she says, ‘Inside the fold?’"
        "Kit practiced a question and a pause for the folded surprise."
        :after #("fold-view")
        :pattern "practise the hiding line with ?thing")
      (Beat "fold-end" "finish-fold-show" ida.id
        "Ida crouches beside the mat and gives Kit a place to stand without blocking the card. ‘I'll wait for the guess,’ she says. ‘Then you can open it yourself.’ Kit tries his question once more, looking up instead of down at his boots. Mei plays the first passerby and studies the blank fold. The card stays closed on the mat."
        "The folded card is ready on the mat for Kit's surprise."
        :after #("fold-line")
        :pattern "begin the folded show with ?thing")

      (Beat "choose-turn" "choose-turning" mei.id
        "You choose Mei's turning show. She makes a slow turning motion with her hand. ‘First the blank side, then the row,’ she says. Ida likes that the dots will be easy to see at the end. Kit wants to be the first person to watch. The card is still open and dotted side up on the tray; nobody has turned it yet."
        "You chose the turning show without moving the card."
        :after #("discuss") :group "show-choice"
        :pattern "choose the turning show with ?thing")
      (Beat "turn-card" "turn-blank" card
        "You lift the open card from the tray and turn it over onto the mat. Its blank back faces up; the dotted face is against the mat. Kit peers at it, then looks under one edge without lifting the card. ‘It's the other side this time, not the inside,’ he says. Mei nods and asks him to be the audience."
        "You turned the open card blank side up on the mat."
        :after #("choose-turn")
        :reveal #(#(card mat))
        :pattern "turn ?thing onto its back")
      (Beat "turn-view" "check-turn-view" kit.id
        "Kit stands beside Ida and looks at the blank back. ‘I can't see a single dot,’ he says. Mei asks him what he expects after the turn. ‘Four, in a row. Unless you turn it the wrong way and show me the mat.’ That makes Ida laugh. Mei points out the little stand, where the dotted face can stay upright."
        "Kit checked the blank back and predicted four dots after the turn."
        :after #("turn-card")
        :pattern "check the turning view with ?thing")
      (Beat "stand-card" "stand-pattern" card
        "You lift the open card, turn its dotted face out and set its lower edge on the little stand. Four red dots face Kit and Ida. The mat is clear again. Kit counts the row aloud, then leans to one side to see the blank back. ‘There are two sides to watch,’ he says. Mei gives the stand a pleased little tap."
        "You turned the dots outward and placed the open card on the stand."
        :after #("turn-view")
        :reveal #(#(card stand))
        :pattern "stand ?thing with the dots out")
      (Beat "turn-end" "finish-turn-show" mei.id
        "Mei stands beside the card rather than in front of it. ‘Blank first, then turn,’ she says, moving her hands without moving the card again. Kit offers to ask people how many dots they expect before the turn. Ida takes his place for a moment and guesses four. The red row remains visible on the stand while they find room for their audience."
        "The open card is ready on the stand for Mei's turning show."
        :after #("stand-card")
        :pattern "begin the turning show with ?thing")

      (Beat "ida-wish" "hear-ida-wish" ida.id
        "Ida looks along the lane, where there is room for someone to stop without standing in the road. ‘A little show doesn't need a big room,’ she says. ‘I'd like people to have time to look, not just be told the answer.’ She has brought the tray and stand outside. She is happy for Kit and Mei to try their own words."
        "Ida wants a small show with time for people to look."
        :pattern "hear the show wish from ?thing")
      (Beat "mei-side" "hear-mei-side" mei.id
        "Mei holds up her two hands, palms together, then turns one over. ‘A fold and a turn aren't quite the same,’ she says. ‘A fold can put a face inside. A turn can put a face underneath.’ She separates her hands again. ‘Either way, not seeing a mark doesn't tell you it has gone. You have to look at the other face.’"
        "Mei explained the difference between a fold and a turn."
        :after #("unfold")
        :pattern "hear the two sides from ?thing")
      (Beat "kit-memory" "hear-kit-memory" kit.id
        "Kit remembers drawing the four red dots in a row before he folded the card. ‘I thought I'd made a mess of it when I couldn't see them,’ he says. ‘I nearly rubbed the outside to find out where they went.’ He holds up a clean finger. ‘I didn't, though. Mei said we should wait and see what was inside first.’"
        "Kit described his first mistake and what he nearly did."
        :after #("notice")
        :pattern "hear the first fold from ?thing")
      (Beat "tap-tray" "tap-show-tray" tray
        "You tap the edge of the small tray. It gives a light wooden knock. Ida says she brought it as a flat place for the card, not for playing drums, but she lets you try a second tap. Kit puts two taps after yours. Mei adds one. For a moment the three sounds are more interesting to him than any words for the show."
        "You found a small sound on Ida's tray."
        :pattern "tap the edge of ?thing")
      (Beat "point-mat" "point-show-mat" mat
        "You point to the mat and ask whether it belongs to the show. Ida says she brought it out to give the card a clean place on the pavement. Kit likes the pale edge around a white card: ‘I can see where one ends and the other starts.’ Mei says the mat will stay outside with the little show for now."
        "Ida explained why the show has a clean mat."
        :pattern "point out the edge of ?thing")
      (Beat "board-idea" "hear-board-idea" ida.id
        "Ida says the public notice board is along Wren Lane, but this little show does not need a notice today. ‘If we make one another time, I'll think about the words before I post it,’ she says. Kit asks for a drawing of the dots. Mei wants the answer left off. Ida smiles. ‘There's a choice for another day.’"
        "Ida mentioned a possible notice without posting one."
        :pattern "hear the notice idea from ?thing")
      )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {kit.id lane.id mei.id lane.id ida.id lane.id}
    :props {card mat mat lane.id tray lane.id stand lane.id}
    :local {card (Entity "feature" "pattern card" #("card")
                   "A white card with a crease across its middle and four red dots on one face.")
            mat (Entity "feature" "show mat" #("mat")
                  "A small clean mat with a pale edge.")
            tray (Entity "feature" "show tray" #("tray")
                   "A small wooden tray with a flat surface.")
            stand (Entity "feature" "show stand" #("stand")
                    "A little stand that can support an open card.")}
    :fixtures [card mat tray stand]
    :open-holders {mat "on" tray "on" stand "on"}
    :aliases {kit.id #("kit") mei.id #("mei") ida.id #("ida")}
    :answers {"where is the pattern card" card-place
              "what can be seen on the card" card-face
              "what did the prediction show" prediction
              "what is the show plan" show-plan
              "what did kit think" kit-thought
              "what has been practised" show-words}
    :village v))

(setv common
  #("notice the missing dots with kit"
    "where is the pattern card"
    "what can be seen on the card"
    "predict the dots are gone with kit"
    "what did the prediction show"
    "where is the pattern card"
    "what can be seen on the card"
    "lift the fold of card"
    "where is the pattern card"
    "what can be seen on the card"
    "what did the prediction show"
    "trace the row on card"
    "weigh the two shows with mei"))

(setv walkthroughs
  {"fold-end"
    (+ common
      #("choose the folded surprise with kit"
        "what is the show plan"
        "where is the pattern card"
        "what can be seen on the card"
        "fold card for a surprise"
        "where is the pattern card"
        "what can be seen on the card"
        "check the folded view with kit"
        "practise the hiding line with kit"
        "begin the folded show with ida"))
   "turn-end"
    (+ common
      #("choose the turning show with mei"
        "what is the show plan"
        "where is the pattern card"
        "what can be seen on the card"
        "turn card onto its back"
        "where is the pattern card"
        "what can be seen on the card"
        "check the turning view with kit"
        "where is the pattern card"
        "what can be seen on the card"
        "stand card with the dots out"
        "where is the pattern card"
        "what can be seen on the card"
        "begin the turning show with mei"))})

(setv optional-walkthroughs
  {"fold-end"
    (+ common
      #("hear the show wish from ida"
        "hear the two sides from mei"
        "hear the first fold from kit"
        "tap the edge of tray"
        "point out the edge of mat"
        "hear the notice idea from ida"
        "choose the folded surprise with kit"
        "where is the pattern card"
        "what can be seen on the card"
        "fold card for a surprise"
        "where is the pattern card"
        "what can be seen on the card"
        "check the folded view with kit"
        "practise the hiding line with kit"
        "what has been practised"
        "begin the folded show with ida"))
   "turn-end"
    (+ common
      #("hear the show wish from ida"
        "tap the edge of tray"
        "choose the turning show with mei"
        "where is the pattern card"
        "what can be seen on the card"
        "turn card onto its back"
        "where is the pattern card"
        "what can be seen on the card"
        "hear the two sides from mei"
        "hear the first fold from kit"
        "point out the edge of mat"
        "hear the notice idea from ida"
        "check the turning view with kit"
        "where is the pattern card"
        "what can be seen on the card"
        "stand card with the dots out"
        "where is the pattern card"
        "what can be seen on the card"
        "begin the turning show with mei"))})
