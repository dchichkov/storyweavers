"A welcome that cannot stay across the walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "primrose-23-low-meadow-doormat")
      home (v.fact "primrose-23-low-meadow")
      road (v.fact "low-meadow")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel")
      sheet "welcome-sheet"
      tray "welcome-tray"
      distance "welcome-distance")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" farah.id))))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (and (in tariq.id (home.targets "residents"))
             (= (tariq.one "parent") farah.id)))
(assert (and (= (get sacha.fields "pronouns") "they")
             (in sacha.id (farah.targets "neighbor"))))
(assert (= (get farah.fields "pronouns") "she"))

(setv entry-room road.id
      anchor-facts #("primrose-23-low-meadow-doormat"
                     "primrose-23-low-meadow"
                     "low-meadow"
                     "farah-bakr"
                     "tariq-bakr"
                     "sacha-noel"))

(defn sheet-place [w]
  (at-item w sheet))

(defn farah-place [w]
  (if (in "farah-arrives" w.story)
    "Farah is on Low Meadow with the others."
    "Farah has not arrived at the welcome yet."))

(defn path-state [w]
  (if (in "clear-walk" w.story)
    "The sheet was moved off the walk. The paved way is clear."
    "The sheet lies across part of the paved walk."))

(defn writing-state [w]
  (cond
    (in "try-words" w.story)
      "Tariq wrote welcome home, and Sacha read the words aloud. Farah may have heard them since."
    (in "write-welcome" w.story)
      "Tariq wrote welcome home. Sacha has not read the words aloud yet."
    True
      "Tariq has not written the welcome on the sheet yet."))

(defn choice-state [w]
  (cond
    (in "give-farah" w.story)
      "The visitor handed the sheet to Farah."
    (in "give-sacha" w.story)
      "The visitor handed the sheet to Sacha."
    (in "choose-farah" w.story)
      "The visitor chose to give the sheet to Farah; the handover still needs to happen."
    (in "choose-sacha" w.story)
      "The visitor chose to give the sheet to Sacha; the handover still needs to happen."
    (in "offer-choices" w.story)
      "Farah offered the visitor two ways to give the sheet."
    True
      "No one has chosen who will receive the sheet."))

(defn fold-state [w]
  (if (in "fold-edge" w.story)
    "Tariq folded one long edge of the sheet. The fold is part of the welcome."
    "Tariq has not folded the edge yet."))

