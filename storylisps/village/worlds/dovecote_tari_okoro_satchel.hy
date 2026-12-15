"A wide bowl and a promise on Dove Street."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "tari-okoro-satchel")
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      emmett (v.fact "emmett-reed")
      home (v.fact "dovecote-29-dove-street")
      dove (v.fact "dove-street")
      spinney (v.fact "church-spinney")
      bowl "tari-gift-bowl"
      board "tari-gift-board"
      mat "tari-gift-mat"
      stand "tari-gift-stand")

(assert (and (= (satchel.one "owner") tari.id)
             (satchel.allowed? "shift" tari.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "size") "medium")))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")
             (= (get emmett.fields "pronouns") "he")
             (in billy.id (tari.targets "neighbor"))
             (in emmett.id (tari.targets "neighbor"))))
(assert (and (= (dove.attribute "access") "open")
             (in spinney.id (dove.targets "joins"))))
(assert (= (get home.fields "access") "family"))

(setv entry-room dove.id
      anchor-facts #("tari-okoro-satchel" "tari-okoro" "billy-dean"
                     "emmett-reed" "dovecote-29-dove-street"
                     "dove-street" "church-spinney"))

(defn bowl-place [w]
  (at-item w bowl))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn emmett-place [w]
  (at-item w emmett.id))

(defn fit-state [w]
  (cond
    (in "steady-bowl" w.story)
      "The bowl did not fit in the satchel. You caught it from the tilted board and set it on the mat."
    (in "try-fit" w.story)
      "The bowl did not fit in the satchel. It is on the tilted board, with its rim close to the edge."
    True
      "Tari has not yet tried the bowl in her satchel."))

(defn promise-state [w]
  (cond
    (in "ask-emmett" w.story)
      "Emmett confirmed Tari's promise: she would ask where he wanted to meet the bowl before sending it. He agreed to either meeting place."
    (in "remember-promise" w.story)
      "Billy remembers Tari promising to ask Emmett where he wanted to meet the bowl. Emmett has not yet been asked today."
    True
      "No one has mentioned a promise about the bowl yet."))

(defn plan-state [w]
  (cond
    (in "set-for-emmett" w.story)
      "Emmett came to Dove Street and set the bowl on the mat."
    (in "hand-bowl" w.story)
      "Emmett came to Dove Street and is holding the bowl."
    (in "invite-walk" w.story)
      "Emmett agreed to walk to Dove Street. The bowl has not been handed to him."
    (in "choose-visit" w.story)
      "Tari chose to invite Emmett to Dove Street. The invitation has not yet been carried to him."
    (in "seat-bowl" w.story)
      "You brought the bowl to Church Spinney and set it on the stand for Emmett."
    (in "lift-bowl" w.story)
      "You took the bowl from the mat to carry it to Emmett."
    (in "choose-carry" w.story)
      "Tari chose to have you carry the bowl to Emmett. It has not been lifted for that journey yet."
    (in "ask-emmett" w.story)
      "Emmett is willing to meet the bowl on Church Spinney or come to Dove Street. Tari has not chosen between them."
    True
      "No meeting place has been agreed with Emmett yet."))

(defn emmett-wish [w]
  (cond
    (in "invite-walk" w.story)
      "Emmett chose to come when invited. He wanted to meet Tari as well as see the bowl."
    (in "seat-bowl" w.story)
      "Emmett agreed to meet the bowl on Church Spinney. He wanted to see it standing where he could look around it."
    (in "ask-emmett" w.story)
      "Emmett is happy to meet the bowl on Church Spinney or walk to Dove Street. He wants to know the plan before the bowl travels."
    (in "remember-promise" w.story)
      "Billy remembers that Emmett wanted to be asked where to meet the bowl. Emmett has not yet spoken to you about it."
    True
      "You have not yet heard what Emmett wants for the gift."))

