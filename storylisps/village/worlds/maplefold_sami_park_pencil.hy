"Frond and the Blue Arrow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "sami-park-pencil")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      frond "arrow-play-frond"
      board "arrow-play-board"
      scrap "arrow-play-scrap"
      card "arrow-play-card"
      tray "arrow-play-tray"
      mat "arrow-play-mat"
      pad "arrow-play-pad"
      mat-mark "arrow-play-mat-mark"
      tray-mark "arrow-play-tray-mark")

(assert (and (= (pencil.one "owner") sami.id)
             (= (pencil.attribute "base") "wood")
             (pencil.allowed? "lend" sami.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get sami.fields "pronouns") "he")
             (in "maplefold-frond" (sami.targets "pets"))))
(assert (and (= (get tao.fields "pronouns") "he")
             (in sami.id (tao.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (= (get pencil.fields "use") "write")))

(setv entry-room street.id
      anchor-facts #("sami-park-pencil" "sami-park" "tao-park"
                     "maplefold-27-elm-turn" "elm-turn"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn scrap-place [w]
  (at-item w scrap))

(defn pad-place [w]
  (at-item w pad))

(defn mark-state [w]
  (cond
    (in "mark-mat" w.story)
      "A pencil line on the card points toward the mat."
    (in "mark-tray" w.story)
      "A pencil line on the card points toward the tray."
    True
      "There isn't a new pencil line on the card yet."))

(defn frond-state [w]
  (cond
    (in "mat-try" w.story)
      "On the next try, Frond went to the mat and then turned toward the open side."
    (in "tray-try" w.story)
      "On the next try, Frond went to the tray and then stopped beside it."
    True
      "On the first try, Frond went toward the gap instead of either marked place. There hasn't been a next try yet."))

(defn plan-state [w]
  (cond
    (in "mark-mat" w.story)
      "The mat plan has a line on the card; the pencil has been left on the tray."
    (in "mark-tray" w.story)
      "The tray plan has a line on the card; Sami has the pencil."
    (in "choose-mat" w.story)
      "Tao chose the mat plan. The card hasn't been marked for it yet."
    (in "choose-tray" w.story)
      "Tao chose the tray plan. The card hasn't been marked for it yet."
    (in "compare" w.story)
      "Tao has two possible plans and hasn't chosen one."
    True
      "Tao hasn't settled on a plan for the next try."))

(setv story-type
 (connected-story
  "Frond and the Blue Arrow"
  street.id
  "Frond passes both places Tao has marked and goes straight for the gap between them. A little scrap flips over on the low board. For a moment a blue arrow is visible on its underside, pointing toward that same gap.

Tao stops with his mouth open. Sami has his pencil in his hand. ‘Quick,’ Tao says, ‘what was on the scrap?’ A breeze lifts one corner. The mat and tray are still where Tao set them on Elm Turn."
  "Find out what sent Frond toward the gap, then help Tao prepare a different next try."
  {"mat-end" #("mat-next-try"
                "The pad remains on the mat. The pencil rests on the tray, and the card points toward the mat.")
   "tray-end" #("tray-next-try"
                 "The pad remains on the tray. Sami has his pencil, and the card points toward the tray.")}
  #(
    (Beat "read-scrap" "read-scrap" scrap
     "You lean over the board before the scrap turns again. The blue arrow on its underside points to the gap, not to the mat or the tray. A pale crease crosses the arrow near its point. ‘I didn't mean to show Frond that side,’ Tao says. Frond noses the edge of the board, and the breeze lifts the scrap a little higher."
     "You saw the blue arrow pointing toward the gap."
     :pattern "read the blue mark on ?thing")

    (Beat "catch-scrap" "catch-scrap" tao.id
     "The scrap lifts clear of the board. Tao catches it against his coat before it can blow into the street, then holds it folded in his hand. The blue arrow is no longer visible from outside. ‘I thought that side was down,’ he says. Sami watches Frond turn back toward them. ‘Let's work out what the arrow was doing there.’"
     "Tao caught and holds the folded scrap."
     :after #("read-scrap")
     :reveal #(#(scrap tao.id))
     :pattern "catch the scrap with ?thing")

    (Beat "find-mistake" "find-mistake" tao.id
     "Tao opens his hand just enough to see the fold himself. ‘I made that arrow for my own plan,’ he says. ‘I wanted the pad between the two places while I set them out. Then I moved the pad but left this scrap on the board.’ He had thought the blank side was up. Frond may have seen the arrow; Tao can't tell."
     "Tao explained the arrow and his mistake."
     :after #("catch-scrap")
     :pattern "ask ?thing about the blue arrow")

    (Beat "hear-sami" "hear-sami" sami.id
     "Sami crouches beside the board. ‘We know where Frond went, not why,’ he says. ‘The arrow may have mattered, or the gap may simply have been interesting.’ He wants a clearer next try, with one place marked on the card and the pad actually at that place. Tao taps the card. ‘Then I can see what I set out before Frond does.’"
     "Sami suggested making the next setup clearer."
     :after #("find-mistake")
     :pattern "discuss the next try with ?thing")

    (Beat "lend-pencil" "lend-pencil" sami.id
     "Sami holds out his tan wooden pencil, then lays it on the tray for you. ‘You can use it to make the new line,’ he says. ‘I keep it at my desk, but I brought it out with me. Please give it back when we're done.’ The pencil has a plain side and a gray end. Tao brings the card within easy reach."
     "Sami lent his pencil for the new line."
     :after #("hear-sami")
     :reveal #(#(pencil.id tray))
     :pattern "ask ?thing to lend the pencil")

    (Beat "compare" "compare" tao.id
     "With the pencil ready, Tao points first to the mat, then to the tray. ‘The mat gives Frond an open side. The tray keeps the pad together on a flat surface. I want to try one, not both at once.’ Sami nods toward the blank card. Tao asks you to help him choose; neither the pad nor the card has moved for either plan yet."
     "Tao compared the two places for the next try."
     :after #("lend-pencil") :carry #(pencil.id)
     :pattern "compare the two places with ?thing")

    (Beat "choose-mat" "choose-mat" tao.id
     "‘The mat,’ Tao says, after looking at the open side. ‘I'd like to see whether Frond comes over when there is room to turn.’ He points to the place where the pad will go and asks for a line on the card pointing that way. The pad stays on the board while you decide where to draw; choosing hasn't moved it."
     "Tao chose the mat plan."
     :after #("compare") :group "place-choice"
     :pattern "choose the mat with ?thing")

    (Beat "mark-mat" "mark-mat" tao.id
     "You draw a clear pencil line on the card, pointing toward the mat. Tao watches the end of the line instead of guessing from the fold. You leave Sami's pencil on the tray, where its owner can see it. ‘That's the way I mean,’ Tao says. The pad is still on the board; the new line and the place for it now agree."
     "You marked the card toward the mat and left the pencil on the tray."
     :after #("choose-mat") :carry #(pencil.id)
     :reveal #(#(mat-mark card) #(pencil.id tray))
     :pattern "draw the mat line with ?thing")

    (Beat "place-mat-pad" "place-mat-pad" tao.id
     "Tao lifts the little pad from the board and sets it on the mat, with room around its edges. It makes a soft sound against the cloth. He steps back and checks the card from where he stands. ‘The line points here, and here is the pad,’ he says. Frond is still near Sami, watching Tao's hand rather than the card."
     "Tao moved the pad onto the mat."
     :after #("mark-mat")
     :reveal #(#(pad mat))
     :pattern "set the mat pad with ?thing")

    (Beat "mat-try" "mat-try" frond
     "Tao waits without calling. Frond comes toward the mat, pauses by the pad, and turns toward the open side. Tao's boots stay where they are; he lets Frond make the turn. ‘That wasn't the gap this time,’ he says, pleased. Sami smiles but doesn't say what Frond was thinking. The pad stays on the mat, with the line visible on the card."
     "Frond approached the mat and turned toward its open side."
     :after #("place-mat-pad")
     :pattern "watch the mat try with ?thing")

    (Beat "mat-end" "mat-end" sami.id
     "Sami reaches for the pencil but leaves it on the tray when Tao asks for another moment with the card. ‘I'll collect it before we go,’ he says. Tao looks from his line to the pad and grins. Frond has room beside the mat to turn away. The blue scrap remains folded in Tao's hand, out of sight."
     "The mat setup remains in place for Tao to see."
     :after #("mat-try")
     :pattern "finish the mat try with ?thing")

    (Beat "choose-tray" "choose-tray" tao.id
     "Tao chooses the tray. ‘The pad kept sliding when I was setting up. I want to see it stay together this time.’ He indicates the flat space in the middle of the tray and asks you to point the new line toward it. The pad is still on the board, and you still have the pencil. Nothing moves simply because he has chosen."
     "Tao chose the tray plan."
     :after #("compare") :group "place-choice"
     :pattern "choose the tray with ?thing")

    (Beat "mark-tray" "mark-tray" tao.id
     "You draw a pencil line on the card toward the tray. Tao follows it with one finger, stopping before he touches the fresh mark. You hand the pencil back to Sami, who holds it between his fingers. ‘No fold to hide that line,’ Tao says. The pad remains on the board for now, and the tray has a clear space for it."
     "You marked the card toward the tray and returned the pencil."
     :after #("choose-tray") :carry #(pencil.id)
     :reveal #(#(tray-mark card) #(pencil.id sami.id))
     :pattern "draw the tray line with ?thing")

    (Beat "place-tray-pad" "place-tray-pad" tao.id
     "Tao picks the pad up from the board and places it in the middle of the tray. He gives the tray a small push; the pad stays together instead of sliding across the board. ‘There,’ he says. Sami holds the pencil and steps aside so Tao can see the line on the card and the pad on the tray at the same time."
     "Tao moved the pad onto the tray."
     :after #("mark-tray")
     :reveal #(#(pad tray))
     :pattern "set the tray pad with ?thing")

    (Beat "tray-try" "tray-try" frond
     "Tao waits, with his hands at his sides. Frond goes to the tray and stops beside it. The pad stays in the middle. ‘Oh,’ Tao says, ‘I expected another turn toward the gap.’ Sami lets him watch for another moment. Frond doesn't have to pick the pad up for Tao to see that this setup has given them a different place to watch."
     "Frond approached and stopped beside the tray."
     :after #("place-tray-pad")
     :pattern "watch the tray try with ?thing")

    (Beat "tray-end" "tray-end" sami.id
     "Sami slips his pencil into his pocket. Tao leaves the pad on the tray and holds the card where he can see its new line. ‘I can set it out this way again,’ he says, ‘and see what Frond does then.’ A breeze passes over the board, but the folded blue scrap is held in Tao's hand."
     "The tray setup remains in place, with Sami holding his pencil."
     :after #("tray-try")
     :pattern "finish the tray try with ?thing")

    (Beat "ask-first-try" "ask-first-try" tao.id
     "‘I was watching the mat,’ Tao says. ‘I thought Frond would go there because I'd put the pad there first. But I'd moved the pad while I was setting things out.’ He gives a little laugh. ‘I was so sure I knew what I'd see that I nearly missed the gap.’ He can tell you where Frond went, but not what Frond noticed."
     "Tao described what he expected on the first try."
     :after #("catch-scrap")
     :pattern "ask ?thing about the first try")

    (Beat "ask-pencil" "ask-pencil" sami.id
     "Sami turns his hand as if holding the pencil again. ‘It's a plain wooden one, and it writes well enough for a line,’ he says. ‘I usually keep it at my desk. I don't mind lending it when someone asks.’ He smiles at Tao. ‘A line we can see is more useful here than one we only remember drawing.’"
     "Sami explained why he brought his pencil."
     :pattern "ask ?thing about his pencil")

    (Beat "ask-gap" "ask-gap" tao.id
     "Tao points between the mat and the tray. ‘That was the gap I used while I was getting everything ready. I didn't mean it to be one of the places for Frond to choose.’ He presses the folded scrap between his fingers. ‘Next time I'll look at both sides of a piece of paper before I leave it there.’"
     "Tao explained why the gap was part of his first setup."
     :after #("find-mistake")
     :pattern "ask ?thing about the gap")

    (Beat "ask-frond" "ask-frond" sami.id
     "Sami watches Frond for a moment. ‘I like seeing what Frond goes to without us calling,’ he says. ‘Tao likes making the places and guessing first. Those aren't quite the same game, but we can do both.’ He keeps his voice light. ‘If Frond would rather turn away, we can leave the things where they are and stop watching.’"
     "Sami described what he enjoys about the game."
     :pattern "ask ?thing about watching frond")

    (Beat "ask-card" "ask-card" tao.id
     "Tao holds his hands apart to show the size of the card. ‘One line is enough for this try,’ he says. ‘I can point it at the place I mean instead of making a whole map.’ He glances at the board. ‘I don't need the blue scrap to tell me where the pad used to be. I remember that part now.’"
     "Tao explained his idea for the card."
     :after #("hear-sami")
     :pattern "ask ?thing about the card")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {sami.id street.id tao.id street.id frond street.id}
  :props {pencil.id sami.id
          board street.id scrap board card board
          tray street.id mat street.id pad board
          mat-mark None tray-mark None}
  :local {
    frond (Entity "feature" "Frond" #("frond")
                  "Sami's pet Frond is watching the people and the things on the ground.")
    board (Entity "feature" "the low board" #("board")
                  "A low board holds a card and a little pad.")
    scrap (Entity "feature" "the blue scrap" #("scrap")
                  "A small scrap with a blue arrow on one side and a crease across it.")
    card (Entity "feature" "the small card" #("card")
                 "A small card lies flat on the board.")
    tray (Entity "feature" "the flat tray" #("tray")
                 "A flat tray has space in the middle for the pad.")
    mat (Entity "feature" "the quiet mat" #("mat")
                "A cloth mat lies with an open side toward the street.")
    pad (Entity "feature" "the little pad" #("pad")
                "A little pad of paper can be set at one place for Frond to investigate.")
    mat-mark (Entity "feature" "the mat line" #("mat line")
                     "A pencil line on the card points toward the mat.")
    tray-mark (Entity "feature" "the tray line" #("tray line")
                      "A pencil line on the card points toward the tray.")}
  :fixtures [frond board scrap card tray mat pad mat-mark tray-mark]
  :open-holders {board "on" card "on" tray "on" mat "on"}
  :aliases {sami.id #("sami") tao.id #("tao") pencil.id #("pencil")}
  :answers {"where is the pencil" pencil-place
            "where is the scrap" scrap-place
            "where is the pad" pad-place
            "what is on the card" mark-state
            "what did frond do" frond-state
            "what is the plan" plan-state}
  :village v))

(setv common
  #("read the blue mark on scrap"
    "where is the scrap"
    "catch the scrap with tao"
    "where is the scrap"
    "ask tao about the blue arrow"
    "discuss the next try with sami"
    "where is the pencil"
    "ask sami to lend the pencil"
    "where is the pencil"
    "take pencil"
    "where is the pencil"
    "compare the two places with tao"))