(setv story-type
  (connected-story
    "Farah's Welcome on the Walk"
    road.id
    "A pale sheet snaps across the paved walk on Low Meadow. Tariq has let one end go, and Sacha is still holding the other. A passerby stops short, then steps around the paper. ‘Oh,’ says Tariq. ‘I thought it would stay up.’ The sheet settles on the walk. The two had meant it as a surprise welcome for Farah, who is late coming home from work."
    "Help make the welcome without leaving the sheet across the walk, then decide who receives it."
    {"give-farah" #("farah-keeps-welcome"
                    "Farah holds the welcome, with its folded edge against her hand.")
     "give-sacha" #("sacha-keeps-welcome"
                    "Sacha holds the welcome for another day; Farah has heard its words.")}

    #((Beat "ask-mat" "ask-mat" tariq.id
       "‘Could the mat hold the end?’ Tariq asks, then shakes his head. ‘No. The one at home is for wiping shoes, and it stays on the floor.’ He describes its cream coir and round edge with the care of someone who has looked down at it often. ‘We need something out here instead.’ Sacha glances at the paper on the paving."
       "Tariq ruled out using the doormat."
       :pattern "ask ?thing about the mat")

      (Beat "clear-walk" "clear-walk" tariq.id
       "You lift the loose sheet from the paving while Tariq gathers the end by his boot. Together you lay it on a shallow tray beside the walk. Sacha lets go once the paper is supported. The passerby can now go straight on. ‘I wanted it high enough for Farah to see,’ Tariq says. ‘I didn't think about anyone coming the other way.’"
       "The visitor and Tariq moved the sheet from the walk to the tray."
       :reveal #(#(sheet tray))
       :pattern "clear the sheet with ?thing")

      (Beat "test-walk" "test-walk" sacha.id
       "Sacha walks along the paving and turns back, their hands at their sides. There is room to pass the tray without stepping over the sheet. ‘That feels better,’ they say softly. Tariq watches the edge of the paper lift in the air, but it settles again. The tray is close enough for them to work at its side, away from the middle of the walk."
       "Sacha tested the clear way past the tray."
       :after #("clear-walk")
       :pattern "test the clear walk with ?thing")

      (Beat "write-welcome" "write-welcome" tariq.id
       "Tariq bends over the tray and writes WELCOME HOME in large dark letters on the sheet. He leaves room at one end, then draws a small sun there. ‘She has had a long day,’ he says. ‘I don't want a great speech. I just want her to see that we were glad she was coming.’ Sacha leans closer to read."
       "Tariq wrote the welcome and drew a sun."
       :after #("test-walk")
       :pattern "write the welcome with ?thing")

      (Beat "fold-edge" "fold-edge" tariq.id
       "A corner lifts again. At your suggestion, Tariq folds one long edge of the sheet over itself and presses it with his palm. The paper makes a dry, crisp sound. The fold gives him a place to hold it without covering the letters. ‘That's better than pulling it tight across the walk,’ he says. The sheet remains on the tray."
       "Tariq folded an edge while the sheet was on the tray."
       :after #("write-welcome")
       :pattern "fold the edge with ?thing")

      (Beat "try-words" "try-words" sacha.id
       "Sacha reads the big words aloud, quietly at first, then with a little more warmth. ‘Welcome home, Farah.’ Tariq grins. ‘The sun was my idea,’ he says. Sacha points out that the sun looks rather like an uneven egg, and Tariq adds two more lines. They both turn at the sound of steps, but it is another passerby."
       "Sacha read the welcome; Tariq added lines to his sun."
       :after #("fold-edge")
       :pattern "try the words with ?thing")

      (Beat "farah-arrives" "farah-arrives" tariq.id
       "The next steps are Farah's. She comes along Low Meadow with a tired but quick smile. ‘Sorry I'm late. There was one more thing to do at the kiosk.’ Tariq starts to call out, then sees that she has already noticed them beside the tray. The surprise has arrived before the welcome is quite ready. Sacha lifts a hand to her."
       "Farah arrived on Low Meadow after the sheet was prepared."
       :after #("try-words")
       :reveal #(#(farah.id road.id))
       :pattern "watch for farah with ?thing")

      (Beat "greet-farah" "greet-farah" farah.id
       "You invite Farah to stand beside the tray. Tariq reads his welcome, with Sacha joining in on the last word. Farah laughs when she sees the sun. ‘Is that an egg with arms?’ ‘A sun,’ Tariq says, with great care. She touches the folded edge but leaves the sheet on the tray. ‘Then it's a very warm one.’"
       "Farah heard the welcome and saw Tariq's drawing."
       :after #("farah-arrives")
       :pattern "welcome ?thing home")

      (Beat "offer-choices" "offer-choices" farah.id
       "Farah studies the paper. ‘I'd like to keep it,’ she says, ‘but Sacha was saying they could keep a welcome for the next time someone needs one.’ Sacha nods. ‘Only if you would rather remember the words than take the paper.’ Farah smiles at you. ‘Either would make me happy. You helped us make room for it. Will you choose who gets it?’"
       "Farah offered the visitor a choice of who would receive it."
       :after #("greet-farah")
       :pattern "consider the welcome with ?thing")

      (Beat "choose-farah" "choose-farah" farah.id
       "You choose Farah as the person to receive the sheet. She holds out a hand, but waits for you to lift it. ‘I can take it home and look at that sun again,’ she says. Tariq looks pleased. Sacha steps beside the tray so the paper will not catch on their sleeve. For now it is still lying on the tray."
       "The visitor chose Farah; the sheet remains on the tray."
       :after #("offer-choices")
       :group "welcome-recipient"
       :pattern "choose farah with ?thing")

      (Beat "lift-for-farah" "lift-for-farah" tariq.id
       "Tariq holds the tray steady while you lift the sheet by its folded edge. The paper gives a soft crackle. You carry it in both hands, with the writing turned toward Farah. She can see the sun again, though one of its lines is shorter than the rest. ‘That one is hiding,’ Tariq says. Farah makes room for you beside her."
       "The visitor lifted the sheet to carry it to Farah."
       :after #("choose-farah")
       :reveal #(#(sheet "pack"))
       :pattern "lift the welcome for farah with ?thing")

      (Beat "show-farah" "show-farah" farah.id
       "You turn the sheet so Farah can see the whole drawing before taking it. She traces a ray in the air, without touching the paper. ‘I thought I'd come home too late to see anyone,’ she says. Tariq tells her the first plan was much higher, and Sacha gives him a look. ‘The second plan left more room,’ they say."
       "Farah saw the drawing before the handover."
       :after #("lift-for-farah")
       :carry #(sheet)
       :pattern "show the sun to ?thing")

      (Beat "give-farah" "give-farah" farah.id
       "You place the folded edge in Farah's hand and let go. She holds the sheet up for a moment and smiles at Tariq over its top, then lowers it against her coat. ‘I'll keep this one,’ she says. Tariq asks whether the egg can stay a sun. ‘Of course,’ Farah says. Sacha laughs, and the walk beside them remains open."
       "The visitor handed the actual welcome sheet to Farah."
       :after #("show-farah")
       :carry #(sheet)
       :reveal #(#(sheet farah.id))
       :pattern "give the welcome to ?thing")

      (Beat "choose-sacha" "choose-sacha" sacha.id
       "You choose Sacha as the person to receive the sheet. They look surprised, then pleased. ‘I can keep it flat and bring it out when someone else needs a welcome,’ they say. Farah agrees, asking only to see the sun once more before it goes. Nobody has lifted the paper yet; it remains on the tray beside the walk."
       "The visitor chose Sacha; the sheet remains on the tray."
       :after #("offer-choices")
       :group "welcome-recipient"
       :pattern "choose sacha with ?thing")

      (Beat "lift-for-sacha" "lift-for-sacha" tariq.id
       "Tariq steadies the tray while you lift the sheet by its folded edge. You carry it toward Sacha, turning it first so Farah can see the drawing again. She gives the little sun a smile. ‘Keep all its lines,’ she says. Tariq points to the shortest one. ‘Even that one?’ ‘That one most of all,’ Farah replies."
       "The visitor lifted the sheet to carry it to Sacha."
       :after #("choose-sacha")
       :reveal #(#(sheet "pack"))
       :pattern "lift the welcome for sacha with ?thing")

      (Beat "mark-for-sacha" "mark-for-sacha" sacha.id
       "While you hold the sheet, Sacha adds a tiny star in the empty corner. ‘There,’ they say. ‘There's room for another mark each time.’ Tariq looks at it and says the star is smaller than his shortest line. ‘It has to leave room for yours,’ Sacha answers. Farah sees both marks before the paper passes to Sacha."
       "Sacha added a star while the visitor held the sheet."
       :after #("lift-for-sacha")
       :carry #(sheet)
       :pattern "add a star with ?thing")

      (Beat "give-sacha" "give-sacha" sacha.id
       "You put the folded edge into Sacha's hand and let go. They hold the sheet against their side, with the writing turned inward. Farah has seen the sun and heard the words; Sacha now has the paper for another welcome. ‘Next time,’ Tariq says, ‘we start at the side of the walk.’ Sacha smiles. ‘I'll remember the tray.’"
       "The visitor handed the actual welcome sheet to Sacha."
       :after #("mark-for-sacha")
       :carry #(sheet)
       :reveal #(#(sheet sacha.id))
       :pattern "pass the welcome to ?thing")

      (Beat "ask-mistake" "ask-mistake" sacha.id
       "‘I should have noticed where the paper would fall,’ Sacha says. ‘I was watching Tariq's end and trying to keep mine high.’ They show you how far apart their hands were, then let them drop. ‘The person who came along had to change direction. I saw that before we moved the sheet.’ Their voice is quiet, but they do not look away."
       "Sacha described the mistake they saw earlier."
       :after #("clear-walk")
       :pattern "ask ?thing about the mistake")

      (Beat "ask-tray" "ask-tray" sacha.id
       "Sacha taps the rim of the shallow tray. ‘I brought this for the paper. I thought we might need somewhere to write.’ They smile at their own mistake. ‘Then I helped Tariq stretch the sheet out instead.’ The tray has a broad, plain bottom. Its low edge is enough to keep a pencil from rolling straight off the side."
       "Sacha explained why they brought the tray."
       :pattern "ask ?thing about the tray")

      (Beat "ask-sun" "ask-sun" tariq.id
       "‘The sun is not meant to look like a real one,’ Tariq says. ‘It's meant to look like the one I drew for Farah when I was little.’ He holds his fingers apart to show a much smaller circle. ‘That one had only three lines. This one has more because there was more paper.’ He grins at Sacha."
       "Tariq explained his drawing."
       :after #("write-welcome")
       :pattern "ask ?thing about the sun")

      (Beat "ask-work" "ask-work" farah.id
       "Farah rubs one hand over the other. ‘I work at the milk kiosk,’ she says. ‘Today I kept thinking I had finished, and then there was one more thing to do.’ Her voice is warm despite the late walk home. ‘I didn't know Tariq and Sacha were waiting here. I could hear steps when I came along, but not whose they were.’"
       "Farah described her late return from the kiosk."
       :after #("farah-arrives")
       :pattern "ask ?thing about her day")

      (Beat "ask-words" "ask-words" sacha.id
       "‘Welcome home is enough for me,’ Sacha says. ‘It leaves space for the person to answer, or just stand there for a bit.’ They remember Tariq adding the sun after the words. ‘He was very sure it needed more lines.’ Sacha smiles at him. ‘I was the one who said it looked like an egg. I still think it does.’"
       "Sacha explained the short welcome and recalled the drawing."
       :after #("try-words")
       :pattern "ask ?thing about the words"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tariq.id road.id
           sacha.id road.id
           farah.id distance}
    :props {mat.id home.id
            sheet road.id
            tray road.id
            distance None}
    :local {sheet (Entity "item" "the welcome sheet" #("sheet" "welcome sheet")
                         "A long pale sheet of paper.")
            tray (Entity "feature" "the shallow tray" #("tray" "shallow tray")
                        "A shallow tray beside the paved walk.")
            distance (Entity "feature" "the distant way" #("distant way")
                            "The way beyond the welcome.")}
    :fixtures [mat.id sheet tray distance]
    :open-holders {tray "on"}
    :aliases {tariq.id #("tariq")
              farah.id #("farah")
              sacha.id #("sacha")
              mat.id #("doormat" "mat")}
    :answers {"where is the welcome sheet" sheet-place
              "where is farah" farah-place
              "is the walk clear" path-state
              "what is written on the sheet" writing-state
              "who will receive the sheet" choice-state
              "is the edge folded" fold-state}
    :village v))