(setv story-type
  (connected-story
    "Tari's Bowl Takes the Long Way"
    dove.id
    "A wide bowl tips against Tari's coat as she steps onto Dove Street. ‘It's for Emmett,’ she says softly. ‘I thought my satchel would carry it.’ Billy reaches for the rim, but Tari catches it first. The green satchel hangs from her other hand. A small mat and a tilted board wait beside them; on Church Spinney, Emmett is outside by a low stand."
    "Help Tari and Emmett find a way to meet with the bowl."
    {"carry-end" #("bowl-on-spinney"
                   "The bowl stands on Church Spinney, with Emmett beside it.")
     "visit-end" #("bowl-on-dove-street"
                   "The bowl rests on the mat on Dove Street, with Tari and Emmett beside it.")}
    #(
      (Beat "hear-glaze" "hear-glaze" tari.id
        "Tari turns the bowl so you can see a pale line in the glaze. ‘I made that line with my thumb,’ she says. ‘Emmett likes things he can turn in his hands. I wanted him to have this one.’ The rim is wider than her two hands together. Billy gives a low whistle. ‘That's a fine gift. It's a large one, too.’"
        "Tari showed you the bowl she made for Emmett."
        :pattern "hear about the glaze from ?thing")

      (Beat "try-fit" "try-fit" tari.id
        "Tari opens her green cloth satchel and tries the bowl at an angle. The rim catches at the mouth; even turned sideways, it will not go in. ‘I was sure it would,’ she says. She sets the satchel on the mat, but the bowl slips from her fingers onto the tilted board. It rocks toward the edge. Billy's hand stops short of the glaze."
        "Tari's attempt failed, and the bowl slipped onto the board."
        :after #("hear-glaze")
        :reveal #(#(satchel.id mat) #(bowl board))
        :pattern "try the bowl with ?thing")

      (Beat "steady-bowl" "steady-bowl" bowl
        "You catch the rim before the bowl can slide off. The glaze feels cool and smooth under your fingers. Tari holds the mat still while you lower the bowl onto it, with its wide base flat. Billy lets out his breath. ‘I nearly tried to catch it by that thin edge,’ he says. Tari gives him a quick smile. ‘I'm glad you waited.’"
        "You caught the bowl and set it flat on the mat."
        :after #("try-fit")
        :reveal #(#(bowl mat))
        :pattern "steady ?thing by the rim")

      (Beat "remember-promise" "remember-promise" billy.id
        "Billy rubs his chin. ‘Wait. I heard you promise Emmett something, Tari. You said you'd ask where he wanted to meet it before you sent it along.’ Tari's smile goes still. ‘I did. He doesn't like a gift turning up when he's away.’ Billy points toward Church Spinney. ‘He's outside today. Ask him before we decide who carries what.’"
        "Billy remembered Tari's promise to ask Emmett where to meet the gift."
        :after #("steady-bowl")
        :pattern "recall the promise with ?thing")

      (Beat "offer-options" "offer-options" tari.id
        "Tari considers the bowl and the satchel. ‘The bag can stay here. I could ask you to carry the bowl in both hands, if Emmett wants it brought to him.’ Billy suggests another way: Emmett could walk over instead. Tari nods. ‘He may like that better. Please ask him about both places. I won't send the bowl until he has answered.’"
        "Tari asked you to offer Emmett two meeting places."
        :after #("remember-promise")
        :pattern "consider the meeting with ?thing")

      (Beat "ask-emmett" "ask-emmett" emmett.id
        "Emmett listens, then laughs with warmth. ‘I remember that promise. I know Tari was making me a bowl, but I haven't seen it yet.’ He touches the low stand beside him. ‘You could bring it here, or I could come to Dove Street and see Tari too. Either suits me. Let her choose; just tell me if she wants me to walk over.’"
        "Emmett confirmed the promise and accepted either meeting place."
        :after #("offer-options")
        :pattern "offer the two places to ?thing")

      (Beat "choose-carry" "choose-carry" tari.id
        "‘Let's take it to him,’ Tari says after hearing Emmett's answer. ‘He has a stand there, and you can hold the bowl without folding it into anything.’ Billy offers to make room around the mat. Tari looks to you for a nod before moving the gift. For now the bowl remains where you caught it; the satchel stays beside it."
        "Tari chose to send the bowl to Church Spinney."
        :after #("ask-emmett") :group "meeting-choice"
        :pattern "choose the journey with ?thing")

      (Beat "lift-bowl" "lift-bowl" tari.id
        "Tari asks you to place one hand under the base and the other at the rim. Together you lift the bowl; she lets go only when you have it balanced. ‘That's much better than my bag,’ she says. Billy clears the board from your way with his foot. The bowl is in your hands now, not in the satchel."
        "Tari entrusted the bowl to you for the journey."
        :after #("choose-carry")
        :reveal #(#(bowl "pack"))
        :pattern "lift the gift with ?thing")

      (Beat "seat-bowl" "seat-bowl" emmett.id
        "Emmett comes alongside as you reach the low stand. ‘Here, let me hold the stand while you lower it.’ You set the bowl down; its base rests flat, and Emmett takes his hand away. He walks around it, looking at the pale line in the glaze. ‘I thought it would be smaller,’ he says. ‘I'm glad you didn't try to squeeze it in.’"
        "You set the bowl on Emmett's stand on Church Spinney."
        :after #("lift-bowl") :carry #(bowl)
        :reveal #(#(bowl stand))
        :pattern "settle the gift beside ?thing")

      (Beat "turn-bowl" "turn-bowl" emmett.id
        "Emmett touches the outside of the bowl with one finger, then turns it a little on the stand. The pale line catches the light. ‘There it is again,’ he says, pleased. ‘I can see Tari's thumb going all the way around.’ He leaves it standing on its base. A breeze moves his silver hair, but the bowl does not sway."
        "Emmett turned the bowl on the stand and saw Tari's line."
        :after #("seat-bowl")
        :pattern "trace the glaze with ?thing")

      (Beat "carry-end" "carry-end" emmett.id
        "‘Tell Tari I want her to see it here,’ Emmett says. He sets a hand beside the bowl, not over the line. ‘I can wait until she comes along.’ You can still see the whole wide rim on the stand. Emmett smiles at it once more, then asks whether Tari really thought that rim would fit through her satchel."
        "Emmett received the bowl on Church Spinney."
        :after #("turn-bowl")
        :pattern "leave the gift with ?thing")

      (Beat "choose-visit" "choose-visit" tari.id
        "Tari's face lights up. ‘I'd like to see him open his eyes at it. Ask him to come here, please.’ Billy offers to stay with her and the bowl while you take the invitation. Tari points to the clear place beside the mat where Emmett can stand. No one lifts the gift yet; choosing to invite him has not moved it."
        "Tari chose to invite Emmett to Dove Street."
        :after #("ask-emmett") :group "meeting-choice"
        :pattern "choose the visit with ?thing")

      (Beat "invite-walk" "invite-walk" emmett.id
        "‘Tari wants me to come?’ Emmett's quick smile appears. ‘Then I'll walk over. I hoped I'd see her face when I saw the bowl.’ He leaves the low stand where it is and walks toward Dove Street. You can follow him along the joined streets. The bowl is not with either of you; Tari and Billy are waiting beside it."
        "Emmett accepted the invitation and walked to Dove Street."
        :after #("choose-visit")
        :reveal #(#(emmett.id dove.id))
        :pattern "invite the walk with ?thing")

      (Beat "welcome-emmett" "welcome-emmett" emmett.id
        "Emmett reaches Tari and stops beside the mat. ‘You made that?’ he asks, bending to see the pale line. Tari laughs. ‘And I thought it would fit in my satchel.’ Billy holds his hands apart to show the width, then makes the space between them smaller. Emmett laughs too. He asks if he may hold the bowl before finding a place for it."
        "Emmett arrived and asked to hold his gift."
        :after #("invite-walk")
        :pattern "welcome the visit with ?thing")

      (Beat "hand-bowl" "hand-bowl" tari.id
        "Tari kneels by the mat. You help her lift the bowl, and together you pass it into Emmett's waiting hands. His fingers close around the base and rim. ‘It has some weight,’ he says, with a pleased look at Tari. The mat is clear where the bowl rested. Emmett holds the gift close while he studies the line in the glaze."
        "You and Tari handed the bowl to Emmett."
        :after #("welcome-emmett")
        :reveal #(#(bowl emmett.id))
        :pattern "pass the bowl with ?thing")

      (Beat "set-for-emmett" "set-for-emmett" emmett.id
        "Emmett asks Tari to hold the mat steady while he lowers the bowl. He sets it down with the pale line facing her. ‘Now you can see what I saw first,’ he says. Tari crouches beside him, and Billy leans over from the other side. The bowl stands flat on Dove Street; Emmett's hands are free again."
        "Emmett set the bowl on the mat for Tari to see."
        :after #("hand-bowl")
        :reveal #(#(bowl mat))
        :pattern "set the bowl beside ?thing")

      (Beat "visit-end" "visit-end" tari.id
        "Tari looks along the line and finds the little place where her thumb first touched the glaze. ‘I nearly wiped that away,’ she says. ‘I'm glad I didn't.’ Emmett asks her to leave the bowl there a moment longer, so they can both see it. Billy steps back, giving them room. The gift remains on the mat between its maker and its new owner."
        "Tari and Emmett saw the bowl together on Dove Street."
        :after #("set-for-emmett")
        :pattern "finish the visit with ?thing")

      (Beat "bag-detail" "bag-detail" tari.id
        "Tari runs a finger along a seam of her green satchel. ‘It's a good bag for what fits,’ she says. ‘I use it to carry things, not to make a bowl smaller.’ She remembers the rim catching at the mouth and gives a short laugh. ‘Next time I'll look at the opening as well as the space inside.’"
        "Tari described her satchel and the failed fit."
        :after #("try-fit")
        :pattern "discuss the satchel with ?thing")

      (Beat "rim-detail" "rim-detail" billy.id
        "Billy shows you how close his hand came to the rim of the bowl when it slipped. ‘I wanted to grab it at once. Then I saw that thin edge.’ He folds his hands together. ‘You got underneath it instead.’ As a builder, he has an eye for a base, he says, but a bowl can still surprise him when it starts to move."
        "Billy recalled how he hesitated as the bowl slipped."
        :after #("steady-bowl")
        :pattern "remember the slipping rim with ?thing")

      (Beat "promise-detail" "promise-detail" emmett.id
        "Emmett remembers the day Tari spoke to him about the gift. ‘I told her I might be out, and she said she'd ask me where to meet it. I didn't need to know what it looked like first.’ He smiles. ‘I like a surprise. I just don't want Tari making a journey to an empty place with a bowl in her arms.’"
        "Emmett explained why Tari made the promise."
        :after #("ask-emmett")
        :pattern "hear the old promise from ?thing")

      (Beat "street-detail" "street-detail" billy.id
        "Billy points along the paved way toward Church Spinney. ‘It's not far from this corner,’ he says. ‘Still, a wide bowl needs two hands, whether it goes a short way or a long one.’ He remembers his own first look at the gift. ‘I saw the rim before I saw Tari behind it. That's when I knew the bag might be trouble.’"
        "Billy described the joined streets and his first sight of the bowl."
        :after #("remember-promise")
        :pattern "discuss the short way with ?thing")
      )
    :rooms [dove.id spinney.id home.id]
    :closed [home.id]
    :cast {tari.id dove.id billy.id dove.id emmett.id spinney.id}
    :props {satchel.id tari.id
            bowl tari.id
            board dove.id
            mat dove.id
            stand spinney.id}
    :local {
      bowl (Entity "item" "wide bowl" #("bowl" "gift")
        "A wide glazed bowl with a pale line around it.")
      board (Entity "feature" "tilted board" #("board")
        "A small board with one edge higher than the other.")
      mat (Entity "feature" "cloth mat" #("mat")
        "A flat cloth mat with room for the bowl.")
      stand (Entity "feature" "low stand" #("stand")
        "A low stand with a flat top.")}
    :details {
      tari.id "Tari Okoro is a potter with a soft voice and a quick smile."
      billy.id "Billy Dean is a builder with a low voice and a careful way of moving."
      emmett.id "Emmett Reed has silver hair and a warm voice."
      satchel.id "Tari's cloth satchel is green, neither pale nor dark, and has gray trim and a firm grip."}
    :aliases {tari.id #("tari")
              billy.id #("billy")
              emmett.id #("emmett")
              satchel.id #("satchel")}
    :fixtures [satchel.id bowl board mat stand]
    :open-holders {board "on" mat "on" stand "on"}
    :answers {
      "where is the bowl" bowl-place
      "where is the satchel" satchel-place
      "where is emmett" emmett-place
      "what happened when tari tried the satchel" fit-state
      "what was the promise" promise-state
      "what is the plan" plan-state
      "what does emmett want" emmett-wish}
    :village v))

