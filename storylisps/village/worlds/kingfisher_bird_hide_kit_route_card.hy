"Salma's Gray Edge"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "kingfisher-bird-hide-kit-route-card")
      hide (v.fact "kingfisher-bird-hide")
      road (v.fact "leat-road")
      way (v.fact "kingfisher-way")
      salma (v.fact "salma-saab")
      fia (v.fact "fia-saab"))

(assert (= (card.one "owner") hide.id))
(assert (and (card.allowed? "shift" salma.id)
             (not (card.allowed? "take" salma.id))))
(assert (and (= (card.attribute "base") "card")
             (= (card.attribute "face") "plain")
             (= (card.attribute "back") "plain")))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get fia.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in way.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-bird-hide-kit-route-card"
                     "kingfisher-bird-hide"
                     "leat-road"
                     "kingfisher-way"
                     "salma-saab"
                     "fia-saab")
      tray "gray-edge-tray"
      board "gray-edge-board"
      ground "gray-edge-ground"
      screen "gray-edge-screen"
      pointer "gray-edge-pointer")

(defn card-place [w]
  (if (and (= (.get w.positions card.id) board)
           (= (.get w.positions screen) board))
    "The route card is on the board, hidden under the paper screen."
    (at-item w card.id)))

(defn screen-place [w]
  (at-item w screen))

(defn pointer-place [w]
  (at-item w pointer))

(defn prediction [w]
  (cond
    (in "predict-visible" w.story)
      "You predicted that the two sides would look different, and chose to watch the turn."
    (in "predict-hidden" w.story)
      "You predicted that the two sides would look alike, and chose a turn under the screen."
    True
      "You haven't made a prediction yet."))

(defn result [w]
  (cond
    (in "uncover-card" w.story)
      "After the hidden turn, the exposed side looked plain. Its appearance didn't tell you which side was up."
    (in "hidden-turn" w.story)
      "Salma has turned the card under the screen. The result is still hidden."
    (in "cover-card" w.story)
      "The card is under the screen; Salma hasn't turned it there yet."
    (in "return-card" w.story)
      "You watched both turns. The sides looked alike, but watching let you follow which side was up."
    (in "visible-turn" w.story)
      "The other side also looked plain. You know it is the other side because you watched the turn."
    True
      "The chosen test hasn't shown a result yet."))

(defn salma-guess [w]
  (if (or (in "visible-turn" w.story) (in "uncover-card" w.story))
    "Salma thought the gray edge would show which side was up. The test didn't show that."
    "Salma thinks the gray edge may show which side is up. She hasn't seen the result of a test yet."))