(setv common
  #("ask tariq about the mat"
    "where is the welcome sheet"
    "clear the sheet with tariq"
    "where is the welcome sheet"
    "test the clear walk with sacha"
    "write the welcome with tariq"
    "fold the edge with tariq"
    "try the words with sacha"
    "where is farah"
    "watch for farah with tariq"
    "where is farah"
    "welcome farah home"
    "consider the welcome with farah"))

(setv walkthroughs
  {"give-farah"
   (+ common
      #("choose farah with farah"
        "where is the welcome sheet"
        "lift the welcome for farah with tariq"
        "where is the welcome sheet"
        "show the sun to farah"
        "give the welcome to farah"
        "where is the welcome sheet"))
   "give-sacha"
   (+ common
      #("choose sacha with sacha"
        "where is the welcome sheet"
        "lift the welcome for sacha with tariq"
        "where is the welcome sheet"
        "add a star with sacha"
        "pass the welcome to sacha"
        "where is the welcome sheet"))})

(setv optional-common
  #("ask tariq about the mat"
    "ask sacha about the tray"
    "where is the welcome sheet"
    "clear the sheet with tariq"
    "where is the welcome sheet"
    "ask sacha about the mistake"
    "test the clear walk with sacha"
    "write the welcome with tariq"
    "ask tariq about the sun"
    "fold the edge with tariq"
    "try the words with sacha"
    "ask sacha about the words"
    "where is farah"
    "watch for farah with tariq"
    "where is farah"
    "ask farah about her day"
    "welcome farah home"
    "consider the welcome with farah"))

(setv optional-walkthroughs
  {"give-farah"
   (+ optional-common
      #("choose farah with farah"
        "where is the welcome sheet"
        "lift the welcome for farah with tariq"
        "where is the welcome sheet"
        "show the sun to farah"
        "give the welcome to farah"
        "where is the welcome sheet"))
   "give-sacha"
   (+ optional-common
      #("choose sacha with sacha"
        "where is the welcome sheet"
        "lift the welcome for sacha with tariq"
        "where is the welcome sheet"
        "add a star with sacha"
        "pass the welcome to sacha"
        "where is the welcome sheet"))})
