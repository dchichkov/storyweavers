"A welcome that has to move."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "ravi-kaur-satchel")
      ravi (v.fact "ravi-kaur")
      mira (v.fact "mira-kaur")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      cafe (v.fact "bell-green-cafe")
      sign "welcome-sign"
      card "welcome-card"
      kerb "welcome-kerb"
      stand "welcome-stand")

(assert (and (= (satchel.one "owner") ravi.id)
             (satchel.allowed? "shift" ravi.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get mira.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")
             (in ravi.id (mira.targets "parent"))
             (in cafe.id (ravi.targets "visits"))))

(setv entry-room street.id
      anchor-facts #("ravi-kaur-satchel" "ravi-kaur" "mira-kaur"
                     "selma-kaur" "coppermead-21-copper-way"
                     "copper-way" "bell-green-cafe"))

(defn sign-place [w] (at-item w sign))
(defn card-place [w] (at-item w card))
(defn satchel-place [w] (at-item w satchel.id))

(defn sign-choice [w]
  (cond
    (in "hand-choice" w.story)
    "Mira chose to hold the sign for Ravi. Choosing did not move it."
    (in "stand-choice" w.story)
    "Mira chose the stand for the sign. Choosing did not move it."
    (in "compare" w.story)
    "Mira has heard both ideas, but she has not chosen one."
    True
    "Mira has not yet compared the two ways to show the sign."))

(defn card-history [w]
  (cond
    (in "arrival" w.story)
    "Mira picked up the card when Ravi arrived. She holds it with the writing turned away from him."
    (in "test-stand" w.story)
    "The card fell when Mira tried the stand. It is visible on the paving."
    True
    "Mira has a little card; its writing is not visible."))

(defn path-state [w]
  (if (in "clear-sign" w.story)
    "The sign has been moved off the walking line. The kerb and the stand are beside it, not across it."
    "The long sign lies across part of the walking line."))

(defn ravi-view [w]
  (cond
    (or (in "brace-sign" w.story) (in "open-sign" w.story))
    "Ravi saw the back of the sign when he arrived. Since then, he has seen its welcome."
    (in "arrival" w.story)
    "Ravi saw the back of the sign when he arrived. Mira turned the card away before he could read it."
    True
    "Ravi has not arrived at the sign. He has not seen the card here."))