(setv story-type
  (connected-story
    "Salma's Gray Edge"
    road.id
    "A cream card turns in Salma's hand and catches on her sleeve. She saves it before it reaches the pavement. ‘There! The gray edge tells me which side is up,’ she says. Fia looks at the oval card, then at Salma. ‘Does it?’ Salma has brought the Bird Hide route card outside for a moment and sets it on a tray. Fia has a sheet of paper. Both of them want you to help find out."
    "Make a prediction and test whether the route card's appearance shows which side is up."
    {"visible-end" #("watched-turn"
                     "The card rests on the tray, with the pointer beside it. Fia keeps her eye on it as Salma smiles.")
     "hidden-end" #("hidden-turn"
                    "The card rests on the board and the screen is off it. Fia looks from the plain card to Salma, still with a smile.")}
    #(
      (Beat "hear-guess" "hear-guess" salma.id
        "Salma runs a finger beside the card without covering it. ‘I thought I saw more gray on one side when I caught it. If I turn it over, I think we'll see a difference.’ Fia leans in. ‘The edge goes all the way around, though.’ Salma gives her a quick smile. ‘Then let's find out instead of having an argument.’"
        "Salma made a guess about the gray edge."
        :pattern "ask ?thing about the card")

      (Beat "set-screen" "set-screen" fia.id
        "Fia offers you her sheet of paper. You set it on a clear patch of pavement beside the small board. It is wide enough to cover the board, but for now it lies flat, clear of the card. ‘We could hide a turn under that,’ she says. ‘Or we could watch every bit of it.’ Salma keeps her hands away while you settle the sheet."
        "The paper screen is on the pavement."
        :after #("hear-guess")
        :reveal #(#(screen ground))
        :pattern "lay the screen with ?thing")

      (Beat "study-edge" "study-edge" salma.id
        "Salma points to the thin gray edge. The face showing on the tray is cream and plain, and the card has a rounded oval shape. ‘I may have been too quick,’ she says, ‘but I still think the other side will look different.’ She doesn't turn it yet. Fia holds her head level with the tray, trying to see where the gray begins."
        "Salma showed the edge without turning the card."
        :after #("set-screen")
        :pattern "study the edge with ?thing")

      (Beat "offer-tests" "offer-tests" fia.id
        "Fia points first to the open tray, then to the sheet. ‘We can watch Salma turn it and follow the sides with our eyes. Or we can cover it, let her turn it, and see what the uncovered card tells us.’ She thinks the sides will look alike. Salma wants you to say what you expect before she moves the card."
        "Fia offered a watched turn or a hidden turn."
        :after #("study-edge")
        :pattern "compare the tests with ?thing")

      (Beat "predict-visible" "predict-visible" salma.id
        "You predict that the sides will look different, and choose to watch Salma turn the card. She nods toward the board. ‘I'll move it there as I turn it. Keep your eyes on it; I won't cover either hand.’ Fia places a finger beside the tray, well away from the card. The card itself hasn't moved yet."
        "You predicted a visible difference and chose the watched test."
        :after #("offer-tests")
        :group "gray-edge-test"
        :pattern "predict a difference with ?thing")

      (Beat "visible-turn" "visible-turn" salma.id
        "Salma lifts the card by its edge and turns it onto the board. You can follow the movement from the tray to the board: the side that faced down now faces up. It is cream and plain too. Salma blinks. ‘Oh! I was sure that gray would give me a clue.’ Fia grins, but lets her look before saying anything."
        "Salma turned the card onto the board where everyone could see it."
        :after #("predict-visible")
        :reveal #(#(card.id board))
        :pattern "watch the turn with ?thing")

      (Beat "mark-place" "mark-place" fia.id
        "Fia offers you the small paper pointer from the tray. You lay it beside the card on the board, with its point toward the oval. ‘That tells us where we saw the second side,’ she says. It doesn't mark the card and it cannot tell the two sides apart. Salma looks closely at the edge again, then shakes her head."
        "You moved the pointer beside the card on the board."
        :after #("visible-turn")
        :reveal #(#(pointer board))
        :pattern "place the pointer with ?thing")

      (Beat "return-card" "return-card" salma.id
        "At your request Salma turns the card once more and sets it back on the tray. You watch it all the way. The pointer stays on the board, marking where the card was after the first turn. ‘Now the first side is up again,’ Fia says. ‘I know because I watched, not because I can see a mark.’ Salma agrees."
        "Salma turned the card back onto the tray."
        :after #("mark-place")
        :reveal #(#(card.id tray))
        :pattern "follow another turn with ?thing")

      (Beat "visible-end" "visible-end" fia.id
        "You bring the pointer back from the board and lay it beside the card on the tray. Fia follows its point with one finger. ‘If I had looked away, the pointer wouldn't have told me which side was up.’ Salma laughs quietly. ‘And my gray edge wouldn't have helped either.’ The card and pointer remain together on the tray."
        "The watched test ends with the card and pointer on the tray."
        :after #("return-card")
        :reveal #(#(pointer tray))
        :pattern "finish the watched test with ?thing")

      (Beat "predict-hidden" "predict-hidden" fia.id
        "You predict that the sides will look alike, and choose the turn under the screen. Fia presses her lips together to keep from giving Salma an answer. ‘We'll look after the turn, not during it,’ she says. Salma points to the board and waits for you to help with the sheet. The card is still on the tray."
        "You predicted alike sides and chose the hidden test."
        :after #("offer-tests")
        :group "gray-edge-test"
        :pattern "predict matching sides with ?thing")

      (Beat "cover-card" "cover-card" fia.id
        "Salma moves the card from the tray to the board without turning it. You and Fia lift the paper screen from the pavement and lay it over the board. The card disappears beneath it. ‘Now don't look under there,’ Fia says, holding one edge of the sheet up just enough for Salma's hand. The paper gives a dry little rustle."
        "The card is on the board under the screen."
        :after #("predict-hidden")
        :reveal #(#(card.id board) #(screen board))
        :pattern "cover the card with ?thing")

      (Beat "hidden-turn" "hidden-turn" salma.id
        "Salma slips her hand under the sheet. There is a soft scrape against the board. ‘I turned it over once,’ she says. You couldn't see the card while she did it, and the screen still covers it. Fia lets the edge of the paper settle again. ‘All right,’ she says, ‘now let's see what the card can tell us.’"
        "Salma turned the covered card once."
        :after #("cover-card")
        :pattern "request the hidden turn from ?thing")

      (Beat "uncover-card" "uncover-card" fia.id
        "You and Fia lift the sheet away and lay it on the pavement. The card remains on the board, cream side up. ‘That looks just the same,’ Fia says. Salma bends close to the gray edge. She cannot point to a difference that tells her which side is showing. She knows she turned it, but the exposed side alone doesn't say so."
        "The card is visible on the board after the hidden turn."
        :after #("hidden-turn")
        :reveal #(#(screen ground))
        :pattern "uncover the board with ?thing")

      (Beat "hidden-end" "hidden-end" salma.id
        "Salma leaves the card on the board. ‘I thought the gray would tell us, but I can't see it telling us anything about the side.’ Fia points at the sheet on the pavement. ‘You knew because you turned it. I only saw the card before and after.’ Salma gives Fia a quick smile. ‘You were right to ask me to try.’"
        "The hidden test ends with the card on the board."
        :after #("uncover-card")
        :pattern "finish the hidden test with ?thing")

      (Beat "edge-memory" "edge-memory" fia.id
        "Fia remembers Salma catching the card against her sleeve. ‘I saw a flash of gray, but it happened so fast that I couldn't tell you which part I saw.’ She curls a finger in the air to show the card turning. ‘I didn't want to say Salma was wrong just because I hadn't seen it the same way.’"
        "Fia described what she saw when Salma caught the card."
        :after #("hear-guess")
        :pattern "ask ?thing about the catch")

      (Beat "card-shape" "card-shape" salma.id
        "‘It's an oval, not a square,’ Salma says, drawing the shape in the air. ‘There isn't a corner I can point to and say that's the top.’ She smiles at Fia. ‘I should have stopped to look before I made my guess.’ The card has a firm edge and a light surface without a shine; Salma doesn't need to bend it to show the shape."
        "Salma described the card's oval shape."
        :after #("hear-guess")
        :pattern "ask ?thing about the shape")

      (Beat "screen-talk" "screen-talk" fia.id
        "Fia rubs a thumb and finger together, remembering the dry sound of the sheet. ‘Paper is good for hiding a small thing, but it doesn't make the thing disappear,’ she says. ‘Someone under it might know what their hand is doing. The rest of us only know what we were told and what we can see when it's lifted.’"
        "Fia explained what the screen can hide."
        :after #("set-screen")
        :pattern "ask ?thing about the screen")

      (Beat "guide-talk" "guide-talk" salma.id
        "Salma says the card is a guide kept at the Bird Hide. ‘I brought it out for a moment, and I want it back in good order. I can shift it while we try this.’ She looks at the light card and then at the road. ‘I nearly let it go when it caught my sleeve. That would have made a very different test.’"
        "Salma explained why she is handling the guide."
        :after #("hear-guess")
        :pattern "ask ?thing about the guide")

      (Beat "edge-talk" "edge-talk" fia.id
        "Fia traces an oval in the air. ‘The gray goes around the edge. I thought that meant it might be there whichever way up the card was.’ She pauses. ‘But thinking that isn't the same as turning it and seeing.’ She gives Salma a warm look. ‘I like that we can try, even if one of us has guessed wrong.’"
        "Fia explained why she questioned the gray edge."
        :after #("study-edge")
        :pattern "ask ?thing about the gray")

      (Beat "watch-talk" "watch-talk" fia.id
        "‘Watching a turn and looking after a hidden turn aren't quite the same,’ Fia says. She turns her empty hand over slowly, then puts it behind her back. ‘If you see my hand go over, you can follow it. If you don't see it, you have to use what I say or what my hand looks like afterward.’ She brings her hand back into view."
        "Fia compared watching a movement with looking afterward."
        :after #("offer-tests")
        :pattern "ask ?thing about watching")

      (Beat "pointer-talk" "pointer-talk" salma.id
        "Salma points to the little paper pointer. ‘That can show a place. It can't change the card or put a mark on either side.’ She holds her hands apart to show the difference. ‘If we use it, we should remember who put it there and what they were pointing at. Otherwise it is just a bit of paper with a point.’"
        "Salma explained what the pointer can show."
        :after #("offer-tests")
        :pattern "ask ?thing about the pointer")
      )
    :rooms [road.id way.id hide.id]
    :cast {salma.id road.id fia.id road.id}
    :props {card.id tray
            tray road.id
            board road.id
            ground road.id
            screen fia.id
            pointer tray}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray on the pavement, with room for the card and pointer.")
            board (Entity "feature" "the test board" #("board")
                    "A flat board beside the tray.")
            ground (Entity "feature" "the clear patch" #("patch")
                     "A clear patch of pavement beside the board.")
            screen (Entity "feature" "the paper screen" #("screen" "sheet")
                     "A sheet of paper wide enough to cover the board.")
            pointer (Entity "feature" "the paper pointer" #("pointer")
                      "A small piece of paper with a point. It has no mark for either side of the card.")}
    :details {card.id "The Bird Hide route card is a light cream oval with a gray edge. Its face and back are plain."}
    :aliases {salma.id #("salma")
              fia.id #("fia")
              card.id #("route card" "card")}
    :fixtures [card.id tray board ground screen pointer]
    :open-holders {tray "on" board "on" ground "on"}
    :holder-covers {board screen}
    :answers {"where is the route card" card-place
              "where is the screen" screen-place
              "where is the pointer" pointer-place
              "what did we predict" prediction
              "what did the test show" result
              "what did salma guess" salma-guess}
    :village v))

