"Nila shares a three-place puzzle without giving away its answer."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) book (v.fact "nila-kaur-puzzle-book") nila (v.one book.id "owner") pencil (v.fact "nila-kaur-pencil")
 home (v.one nila.id "home") way (v.one home.id "street") mira (v.fact "mira-kaur") selma (v.fact "selma-kaur")
 hall (v.fact "copper-notice-room") green (v.one hall.id "street") ula (v.one hall.id "stewards")
 screen (v.fact "copper-notice-room-folding-screen") screen-marker (v.fact "copper-notice-room-folding-screen-location-marker")
 board (v.fact "copper-notice-room-pinboard") board-marker (v.fact "copper-notice-room-pinboard-location-marker")
 bench (v.fact "copper-notice-room-long-bench") brush (v.fact "copper-notice-room-long-bench-bench-brush")
 slate (v.fact "copper-notice-room-kit-booking-slate")
 cards "nila-three-cards" row "nila-three-row" clues "nila-three-clues" answer "nila-three-answer" pocket "nila-three-pocket")
(assert (= (book.one "owner") nila.id)) (assert (book.allowed? "lend" nila.id))
(assert (not (book.allowed? "take" mira.id)))
(assert (= (v.initial-placement book.id) #(home.id "desk")))
(assert (= (pencil.one "owner") nila.id))
(assert (= (nila.one "sibling") mira.id))
(assert (= (nila.one "grandparent") selma.id))
(assert (= (get hall.fields "access") "public")) (assert (hall.allowed? "manage" ula.id))
(assert (in green.id (way.targets "joins")))
(for [item [screen-marker board-marker brush slate]] (assert (= (item.one "owner") hall.id))
 (assert (item.allowed? "shift" ula.id)) (assert (not (item.allowed? "take" nila.id))))

(defn result-answer [w]
 (cond (in "let-them-try" w.story) "Nila leaves separate cards and clues for a visitor to solve; the answer remains in her own book."
       (in "tell-one-clue" w.story) "Nila gives the first clue aloud and lets Mira lead the next turn; the book stays with Nila."
       (in "show-solution" w.story) "Nila lends the separate solution strip to Selma for one explanation and keeps her own book."
       True "Nila has not chosen how much of the puzzle to share."))
(defn solution-answer [w]
 (if (in "test-clues" w.story) "The cup is first, the book is in the middle, and the hat is last. The two clues rule out the other arrangements." "The two clues have not yet been tested against the three places."))
(defn choice-answer [w]
 (cond (in "choose-clues" w.story) "Nila chose to share clues without showing the solution first."
       (in "choose-explain" w.story) "Nila chose to prepare a separate solution strip for Selma to explain."
       True "Nila has not chosen whether to share clues first or prepare an explanation."))
(setv story-type
 (connected-story "Three Places for Nila" way.id
  (str "Nila has a puzzle in her own book: a cup, a book, and a hat must sit in three places. The cup is before the book, and the hat is after the book. Mira wants to guess at once. Selma would like to explain why a guess works, not just announce it. Nila wants the others to enjoy the puzzle without taking her book or seeing the answer page before they are ready.")
  "Help Nila test the clues and choose how to share the puzzle."
  {"let-them-try" #("three-cards-for-a-visitor" "A visitor places the cup first, tries the hat in the middle, then notices that the book must be before it. They change the order themselves. Nila keeps the answer page closed while they work.")
   "tell-one-clue" #("a-clue-passed-aloud" "Nila gives the first clue and Mira repeats it before moving a card. Selma waits until Mira asks for the second. The answer comes from the players rather than from a page turned too soon.")
   "show-solution" #("a-solution-with-a-reason" "Selma points to the book in the middle and reads both clues against it. Mira checks each one in turn. Nila gets the separate strip back after the explanation; her own book was never passed around.")}
  #((Beat "ask-nila" "ask-about-puzzle" nila.id
     (+ "Nila opens her " (book.attribute "hue" "spring-morning") " puzzle book to the question, keeping a finger over the next page. ‘I brought it from my desk at home,’ she says. ‘It is mine, and I can decide when to show the answer.’ Mira asks to borrow it. Nila says not yet, but offers to make separate cards. Selma says she can help test the clues without looking at the answer page.")
     "Nila owns the book and offers separate cards rather than lending its answer page." :pattern "ask ?thing about the puzzle")
    (Beat "hear-clues" "hear-the-clues" nila.id
     "Nila reads: ‘The cup is before the book. The hat is after the book.’ Mira puts the cup in the middle and the book first. Selma repeats the first clue: the cup must be before the book, not after it. Mira swaps those two and asks where the hat can go. Nila says the players may make mistakes; the clues are for checking a guess, not for catching anyone out."
     "The clues place the cup before the book and the hat after the book." :after #("ask-nila") :pattern "hear the clues from ?thing")
    (Beat "make-cards" "make-three-cards" nila.id
     (+ "With her own " (pencil.attribute "hue" "spring-morning") " pencil, Nila draws a cup, a book, and a hat on three separate cards. She keeps the pencil and closes her puzzle book. Mira asks before moving the cards. Nila says they may be used for the puzzle at the notice room, but that does not lend her book. Selma draws three empty places on a separate row so everyone can see where a card may go.")
     "Nila makes separate cards and keeps ownership of her book and pencil." :after #("hear-clues") :reveal #(#(cards way.id) #(row way.id)) :pattern "make three cards with ?thing")
    (Beat "test-clues" "test-both-clues" mira.id
     "Mira puts the book at the left end. The cup must be before it, but there is no place there, so that arrangement fails. She puts the book at the right end. Now the hat has no place after it. She moves the book to the middle, cup before it and hat after it. Selma reads both clues against the row. Each is satisfied, and the two end positions for the book have already been ruled out."
     "Testing the two end positions leaves the book in the middle, cup first, hat last." :after #("make-cards") :pattern "test both clues with ?thing")
    (Beat "ask-ula" "ask-about-room" ula.id
     (+ "Ula manages the public notice room at " (get hall.fields "address") ". She checks its booking slate on the hook and offers the family a short period before the next group. ‘Keep the route past the folding screen clear and take down any separate puzzle card when you finish,’ she says. The slate belongs to the room and remains where other visitors can check it. Nila brings the separate cards, not an invitation to take her book.")
     "Ula offers the public room for a short puzzle while protecting the passage and next booking." :after #("test-clues") :reveal #(#(nila.id green.id) #(mira.id green.id) #(selma.id green.id) #(cards green.id) #(row green.id) #(book.id nila.id) #(pencil.id nila.id)) :pattern "ask ?thing about the room")
    (Beat "check-screen" "check-screen-passage" screen-marker.id
     (+ "The " (screen-marker.attribute "hue" "spring-morning") " folding-screen marker stays on its shelf. Nila carries the row upright through the passage while Mira walks beside her. It fits without touching the screen when they go one at a time. Ula asks them to keep the finished game at the bench or board, not across this route. Selma waits until both have passed before she follows.")
     "The puzzle row can pass the screen upright while the public passage stays clear." :after #("ask-ula") :pattern "check the passage by ?thing")
    (Beat "check-bench" "ask-about-bench" brush.id
     "Ula clears one end of Long Bench with the hall's brush and returns it to its shelf. Nila lays out the row and checks that Selma can reach each card without leaning over another player. Mira sits at the side, leaving space for a visitor to watch. ‘No one needs to solve it standing in the doorway,’ Selma says. Ula confirms that the other end of the bench remains available."
     "Ula prepares a reachable puzzle place and returns the hall brush." :after #("check-screen") :reveal #(#(cards bench.id) #(row bench.id)) :pattern "ask ula about ?thing")
    (Beat "check-board" "check-board-space" board-marker.id
     (+ "The " (board-marker.attribute "hue" "spring-morning") " pinboard marker belongs to the hall and stays on its shelf. Ula indicates a separate space where a temporary clue card could be read. Nila checks that a person can stand to the side without covering the route. She decides not to attach the puzzle book: ‘The page is mine; a clue card is the part I can share.’ Ula agrees to take any temporary card down before the next booking.")
     "A separate clue card can be shown temporarily while Nila keeps her book." :after #("check-bench") :pattern "check the board by ?thing")
    (Beat "choose-clues" "choose-clues-first" nila.id
     "Nila chooses to give the clues first and keep the solution covered. Mira agrees not to turn the book over while someone is guessing. Selma asks whether she can still help if a player gets stuck. ‘Repeat a clue or ask what has no place,’ Nila says. ‘Don't move the cards for them unless they ask.’ They set aside the solution-strip explanation for this round."
     "Nila chooses a clue-first round and asks helpers not to reveal or move the answer unasked." :after #("test-clues") :group "early-sharing" :pattern "choose clues first with ?thing")
    (Beat "choose-explain" "choose-an-explanation" nila.id
     "Nila chooses to prepare an explanation for Selma. She writes CUP, BOOK, HAT on a separate strip and adds a small arrow between each word. ‘You may use this strip to explain once,’ she says. ‘Please give it back after the group has heard it. My book is not part of the loan.’ Selma accepts those terms and leaves the strip face down until the players ask to see the solution."
     "Nila chooses a separate solution strip for one explanation, to be returned afterward." :after #("test-clues") :group "early-sharing" :reveal #(#(answer nila.id)) :pattern "choose an explanation with ?thing")
    (Beat "make-clue-card" "write-the-clues" nila.id
     "Nila writes the two clues on a separate card: CUP BEFORE BOOK and HAT AFTER BOOK. Mira reads them without looking into the book and checks the words against the three pictures. Selma suggests leaving a gap between the lines so a finger can follow one clue at a time. Nila agrees and rewrites the card. The book and its answer page remain closed beside her."
     "A separate clue card shows both rules without revealing the solution." :after #("choose-clues") :reveal #(#(clues bench.id)) :pattern "write the clues with ?thing")
    (Beat "practice-hint" "practice-a-hint" selma.id
     "Mira deliberately puts the book at the end of the row. Selma asks, ‘Where can the cup go before it?’ Mira looks at the empty side and moves the book to the middle. Selma does not touch the cards. Nila says that question helped Mira test a choice rather than merely being told an answer. They agree the second clue can be checked the same way if a player asks."
     "Selma practices a hint that lets a player find the missing place without moving their cards." :after #("choose-clues") :pattern "practice a hint with ?thing")
    (Beat "practice-aloud" "practice-speaking-clues" mira.id
     "Nila reads the cup clue once. Mira repeats it, then points to a place where the cup could go. Selma asks her to finish that thought before hearing the hat clue. Mira moves the cup and asks for the second line. This time she checks where the hat can go without moving the book first. They find that speaking a clue and waiting gives a player time to use it."
     "Nila and Mira practice giving one clue at a time and waiting for a player's response." :after #("choose-clues") :pattern "practice speaking clues with ?thing")
    (Beat "practice-explanation" "practice-the-explanation" selma.id
     "Selma turns the separate strip over with Nila's permission. She puts the book card in the middle and reads: cup before book, hat after book. Mira asks why the book cannot be at either end. Selma moves it to each end in turn and shows the missing place. Nila likes that the explanation includes the failed arrangements. Selma turns the strip face down again and promises to return it after the one explanation."
     "Selma practices explaining why both end positions fail, then returns the strip face down." :after #("choose-explain") :pattern "practice the explanation with ?thing")
    (Beat "discuss-puzzle" "discuss-the-puzzle" nila.id
     "Nila checks that everyone knows the next group's time on the hall slate. If she chose clues first, they can leave the separate cards for a visitor or speak the clues one by one. If she chose an explanation, Selma can use the separate solution strip once and return it. In every case, Nila keeps her book. Mira says she prefers a chance to guess; Selma says she likes seeing why a guess works. Nila chooses which experience to prepare today."
     "The early sharing choice determines whether Nila prepares a clue-first game or a solution explanation." :after #("check-bench") :pattern "discuss the puzzle with ?thing")
    (Beat "let-them-try" "set-the-card-puzzle" nila.id
     "Nila places the three cards in a small pocket beside the empty row and leaves the two clues visible. A visitor can put the cards in any order, then check each clue without opening Nila's book. Mira offers a hint only if asked. Ula checks that the bench and route remain usable and agrees to remove the separate clue card before the next booking. Nila keeps her book and pencil."
     "Separate cards and clues let a visitor test the puzzle while Nila keeps her book." :after #("discuss-puzzle" "make-clue-card" "practice-hint") :group "puzzle-result" :reveal #(#(cards pocket) #(pocket bench.id) #(clues bench.id) #(book.id nila.id)) :pattern "set the card puzzle with ?thing")
    (Beat "tell-one-clue" "give-clues-aloud" mira.id
     "Nila reads the cup clue and waits while Mira places a card. Mira asks for the second clue, then tests the hat's position. Selma watches without moving the row. Nila keeps the book closed and gives no answer until Mira has checked both clues herself. The group can repeat the short game aloud for another visitor, and Ula knows the bench is free again before the next booking."
     "Nila gives clues one at a time while Mira controls the card moves." :after #("discuss-puzzle" "practice-aloud") :group "puzzle-result" :reveal #(#(cards bench.id) #(row bench.id) #(book.id nila.id)) :pattern "give the clues aloud with ?thing")
    (Beat "show-solution" "explain-the-solution" selma.id
     "Nila hands Selma the separate solution strip for the agreed explanation. Selma shows why the book cannot occupy either end, then places cup, book, and hat in the remaining order. Mira checks both clues. Selma returns the strip to Nila immediately afterward, as agreed. The puzzle book remains in Nila's hands, and Ula clears the separate cards before the next group needs the bench."
     "Selma uses and returns Nila's separate solution strip; Nila keeps her book." :after #("discuss-puzzle" "practice-explanation") :group "puzzle-result" :reveal #(#(answer nila.id) #(book.id nila.id) #(cards bench.id)) :pattern "explain the solution with ?thing"))
  :rooms [way.id home.id green.id hall.id screen.id board.id bench.id] :closed [home.id] :cast {nila.id way.id mira.id way.id selma.id way.id ula.id green.id}
  :props {book.id way.id pencil.id way.id screen-marker.id None board-marker.id None brush.id None slate.id None cards None row None clues None answer None pocket bench.id}
  :local {cards (Entity "item" "the three picture cards" #("cards") "A cup, a book, and a hat each have a card.") row (Entity "feature" "the three place row" #("row") "Three empty places for the picture cards.") clues (Entity "item" "the clue card" #("clue card") "The cup is before the book; the hat is after the book.") answer (Entity "item" "the solution strip" #("solution strip") "The strip gives cup, book, hat and belongs to Nila.") pocket (Entity "feature" "the card pocket" #("pocket") "A separate pocket holds the three cards until a visitor tries.")}
  :fixtures [book.id pencil.id screen-marker.id board-marker.id brush.id slate.id cards clues answer] :open-holders {pocket "in"}
  :aliases {nila.id #("nila") mira.id #("mira") selma.id #("selma") ula.id #("ula") book.id #("puzzle book") pencil.id #("pencil") screen-marker.id #("screen marker") board-marker.id #("board marker") brush.id #("bench brush") slate.id #("booking slate")}
  :answers {"how is the puzzle shared" result-answer "what is the tested order" solution-answer "what did nila choose first" choice-answer "where is nila's puzzle book" (fn [w] (at-item w book.id)) "where is the booking slate" (fn [w] (at-item w slate.id))}
  :village v))
(setv entry-room way.id anchor-facts #("nila-kaur-puzzle-book" "nila-kaur-pencil" "nila-kaur" "mira-kaur" "selma-kaur" "copper-notice-room" "ula-dunn" "copper-notice-room-folding-screen-location-marker" "copper-notice-room-pinboard-location-marker" "copper-notice-room-long-bench-bench-brush" "copper-notice-room-kit-booking-slate"))
(setv walkthroughs {"let-them-try" #("Ask Nila Kaur about the puzzle." "Hear the clues from Nila Kaur." "Make three cards with Nila Kaur." "Test both clues with Mira Kaur." "Go to Bell Green." "Ask Ula Dunn about the room." "Go to Copper Notice Room." "Go to Folding Screen." "Check the passage by Folding Screen location marker." "Go to Copper Notice Room." "Go to Long Bench." "Ask ula about Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Discuss the puzzle with Nila Kaur." "Choose clues first with Nila Kaur." "Write the clues with Nila Kaur." "Practice a hint with Selma Kaur." "Set the card puzzle with Nila Kaur.")
 "tell-one-clue" #("Ask Nila Kaur about the puzzle." "Hear the clues from Nila Kaur." "Make three cards with Nila Kaur." "Test both clues with Mira Kaur." "Go to Bell Green." "Ask Ula Dunn about the room." "Go to Copper Notice Room." "Go to Folding Screen." "Check the passage by Folding Screen location marker." "Go to Copper Notice Room." "Go to Long Bench." "Ask ula about Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Discuss the puzzle with Nila Kaur." "Choose clues first with Nila Kaur." "Practice speaking clues with Mira Kaur." "Give the clues aloud with Mira Kaur.")
 "show-solution" #("Ask Nila Kaur about the puzzle." "Hear the clues from Nila Kaur." "Make three cards with Nila Kaur." "Test both clues with Mira Kaur." "Go to Bell Green." "Ask Ula Dunn about the room." "Go to Copper Notice Room." "Go to Folding Screen." "Check the passage by Folding Screen location marker." "Go to Copper Notice Room." "Go to Long Bench." "Ask ula about Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Discuss the puzzle with Nila Kaur." "Choose an explanation with Nila Kaur." "Practice the explanation with Selma Kaur." "Explain the solution with Selma Kaur.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