(setv story-type
  (connected-story
    "Mira's Welcome in the Wind"
    street.id
    "A long paper sign slides out of Mira's hands and lands across the paved way. A breeze lifts one end. Selma catches the other with her boot, but a passer is coming round the bend. Ravi is late, and his welcome is not ready. Mira wants him to see it all at once. Selma wants room for people to pass."
    "Help Mira and Selma make room, then find a way to welcome Ravi."
    {"stand-end" #("welcome-on-stand" "The welcome stays on its stand beside the way.")
     "hand-end" #("welcome-in-hand" "Mira holds the welcome beside Ravi, clear of the way.")}
    #((Beat "clear-sign" "clear-sign" mira.id
        "You and Mira lift the sign by its short ends and carry it to the kerb. The passer has room to walk through without stepping over paper. Selma lets out a breath and lifts her boot. ‘I thought I could catch both ends,’ Mira says. The blank back is on top. The welcome is still folded, but it is no longer in the walking line."
        "You and Mira moved the sign to the kerb."
        :reveal #(#(sign kerb))
        :pattern "lift the sign with ?thing")

      (Beat "test-stand" "test-stand" mira.id
        "Mira props the folded sign on the little stand. ‘It will stay there,’ she says, and lets go. A gust catches the paper. The stand holds, but a card slips from her pocket and lands face up on the paving. Mira reaches for the sign first; she thought the card was safely tucked away. Its writing is plain to see for a moment."
        "Mira tested the stand and dropped her card."
        :after #("clear-sign")
        :reveal #(#(sign stand) #(card street.id))
        :pattern "test the stand with ?thing")

      (Beat "read-card" "read-card" card
        "The little card says, ‘Welcome back, Ravi. We missed your stories.’ Under the words Mira has drawn three small stars, one rather larger than the others. There is a fold across the middle, as if the card has been opened and shut many times. The writing is dry and dark. Mira has not noticed that you can read it from here."
        "You read Mira's card while it lay face up."
        :after #("test-stand")
        :pattern "read ?thing")

      (Beat "arrival" "arrival" selma.id
        "‘Mira,’ Selma says, looking toward the house. Ravi comes out carrying his brown satchel. He is later than expected, but he has come from the wrong direction for the surprise. Mira quickly picks up her card, turning its writing toward herself. Selma slides the folded sign back to the kerb. Ravi sees its plain back and stops. ‘Have I arrived in the middle of something?’"
        "Ravi arrived; Mira picked up the card and Selma moved the folded sign."
        :after #("test-stand")
        :reveal #(#(ravi.id street.id) #(satchel.id ravi.id)
                  #(card mira.id) #(sign kerb))
        :pattern "answer the footsteps with ?thing")

      (Beat "satchel-story" "satchel-story" ravi.id
        "Ravi smiles at the paper but does not try to turn it over. ‘I stopped at Bell Green Cafe for tea, then came home by the other way. I thought you were still out.’ He had gone inside for his small cloth satchel and is carrying it himself. ‘Sorry I'm late. I didn't know I was keeping an audience waiting.’ Mira presses her lips together."
        "Ravi explained his late arrival and brought his satchel."
        :after #("arrival")
        :pattern "ask ?thing why he is late")

      (Beat "compare" "compare-welcome" mira.id
        "Mira wants Ravi to see the whole welcome, not just a corner. Selma points to the stand beside the walking line. ‘We could open it there,’ she says. Mira holds up her hands. ‘Or I could hold it myself and turn it toward Dad.’ Ravi offers to wait where he is. Neither idea needs his satchel, and the folded sign stays at the kerb."
        "Mira considered the stand and holding the sign."
        :after #("arrival")
        :pattern "compare the welcome with ?thing")

      (Beat "stand-choice" "choose-stand" mira.id
        "‘The stand,’ Mira decides. ‘I want Dad to be able to stand back and see every word.’ Selma likes the clear walking line and asks you to help with the paper. Ravi turns his face toward the house for a moment, with a smile. The sign remains folded at the kerb while you make the plan; nobody has lifted it yet."
        "Mira chose the stand without moving the sign."
        :after #("compare" "satchel-story") :group "welcome-choice"
        :pattern "choose the stand with ?thing")

      (Beat "raise-sign" "raise-sign" mira.id
        "You take one end of the folded sign and Mira takes the other. Together you lift it from the kerb and lay it across the stand. The stand is set beside the walking line, not in it. Mira keeps one hand on the paper this time. ‘It was the gust, not the stand, that caught me out,’ she says, watching the loose edge."
        "You and Mira moved the sign onto the stand."
        :after #("stand-choice")
        :reveal #(#(sign stand))
        :pattern "raise the sign with ?thing")

      (Beat "brace-sign" "brace-sign" selma.id
        "Selma holds the stand while you and Mira open the sign across it. Mira folds its ends behind the sides so the breeze cannot lift them as easily. Ravi turns around at her call. The large letters say, ‘Welcome back, Dad!’ He reads them slowly, then laughs at the stars. ‘I can see them from here,’ he says, and stays clear of the paper."
        "The open sign rests on the stand where Ravi can read it."
        :after #("raise-sign")
        :pattern "brace the welcome with ?thing")

      (Beat "stand-end" "finish-stand" ravi.id
        "Ravi puts his free hand over his heart. ‘I missed your stories too,’ he tells Mira. Selma asks whether he would like to hear the story of the sign and the wind. ‘Only if Mira tells it,’ he says. Mira takes a breath, a smile already on her face. The open sign stays on the stand beside them, with room for another passer to go by."
        "Ravi accepted the welcome displayed on the stand."
        :after #("brace-sign")
        :pattern "greet ?thing by the stand")

      (Beat "hand-choice" "choose-hand" mira.id
        "‘I'll hold it,’ Mira decides. ‘Then I can show Dad the stars up close.’ Selma asks her to stand beside the walking line rather than in it. Ravi offers his free hand, but Mira shakes her head: she wants the first showing to be hers. The sign is still folded at the kerb. Deciding has not carried it to her."
        "Mira chose to hold the sign without moving it."
        :after #("compare" "satchel-story") :group "welcome-choice"
        :pattern "choose the hand welcome with ?thing")

      (Beat "hand-sign" "hand-sign" mira.id
        "You lift the folded sign from the kerb and pass it to Mira. She takes it in both hands, standing beside Selma and clear of the walking line. Ravi keeps his satchel at his side. ‘Don't open it for me,’ Mira tells him. ‘I have a way.’ The stand remains empty, and the sign is no longer on the kerb."
        "You gave the folded sign to Mira."
        :after #("hand-choice")
        :reveal #(#(sign mira.id))
        :pattern "hand the sign to ?thing")

      (Beat "open-sign" "open-sign" mira.id
        "Mira opens the sign a little at a time. First a star appears, then the word ‘Welcome,’ and then the rest: ‘back, Dad!’ Ravi bends to read without taking the paper from her. The breeze lifts a corner, but her hands follow it. ‘That's my star. It's bigger than the others,’ she says. ‘It was going to be three the same size, but this one wanted more room.’"
        "Mira opened the sign in her hands for Ravi."
        :after #("hand-sign")
        :pattern "unfold the welcome with ?thing")

      (Beat "hand-end" "finish-hand" ravi.id
        "Ravi laughs at the large star. ‘I know how it feels to want more room,’ he says. Mira holds the sign closer so he can see the smaller stars as well. Selma steps beside them and asks for a turn to hear what he has to say. The paper stays in Mira's hands, and a woman walking round the bend passes without changing her steps."
        "Ravi accepted the welcome that Mira holds."
        :after #("open-sign")
        :pattern "greet ?thing beside mira")

      (Beat "wind-talk" "talk-wind" selma.id
        "Selma rubs the paper dust from the toe of her boot. ‘The wind came round that bend faster than I did,’ she says. ‘I was watching Ravi's door, not Mira's hands.’ She is warm about her mistake, though she glances at the moving trees before she speaks again. ‘A welcome can wait for a person to pass. The person shouldn't have to wait for the welcome.’"
        "Selma described the gust and what she had been watching."
        :after #("clear-sign")
        :pattern "ask ?thing about the wind")

      (Beat "star-talk" "talk-stars" mira.id
        "Mira draws a star in the air with one finger. ‘The little points are hard,’ she says. ‘I made the big one when my pencil slipped, and then I liked it better.’ She grins at Selma. ‘Don't tell Dad I meant them all to match.’ Selma says the big star really stands out. Mira asks if that means it is loud without making a sound."
        "Mira explained how she drew her stars."
        :after #("clear-sign")
        :pattern "ask ?thing about the stars")

      (Beat "greeting-talk" "talk-greeting" selma.id
        "‘I wanted him to have a quiet welcome,’ Selma says, ‘but Mira wanted one he could see from the bend.’ She gives Mira an open smile. ‘I didn't tell her to make it smaller. I only hoped we could find a place for it.’ Mira says a quiet welcome can still have large letters. Selma considers that and admits she may be right."
        "Selma described the welcome she had hoped for."
        :after #("arrival")
        :pattern "ask ?thing about the greeting")

      (Beat "school-talk" "talk-school" ravi.id
        "Ravi rests his free hand against his coat. ‘At school today someone asked me for a story before I had even found my place,’ he says. ‘I thought I would be the one giving the surprises.’ He speaks quietly, with a quick smile. He is glad to be back, he says, though he could do with a cup of tea and a moment to hear what everyone else has to say."
        "Ravi described a surprise at school."
        :after #("satchel-story")
        :pattern "ask ?thing about school")

      (Beat "card-talk" "talk-card" mira.id
        "‘The card is different from the sign,’ Mira says. ‘The sign is for Dad to see from a little way off. The card has a message for him to keep.’ She looks at Selma. ‘I wrote it myself, even the difficult word.’ Selma says she was allowed to help with the fold, but not the words. Mira nods: that was the agreement."
        "Mira explained why she made both a card and a sign."
        :after #("clear-sign")
        :pattern "ask ?thing about her card")

      (Beat "bag-talk" "talk-satchel" ravi.id
        "Ravi runs a hand over his satchel. The brown cloth is soft at the round edge, and the gray trim is easy to see against his coat. ‘I came back out with it because I want to take it with me,’ he says. ‘I'll keep hold of it.’ He does not offer it to anyone. Mira says the sign has rather more paper than the satchel has room for."
        "Ravi said he would keep hold of his satchel."
        :after #("arrival")
        :pattern "ask ?thing about his satchel")

      (Beat "passing-talk" "talk-passing" selma.id
        "Selma points along the paving toward the bend. ‘You can hear steps before you see who is coming,’ she says. She taps her boot once on the ground. ‘I like having time to say hello, but I don't want anyone to have to go round me to do it.’ Mira taps twice in answer. Selma tries the little rhythm and gets the last tap wrong."
        "Selma showed Mira how footsteps sound on the paving."
        :after #("clear-sign")
        :pattern "listen for steps with ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mira.id street.id selma.id street.id ravi.id home.id}
    :props {satchel.id home.id
            sign street.id
            card mira.id
            kerb street.id
            stand street.id}
    :local {sign (Entity "feature" "the welcome sign" #("sign")
                   "A long paper sign, folded with its plain back outside.")
            card (Entity "feature" "the welcome card" #("card")
                   "A little card says, ‘Welcome back, Ravi. We missed your stories.’ Three stars are drawn below.")
            kerb (Entity "feature" "the kerb" #("kerb")
                   "The edge of the paved way, beside the walking line.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand beside the walking line, with room for the folded sign.")}
    :fixtures [satchel.id sign card kerb stand]
    :open-holders {kerb "on" stand "on"}
    :aliases {ravi.id #("ravi") mira.id #("mira") selma.id #("selma")
              satchel.id #("satchel")}
    :answers {"where is the sign" sign-place
              "where is the card" card-place
              "where is the satchel" satchel-place
              "what did mira choose" sign-choice
              "what happened to the card" card-history
              "is the walking line clear" path-state
              "what did ravi see" ravi-view}
    :village v))

(setv common
  #("lift the sign with mira"
    "where is the sign"
    "test the stand with mira"
    "where is the sign"
    "read card"
    "where is the sign"
    "answer the footsteps with selma"
    "where is the sign"
    "ask ravi why he is late"
    "compare the welcome with mira"))

(setv walkthroughs
  {"stand-end"
   (+ common
      #("choose the stand with mira"
        "where is the sign"
        "raise the sign with mira"
        "where is the sign"
        "brace the welcome with selma"
        "where is the sign"
        "greet ravi by the stand"))
   "hand-end"
   (+ common
      #("choose the hand welcome with mira"
        "where is the sign"
        "hand the sign to mira"
        "where is the sign"
        "unfold the welcome with mira"
        "where is the sign"
        "greet ravi beside mira"))})

(setv optional-walkthroughs
  {"stand-end"
   (+ #("lift the sign with mira"
        "where is the sign"
        "ask selma about the wind"
        "ask mira about the stars"
        "ask mira about her card"
        "listen for steps with selma"
        "test the stand with mira"
        "where is the sign"
        "where is the card"
        "read card"
        "answer the footsteps with selma"
        "where is the sign"
        "where is the card"
        "ask selma about the greeting"
        "ask ravi about his satchel"
        "ask ravi why he is late"
        "ask ravi about school"
        "compare the welcome with mira")
      #("choose the stand with mira"
        "what did mira choose"
        "where is the sign"
        "raise the sign with mira"
        "where is the sign"
        "brace the welcome with selma"
        "where is the sign"
        "what did ravi see"
        "greet ravi by the stand"))})
