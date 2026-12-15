"Two sides of a board on Hazel Crescent."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "santi-vega-satchel")
      santi (v.fact "santi-vega")
      lena (v.fact "lena-vega")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      card "santi-board-card"
      board "santi-board-screen"
      near "santi-board-near-tray"
      far "santi-board-far-tray")

(assert (= (satchel.one "owner") santi.id))
(assert (and (satchel.allowed? "shift" santi.id)
             (satchel.allowed? "lend" santi.id)
             (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "red")))
(assert (and (= (get santi.fields "pronouns") "he")
             (= (get lena.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (in santi.id (lena.targets "child"))
             (in santi.id (inez.targets "grandchild"))))

(setv entry-room street.id
      anchor-facts #("santi-vega-satchel" "santi-vega" "lena-vega"
                     "inez-vega" "hazelcross-21-hazel-crescent"
                     "hazel-crescent"))

(defn card-place [w]
  (at-item w card))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn first-try [w]
  (cond
    (in "near-reach" w.story)
    "First Santi couldn't reach across the board. Later he touched the card on the near tray. That tells you what happened at each try, not where the card is now."
    (in "far-reach" w.story)
    "Santi tried to reach the card on the far tray, but the board was between his arm and the card."
    (in "far-card" w.story)
    "The card went to the far tray. Santi hasn't tried to reach it yet."
    True
    "Santi hasn't tried either side yet."))

(defn card-reach [w]
  (setv place (.get w.positions card))
  (cond
    (= place santi.id) "Santi has the card in his hand."
    (= place near)
    (if (in "near-reach" w.story)
      "Santi touched the card on the near tray. It is still on that tray."
      "The card is on the near tray, but Santi hasn't tried it there yet.")
    (= place far)
    (if (in "far-reach" w.story)
      "The card is on the far tray. Santi tried and couldn't reach it across the board."
      "The card is on the far tray. Santi hasn't tried it there yet.")
    True "The card is on the paving. Santi hasn't tried either tray yet."))

(defn choice-state [w]
  (cond
    (in "hand-card" w.story)
    "Santi chose to lend Lena his satchel while he holds the card."
    (in "lend-bag" w.story)
    "Santi chose to lend Lena his satchel. She has it; the card is still on the near tray."
    (in "choose-lena" w.story)
    "Santi chose to lend Lena his satchel, but he hasn't handed it to her yet."
    (in "tray-bag" w.story)
    "Santi chose the near tray and placed his satchel there."
    (in "choose-tray" w.story)
    "Santi chose the near tray, but he hasn't put his satchel there yet."
    True "Santi hasn't chosen where to leave his satchel."))

(defn instruction-state [w]
  (cond
    (in "compare" w.story)
    "Lena first meant the far side. After both tries, she chose the near side for a thing Santi needs to reach."
    (in "near-reach" w.story)
    "Lena first meant the far side. Santi has now tried both sides, but Lena hasn't compared them aloud yet."
    (in "first-words" w.story)
    "Lena meant the far side when she said to put the card by the board. Her first words didn't say which side."
    True
    "Lena said to put the card by the board. She hasn't said which side she meant."))

