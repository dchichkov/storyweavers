"Two Ends on Haw Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "sena-yildiz-pencil")
      sena (v.fact "sena-yildiz")
      osman (v.fact "osman-yildiz")
      meera (v.fact "meera-patel")
      home (v.fact "gorsewell-25-haw-lane")
      haw (v.fact "haw-lane")
      steps (v.fact "well-steps")
      tray "ends-tray"
      screen "ends-screen"
      side "ends-side"
      paper "ends-paper"
      forecast "ends-forecast"
      line "ends-line")

(assert (= (pencil.one "owner") sena.id))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "part") "whole")
             (pencil.allowed? "lend" sena.id)
             (pencil.allowed? "shift" sena.id)))
(assert (and (= (get sena.fields "pronouns") "she")
             (= (get osman.fields "pronouns") "he")
             (= (get meera.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (in steps.id (haw.targets "joins")))

(setv entry-room haw.id
      anchor-facts #("sena-yildiz-pencil" "sena-yildiz" "osman-yildiz"
                     "meera-patel" "gorsewell-25-haw-lane" "haw-lane"
                     "well-steps"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn screen-place [w]
  (at-item w screen))

(defn prediction-state [w]
  (if (in "record-prediction" w.story)
      "Meera's cross records her guess that the pencil is in two pieces."
      "Meera thinks the pencil may be in two pieces. Her guess is not on the paper yet."))

(defn pencil-result [w]
  (cond
    (in "roll-pencil" w.story)
      "The pencil rolled as one piece in your hand. The screen is still on the tray."
    (in "see-middle" w.story)
      "With the screen aside, Meera saw the middle joining the two ends."
    (in "slide-screen" w.story)
      "The screen is aside. The middle is in view, but Meera has not compared it with the ends yet."
    (in "lend-pencil" w.story)
      "Sena lent you the pencil. You have not rolled it yet."
    True
      "The screen hides the middle from the place where Meera first stood. The two visible ends alone don't show whether they join."))

(defn agreement-state [w]
  (cond
    (in "lend-pencil" w.story)
      "Sena lent you her pencil for the test."
    (in "choose-loan" w.story)
      "Sena agreed to lend you her pencil; she has not handed it over yet."
    (in "choose-screen" w.story)
      "Sena agreed that you could slide the screen aside. The choice alone did not move it."
    (in "offer-tests" w.story)
      "Sena offered a screen test or a loan of her pencil."
    True
      "Sena has not yet offered either test."))

(defn paper-state [w]
  (cond
    (in "draw-loan" w.story)
      "The paper has Meera's cross and your line drawn with the borrowed pencil."
    (in "draw-screen" w.story)
      "The paper has Meera's cross and Sena's line drawn with her pencil."
    (in "record-prediction" w.story)
      "The paper has Meera's cross. There is no test line yet."
    True
      "The paper is blank."))

(defn test-state [w]
  (cond
    (in "draw-loan" w.story)
      "You rolled the borrowed pencil and drew a line. Sena's screen remains on the tray."
    (in "roll-pencil" w.story)
      "You rolled the borrowed pencil. You have not drawn the line yet."
    (in "lend-pencil" w.story)
      "You have the borrowed pencil; the roll is still to come."
    (in "see-middle" w.story)
      "Meera compared the middle with the ends. Sena has not drawn her line yet."
    (in "slide-screen" w.story)
      "You slid the screen aside; Meera has not compared the pencil yet."
    (in "choose-loan" w.story)
      "You chose the loan, but the pencil is still on the tray."
    (in "choose-screen" w.story)
      "You chose the screen test, but the screen is still on the tray."
    True
      "No test has been chosen."))

(setv story-type
  (connected-story
    "Two Ends on Haw Lane"
    haw.id
    "‘You broke it!’ Meera says. Two brown ends show on either side of a folded card, and Sena's pencil seems to have a gap in its middle. Sena sets down the tray she brought outside and bends close. ‘I don't think I did.’ Osman looks from one end to the other. He wants a test that will leave Sena's pencil ready to write."
    "Help Meera record a prediction, then test what the screen hides."
    {"screen-end" #("screen-aside" "The screen rests to one side. Sena's pencil is visible on the tray.")
     "loan-end" #("pencil-lent" "The screen remains on the tray. You have Sena's pencil on loan.")}

    #((Beat "hear-guess" "hear-guess" meera.id
       "Meera points at the brown ends without touching either one. ‘I think there are two pieces. When we see the middle, there'll be a break.’ A little wind moves her curls. Sena gives the card a long look. ‘I only set it there to shade the paper,’ she says. ‘I didn't hear anything snap.’ Meera asks you to remember her guess before anyone moves the card."
       "Meera predicted that the pencil is broken."
       :pattern "hear the guess from ?thing")

      (Beat "hear-owner" "hear-owner" sena.id
       "Sena turns the tray so you can see the ends from beside her. ‘That's my pencil. I brought it out from my desk to write with, and I set the card across it when the paper kept lifting.’ The small brown ends look much alike. She would rather test the pencil than pull at the ends to find out. Her voice is quiet, but she has a smile."
       "Sena explained how her pencil came outside."
       :after #("hear-guess")
       :pattern "hear the pencil story from ?thing")

      (Beat "compare-view" "compare-view" osman.id
       "Osman crouches on the paving and holds a finger beside each visible end. ‘From here, they seem to point the same way. That doesn't tell me what the card is hiding.’ He moves his fingers away without touching the pencil. Meera leans beside him and squints. The card makes a small shadow across the tray, and neither of them can see through it."
       "Osman compared the visible ends without moving them."
       :after #("hear-owner")
       :pattern "compare the ends with ?thing")

      (Beat "record-prediction" "record-prediction" meera.id
       "You ask Meera to put her guess on the paper before the test. She makes a small cross in the corner with chalk from her pocket. ‘Cross means broken,’ she says. ‘If I'm wrong, leave it there. I want to see what I thought first.’ A breeze lifts the edge of the paper; Osman steadies the tray while she finishes her mark."
       "Meera recorded her prediction on the paper."
       :after #("compare-view")
       :reveal #(#(forecast paper))
       :pattern "record the guess with ?thing")

      (Beat "offer-tests" "offer-tests" sena.id
       "Sena studies the folded card. ‘You can slide that aside and we can see the middle where the pencil lies. Or I can lend you the pencil, and you can roll it in your hand.’ She taps the edge of the tray, not the pencil. ‘Choose one first. I want to know what each test lets us see.’ Neither the card nor the pencil moves."
       "Sena offered two different tests."
       :after #("record-prediction")
       :pattern "hear the tests from ?thing")

      (Beat "choose-screen" "choose-screen" sena.id
       "You tell Sena you would like to move the screen. ‘All right,’ she says. ‘Slide it onto the clear patch beside the tray. I'll leave the pencil where it is.’ Meera bends her knees to keep her eyes level with the ends. Osman draws his hands back. The folded card is still standing across the pencil; choosing has not moved it."
       "The screen test was chosen."
       :after #("offer-tests")
       :group "test-choice"
       :pattern "choose the screen test with ?thing")

      (Beat "slide-screen" "slide-screen" screen
       "You slide the folded card off the tray and onto the clear patch. Its edge makes a soft scrape. A brown middle appears between the two ends, in the place where Meera expected a gap. She rocks back on her heels. ‘Oh. It was behind the card the whole time?’ Sena holds the tray steady for her to look more closely."
       "The visitor moved the screen onto the clear patch."
       :after #("choose-screen")
       :reveal #(#(screen side))
       :pattern "slide ?thing aside")

      (Beat "see-middle" "see-middle" meera.id
       "Meera follows the pencil with one finger held just above it, from one end across the middle to the other. ‘One piece,’ she says. ‘I thought the bit I couldn't see was missing.’ She laughs at her cross on the paper. Sena grins too. Osman asks Meera to look from the other side; she does, and the middle is still there."
       "Meera saw that the pencil joins across the middle."
       :after #("slide-screen")
       :pattern "follow the middle with ?thing")

      (Beat "draw-screen" "draw-screen" sena.id
       "Sena lifts her pencil, draws a short line beside Meera's cross, and lays it back on the tray. The line is dark against the pale paper. ‘It writes too,’ she says, ‘though seeing the middle was what answered Meera's guess.’ Meera holds the paper by one corner and blows away a little chalk dust. The screen stays on the patch beside them."
       "Sena drew a line and returned the pencil to the tray."
       :after #("see-middle")
       :reveal #(#(line paper) #(pencil.id tray))
       :pattern "request a line from ?thing")

      (Beat "screen-end" "screen-end" meera.id
       "Meera looks from her cross to Sena's line. ‘Next time I'll say I can't see the middle, not that there isn't one.’ A corner of the paper lifts again, and she catches it with a finger. Sena reaches for the edge of the tray to steady it. The pencil remains in view, and the folded card rests on the clear patch."
       "The screen test ended with the pencil visible on the tray."
       :after #("draw-screen")
       :pattern "finish the screen test with ?thing")

      (Beat "choose-loan" "choose-loan" sena.id
       "You ask to try the pencil in your hand. Sena nods. ‘I'll lend it to you for the test. Roll it gently and see what your hand tells you.’ Meera holds out both palms to show how she would do it. The card still stands on the tray, and Sena's pencil is still behind it; she has not handed it to you yet."
       "The pencil loan was chosen."
       :after #("offer-tests")
       :group "test-choice"
       :pattern "choose the pencil test with ?thing")

      (Beat "lend-pencil" "lend-pencil" sena.id
       "Sena reaches around the card, lifts her pencil from the tray, and places it in your hand. The wood feels smooth and light. ‘It's yours to use for this test,’ she says. Meera peers at the empty place on either side of the card. The card hasn't moved; taking the pencil out has changed what can be seen on the tray."
       "Sena lent the pencil to the visitor."
       :after #("choose-loan")
       :reveal #(#(pencil.id "pack"))
       :pattern "accept the pencil from ?thing")

      (Beat "roll-pencil" "roll-pencil" pencil.id
       "You roll the pencil between your palms. It turns as one piece, and your fingers follow the wood from end to end without finding a break. Meera watches your hands. ‘I was sure there were two,’ she says. ‘The card made a gap in what I could see.’ Osman smiles. ‘Your hands got a different view from our eyes.’"
       "The visitor rolled the whole pencil."
       :after #("lend-pencil")
       :carry #(pencil.id)
       :pattern "roll ?thing between your hands")

      (Beat "draw-loan" "draw-loan" pencil.id
       "You draw a short line beside Meera's chalk cross, then lift the pencil from the paper. The line is dark and even. Meera puts her finger beside it, not over it. ‘That's your test line and that's my guess,’ she says. Sena asks to see the pencil turn once more in your hand, and you show her before holding it still."
       "The visitor drew a line with the borrowed pencil."
       :after #("roll-pencil")
       :carry #(pencil.id)
       :reveal #(#(line paper))
       :pattern "draw a line with ?thing")

      (Beat "loan-end" "loan-end" sena.id
       "Sena looks at the line and at the pencil in your hand. ‘Keep it with you for now,’ she says. ‘We can write down another guess if we find one.’ Meera folds her arms and gives the card a funny look. It still stands on the tray, but there are no brown ends beside it now. Osman catches the paper as its corner lifts."
       "The loan test ended with the visitor holding the pencil."
       :after #("draw-loan")
       :carry #(pencil.id)
       :pattern "finish the pencil test with ?thing")

      (Beat "ask-mistake" "ask-mistake" meera.id
       "Meera points to the place where she first stood. ‘I saw brown on both sides of that card and a dark patch between. I said broken before I came close.’ She pulls a face. ‘I could have said it only looked broken.’ She is glad she made the cross: it lets her remember the guess without having to pretend she knew the answer."
       "Meera described the view that led to her guess."
       :after #("record-prediction")
       :pattern "ask ?thing about her guess")

      (Beat "ask-distance" "ask-distance" osman.id
       "‘A little farther away, the ends looked smaller,’ Osman says. He points along Haw Lane toward Well Steps. ‘From there I could tell there was a card on the tray, but not make out the middle of the pencil. Coming close helped me see the ends. The card still stood between my eyes and the middle when I got into a crouch here.’ He rubs his knees and stands."
       "Osman described his earlier views from different distances."
       :after #("compare-view")
       :pattern "ask ?thing about distance")

      (Beat "ask-owner" "ask-owner" sena.id
       "Sena rubs a little chalk from her thumb. ‘I use that pencil for writing. The wood feels good in my hand, and I know which end makes the line.’ She glances at the tray. ‘I brought it out myself. I'd like to be asked before someone borrows it.’ Meera nods. ‘And I should ask before I say you've broken it.’"
       "Sena spoke about her pencil."
       :after #("hear-owner")
       :pattern "ask ?thing about her pencil")

      (Beat "far-view" "far-view" steps.id
       "From Well Steps you can look back toward the little group on Haw Lane. The tray is a small pale shape; Meera's hands are easier to make out than the marks on the paper. A cart passes, and for a moment even the tray is out of sight. You can go back for a closer view instead of guessing at the marks from here."
       "The visitor looked toward the tray from Well Steps."
       :after #("compare-view")
       :pattern "view the tray from ?thing")

      (Beat "ask-cross" "ask-cross" meera.id
       "Meera holds up a finger with chalk on it. ‘The cross is my guess, not a mark on the pencil. I wanted to keep it even if I had to change my mind.’ She laughs. ‘A cross is quicker than writing a whole sentence, but only if we remember what it means.’ She taps the air above the paper rather than rubbing the chalk away."
       "Meera explained the chalk cross."
       :after #("record-prediction")
       :pattern "ask ?thing about the cross")

      (Beat "ask-fair" "ask-fair" osman.id
       "Osman watches a leaf slide along the paving. ‘I like knowing what we thought before we start moving things,’ he says. ‘Then we can see whether the test changes our minds.’ He points to the paper. ‘The cross tells us Meera's guess. A line made by the pencil would tell us something else: that it made a line when someone tried it.’"
       "Osman distinguished the prediction from a writing test."
       :after #("record-prediction")
       :pattern "ask ?thing about the line"))

    :rooms [haw.id steps.id home.id]
    :closed [home.id]
    :cast {sena.id haw.id osman.id haw.id meera.id haw.id}
    :props {pencil.id tray
            tray haw.id
            screen tray
            side haw.id
            paper tray
            forecast None
            line None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                         "A small tray with room for paper and a pencil.")
            screen (Entity "feature" "the folded screen" #("screen" "card")
                           "A folded card that can stand on an edge.")
            side (Entity "feature" "the clear patch" #("patch")
                         "A clear patch beside the tray.")
            paper (Entity "feature" "the paper" #("paper")
                          "A pale piece of paper on the tray.")
            forecast (Entity "feature" "the chalk cross" #("cross")
                             "A small chalk cross recording Meera's guess.")
            line (Entity "feature" "the pencil line" #("line")
                         "A short dark line on the paper.")}
    :fixtures [pencil.id tray screen side paper forecast line]
    :open-holders {tray "on" side "on" paper "on"}
    :aliases {sena.id #("sena")
              osman.id #("osman")
              meera.id #("meera")
              pencil.id #("pencil")}
    :answers {"where is the pencil" pencil-place
              "where is the screen" screen-place
              "what did meera predict" prediction-state
              "is the pencil broken" pencil-result
              "what did sena agree" agreement-state
              "what is on the paper" paper-state
              "how is the test going" test-state}
    :village v))

(setv common
  #("hear the guess from meera"
    "hear the pencil story from sena"
    "compare the ends with osman"
    "record the guess with meera"
    "what did meera predict"
    "hear the tests from sena"
    "where is the pencil"
    "where is the screen"
    "is the pencil broken"))

(setv screen-route
  #("choose the screen test with sena"
    "what did sena agree"
    "where is the screen"
    "slide screen aside"
    "where is the screen"
    "is the pencil broken"
    "follow the middle with meera"
    "request a line from sena"
    "what is on the paper"
    "finish the screen test with meera"))

(setv loan-route
  #("choose the pencil test with sena"
    "what did sena agree"
    "where is the pencil"
    "accept the pencil from sena"
    "where is the pencil"
    "is the pencil broken"
    "roll pencil between your hands"
    "draw a line with pencil"
    "what is on the paper"
    "finish the pencil test with sena"))

(setv walkthroughs
  {"screen-end" (+ common screen-route)
   "loan-end" (+ common loan-route)})

(setv optional-walkthroughs
  {"screen-end"
   (+ common
      #("ask meera about her guess"
        "ask osman about distance"
        "ask sena about her pencil"
        "ask meera about the cross"
        "ask osman about the line"
        "go to well steps"
        "view the tray from well steps"
        "go to haw lane")
      screen-route)

   "loan-end"
   (+ common
      #("ask osman about distance"
        "go to well steps"
        "view the tray from well steps"
        "go to haw lane"
        "choose the pencil test with sena"
        "accept the pencil from sena"
        "roll pencil between your hands"
        "ask meera about her guess"
        "ask sena about her pencil"
        "ask meera about the cross"
        "ask osman about the line"
        "draw a line with pencil"
        "how is the test going"
        "finish the pencil test with sena") )})
