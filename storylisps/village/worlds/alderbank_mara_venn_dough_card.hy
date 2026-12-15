"Elin and Mina settle a turn at the chalk line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "mara-venn-dough-card")
      mara (v.fact "mara-venn")
      elin (v.fact "elin-venn")
      mina (v.fact "mina-dari")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row")
      close (v.fact "alder-close")
      line "edge-game-finish-line"
      beyond "edge-game-beyond-line"
      rival "edge-game-elin-counter"
      counter "edge-game-mina-counter"
      return-tray "edge-game-return-tray"
      elin-board "edge-game-elin-board"
      mina-board "edge-game-mina-board"
      ribbon "edge-game-ribbon"
      card-tray "edge-game-card-tray"
      practice "edge-game-practice-slab"
      spare-line "edge-game-spare-line"
      chalk "edge-game-chalk"
      trial "edge-game-trial-counter"
      trial-tray "edge-game-trial-tray")

(assert (and (= (card.one "owner") mara.id)
             (= (card.one "kept-at") home.id)))
(assert (and (= (card.attribute "base") "wood")
             (card.allowed? "shift" mara.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get elin.fields "pronouns") "she")
             (= (get mina.fields "pronouns") "she")))
(assert (and (in mara.id (elin.targets "parent"))
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in close.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("mara-venn-dough-card" "mara-venn" "elin-venn"
                     "mina-dari" "alderbank-21-miller-row" "miller-row"
                     "alder-close"))

(defn card-place [w]
  (at-item w card.id))

(defn counter-place [w]
  (at-item w counter))

(defn rule-state [w]
  (cond
    (in "choose-touch" w.story)
      "For this game, a counter touching the line counts. Elin and Mina agreed to use that rule for Mina's turn in question."
    (in "choose-old" w.story)
      "For this game, a counter must pass the line completely. Elin and Mina agreed to use that rule for Mina's turn in question."
    (in "discuss-rules" w.story)
      "Elin and Mina have offered two rules. They haven't chosen one yet."
    True
      "The old rule asks for a counter to pass the line. Elin and Mina haven't settled what happens when it stops touching the line."))

(defn score-state [w]
  (cond
    (in "score-touch" w.story)
      "Mina's counter in question counts: she and Elin each have two points."
    (in "return-counter" w.story)
      "Mina's counter in question didn't count. Elin has two points and Mina has one."
    (in "choose-touch" w.story)
      "The touching rule has been chosen, but Mina's counter hasn't been moved to her score board yet."
    (in "choose-old" w.story)
      "The old rule has been chosen, but Mina's counter hasn't been returned to the tray yet."
    (in "watch-roll" w.story)
      "Elin has two points and Mina has one. Mina's last counter is at the line and they disagree about its point."
    True
      "Elin has two points and Mina has one. Mina's last counter is still moving."))

(defn winner-state [w]
  (cond
    (in "award-mina" w.story)
      "Mina wins on the nearest-to-the-line tie break. The ribbon is on her board."
    (in "award-elin" w.story)
      "Elin wins two points to one. The ribbon is on her board."
    (in "score-touch" w.story)
      "The score is tied. Mina's counter was nearest the line, but the ribbon hasn't been moved yet."
    (in "return-counter" w.story)
      "Elin is ahead by one point, but the ribbon hasn't been moved yet."
    True
      "The ribbon is still waiting. There isn't an agreed winner yet."))

(defn spare-state [w]
  (cond
    (in "test-touch" w.story)
      "The fresh spare line is visible, with the trial counter touching it."
    (in "redraw-line" w.story)
      "You've drawn a fresh spare line. The trial counter is still in its tray."
    (in "scrape-test" w.story)
      "Mara scraped the spare line away by mistake. The line in question is still there."
    True
      "The spare line is on the practice slab, separate from the line in question."))

(defn witness-state [w]
  (cond
    (in "compare-counters" w.story)
      "You saw Mina's counter touching the line and Elin's nearest counter beyond it. Mina's was nearer to the line."
    (in "watch-roll" w.story)
      "You saw Mina's counter stop touching the line. You haven't compared it with Elin's nearest counter yet."
    True
      "Mina's counter hasn't stopped yet."))

(setv story-type
  (connected-story
    "The Line Under Mina's Counter"
    road.id
    "Mina's counter slides over the paving toward a white chalk line. ‘Go on,’ she whispers. Elin is already leaning down to see where it stops. Mara stands nearby with her wooden dough card and a tray. A small ribbon waits between two score boards; Elin has two points, Mina one, and this is Mina's last turn."
    "See the turn in question, help Elin and Mina settle the line rule, and finish their game."
    {"old-end" #("elin-wins" "Elin's ribbon rests on her score board.")
     "touch-end" #("mina-wins" "Mina's ribbon rests on her score board.")}
    #(
      (Beat "watch-roll" "watch-roll" mina.id
        "The counter slows with a little scrape and stops across the white line. Mina drops to her knees. ‘It's touching! That's over, isn't it?’ Elin looks from the counter to the two marks on her own board. ‘I thought the whole thing had to pass.’ Nobody moves the counter. Its near edge is on one side of the line and its far edge is on the other."
        "Mina's last counter stopped touching the line."
        :reveal #(#(counter line))
        :pattern "watch ?thing roll")

      (Beat "hear-elin" "hear-elin" elin.id
        "Elin holds up two fingers. ‘I got both of mine right past the line. If touching counts, Mina gets a point too.’ She has no smile now, but she doesn't reach for the ribbon. Mina says, very quietly, ‘You said get to the line when we started.’ Elin opens her mouth, then shuts it. ‘I might have said that.’"
        "Elin and Mina remember different words for the line rule."
        :after #("watch-roll")
        :pattern "hear ?thing on the turn")

      (Beat "rest-card" "rest-card" mara.id
        "Mara sets her dough card on the small tray beside the game. Its plain tan face catches the soft light; the round wooden edge is clean. ‘I brought it out from home,’ she says. ‘I was going to use it to scrape. I can show you an edge on the spare slab, if that helps.’ She keeps the tray close while the girls look."
        "Mara set her own card on the tray."
        :after #("hear-elin")
        :reveal #(#(card.id card-tray))
        :pattern "ask ?thing to rest the card")

      (Beat "scrape-test" "scrape-test" mara.id
        "Mara picks up her card and sets its round edge beside the spare chalk line. ‘Like this—oh!’ She draws it across the slab, expecting to leave the line visible. Instead, the chalk comes away in a pale streak. Mina laughs, then sees Mara's face and stops. The line in question is untouched, but their spare line has gone. Mara keeps the card in her hand."
        "Mara scraped away the spare line, not the line in question."
        :after #("rest-card")
        :reveal #(#(card.id mara.id) #(spare-line None))
        :pattern "invite ?thing to test the edge")

      (Beat "redraw-line" "redraw-line" chalk
        "You draw a fresh white line on the practice slab. The chalk feels soft against the rough surface and leaves dust on your fingers. Mina leans close without touching the mark. ‘That one's mine to test?’ she asks. Elin nods and points at the separate line where the counter in question still rests. Neither line has to stand in for the other."
        "You drew a fresh line on the practice slab."
        :after #("scrape-test")
        :reveal #(#(spare-line practice))
        :pattern "draw a fresh line with ?thing")

      (Beat "test-touch" "test-touch" trial
        "You slide the trial counter from its little tray until its edge rests on the fresh line. Mina crouches at one end; Elin looks from the other. A bit of white shows under the counter, and a bit shows beyond it. ‘I can see why you said touching,’ Elin admits. ‘I can also see why I thought it hadn't passed.’ Mina gives her a quick smile."
        "The trial counter now touches the fresh line."
        :after #("redraw-line")
        :reveal #(#(trial spare-line))
        :pattern "slide ?thing to the line")

      (Beat "compare-counters" "compare-counters" rival
        "You compare Elin's nearest counter that got a point with Mina's counter in question. Elin's is completely beyond the line, with a narrow strip of paving between its edge and the chalk. Mina's touches the chalk. ‘Mine is nearer,’ Mina says. Elin agrees: ‘Yours is right on it.’ They leave both counters where they are, so neither has to rely only on a remembered view."
        "Mina's counter was nearer the line than Elin's nearest counter that got a point."
        :after #("test-touch")
        :pattern "compare ?thing with the edge")

      (Beat "discuss-rules" "discuss-rules" elin.id
        "Elin points to the ribbon. ‘We could keep the whole-counter rule. Then I have two and Mina has one.’ Mina points to her counter. ‘Or count touching. Then we're tied, and the one nearest the line wins.’ Elin considers the white edge. Both agree to let you choose between those rules and to use the choice for this turn. Nothing has moved yet."
        "The players offered two rules and asked you to choose."
        :after #("compare-counters")
        :pattern "settle the choices with ?thing")

      (Beat "choose-old" "choose-old" elin.id
        "You choose the whole-counter rule. Elin lets out a breath. ‘Then mine passed and Mina's didn't.’ Mina looks disappointed, but she nods: they agreed to use your choice on the turn. She points to the return tray rather than the score board. Her counter still rests across the chalk; choosing the rule hasn't moved it, and the ribbon is still between the boards."
        "The whole counter must pass the line."
        :after #("discuss-rules")
        :group "edge-choice"
        :pattern "choose the old edge with ?thing")

      (Beat "return-counter" "return-counter" counter
        "You lift Mina's counter from the line and set it in the return tray. A thin white print remains where it rested. Mina touches the side of the tray. ‘One point for me, then.’ Elin counts her two marks again and doesn't add another. The counter in question is visible in the tray, away from both score boards."
        "The counter in question went to the return tray and did not score."
        :after #("choose-old")
        :reveal #(#(counter return-tray))
        :pattern "return ?thing to the tray")

      (Beat "award-elin" "award-elin" ribbon
        "You place the ribbon on Elin's score board. Its end curls over the two marks. Elin grins, then looks at Mina. ‘That was close. Next time let's say the rule before we roll.’ Mina taps the returned counter and says, ‘And let me say what I heard.’ Mara turns the card in her hand, careful not to scrape another line."
        "Elin's ribbon is on her board."
        :after #("return-counter")
        :reveal #(#(ribbon elin-board))
        :pattern "lay ?thing by elins score")

      (Beat "old-end" "finish-old" elin.id
        "Elin lifts one end of the ribbon and lets it fall back onto her board. ‘Two to one,’ she says, and offers Mina the chalk for another game. Mina takes it between two dusty fingers. ‘This time I'm going to ask about the line first.’ The returned counter stays in its tray, ready for a new turn when they want one."
        "Elin won under the whole-counter rule."
        :after #("award-elin")
        :pattern "finish the old edge game with ?thing")

      (Beat "choose-touch" "choose-touch" mina.id
        "You choose the touching rule. Mina's eyes open wider. ‘So this one counts?’ Elin looks once more at the chalk under the counter. ‘Yes. We said we'd use the choice for this turn.’ That brings Mina level with her, and their nearest-to-the-line tie break will matter. The counter is still at the line, and the ribbon is still between the boards."
        "A counter touching the line counts in this game."
        :after #("discuss-rules")
        :group "edge-choice"
        :pattern "choose the touching edge with ?thing")

      (Beat "score-touch" "score-touch" counter
        "You lift Mina's counter from the chalk and set it on her score board beside her first mark. ‘Two each,’ Mina says, touching the board with one finger. Elin looks at the line where the counter was and then at her own counter beyond it. They saw Mina's touching the chalk before you moved it; they agree it was nearer."
        "Mina's counter went to her board and made the score two each."
        :after #("choose-touch")
        :reveal #(#(counter mina-board))
        :pattern "score ?thing for mina")

      (Beat "award-mina" "award-mina" ribbon
        "You set the ribbon on Mina's board, beside the counter that made the score level. Mina holds the board steady while its end curls. Elin points to her own counter beyond the line. ‘Mine was past it, but yours was nearer. You win the tie.’ Mina looks up. ‘Can we play again?’ Elin answers before Mara can: ‘Yes, but I'm rolling first.’"
        "Mina's ribbon is on her board after the tie break."
        :after #("score-touch")
        :reveal #(#(ribbon mina-board))
        :pattern "lay ?thing by minas score")

      (Beat "touch-end" "finish-touch" mina.id
        "Mina runs a finger along the ribbon without lifting it from her board. ‘I thought it was lost when it stopped,’ she says. Elin offers her the chalk. ‘Draw the line for the next game, then. We'll say what touching means before the first roll.’ Mina accepts, leaving her counter that got a point where everyone can still see it."
        "Mina won the tie under the touching rule."
        :after #("award-mina")
        :pattern "finish the touching edge game with ?thing")

      (Beat "card-story" "card-story" mara.id
        "Mara holds out her hand to show the shape she means, rather than asking anyone to take her card. ‘It's wood, with a round edge. I use it to scrape dough, and I keep it at home.’ She smiles at the chalk dust. ‘A card that takes things off isn't always the best thing for showing where a line was.’"
        "Mara described her wooden dough card."
        :pattern "ask ?thing about the card")

      (Beat "elin-memory" "elin-memory" elin.id
        "Elin rubs her thumb against her dusty finger. ‘Before Mina rolled, I thought past meant the whole counter. I didn't think to say whole.’ She lifts her shoulders a little. ‘I did hear myself say get to the line. That's why I don't want to grab the ribbon and call it done.’ She speaks of the words she remembers, not a mark she can no longer see."
        "Elin described what she thought and said before the roll."
        :after #("hear-elin")
        :pattern "ask ?thing what she meant")

      (Beat "mina-wish" "mina-wish" mina.id
        "Mina holds her hands close together. ‘I like it when the counter stops right by the line. If it goes a long way past, I can't tell how close I was.’ She looks toward Elin. ‘I want touching to count. But I want her to play again, too.’ Elin gives her a small nod and makes room beside her."
        "Mina wants touching to count and wants another game with Elin."
        :after #("watch-roll")
        :pattern "ask ?thing what she likes")

      (Beat "mara-work" "mara-work" mara.id
        "Mara smells a little of bread. ‘At the bakehouse I scrape dough from a surface,’ she says. ‘Here I managed to scrape away what we wanted to see.’ She laughs at herself, soft and brief. ‘I'm glad the girls had a separate line for their turn.’ She leaves the players to decide what the line should mean."
        "Mara compared scraping dough with scraping the spare chalk."
        :after #("scrape-test")
        :pattern "ask ?thing about scraping")

      (Beat "close-view" "close-view" close.id
        "From Alder Close you can look back toward Miller Row. The voices of the game carry along the street: Mina's quick question, then Elin's answer, then Mara's softer laugh. The chalk and counters are back on Miller Row, not here. You can return to them without asking either player to leave the game or carry a score board."
        "You listened to the players from the adjoining street."
        :after #("watch-roll")
        :pattern "listen toward the game from ?thing")
    )
    :rooms [road.id close.id home.id]
    :closed [home.id]
    :cast {mara.id road.id elin.id road.id mina.id road.id}
    :props {card.id mara.id
            line road.id
            beyond road.id
            rival beyond
            counter mina.id
            return-tray road.id
            elin-board road.id
            mina-board road.id
            ribbon card-tray
            card-tray road.id
            practice road.id
            spare-line practice
            chalk practice
            trial trial-tray
            trial-tray road.id}
    :local {
      line (Entity "feature" "the finish line" #("finish line")
        "A white chalk line on the paving marks the finish.")
      beyond (Entity "feature" "the paving beyond the line" #("paving beyond")
        "A strip of paving beyond the finish line.")
      rival (Entity "feature" "Elin's nearest counter" #("elin counter" "elins counter")
        "Elin's nearest counter that got a point rests beyond the line.")
      counter (Entity "feature" "Mina's counter" #("mina counter" "minas counter")
        "Mina's small round counter is the one from her last turn.")
      return-tray (Entity "feature" "the return tray" #("return tray")
        "A little tray for counters that do not score.")
      elin-board (Entity "feature" "Elin's score board" #("elin board" "elins board")
        "Elin's board has two marks for points.")
      mina-board (Entity "feature" "Mina's score board" #("mina board" "minas board")
        "Mina's board has one mark for a point; there is room for her counter.")
      ribbon (Entity "feature" "the game ribbon" #("ribbon")
        "A short ribbon for the winner of this game.")
      card-tray (Entity "feature" "the small tray" #("small tray")
        "A small tray beside the game.")
      practice (Entity "feature" "the practice slab" #("practice slab")
        "A separate slab for trying a chalk line.")
      spare-line (Entity "feature" "the spare line" #("spare line")
        "A white chalk line on the practice slab.")
      chalk (Entity "feature" "the chalk" #("chalk")
        "A short piece of white chalk for the game.")
      trial (Entity "feature" "the trial counter" #("trial counter")
        "A round counter for testing the spare line.")
      trial-tray (Entity "feature" "the trial tray" #("trial tray")
        "A little tray beside the practice slab.")}
    :fixtures [card.id line beyond rival counter return-tray elin-board mina-board
               ribbon card-tray practice spare-line chalk trial trial-tray]
    :open-holders {line "on" beyond "on" return-tray "in"
                   elin-board "on" mina-board "on" card-tray "on"
                   practice "on" spare-line "on" trial-tray "in"}
    :aliases {mara.id #("mara") elin.id #("elin") mina.id #("mina")
              card.id #("dough card")}
    :answers {"where is maras dough card" card-place
              "where is minas counter" counter-place
              "what is the rule" rule-state
              "what is the score" score-state
              "who wins" winner-state
              "what happened to the spare line" spare-state
              "what did you see" witness-state}
    :village v))

(setv common #("watch mina roll"
               "hear elin on the turn"
               "ask mara to rest the card"
               "invite mara to test the edge"
               "draw a fresh line with chalk"
               "slide trial counter to the line"
               "compare elins counter with the edge"
               "settle the choices with elin"))

(setv walkthroughs
  {"old-end"
    (+ common #("choose the old edge with elin"
                "return minas counter to the tray"
                "lay ribbon by elins score"
                "finish the old edge game with elin"))
   "touch-end"
    (+ common #("choose the touching edge with mina"
                "score minas counter for mina"
                "lay ribbon by minas score"
                "finish the touching edge game with mina"))})

(setv optional-walkthroughs
  {"old-end"
    (+ #("watch mina roll"
         "ask mina what she likes"
         "go to alder close"
         "listen toward the game from alder close"
         "go to miller row"
         "hear elin on the turn"
         "ask elin what she meant"
         "ask mara about the card"
         "ask mara to rest the card"
         "invite mara to test the edge"
         "ask mara about scraping"
         "draw a fresh line with chalk"
         "slide trial counter to the line"
         "compare elins counter with the edge"
         "settle the choices with elin")
       #("choose the old edge with elin"
         "return minas counter to the tray"
         "lay ribbon by elins score"
         "finish the old edge game with elin"))})