(setv story-type
 (connected-story
  "Santi and the Other Side of the Board"
  street.id
  "A card slides over the paving and stops at Santi's boot. ‘Put it by the board!’ Lena calls. Inez points to a tray on each side of a broad standing board; both trays are by it. Santi has his small red satchel and wants to reach the card himself. Lena wants to keep the path clear. Which side did she mean?"
  "Try both sides of the board, then help Santi make a place for his satchel."
  {"tray-end" #("satchel-on-near-tray"
                "The card and Santi's satchel stay on the near tray for him to reach.")
   "lena-end" #("satchel-with-lena"
                "Lena holds Santi's satchel while he holds the card.")}
  #((Beat "first-words" "clarify-words" lena.id
     "Lena catches the card before another breeze can take it. ‘I meant the tray on the other side,’ she says, giving it back to you. ‘It looked clear from here.’ Inez bends to look around the board. Santi stretches one arm toward the far tray without leaving his place. The board is wider than his arm is long."
     "Lena said she meant the far tray."
     :pattern "ask ?thing which side")

    (Beat "far-card" "place-far-card" card
     "You walk around the standing board and lay the card flat on the far tray. Its white edge shows beside the dark wood. From your side the card is easy to touch; from Santi's side the board is between him and the tray. ‘There,’ Lena says, then waits to see whether her idea works for him."
     "The visitor placed the card on the far tray."
     :after #("first-words") :reveal #(#(card far))
     :pattern "place ?thing beyond the board")

    (Beat "far-reach" "try-far-reach" santi.id
     "Santi reaches around the board. His fingers stop short of the card, and he pulls his arm back. ‘It's hiding,’ he says. The card hasn't moved. Lena steps nearer and sees the gap from his height. ‘Oh. I thought you could reach across,’ she says. Inez taps the near tray with one finger but doesn't move the card."
     "Santi tried and could not reach the far tray."
     :after #("far-card")
     :pattern "invite ?thing to try the far side")

    (Beat "near-card" "place-near-card" card
     "You go around the board again, lift the card from the far tray, and set it on the near tray. The board stands between the two trays, but Santi is already beside this one. A breeze lifts one corner and lets it fall. ‘That is by the board too,’ Inez says softly. She leaves room for Santi to try."
     "The visitor moved the card to the near tray."
     :after #("far-reach") :reveal #(#(card near))
     :pattern "place ?thing on the near side")

    (Beat "near-reach" "try-near-reach" santi.id
     "Santi puts a finger on the card at once. ‘Here!’ he says, and gives the corner a small tap. He leaves it on the tray. Lena crouches beside him and looks from his hand to the far side. ‘I could reach the first one,’ she says, ‘but I didn't see how far it was for you.’"
     "Santi touched the card on the near tray."
     :after #("near-card")
     :pattern "invite ?thing to try the near side")

    (Beat "compare" "compare-sides" lena.id
     "Lena points to the far tray, then to the near one. ‘Both are by the board. If I want Santi to reach something from here, I should say the near tray.’ Inez smiles. ‘And if you want me to see it from over there, the other side might do.’ Santi taps the near tray again. He likes being able to reach it."
     "Lena chose the near side for Santi to reach."
     :after #("near-reach")
     :pattern "compare the sides with ?thing")

    (Beat "bag-plan" "discuss-satchel" santi.id
     "Santi holds up his red cloth satchel. ‘Where's my bag going?’ he asks. He wants a hand free for the card. Lena offers to hold the satchel if he lends it to her; the near tray has room for it too. Inez points out that the near tray leaves it where Santi can reach. Santi looks at both places, still holding his bag."
     "Santi considered the near tray and lending his satchel to Lena."
     :after #("compare")
     :pattern "discuss the satchel with ?thing")

    (Beat "choose-tray" "choose-near-tray" santi.id
     "‘On here,’ Santi says, pointing to the near tray. He wants to be able to touch his satchel as well as the card. Lena moves her hand away so he has room. Inez watches the card's corner settle after another small breeze. Santi is still holding the satchel; pointing to the tray has not put it there."
     "Santi chose the near tray for his satchel."
     :after #("bag-plan") :group "satchel-choice"
     :pattern "choose the near tray with ?thing")

    (Beat "tray-bag" "settle-tray-bag" santi.id
     "Santi lowers his satchel onto the near tray beside the card. The soft red cloth settles with the rounded edge toward him. He lets go, then touches the firm grip once more. Lena looks at the space beside the tray; people can still pass along the paving. ‘My bag and my card,’ Santi says, pleased with their two places."
     "Santi placed his satchel on the near tray."
     :after #("choose-tray") :reveal #(#(satchel.id near))
     :pattern "settle the satchel with ?thing")

    (Beat "tray-touch" "check-tray-reach" santi.id
     "Santi touches the card, then the satchel, without reaching across the board. The card stays flat and the satchel stays beside it. ‘I can do both,’ he says. Inez looks from the other side and can see the red cloth around the edge of the board. Lena asks Santi whether he wants anything moved. He shakes his head."
     "Santi reached both things on the near tray."
     :after #("tray-bag")
     :pattern "check the tray reach with ?thing")

    (Beat "tray-end" "finish-tray-side" inez.id
     "Inez comes around to Santi's side of the board. He shows her the card with one finger and the satchel with the other. ‘Two things by the board,’ she says, ‘and now I know which side you mean.’ He laughs and keeps both on the near tray. Lena stands beside them, with the path still clear."
     "The card and satchel remain on the near tray."
     :after #("tray-touch")
     :pattern "finish on the near side with ?thing")

    (Beat "choose-lena" "choose-lending" santi.id
     "Santi looks at the card, then holds his satchel up toward Lena. ‘You hold it, please. I want the card in my hand.’ Lena says yes and opens her hand, but Santi hasn't given her the satchel yet. Inez waits beside the board, ready to see the card when Santi has it. The near tray remains clear enough for his reach."
     "Santi chose to lend Lena his satchel."
     :after #("bag-plan") :group "satchel-choice"
     :pattern "choose to lend the satchel with ?thing")

    (Beat "lend-bag" "lend-satchel" santi.id
     "Santi passes the red satchel to Lena. She takes its firm grip and keeps the bag beside her. ‘I'll hold it while you have the card,’ she says. Santi opens and closes his empty hand, then points to the near tray. Inez moves a little closer so she can see what he does without reaching around the board herself."
     "Santi lent his satchel to Lena."
     :after #("choose-lena") :reveal #(#(satchel.id lena.id))
     :pattern "lend the satchel with ?thing")

    (Beat "hand-card" "lift-hand-card" santi.id
     "Santi lifts the card from the near tray and holds it up. Its white face catches the soft light. ‘Now you can see,’ he tells Inez. She bends to his height rather than taking it from him. Lena has the satchel by its grip, leaving Santi's hands free. The near tray is empty, and the far tray remains on the other side."
     "Santi lifted and holds the card."
     :after #("lend-bag") :reveal #(#(card santi.id))
     :pattern "lift the card with ?thing")

    (Beat "show-card" "show-held-card" inez.id
     "Inez looks at the card in Santi's hand. ‘I can see that side well,’ she says. Santi turns it over and shows her the other side too. Lena doesn't reach for the card; she keeps hold of the satchel he lent her. Santi asks whether Inez saw him reach the near tray. ‘I did,’ she says, ‘and I saw the far try first.’"
     "Inez saw the card Santi holds."
     :after #("hand-card")
     :pattern "show the card to ?thing")

    (Beat "lena-end" "finish-lent-bag" lena.id
     "Lena holds Santi's satchel while he shows Inez the card. ‘You can ask me for your bag when you want it,’ she tells him. He nods, still turning the card between his hands. Inez steps beside them, away from the board. The near tray is empty; the red satchel has not been left on either side of the board."
     "Lena holds the satchel Santi lent her."
     :after #("show-card")
     :pattern "finish with the lent satchel with ?thing")

    (Beat "board-voice" "ask-board-shape" inez.id
     "Inez holds her hands apart to show the width of the board. ‘I can walk around it, but Santi's arm can't go through it,’ she says. ‘When I stand on one side, I must remember there is another.’ She peers around the edge and smiles at Santi. The two trays stay where they are, one on each side."
     "Inez described the board and its two sides."
     :after #("first-words")
     :pattern "ask ?thing about the board")

    (Beat "cloth-voice" "ask-bag-cloth" santi.id
     "‘Red,’ Santi says, when you ask about his satchel. ‘And soft.’ He pats his sleeve to show what he means by soft, then looks toward Lena. She says his bag is cloth, with a firm grip for his hand. Santi says he likes the red best. He doesn't ask anyone to move the satchel while he talks."
     "Santi described his red cloth satchel."
     :after #("first-words")
     :pattern "ask ?thing about his red bag")

    (Beat "street-voice" "ask-clear-path" lena.id
     "Lena points along the paving beside the board. ‘I want people to have room to pass us,’ she says. ‘The trays are close to the board, not in the middle of the path.’ Inez shifts one foot to leave the way open. Santi watches her and moves his boot beside hers, making a little pair of steps."
     "Lena explained why she wants the path clear."
     :after #("first-words")
     :pattern "ask ?thing about the path")

    (Beat "card-voice" "ask-card-faces" inez.id
     "Inez says she likes a card with two plain sides. ‘You can turn it over and there is still room to draw,’ she says. Santi asks for a picture of a dog. ‘Perhaps later,’ she tells him. For now she traces a small dog in the air with her finger, and he follows it with his eyes."
     "Inez imagined a picture for the card."
     :after #("first-words")
     :pattern "ask ?thing about the card")

    (Beat "hand-voice" "ask-small-reach" santi.id
     "Santi holds his arm straight out and spreads his fingers. ‘This far,’ he says. Lena holds her own arm beside his, then draws it back. ‘Yours is yours, and mine is mine,’ she says. Santi curls his fingers into a fist and opens them again. He grins when Inez makes her hand into a small opening flower."
     "Santi showed the length of his reach."
     :after #("first-words")
     :pattern "ask ?thing to show his reach"))
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {santi.id street.id lena.id street.id inez.id street.id}
  :props {satchel.id santi.id card street.id board street.id
          near street.id far street.id}
  :local {card (Entity "feature" "the white card" #("card")
                       "A small white card with two plain sides.")
          board (Entity "feature" "the standing board" #("board")
                        "A broad standing board with a tray on each side.")
          near (Entity "feature" "the near tray" #("near tray")
                       "A low tray on Santi's side of the board.")
          far (Entity "feature" "the far tray" #("far tray")
                      "A low tray on the other side of the board.")}
  :details {street.id "Paving curves along Hazel Crescent. A standing board and two low trays are beside the path."
            home.id "The family home stands on Hazel Crescent."}
  :aliases {santi.id #("santi") lena.id #("lena") inez.id #("inez")
            satchel.id #("satchel" "red satchel")}
  :fixtures [satchel.id card board near far]
  :open-holders {near "on" far "on"}
  :answers {"where is the card" card-place
            "where is santis satchel" satchel-place
            "what did the first try show" first-try
            "can santi reach the card" card-reach
            "what has santi chosen" choice-state
            "which side did lena mean" instruction-state}
  :village v))

