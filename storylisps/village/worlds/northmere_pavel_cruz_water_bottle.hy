"Bea's Vanishing Pattern."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "pavel-cruz-water-bottle")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      mat "vanish-fold-mat"
      board "vanish-fold-board"
      tray "vanish-fold-tray"
      card "vanish-fold-card")

(assert (and (= (bottle.one "owner") pavel.id)
             (bottle.allowed? "lend" pavel.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "face") "plain")
             (= (bottle.attribute "back") "plain")))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (pavel.one "home") home.id)))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("pavel-cruz-water-bottle" "pavel-cruz" "bea-cruz"
                     "northmere-21-northmere-lane" "northmere-lane"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn card-place [w]
  (+ (at-item w card)
     " "
     (cond
       (in "turn-card" w.story) "The card is flat, with its blank back up."
       (in "fold-card" w.story) "The card is folded, with the pattern inside."
       (in "unfold-card" w.story) "The card is open, with the pattern up."
       True "The card is folded, with the pattern inside.")))

(defn pattern-state [w]
  (cond
    (in "turn-card" w.story)
      "Bea's pattern is on the other side of the flat card. The blank back is up."
    (in "fold-card" w.story)
      "The pattern is inside the fold. The outside of the card is blank."
    (in "unfold-card" w.story)
      "The card is open and the blue pattern is visible."
    True
      "The card is folded. Its blank outside is visible, but the pattern is not."))

(defn show-plan [w]
  (cond
    (in "end-bea" w.story)
      "Bea has the bottle for another turn of the show. Her card is flat, blank side up."
    (in "end-loan" w.story)
      "You have the bottle on loan for the show. Bea's card is folded, pattern inside."
    (in "choose-turn" w.story)
      "Bea chose a turn: the flat card will show its blank back. Pavel will offer Bea his bottle."
    (in "choose-fold" w.story)
      "Bea chose a fold: the pattern will be inside the card. Pavel will offer you his bottle."
    (in "plan-show" w.story)
      "Bea is choosing between a folded card and a turned card. Pavel has offered his bottle for the show."
    True
      "Bea has not chosen a show yet."))

(defn bea-saw [w]
  (cond
    (in "spot-pattern" w.story)
      "After the card was opened, Bea saw three blue marks. Before that, she saw only the blank outside."
    (in "try-pattern" w.story)
      "Bea looked at the folded card and saw its blank outside. She could not see her blue marks."
    True
      "Bea saw the pattern disappear when she folded the card."))

(defn pavel-offer [w]
  (cond
    (in "end-bea" w.story)
      "Pavel handed his bottle to Bea for the show."
    (in "end-loan" w.story)
      "Pavel lent his bottle to you for the show."
    (in "request-bea" w.story)
      "Pavel agreed to hand Bea his bottle; he has not handed it over yet."
    (in "request-loan" w.story)
      "Pavel agreed to lend you his bottle; he has not handed it over yet."
    (in "plan-show" w.story)
      "Pavel offered his bottle for the show, but has not passed it to anyone."
    True
      "Pavel has not yet offered his bottle for a show."))