(setv common
  #("ask salma about the card"
    "where is the screen"
    "lay the screen with fia"
    "where is the screen"
    "study the edge with salma"
    "compare the tests with fia"))

(setv walkthroughs
  {"visible-end"
    (+ common
       #("predict a difference with salma"
         "what did we predict"
         "where is the route card"
         "watch the turn with salma"
         "where is the route card"
         "what did the test show"
         "where is the pointer"
         "place the pointer with fia"
         "where is the pointer"
         "where is the route card"
         "follow another turn with salma"
         "where is the route card"
         "where is the pointer"
         "finish the watched test with fia"))
   "hidden-end"
    (+ common
       #("predict matching sides with fia"
         "what did we predict"
         "where is the route card"
         "where is the screen"
         "cover the card with fia"
         "where is the route card"
         "where is the screen"
         "request the hidden turn from salma"
         "what did the test show"
         "where is the screen"
         "uncover the board with fia"
         "where is the screen"
         "where is the route card"
         "what did the test show"
         "finish the hidden test with salma"))})

(setv optional-walkthroughs
  {"visible-end"
    (+ #("ask salma about the card"
         "ask fia about the catch"
         "ask salma about the shape"
         "ask salma about the guide"
         "where is the screen"
         "lay the screen with fia"
         "where is the screen"
         "ask fia about the screen"
         "study the edge with salma"
         "ask fia about the gray"
         "compare the tests with fia"
         "ask fia about watching"
         "ask salma about the pointer")
       #("predict a difference with salma"
         "where is the route card"
         "watch the turn with salma"
         "where is the route card"
         "what did salma guess"
         "where is the pointer"
         "place the pointer with fia"
         "where is the pointer"
         "where is the route card"
         "follow another turn with salma"
         "where is the route card"
         "where is the pointer"
         "finish the watched test with fia"))})
