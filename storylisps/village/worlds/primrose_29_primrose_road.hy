"An early welcome on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "primrose-29-primrose-road")
      road (v.fact "primrose-road")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      shop (v.fact "primrose-cake-shop")
      away "welcome-away"
      cord "welcome-cord"
      patch "welcome-patch"
      mat "welcome-mat"
      board "welcome-board"
      sheet "welcome-sheet"
      card "welcome-card")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (and (in abel.id (tari.targets "neighbor"))
             (in tari.id (shop.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("primrose-29-primrose-road" "primrose-road" "abel-nunn"
                     "tari-day" "blythe-pope" "primrose-cake-shop"))

(defn sheet-place [w]
  (at-item w sheet))

(defn card-place [w]
  (if (in "blythe-arrives" w.story)
    (at-item w card)
    "Blythe hasn't arrived with her card yet."))

(defn path-state [w]
  (cond
    (in "clear-sheet" w.story)
      "The sheet is off the path. There is room to pass."
    (in "test-cord" w.story)
      "The sheet has fallen across a patch of the path."
    True
      "The sheet hangs low across the path while Tari tries to lift it."))

(defn abel-state [w]
  (cond
    (in "welcome-abel" w.story)
      "Abel has heard the welcome and is here with Tari and Blythe."
    (in "abel-arrives" w.story)
      "Abel has arrived, but he hasn't heard the welcome yet."
    True
      "Abel hasn't arrived on the road yet."))

(defn plan-state [w]
  (cond
    (in "board-end" w.story)
      "The welcome is open on the board, with Blythe's card beside it."
    (in "hand-end" w.story)
      "Abel has the folded sheet and Blythe's card."
    (in "board-card" w.story)
      "The sheet and card are on the board, but Abel hasn't had his last look."
    (in "hand-card" w.story)
      "Abel has the folded sheet and the card, but he hasn't finished with them."
    (in "board-sheet" w.story)
      "The sheet is on the board. Blythe still has her card."
    (in "fold-sheet" w.story)
      "Abel has the folded sheet. Blythe still has her card."
    (in "choose-board" w.story)
      "The board is the choice; the sheet is still on the mat."
    (in "choose-hand" w.story)
      "Abel's hand is the choice; the sheet is still on the mat."
    (in "compare-plans" w.story)
      "The board and Abel's hand are both possible. No one has chosen yet."
    True
      "No one has chosen what to do with the welcome sheet."))

(defn card-words [w]
  (if (in "hear-card" w.story)
    "Blythe read the card aloud: welcome home abel. There is a small blue clock below the words."
    "You haven't heard what Blythe wrote on the card yet."))

(setv story-type
 (connected-story
  "The Welcome That Wouldn't Hang"
  road.id
  "Tari is in the middle of lifting a long paper welcome over the public path outside 29 Primrose Road. One end hangs from a cord; the other dips toward the paving. ‘Just a little higher,’ he says. A boot could catch the paper before he gets it up. Blythe is late with a card, and Abel is due home from work. Tari has a low board ready on the grass verge."
  "Help Tari clear the path and make a welcome that Abel can enjoy."
  {"board-end" #("welcome-on-board"
                  "The blue words stay open on the board as Abel stands beside his two neighbors.")
   "hand-end" #("welcome-in-hand"
                 "Abel carries the folded welcome, with Blythe's card tucked safely inside.")}

  #((Beat "test-cord" "test-cord" tari.id
     "You hold the low end while Tari lifts the cord. ‘There, it only needs a little pull,’ he says. The cord slips at his fingers. The long sheet flutters down across the paving, blue letters facing up. Tari catches the cord but not the paper. He looks at the sheet, then at the open space people were using. ‘Oh. That was the wrong end to pull.’"
     "Tari's attempt failed and the sheet fell across the path."
     :reveal #(#(sheet patch))
     :pattern "test the cord with ?thing")

    (Beat "clear-sheet" "clear-sheet" tari.id
     "You take the near edge of the sheet while Tari gathers the far edge. Together you draw it off the paving and spread it on a small mat on the grass verge. The middle crease is sharp, but the blue letters are still easy to read. Tari lets out a breath. ‘I wanted Abel to see it, not have to step over it.’"
     "The visitor and Tari moved the sheet from the path to the mat."
     :after #("test-cord")
     :reveal #(#(sheet mat))
     :pattern "clear the sheet with ?thing")

    (Beat "blythe-arrives" "blythe-arrives" tari.id
     "Tari hears careful steps and turns. Blythe comes along the road, holding a card close against her coat. ‘I'm late,’ she says. ‘The blue on the card took longer to dry than I thought.’ Tari points to the mat, and she sees the fallen sheet and the cord in his hand. ‘Well,’ she says, ‘the card, anyway, hasn't had a fall.’"
     "Blythe arrived late with her card."
     :after #("clear-sheet")
     :reveal #(#(blythe.id road.id))
     :pattern "watch for blythe with ?thing")

    (Beat "hear-card" "hear-card" blythe.id
     "Blythe holds up the card just long enough for you and Tari to see. In blue it says, ‘Welcome home, Abel,’ with a small clock below. ‘He works with watches,’ she says, ‘and I couldn't make the hands small enough for one of those.’ Tari laughs. She keeps the card in her hand, away from the grass, while the ink finishes drying."
     "Blythe showed and read her card."
     :after #("blythe-arrives")
     :pattern "hear the card from ?thing")

    (Beat "abel-arrives" "abel-arrives" tari.id
     "Tari opens his mouth to suggest another way to hang the sheet. Then he sees Abel coming along the road. ‘He's here already!’ Tari whispers. Abel's easy steps slow when he sees the three of you. The surprise is no longer something you can set up before he arrives. Blythe turns her card toward her coat, and Tari lets the cord hang at his side."
     "Abel arrived before the welcome was ready."
     :after #("hear-card")
     :reveal #(#(abel.id road.id))
     :pattern "spot abel with ?thing")

    (Beat "welcome-abel" "welcome-abel" abel.id
     "You say, ‘Welcome home, Abel!’ Tari joins in, a little too loud, and Blythe laughs before she can add her own welcome. Abel stops, then gives a quick smile. ‘I thought you were all watching a very interesting piece of paper,’ he says. Blythe shows him the blue clock on her card. Abel bends closer, but she keeps the card in her hand."
     "Abel heard the surprise welcome and saw Blythe's card."
     :after #("abel-arrives")
     :pattern "welcome home with ?thing")

    (Beat "compare-plans" "compare-plans" blythe.id
     "Blythe points to Tari's low board on the grass. ‘We could spread the sheet there, and let Abel read it without holding it.’ Tari has another idea: fold it small enough for Abel to carry. Abel likes both. ‘You decide,’ he tells you. The sheet stays on the mat while you consider; Blythe still holds her card."
     "Blythe and Tari offered two different ways to keep the welcome."
     :after #("welcome-abel")
     :pattern "weigh the welcome with ?thing")

    (Beat "choose-board" "choose-board" tari.id
     "You choose the board. Tari grins and points to its broad, dry face. ‘The long words will fit if we follow the edge,’ he says. Blythe likes the thought of Abel being able to stand back and see the whole thing. Abel waits beside her. Nobody has moved the sheet yet; it remains on the mat until you and Tari are ready."
     "The visitor chose the board; the sheet remains on the mat."
     :after #("compare-plans")
     :group "welcome-choice"
     :pattern "choose the board with ?thing")

    (Beat "board-sheet" "board-sheet" tari.id
     "You lift one end of the sheet and Tari lifts the other. This time he waits until you both have a grip. You spread the paper on the board, smoothing the middle crease with your palms. The blue welcome lies open above the grass, well away from the path. ‘Much better than my cord,’ Tari says. Abel can read every word."
     "The visitor and Tari moved the sheet onto the board."
     :after #("choose-board")
     :reveal #(#(sheet board))
     :pattern "spread the sheet with ?thing")

    (Beat "board-card" "board-card" blythe.id
     "Blythe sets her card on the board beside the sheet. There is room for the little clock without covering a letter. Abel leans in to see the blue hands. ‘That one tells a better time than some watches I've met,’ he says. Blythe taps the board near the card and smiles. The paper and card can both be seen from the verge."
     "Blythe placed her card beside the open sheet."
     :after #("board-sheet")
     :reveal #(#(card board))
     :pattern "set the card with ?thing")

    (Beat "board-end" "board-end" abel.id
     "Abel steps back onto the grass and reads the welcome once more. ‘I like having the whole thing in front of me,’ he says quietly. Tari stands beside the board rather than reaching for the cord again. Blythe points out the small clock, though Abel has already seen it. The sheet and card remain open on the board while the three neighbors share a laugh."
     "Abel enjoyed the welcome displayed on the board."
     :after #("board-card")
     :pattern "finish the board welcome with ?thing")

    (Beat "choose-hand" "choose-hand" abel.id
     "You choose to fold the sheet for Abel to carry. ‘Then I can have another look at home,’ he says. Blythe offers to give him the card as well, once the paper is folded. Tari lets the cord lie and comes to the mat. The choice has not moved anything: the sheet is still on the mat and Blythe still has her card."
     "The visitor chose a folded welcome; the sheet remains on the mat."
     :after #("compare-plans")
     :group "welcome-choice"
     :pattern "choose the folded welcome with ?thing")

    (Beat "fold-sheet" "fold-sheet" abel.id
     "You and Abel lift the sheet from the mat and bring its ends together. Tari holds a corner while you make one more fold along the old crease. Abel takes the folded paper in both hands. ‘That will fit under my arm,’ he says. The mat is clear, and the long blue words are hidden inside the fold rather than spread on the board."
     "The visitor and Abel folded the sheet; Abel holds it."
     :after #("choose-hand")
     :reveal #(#(sheet abel.id))
     :pattern "fold the sheet with ?thing")

    (Beat "hand-card" "hand-card" blythe.id
     "Blythe passes her card to Abel. He opens the last fold just enough to tuck it between the folds, with the little blue clock facing the paper. ‘Now the card won't fall out on the way,’ Blythe says. Abel closes his hand around the folded welcome. The card is no longer on view, but he knows exactly where he put it."
     "Blythe gave Abel the card, and he tucked it into the sheet."
     :after #("fold-sheet")
     :reveal #(#(card abel.id))
     :pattern "give the card through ?thing")

    (Beat "hand-end" "hand-end" abel.id
     "Abel slips the folded welcome under his arm and gives Blythe a quick smile. ‘I'll open it when I can give it a proper look,’ he says. Tari holds up the loose cord and Abel shakes his head with a laugh. ‘You can keep that part.’ The sheet and card go with Abel; the board remains empty on the verge."
     "Abel kept the folded welcome and card."
     :after #("hand-card")
     :pattern "finish the folded welcome with ?thing")

    (Beat "cord-mistake" "cord-mistake" tari.id
     "Tari turns the end of the cord over in his hand. ‘I thought pulling it would lift both ends,’ he says. ‘I didn't see that this end was slipping.’ He gives a short laugh at himself. ‘You had hold of the paper, and I still managed to bring it down.’ He remembers the blue side landing face up on the paving."
     "Tari explained the mistake he made with the cord."
     :after #("test-cord")
     :pattern "ask ?thing about the cord")

    (Beat "blythe-delay" "blythe-delay" blythe.id
     "‘I nearly brought the card with wet blue on it,’ Blythe says. She rubs a blue mark on her own finger. ‘Then I thought Abel might like the words to stay on the card instead of coming away on his hand.’ She was worried about being late, but she is pleased she waited. She had not seen Tari's attempt with the cord."
     "Blythe explained why she arrived late."
     :after #("blythe-arrives")
     :pattern "ask ?thing about being late")

    (Beat "abel-step" "abel-step" abel.id
     "Abel glances toward his home. ‘There's a high step at my door and no ramp,’ he says. ‘I'm happy to stand out here for a while before I go in.’ He looks at the board on the verge, then at the clear path. ‘And I want to know what all this blue paper was meant to be before I arrived.’"
     "Abel spoke about his high front step and staying outside."
     :after #("abel-arrives")
     :pattern "ask ?thing about his step")

    (Beat "board-idea" "board-idea" tari.id
     "Tari tells you he brought the low board out as a place to work on the sheet. ‘It's broad enough for the words, but I got the idea of hanging them where Abel would see them from farther away.’ He looks at the loose cord. ‘The board doesn't have to hang from anything. That is beginning to sound good to me.’"
     "Tari described why he brought the board."
     :after #("clear-sheet")
     :pattern "ask ?thing about the board")

    (Beat "clock-story" "clock-story" blythe.id
     "Blythe makes a little circle in the air with one finger. ‘The first clock I drew had no hands at all,’ she says. ‘I thought Abel might notice.’ She added the hands herself and waited for the blue to dry. ‘It's not a watch, and it doesn't have to tell the time. I just wanted him to know I was thinking of him.’"
     "Blythe described drawing the clock on her card."
     :after #("hear-card")
     :pattern "ask ?thing about the clock")

    (Beat "road-view" "road-view" abel.id
     "Abel says he saw Tari holding the cord as he came along the road, but he didn't see the sheet fall. ‘I was wondering if you were all trying to catch something,’ he says. ‘Then Blythe turned that card around, and I knew there was more to it.’ He smiles at her. He is glad he didn't hurry past without stopping."
     "Abel described what he saw on his approach."
     :after #("abel-arrives")
     :pattern "ask ?thing what he saw"))

  :rooms [road.id home.id]
  :closed [home.id]
  :cast {tari.id road.id blythe.id away abel.id away}
  :props {away None cord road.id patch road.id mat road.id board road.id
          sheet cord card blythe.id}
  :local {away (Entity "feature" "the far place" #("far place")
                       "A place out of sight along the road.")
          cord (Entity "feature" "the loose cord" #("cord")
                       "A length of cord Tari used for the welcome.")
          patch (Entity "feature" "the path patch" #("patch")
                        "A patch of paving on the public path.")
          mat (Entity "feature" "the verge mat" #("mat")
                      "A small mat on the grass verge beside the path.")
          board (Entity "feature" "the low board" #("board")
                        "A broad, dry board on the grass verge.")
          sheet (Entity "feature" "the welcome sheet" #("sheet")
                        "A long paper sheet with blue welcome words.")
          card (Entity "feature" "the blue card" #("card")
                       "A card with blue words and a small clock.")}
  :fixtures [away cord patch mat board sheet card]
  :open-holders {cord "on" patch "on" mat "on" board "on"}
  :aliases {abel.id #("abel") tari.id #("tari") blythe.id #("blythe")}
  :answers {"where is the welcome sheet" sheet-place
            "where is the blue card" card-place
            "is the path clear" path-state
            "has abel arrived" abel-state
            "what is the plan" plan-state
            "what did blythe write" card-words}
  :village v))