(setv story-type
 (connected-story
  "Bea's Vanishing Pattern"
  lane.id
  "‘It's gone!’ Bea opens her hands over a small mat on Northmere Lane. A folded card lies there, blank side up. A moment ago she was showing Pavel three blue marks; she folded the card and the marks disappeared. Pavel holds his green water bottle and peers down. ‘Did the wind take them?’ Bea asks. There is hardly any wind."
  "Find Bea's pattern and help her make a little show of it disappearing."
  {"end-loan" #("bottle-on-loan" "The bottle is in your hand for Bea's folded-card show.")
   "end-bea" #("bottle-with-bea" "Bea has the bottle for another turn of her flat-card show.")}
  #(
   (Beat "ask-bea" "ask-bea" bea.id
    "Bea crouches beside the mat. ‘I made three blue marks, like this,’ she says, drawing three short lines in the air. ‘I wanted Dad to see them all at once. Then I folded the card and put it down, and there was nothing.’ She looks at the blank paper again. ‘I know I didn't rub them out.’"
    "Bea described the missing marks."
    :pattern "ask ?thing about the missing marks")

   (Beat "try-pattern" "try-pattern" bea.id
    "You and Bea lean over the folded card and try to find a blue mark without moving it. There is no blue on the outside. Bea turns her head to catch the light, then shakes it. ‘I thought I could see one from here. No, that's a bit of blue on my sleeve.’ The card stays on the mat."
    "A look at the folded outside failed to find the pattern."
    :after #("ask-bea")
    :pattern "try to find the pattern with ?thing")

   (Beat "hear-pavel" "hear-pavel" pavel.id
    "Pavel holds his bottle close while he looks at the card. ‘I saw the marks before the fold,’ he says. ‘I didn't see where they went.’ He gives Bea a quick smile. ‘We can open it slowly. You made it; you tell us which way.’ Bea points to the edge, but neither of them moves the card yet."
    "Pavel saw the marks before Bea folded the card."
    :after #("try-pattern")
    :pattern "ask ?thing what he saw")

   (Beat "unfold-card" "unfold-card" bea.id
    "At Bea's direction, you lift the folded card from the mat and open it on the little board beside her. The paper makes a soft crackle. Three blue marks appear along the inside, close enough to the fold that they were covered. Bea laughs. ‘There! They didn't go anywhere.’ Pavel bends to see without putting his bottle down."
    "The card was opened on the board, revealing the marks."
    :after #("hear-pavel")
    :reveal #(#(card board))
    :pattern "open the card with ?thing")

   (Beat "spot-pattern" "spot-pattern" bea.id
    "Bea traces the air above each mark with one finger. ‘One, two, three. I made the middle one shorter on purpose.’ She had folded the marked side inward, so the plain side was all she could see. ‘I thought I'd lost the whole pattern,’ she says. ‘I only hid it from myself.’ Pavel gives a low laugh."
    "Bea found all three marks inside the fold."
    :after #("unfold-card")
    :pattern "count the blue marks with ?thing")

   (Beat "try-bottle" "try-bottle" pavel.id
    "Pavel turns his green bottle in his hand. ‘Could mine do that?’ he asks. Bea watches the dull surface go round. Both sides are plain, and turning it brings no pattern into view. ‘Not that way, Dad,’ she says. Pavel grins. ‘Then perhaps my bottle can be the thing that never changes while your card does.’"
    "Pavel turned his plain bottle; no pattern could be seen."
    :after #("spot-pattern")
    :pattern "compare the bottle with ?thing")

   (Beat "plan-show" "plan-show" bea.id
    "‘Let's make people guess,’ Bea says. She wants a little show with the three marks, the blank paper and Pavel's plain bottle. Pavel offers the bottle for it. Bea could fold the card and let you hold the bottle, or turn the flat card over and hold the bottle herself. She studies the open card; she hasn't chosen or moved it."
    "Bea has two ideas for a show; Pavel offered his bottle."
    :after #("try-bottle")
    :pattern "plan the little show with ?thing")

   (Beat "detail-mistake" "detail-mistake" bea.id
    "Bea smiles at the thought of her first guess. ‘I was sure the marks had gone. I even said it was the wind before I checked the inside.’ She holds up her sleeve. ‘And that blue bit confused me for a moment too.’ Pavel says he was ready to look along the curb. ‘We would have been looking in the wrong place,’ he admits."
    "Bea remembered her mistaken guess about the missing marks."
    :after #("spot-pattern")
    :pattern "ask ?thing about her first guess")

   (Beat "detail-bottle" "detail-bottle" pavel.id
    "Pavel says the bottle is his, and he brought it with him. Its green surface is plain on both sides, with a steel base and gray trim. ‘I like the way it fits my hand,’ he says. ‘It makes a good thing to compare with Bea's card. The card can hide its marks; my bottle hasn't any marks to hide.’"
    "Pavel described his bottle and its plain sides."
    :after #("try-bottle")
    :pattern "ask ?thing about his bottle")

   (Beat "detail-witness" "detail-witness" pavel.id
    "‘I saw the blue before Bea made the fold,’ Pavel says. ‘After she put the card down, I saw the blank outside. I couldn't see through the paper, so I couldn't say what was inside until it was opened.’ Bea nods. ‘That's why I want someone to guess first,’ she says. ‘Then I can show them.’"
    "Pavel separated what he saw from what he could not see."
    :after #("spot-pattern")
    :pattern "ask ?thing about the first look")

   (Beat "detail-middle" "detail-middle" bea.id
    "‘The short middle mark matters,’ Bea says. ‘If all three were the same, someone might think I'd drawn a new set after opening the card.’ She holds three fingers up, the middle one bent a little. ‘The short one was there before the fold. Dad saw it too.’ Pavel nods, although he admits he hadn't counted the marks at first."
    "Bea explained how she recognizes her pattern."
    :after #("spot-pattern")
    :pattern "ask ?thing about the short mark")

   (Beat "choose-fold" "choose-fold" bea.id
    "‘Let's fold it,’ Bea decides. She wants the marks to disappear inside, just as they did by mistake, but this time she will know where they are. Pavel says he can lend you his bottle to hold beside the card. Bea points to the mat for the folded card. The card is still open on the board."
    "Bea chose a folded-card show; nothing moved yet."
    :after #("plan-show")
    :group "show-choice"
    :pattern "choose the fold with ?thing")

   (Beat "fold-card" "fold-card" bea.id
    "You fold the card along its old line, blue marks inward, and set it on the mat where Bea points. The outside is blank again. ‘Now I can ask where they went without being afraid,’ Bea says. Pavel brings his bottle beside the mat, still in his own hand. The open board is clear, and the folded card rests on the mat."
    "The folded card is on the mat with its pattern inside."
    :after #("choose-fold")
    :reveal #(#(card mat))
    :pattern "fold the pattern with ?thing")

   (Beat "show-fold" "show-fold" bea.id
    "Bea stands where she can see the mat and gives you a look as if this is very important. ‘Where are my three blue marks?’ She waits a beat, then points to the fold. ‘Inside! I can open it when the guess is made.’ Pavel says the pause makes him want to answer, even though he already knows. Bea tries the question once more, with a smile."
    "Bea practiced the question for her folded-card show."
    :after #("fold-card")
    :pattern "rehearse the fold question with ?thing")

   (Beat "request-loan" "request-loan" pavel.id
    "You ask Pavel if you may hold his bottle beside the folded card for Bea's show. ‘Yes, I'll lend it to you for that,’ he says. ‘The plain bottle can stay in view while Bea asks about her marks.’ He adjusts his grip and offers it toward you, but waits for you to take it from his hand."
    "Pavel agreed to lend his bottle; he still holds it."
    :after #("show-fold")
    :pattern "request the bottle loan from ?thing")

   (Beat "end-loan" "end-loan" pavel.id
    "Pavel places his bottle in your hand. Its cool steel base rests against your palm, and the green side faces Bea. She points from the plain bottle to the folded card. ‘One has no marks on either side. The other has three inside,’ she says. ‘Now don't answer too quickly when I ask!’ Pavel steps back to hear her question."
    "Pavel lent you his bottle for the folded-card show."
    :after #("request-loan")
    :reveal #(#(bottle.id "pack"))
    :pattern "receive the bottle from ?thing")

   (Beat "choose-turn" "choose-turn" bea.id
    "‘Let's turn it instead,’ Bea decides. She wants the card flat, so the audience can guess which side holds the marks. She asks Pavel whether she can hold his bottle beside it; he says he will offer it to her for the show. Bea points to the tray. The card remains open on the board while they plan."
    "Bea chose a flat-card show; nothing moved yet."
    :after #("plan-show")
    :group "show-choice"
    :pattern "choose the turn with ?thing")

   (Beat "turn-card" "turn-card" bea.id
    "You lift the open card from the board, turn it over and lay it flat on the tray. Its blank back faces up; the blue marks face the tray. Bea lowers her head until her eyes are level with the paper. ‘That looks different from the fold,’ she says. ‘There's no edge to open. They'll have to turn it.’"
    "The flat card is on the tray with its blank back up."
    :after #("choose-turn")
    :reveal #(#(card tray))
    :pattern "turn the card with ?thing")

   (Beat "show-turn" "show-turn" bea.id
    "Bea points to the blank card and asks Pavel, ‘Is the pattern gone, or is it on the other side?’ He pretends to think for a long time. ‘Other side,’ he says at last. ‘You gave me two choices!’ Bea laughs. She tries again without the hint: ‘What would you do to find my three blue marks?’"
    "Bea practiced a question for her turned-card show."
    :after #("turn-card")
    :pattern "rehearse the turn question with ?thing")

   (Beat "request-bea" "request-bea" pavel.id
    "You ask Pavel to lend Bea his bottle for the next turn of her show. ‘Of course,’ he says, and offers it to her. Bea holds out both hands. ‘I'll show the plain bottle first, then ask about the card,’ she says. Pavel keeps his grip until she is ready. The bottle has not changed hands yet."
    "Pavel agreed to lend Bea his bottle; he still holds it."
    :after #("show-turn")
    :pattern "request a loan for bea from ?thing")

   (Beat "end-bea" "end-bea" pavel.id
    "Pavel lets Bea take his bottle. She holds it upright beside the tray and turns it slowly, showing the plain green sides. ‘Now the card,’ she says, with a quick look at you. ‘What would you do to find my three blue marks?’ Pavel puts his hands in his pockets and gives her time to wait for an answer."
    "Pavel handed his bottle to Bea for the flat-card show."
    :after #("request-bea")
    :reveal #(#(bottle.id bea.id))
    :pattern "pass the bottle to bea with ?thing")
  )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {pavel.id lane.id bea.id lane.id}
  :props {bottle.id pavel.id mat lane.id board lane.id tray lane.id card mat}
  :local {mat (Entity "feature" "the folding mat" #("mat")
                "A small mat beside the public path.")
          board (Entity "feature" "the little board" #("board")
                  "A little board with room for an open card.")
          tray (Entity "feature" "the flat tray" #("tray")
                 "A shallow tray with room for Bea's card.")
          card (Entity "feature" "Bea's card" #("card")
                 "A card with three blue marks on one side and a blank back.")}
  :fixtures [bottle.id mat board tray card]
  :open-holders {mat "on" board "on" tray "on"}
  :aliases {pavel.id #("pavel") bea.id #("bea") bottle.id #("bottle")}
  :answers {"where is pavels bottle" bottle-place
            "where is beas card" card-place
            "where is the pattern" pattern-state
            "what is the show plan" show-plan
            "what did bea see" bea-saw
            "what did pavel offer" pavel-offer}
  :village v))

(setv common
 #("ask bea about the missing marks"
   "try to find the pattern with bea"
   "ask pavel what he saw"
   "open the card with bea"
   "count the blue marks with bea"
   "compare the bottle with pavel"
   "plan the little show with bea"))

(setv fold-route
 #("choose the fold with bea"
   "fold the pattern with bea"
   "rehearse the fold question with bea"
   "request the bottle loan from pavel"
   "receive the bottle from pavel"))

(setv turn-route
 #("choose the turn with bea"
   "turn the card with bea"
   "rehearse the turn question with bea"
   "request a loan for bea from pavel"
   "pass the bottle to bea with pavel"))

(setv walkthroughs
 {"end-loan" (+ common fold-route)
  "end-bea" (+ common turn-route)})

(setv optional-walkthroughs
 {"end-loan"
  (+ common
     #("ask bea about her first guess"
       "ask pavel about his bottle"
       "ask pavel about the first look"
       "ask bea about the short mark")
     fold-route)
  "end-bea"
  (+ common
     #("ask bea about her first guess"
       "ask pavel about his bottle"
       "ask pavel about the first look"
       "ask bea about the short mark")
     turn-route)})