(setv beginning
  #("hear about the glaze from tari"
    "where is the bowl"
    "try the bowl with tari"
    "where is the bowl"
    "what happened when tari tried the satchel"
    "steady bowl by the rim"
    "where is the bowl"
    "recall the promise with billy"
    "what was the promise"
    "consider the meeting with tari"))

(setv common
  (+ beginning
     #("go to church spinney"
       "offer the two places to emmett"
       "what was the promise"
       "go to dove street"
       "where is the bowl")))

(setv carry-route
  #("choose the journey with tari"
    "what is the plan"
    "where is the bowl"
    "lift the gift with tari"
    "where is the bowl"
    "go to church spinney"
    "where is the bowl"
    "settle the gift beside emmett"
    "where is the bowl"
    "trace the glaze with emmett"
    "leave the gift with emmett"))

(setv visit-route
  #("choose the visit with tari"
    "what is the plan"
    "go to church spinney"
    "where is emmett"
    "invite the walk with emmett"
    "where is emmett"
    "go to dove street"
    "welcome the visit with emmett"
    "where is the bowl"
    "pass the bowl with tari"
    "where is the bowl"
    "set the bowl beside emmett"
    "where is the bowl"
    "finish the visit with tari"))

(setv walkthroughs
  {"carry-end" (+ common carry-route)
   "visit-end" (+ common visit-route)})

(setv optional-common
  (+ beginning
     #("discuss the satchel with tari"
       "remember the slipping rim with billy"
       "discuss the short way with billy"
       "go to church spinney"
       "offer the two places to emmett"
       "hear the old promise from emmett"
       "go to dove street"
       "where is the bowl")))

(setv optional-walkthroughs
  {"carry-end" (+ optional-common carry-route)
   "visit-end" (+ optional-common visit-route)})