(setv walkthroughs
 {"mat-end"
   (+ common
      #("what is the plan"
        "choose the mat with tao"
        "what is the plan"
        "where is the pencil"
        "what is on the card"
        "draw the mat line with tao"
        "where is the pencil"
        "what is on the card"
        "where is the pad"
        "set the mat pad with tao"
        "where is the pad"
        "what did frond do"
        "watch the mat try with frond"
        "what did frond do"
        "finish the mat try with sami"))
  "tray-end"
   (+ common
      #("what is the plan"
        "choose the tray with tao"
        "what is the plan"
        "where is the pencil"
        "what is on the card"
        "draw the tray line with tao"
        "where is the pencil"
        "what is on the card"
        "where is the pad"
        "set the tray pad with tao"
        "where is the pad"
        "what did frond do"
        "watch the tray try with frond"
        "what did frond do"
        "finish the tray try with sami"))})

(setv optional-walkthroughs
 {"mat-end"
   (+ common
      #("ask tao about the first try"
        "ask sami about his pencil"
        "ask tao about the gap"
        "ask sami about watching frond"
        "ask tao about the card"
        "choose the mat with tao"
        "draw the mat line with tao"
        "set the mat pad with tao"
        "watch the mat try with frond"
        "finish the mat try with sami"))
  "tray-end"
   (+ common
      #("ask tao about the first try"
        "ask sami about his pencil"
        "ask tao about the gap"
        "ask sami about watching frond"
        "ask tao about the card"
        "choose the tray with tao"
        "draw the tray line with tao"
        "set the tray pad with tao"
        "watch the tray try with frond"
        "finish the tray try with sami"))})
