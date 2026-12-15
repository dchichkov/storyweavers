"An uncertain piece of blue cloth at Usha's door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "gorsewell-23-well-steps-doormat")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      usha (v.fact "usha-patel")
      lou (v.fact "lou-hart")
      usha-pronouns (get usha.fields "pronouns")
      lou-pronouns (get lou.fields "pronouns")
      street-access (street.attribute "access")
      board "blue-door-board"
      cloth "blue-door-cloth"
      slip "blue-door-slip"
      fold "blue-door-fold"
      line "blue-door-line"
      clip "blue-door-clip")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" lou.id))))
(assert (and (= (get home.fields "access") "family")
             (= street-access "open")))
(assert (= #(usha-pronouns lou-pronouns) #("she" "they")))
(assert (in lou.id (usha.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("gorsewell-23-well-steps-doormat"
                     "gorsewell-23-well-steps"
                     "well-steps"
                     "usha-patel"
                     "lou-hart"))

(defn cloth-place [w]
  (at-item w cloth))

(defn slip-state [w]
  (cond
    (in "fold-cloth" w.story)
      (if (in "read-slip" w.story)
        "The slip is inside the fold now. You read two short blue lines on it before it was covered; there was no name."
        "The slip is inside the fold now. You did not read it before it was covered.")
    True
      "A white corner of the slip is visible on the cloth. You can read it while the cloth is open."))

(defn claim-state [w]
  (cond
    (and (in "lou-claim" w.story) (in "usha-claim" w.story))
      "Lou and Usha each remember a piece of blue cloth. Neither has shown that this is theirs."
    (in "lou-claim" w.story)
      "Lou remembers a piece of blue cloth. Usha has not yet described hers."
    (in "usha-claim" w.story)
      "Usha remembers a piece of blue cloth. Lou has not yet described theirs."
    True
      "Lou and Usha have not yet described the cloth each remembers."))

(defn mat-state [w]
  (cond
    (in "check-mat" w.story)
      "From outside, you saw the plain tan coir mat. Lou's supposed letter was not there."
    (in "lou-guess" w.story)
      "Lou thought they saw a letter on the mat. You have not checked their guess."
    True
      "Usha found the cloth at her door, on the plain tan coir mat."))

(defn choice-state [w]
  (cond
    (in "line-end" w.story)
      "The cloth is clipped on the line, where either person can see it."
    (in "clip-line" w.story)
      "The cloth is on the line and the clip holds it there."
    (in "place-line" w.story)
      "The cloth is on the line, but the clip has not been fitted yet."
    (in "choose-line" w.story)
      "You chose the line. The cloth has not been moved there yet."
    (in "lou-end" w.story)
      "Lou is keeping the cloth for now, without claiming it as theirs."
    (in "give-lou" w.story)
      "Lou has the cloth for now. They have not claimed it as theirs."
    (in "choose-lou" w.story)
      "You chose to leave the cloth with Lou. It has not been handed over yet."
    True
      "No place has been chosen for the cloth."))

(defn mistake-state [w]
  (cond
    (in "check-mat" w.story)
      "Lou thought a bit of blue beside the mat was a letter on it. The mat itself was plain when you checked."
    (in "lou-guess" w.story)
      "Lou thinks they saw a blue letter on the mat. That has not been checked."
    True
      "Lou has not yet offered a guess about a letter."))

(setv story-type
 (connected-story
  "The Blue Corner at Usha's Door"
  street.id
  "A corner of blue cloth has stopped Usha at her own door. It was lying on the tan mat when she opened it. She has brought the cloth out to a small board on Well Steps, leaving the mat where it belongs. A white corner shows against the blue. Lou, passing on the public path, stops so suddenly that their satchel swings forward. ‘I lost a bit just like that,’ they say. Usha looks at it again. ‘So did I.’"
  "Test what Usha and Lou remember, then decide where the uncertain cloth should wait."
  {"lou-end" #("cloth-with-lou" "Lou keeps the folded cloth for now, without calling it theirs.")
   "line-end" #("cloth-on-line" "The folded cloth stays in view on the line by the public path.")}
  #(
    (Beat "notice" "notice-corner" usha.id
      "Usha catches the board as it tips on the low wall. The cloth stays on top, with a little white corner showing near one edge. ‘I was going to shake it out,’ she says, ‘but Lou stopped me.’ She draws back her hand. The open door gives a view of her tan mat; the visitor and Lou remain outside on the public path."
      "Usha held the board steady and left the cloth open."
      :pattern "notice the corner with ?thing")

    (Beat "lou-claim" "hear-lou" lou.id
      "Lou puts a hand on their satchel. ‘Mine was blue, about that size, and soft at one end. I had it with me when I came this way.’ They stop short of touching the cloth. ‘I'd like it back if it's mine. I don't want to take Usha's by mistake.’ A breeze lifts the white corner, then lets it fall."
      "Lou described the cloth they remember."
      :after #("notice")
      :pattern "hear the first claim from ?thing")

    (Beat "usha-claim" "hear-usha" usha.id
      "Usha rubs a thumb against her sleeve. ‘I had a blue piece too. I used it to wrap a small thing, and I remember a soft edge.’ She gives Lou a quick smile. ‘That doesn't settle it, does it?’ Lou shakes their head. Usha would like her piece back, but she leaves this one on the board for both of them to see."
      "Usha described a similar piece of cloth."
      :after #("lou-claim")
      :pattern "hear the other claim from ?thing")

    (Beat "lou-guess" "guess-letter" lou.id
      "Lou points toward the open door. ‘There was a blue U on the mat. I saw it when Usha picked the cloth up. That must mean it was hers.’ Usha bends her head, surprised. ‘A U? I never put a letter there.’ Lou's hand drops. ‘Perhaps I saw it wrong. From here I can't make it out.’"
      "Lou guessed that a blue letter on the mat named Usha."
      :after #("usha-claim")
      :pattern "follow the guess from ?thing")

    (Beat "check-mat" "check-letter" usha.id
      "At Usha's invitation you look from the path through the open door. The oval coir mat is tan, with a gray edge and a plain face. There is no blue letter on it. Lou looks too, then laughs softly. ‘The blue was beside the mat when you lifted it. I made a letter out of the corner.’ Usha leaves the mat in place."
      "The mat was plain; Lou corrected their guess."
      :after #("lou-guess")
      :pattern "check the mat with ?thing")

    (Beat "read-slip" "read-corner" slip
      "You ease your head closer without lifting the cloth. The white corner belongs to a small slip lying on the blue. Two short blue lines cross it; there is no name. Lou says they sometimes make lines like that. Usha says she does too, when a pencil is at hand. The marks are clear, but neither person can tell you who made them."
      "The slip had two blue lines and no name."
      :after #("notice")
      :pattern "read ?thing before the fold")

    (Beat "test-claims" "test-memory" lou.id
      "You ask Lou and Usha to describe an edge before either handles the cloth. Lou remembers a soft edge; Usha remembers one too. You point to the soft edge on the board. Both are right, and both look a little disappointed. ‘I thought that would do it,’ Lou says. Usha turns her hands up. ‘It's a good test. It just didn't give us a name.’"
      "Both accounts fitted the soft edge."
      :after #("check-mat")
      :pattern "test the remembered edge with ?thing")

    (Beat "fold-cloth" "fold-blue" usha.id
      "The breeze catches the white slip and starts to carry it off the board. You hold one end of the cloth while Usha folds the other over the slip. The slip stays inside, out of sight. ‘We can keep the two together,’ she says. Lou steadies the board with one hand. The blue cloth remains on it, now folded around the slip."
      "The cloth was folded around the slip."
      :after #("test-claims")
      :reveal #(#(fold cloth) #(slip fold))
      :pattern "fold the blue cloth with ?thing")

    (Beat "discuss-places" "weigh-places" usha.id
      "Usha points to a short line beside the public path. ‘We could leave it there, where we can both see it when we pass.’ Lou touches their satchel. ‘Or I could keep it for now. I can bring it back if you find yours isn't at home.’ Neither wants the fold opened in the breeze. Usha asks you to choose where it should wait."
      "Usha and Lou offered two places for the folded cloth."
      :after #("fold-cloth")
      :pattern "weigh the waiting places with ?thing")

    (Beat "choose-lou" "choose-lou" lou.id
      "You ask Lou to keep the cloth for now. Lou nods, then waits with their hand open. ‘Keeping it isn't the same as saying it's mine,’ they tell Usha. ‘I'll bring it back if you need another look.’ Usha agrees. The cloth is still on the board; you have only chosen who will hold it."
      "Lou agreed to keep the cloth without claiming it."
      :after #("discuss-places")
      :group "waiting-place"
      :pattern "choose a keeper with ?thing")

    (Beat "give-lou" "hand-fold" lou.id
      "You lift the folded cloth from the board and lay it in Lou's open hand. They close their fingers around it, keeping the slip inside. The board is bare. ‘I'll keep it with me, not mix it with my things,’ Lou says. Usha can no longer see the white slip, and the blue cloth is hidden in Lou's hand."
      "The visitor handed the folded cloth to Lou."
      :after #("choose-lou")
      :reveal #(#(cloth lou.id))
      :pattern "hand the folded cloth to ?thing")

    (Beat "lou-recall" "settle-return" usha.id
      "Usha asks Lou where she can find them if she remembers more. ‘Just call when you see me,’ Lou says. ‘I'm your neighbor, not far away.’ She smiles at that. The visitor has not given either person a name for the marks on the slip. Lou keeps their hand closed around the fold while they make room for someone passing on the path."
      "Usha and Lou arranged how to speak again."
      :after #("give-lou")
      :pattern "settle the return with ?thing")

    (Beat "lou-end" "leave-with-lou" lou.id
      "Lou tucks their closed hand close to their side and starts toward the bend in the path. ‘I'll remember that it might be yours,’ they tell Usha. ‘Please do,’ she says, ‘and I'll tell you if I find mine.’ Lou waits for the visitor to step clear before moving on. The board stays empty, and the cloth stays with Lou for now."
      "Lou kept the folded cloth for now."
      :after #("lou-recall")
      :pattern "leave the fold with ?thing")

    (Beat "choose-line" "choose-line" usha.id
      "You point to the short line. Usha agrees that the cloth can wait in view there. Lou studies the open path. ‘I can look when I come back,’ they say. Usha reaches for the board but does not lift the cloth yet. The choice has been made; the folded blue piece is still resting where you first saw it."
      "Usha and Lou agreed to leave the cloth in view."
      :after #("discuss-places")
      :group "waiting-place"
      :pattern "choose the public line with ?thing")

    (Beat "place-line" "hang-fold" usha.id
      "You lift the fold from the board and place it over the short line. Usha holds the line steady while you do it. The blue hangs on both sides, with the white slip still hidden inside the fold. A passing breeze makes one end rise. Lou reaches toward it, then stops. ‘It needs something to hold it there,’ they say."
      "The visitor moved the folded cloth onto the line."
      :after #("choose-line")
      :reveal #(#(cloth line))
      :pattern "hang the fold with ?thing")

    (Beat "clip-line" "secure-fold" lou.id
      "Lou finds a small clip on the board and gives it to you. You fasten it over the fold and the line. The blue end lifts once in the breeze, then settles without slipping. ‘There,’ Lou says. Usha can see the cloth from the path, and so can Lou. The slip stays tucked inside, protected from the moving air."
      "The visitor clipped the folded cloth to the line."
      :after #("place-line")
      :reveal #(#(clip line))
      :pattern "secure the fold with ?thing")

    (Beat "line-end" "leave-on-line" usha.id
      "Usha steps back from the line. ‘I can see it from here,’ she says. Lou walks a few paces along the path and turns. ‘So can I. That's better than my guess about the mat.’ The clip holds while the blue edge moves in the air. They leave the cloth in view, without either of them calling it their own."
      "The clipped cloth remained visible on the line."
      :after #("clip-line")
      :pattern "leave the fold in view with ?thing")

    (Beat "usha-mat" "ask-mat" usha.id
      "Usha says the mat is made of coir and has a plain face. ‘It's useful for wiping boots. I don't want to shift it about just because something landed on it.’ She looks toward her door, then back to the visitor. ‘You could see it from the path when the door was open. That was enough to check Lou's letter.’"
      "Usha explained what the mat is for and what was visible."
      :after #("check-mat")
      :pattern "ask ?thing about the mat")

    (Beat "lou-need" "ask-missing" lou.id
      "Lou says the piece they were looking for was useful for wrapping a small object in their satchel. ‘I remember the feel better than the look. When I saw blue here, I wanted it to be mine.’ They lift their shoulders a little. ‘Usha's piece sounds much the same. I'd rather tell you that than pretend I remember a mark I never saw.’"
      "Lou explained why they wanted to find their cloth."
      :after #("lou-claim")
      :pattern "ask ?thing about the missing piece")

    (Beat "recall-guess" "recall-letter" lou.id
      "Lou traces a small shape in the air, not on the mat. ‘I saw a blue corner near a tan edge and thought the shape was a U. Then I said it as if I'd read a name.’ They lower their hand. ‘When we looked from the path, the mat was plain. I should have said I wasn't sure.’ Usha gives them a quick smile."
      "Lou described how they came to make their mistaken guess."
      :after #("check-mat")
      :pattern "recall the mistaken letter with ?thing")

    (Beat "usha-path" "ask-path" usha.id
      "Usha points along the paved path. ‘Lou comes by here, and I use this way too. A place we can both reach is better than one only I know about.’ She pauses. ‘That doesn't tell us who owned the cloth before it reached my door. It only gives us a way to speak again if one of us remembers something useful.’"
      "Usha explained why a shared way matters to her."
      :after #("discuss-places")
      :pattern "ask ?thing about the shared path")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {usha.id street.id lou.id street.id}
  :props {mat.id home.id
          board street.id
          cloth board
          slip cloth
          fold None
          line street.id
          clip board}
  :local {
    board (Entity "feature" "small board" #("board")
      "A small board rests on a low wall beside the public path.")
    cloth (Entity "feature" "blue cloth" #("cloth" "blue piece")
      "A soft piece of blue cloth, with a soft edge.")
    slip (Entity "feature" "white slip" #("slip" "white corner")
      "Two short blue lines cross the white slip. There is no name.")
    fold (Entity "feature" "cloth fold" #("fold")
      "The blue cloth is folded over.")
    line (Entity "feature" "short line" #("line")
      "A short line hangs beside the public path.")
    clip (Entity "feature" "small clip" #("clip")
      "A small clip can hold a fold against the line.")}
  :fixtures [mat.id board cloth slip fold line clip]
  :open-holders {board "on" cloth "on" line "on"}
  :aliases {usha.id #("usha") lou.id #("lou") mat.id #("doormat" "mat")}
  :answers {
    "where is the blue cloth" cloth-place
    "what can be seen of the slip" slip-state
    "who claims the cloth" claim-state
    "what was on the mat" mat-state
    "what has been decided" choice-state
    "what was lous mistake" mistake-state}
  :village v))

(setv common
  #("notice the corner with usha"
    "hear the first claim from lou"
    "hear the other claim from usha"
    "who claims the cloth"
    "follow the guess from lou"
    "what was on the mat"
    "check the mat with usha patel"
    "what was on the mat"
    "test the remembered edge with lou"))

(setv walkthroughs
  {"lou-end"
   (+ common
      #("read the white slip before the fold"
        "what can be seen of the slip"
        "fold the blue cloth with usha"
        "what can be seen of the slip"
        "weigh the waiting places with usha"
        "where is the blue cloth"
        "choose a keeper with lou"
        "where is the blue cloth"
        "hand the folded cloth to lou hart"
        "where is the blue cloth"
        "settle the return with usha"
        "leave the fold with lou"))
   "line-end"
   (+ common
      #("what can be seen of the slip"
        "fold the blue cloth with usha"
        "what can be seen of the slip"
        "weigh the waiting places with usha"
        "where is the blue cloth"
        "choose the public line with usha"
        "where is the blue cloth"
        "hang the fold with usha patel"
        "where is the blue cloth"
        "secure the fold with lou"
        "leave the fold in view with usha"))})

(setv optional-walkthroughs
  {"lou-end"
   (+ common
      #("ask lou about the missing piece"
        "ask usha about the mat"
        "recall the mistaken letter with lou"
        "read the white slip before the fold"
        "what can be seen of the slip"
        "fold the blue cloth with usha"
        "what can be seen of the slip"
        "weigh the waiting places with usha"
        "ask usha about the shared path"
        "choose a keeper with lou"
        "what has been decided"
        "hand the folded cloth to lou"
        "what has been decided"
        "settle the return with usha"
        "leave the fold with lou"))
   "line-end"
   (+ common
      #("read the white slip before the fold"
        "ask lou about the missing piece"
        "fold the blue cloth with usha"
        "weigh the waiting places with usha"
        "choose the public line with usha"
        "hang the fold with usha"
        "ask usha about the mat"
        "recall the mistaken letter with lou"
        "ask usha about the shared path"
        "secure the fold with lou"
        "what has been decided"
        "leave the fold in view with usha"))})