(setv common
 #("ask lena which side"
   "where is the card"
   "place card beyond the board"
   "where is the card"
   "invite santi to try the far side"
   "what did the first try show"
   "where is the card"
   "place card on the near side"
   "where is the card"
   "invite santi to try the near side"
   "compare the sides with lena"
   "discuss the satchel with santi"))

(setv walkthroughs
 {"tray-end"
  (+ common
     #("where is santis satchel"
       "choose the near tray with santi"
       "where is santis satchel"
       "settle the satchel with santi"
       "where is santis satchel"
       "check the tray reach with santi"
       "finish on the near side with inez"))
  "lena-end"
  (+ common
     #("where is santis satchel"
       "choose to lend the satchel with santi"
       "where is santis satchel"
       "lend the satchel with santi"
       "where is santis satchel"
       "where is the card"
       "lift the card with santi"
       "where is the card"
       "show the card to inez"
       "finish with the lent satchel with lena"))})

(setv optional-walkthroughs
 {"tray-end"
  (+ common
     #("ask inez about the board"
       "ask santi about his red bag"
       "ask lena about the path"
       "ask inez about the card"
       "ask santi to show his reach"
       "where is santis satchel"
       "choose the near tray with santi"
       "where is santis satchel"
       "settle the satchel with santi"
       "where is santis satchel"
       "can santi reach the card"
       "check the tray reach with santi"
       "finish on the near side with inez"))
  "lena-end"
  (+ common
     #("ask inez about the board"
       "ask santi about his red bag"
       "ask lena about the path"
       "where is santis satchel"
       "choose to lend the satchel with santi"
       "where is santis satchel"
       "lend the satchel with santi"
       "where is santis satchel"
       "where is the card"
       "lift the card with santi"
       "where is the card"
       "ask inez about the card"
       "ask santi to show his reach"
       "show the card to inez"
       "finish with the lent satchel with lena"))})