(setv common
 #("test the cord with tari"
   "where is the welcome sheet"
   "clear the sheet with tari"
   "where is the welcome sheet"
   "watch for blythe with tari"
   "hear the card from blythe"
   "spot abel with tari"
   "welcome home with abel"
   "weigh the welcome with blythe"
   "where is the welcome sheet"))

(setv walkthroughs
 {"board-end"
  (+ common
     #("choose the board with tari"
       "where is the welcome sheet"
       "spread the sheet with tari"
       "where is the welcome sheet"
       "where is the blue card"
       "set the card with blythe"
       "where is the blue card"
       "finish the board welcome with abel"))
  "hand-end"
  (+ common
     #("choose the folded welcome with abel"
       "where is the welcome sheet"
       "fold the sheet with abel"
       "where is the welcome sheet"
       "where is the blue card"
       "give the card through blythe"
       "where is the blue card"
       "finish the folded welcome with abel"))})

(setv optional-walkthroughs
 {"board-end"
  (+ common
     #("ask tari about the cord"
       "ask blythe about being late"
       "ask abel about his step"
       "ask tari about the board"
       "ask blythe about the clock"
       "ask abel what he saw"
       "choose the board with tari"
       "where is the welcome sheet"
       "spread the sheet with tari"
       "where is the welcome sheet"
       "where is the blue card"
       "set the card with blythe"
       "where is the blue card"
       "finish the board welcome with abel"))
  "hand-end"
  (+ common
     #("ask tari about the cord"
       "ask blythe about being late"
       "ask abel about his step"
       "ask tari about the board"
       "ask blythe about the clock"
       "ask abel what he saw"
       "choose the folded welcome with abel"
       "where is the welcome sheet"
       "fold the sheet with abel"
       "where is the welcome sheet"
       "where is the blue card"
       "give the card through blythe"
       "where is the blue card"
       "finish the folded welcome with abel"))})
