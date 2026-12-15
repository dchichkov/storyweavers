"An oval tin, a torn pocket, and a surprise that needs a little help."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "jay-north-pocket-tin")
      jay (v.fact "jay-north")
      mika (v.fact "mika-north")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      road (v.fact "nettle-end")
      pond (v.fact "pond-walk")
      gutter "tin-surprise-gutter"
      board "tin-surprise-board"
      cloth "tin-surprise-cloth")

(assert (and (= (tin.one "owner") jay.id)
             (= (tin.one "kept-at") home.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (tin.attribute "hue") "blue")))
(assert (and (tin.allowed? "shift" jay.id)
             (tin.allowed? "lend" jay.id)))
(assert (and (= (get jay.fields "pronouns") "they")
             (= (get mika.fields "pronouns") "they")
             (= (get home.fields "access") "family")))
(assert (and (= (home.one "street") road.id)
             (in pond.id (road.targets "joins"))
             (in zaki.id (mika.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("jay-north-pocket-tin" "jay-north" "mika-north"
                     "zaki-ames" "coppermead-27-nettle-end"
                     "nettle-end" "pond-walk"))

(defn tin-place [w]
  (at-item w tin.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn secret-answer [w]
  (cond
    (in "wrap-tin" w.story)
    "Jay has wrapped the closed tin in Zaki's cloth. They have not named the surprise; Mika knows only that it is meant for them."
    (in "set-tin" w.story)
    "The closed tin is on the cloth. Jay has not named the surprise; Mika knows only that it is meant for them."
    (in "tell-mika" w.story)
    "Jay let Mika know the closed tin holds a surprise for them. Jay did not say what the surprise is, and Mika did not ask to see inside."
    (in "hear-jay" w.story)
    "Jay wants the contents to remain a surprise. They have not yet told Mika even that the tin is meant for them."
    True
    "Jay has not yet explained why they are so keen to keep the little blue tin closed."))

(defn accident-answer [w]
  (cond
    (in "wrap-tin" w.story)
    "Earlier, Jay tried their torn pocket and the tin fell into the dry gutter. Jay has since lifted it in the cloth."
    (in "set-tin" w.story)
    "Earlier, Jay tried their torn pocket and the tin fell into the dry gutter. Jay has since moved it onto the padded board."
    (in "slip" w.story)
    "Jay thought the pocket would hold for a moment. Its torn seam let the tin fall into the dry gutter; the tin stayed closed."
    True
    "Jay's pocket has a torn seam. The tin has not fallen, though they are thinking about whether the pocket will hold it."))

(defn help-answer [w]
  (cond
    (in "lend-cloth" w.story)
    "The visitor told Zaki that the closed tin needed a dry place, without naming its contents. Zaki lent a clean cloth for Jay to use."
    (in "ask-zaki" w.story)
    "Zaki knows the tin needs a dry place and that its contents are a surprise. He has offered a clean cloth, but has not handed it over yet."
    (in "message" w.story)
    "Jay has agreed to tell Zaki that the tin needs a dry place and must stay closed. The visitor has not yet asked him for help."
    (in "tell-mika" w.story)
    "Mika knows enough to keep the board clear and wait. Jay has not yet agreed what the visitor may tell Zaki."
    True
    "Jay has not yet settled what information they want to share about the tin."))

(defn choice-answer [w]
  (cond
    (in "board-end" w.story)
    "Jay chose the board, and set the closed tin on the cloth. Mika can wait beside it without opening it."
    (in "hand-end" w.story)
    "Jay chose the hand plan, and lifted the wrapped tin. The gutter is clear; Jay is holding the bundle."
    (in "set-tin" w.story)
    "Jay chose the board and has placed the tin on the cloth. The tin is closed."
    (in "wrap-tin" w.story)
    "Jay chose to hold the tin and has lifted it with the cloth around it."
    (in "pad-board" w.story)
    "The cloth is on the board. Jay chose that place, but has not moved the tin there yet."
    (in "fold-cloth" w.story)
    "The cloth is beside the tin in the gutter. Jay chose to hold the tin, but has not lifted it yet."
    (in "choose-board" w.story)
    "Jay chose the board. The choice itself did not move either the cloth or the tin."
    (in "choose-hand" w.story)
    "Jay chose to hold the tin. The choice itself did not move either the cloth or the tin."
    (in "make-plan" w.story)
    "Jay can choose the padded board or wrap and hold the tin. Neither plan has been chosen yet."
    True
    "Jay has not yet compared the two ways of handling the fallen tin."))

(defn mika-answer [w]
  (cond
    (in "tell-mika" w.story)
    "Mika knows the tin contains a surprise for them, and that Jay wants it kept closed. They offered the board rather than asking what is inside."
    True
    "Mika has seen Jay with the tin, but Jay has not yet explained why they want to keep it closed."))

(defn zaki-answer [w]
  (cond
    (in "lend-cloth" w.story)
    "Zaki lent a clean cloth after hearing that a closed tin needed a dry place. He was on Pond Walk, not beside Jay when the tin fell."
    (in "ask-zaki" w.story)
    "Zaki heard the visitor's request on Pond Walk and offered a cloth. He did not see the fall or learn what is in the tin."
    True
    "Zaki is on Pond Walk. He has not yet heard the visitor's request and did not see the tin fall."))

(setv story-type
 (connected-story
  "A Little Room for a Surprise"
  road.id
  "Jay North catches a little blue tin between two fingers. A torn seam in their pocket nearly let it fall through. ‘Oh! Not yet,’ Jay says, closing their hand over it. Mika is nearby with a small board, and their neighbour Zaki is on Pond Walk. Jay wants to keep a surprise for Mika, but the tin needs somewhere to rest. Nobody has to go inside 27 Nettle End."
  "Help Jay share enough information to find a place for the closed tin."
  {"board-end" #("tin-on-board" "The closed tin rests on the cloth on the board, with Jay and Mika beside it.")
   "hand-end" #("tin-in-hand" "Jay holds the cloth-wrapped tin, and Mika leaves the surprise unopened.")}
  #((Beat "hear-jay" "hear-jay" jay.id
     "Jay holds the little dull blue tin against their coat. ‘It's for Mika, but please don't ask me to say what's in it. I want them to have a surprise.’ Their quick smile disappears when a fingertip catches in the torn pocket seam. ‘It was on my shelf at home. I thought I could keep it in here until I was ready.’"
     "Jay wants to keep the contents a surprise."
     :pattern "ask ?thing about the tin")

    (Beat "slip" "slip" jay.id
     "Jay tries the pocket again, holding its torn edge together with one hand. For a moment the tin seems to settle. Then the seam opens; the oval tin drops, taps the paving, and slides into the dry gutter. ‘I thought that would work,’ Jay says. Its seam is still closed. They crouch, looking at the narrow space beside the curb."
     "Jay tried the torn pocket; the closed tin fell into the gutter."
     :after #("hear-jay")
     :reveal #(#(tin.id gutter))
     :pattern "watch the pocket with ?thing")

    (Beat "tell-mika" "tell-mika" mika.id
     "Mika starts toward the gutter. Jay says, ‘It's a surprise for you. Could you help without opening it?’ Mika stops and nods. ‘I can do that. I brought this board out, and it can stay clear for you.’ They set a hand on the board's edge. Jay looks less worried, though the tin is still below the curb."
     "Mika knows the tin is a surprise and offers the clear board."
     :after #("slip")
     :pattern "ask ?thing to help without looking")

    (Beat "message" "message" jay.id
     "Jay looks along the road toward Pond Walk. ‘Zaki might have a clean cloth. You can tell him my tin fell, that it needs a dry place, and that it must stay closed. You can even say the surprise is for Mika. Just don't guess what's inside.’ Jay presses the torn pocket flat. ‘I'd rather choose where the tin goes myself.’"
     "Jay agreed what the visitor may tell Zaki."
     :after #("tell-mika")
     :pattern "agree a message with ?thing")

    (Beat "ask-zaki" "ask-zaki" zaki.id
     "Zaki listens on Pond Walk, his head tilted. ‘A dry place, and no opening. That's enough to work with.’ He reaches into his bag, then pauses. ‘I didn't see the fall, so I won't tell Jay where to put their tin. I do have a clean cloth they can use.’ A breeze lifts one corner as he brings it out."
     "Zaki heard the permitted message and offered a cloth."
     :after #("message")
     :pattern "tell ?thing about the closed tin")

    (Beat "lend-cloth" "lend-cloth" zaki.id
     "Zaki folds the cloth once and hands it to you. ‘Please take this to Jay. They can use it on a flat place or wrap the tin in it; either way, they can tell me when they're finished with it.’ The cotton has a faint smell of soap. He adds, with a smile, ‘You haven't made me guess, and I won't start now.’"
     "Zaki lent the visitor a cloth for Jay."
     :after #("ask-zaki")
     :reveal #(#(cloth "pack"))
     :pattern "accept the cloth from ?thing")

    (Beat "make-plan" "make-plan" jay.id
     "You bring Zaki's cloth back to Jay. Mika keeps the board steady while Jay considers the gutter. ‘We could spread the cloth on the board and I could set the tin there,’ they say. ‘Or you could put the cloth beside it and I could wrap it and hold it. My pocket isn't ready for another try.’ Mika waits for Jay's choice."
     "Jay compared a padded board with holding the wrapped tin."
     :after #("lend-cloth")
     :carry #(cloth)
     :pattern "compare the places with ?thing")

    (Beat "choose-board" "choose-board" jay.id
     "Jay points at the board. ‘There, please. I want both hands free while I mend this pocket later, and I can see where the tin is until then.’ Mika shifts their hand to the far edge, leaving the middle clear. Jay has made a choice, not moved the tin: it remains in the gutter, and you still have the cloth."
     "Jay chose the board; neither cloth nor tin moved."
     :after #("make-plan")
     :group "tin-place-choice"
     :pattern "choose the board with ?thing")

    (Beat "choose-hand" "choose-hand" jay.id
     "Jay holds out both hands. ‘I'd rather wrap it and keep it with me. I can find another place for it when I'm ready.’ Mika moves back from the curb to leave them room. Jay has made a choice, not moved the tin: it remains in the gutter, and you still have Zaki's folded cloth."
     "Jay chose to hold the tin; neither cloth nor tin moved."
     :after #("make-plan")
     :group "tin-place-choice"
     :pattern "choose the hand plan with ?thing")

    (Beat "pad-board" "pad-board" board
     "You unfold Zaki's cloth across the board. One end hangs over the edge; you fold it back so the middle lies flat. Mika steadies the board with two fingers, and the cloth stays where you put it. ‘That gives it a soft place,’ Jay says. The blue tin is still in the gutter, beyond the edge of the paving."
     "The visitor spread the cloth on the board."
     :after #("choose-board")
     :carry #(cloth)
     :reveal #(#(cloth board))
     :pattern "pad ?thing with the cloth")

    (Beat "set-tin" "set-tin" jay.id
     "Jay reaches into the gutter, grips the tin with round edges, and lifts it onto the cloth. A little dry dust marks their fingertips, but the seam has not come apart. The board gives a small wooden knock against the paving. ‘There,’ Jay says. ‘I can see it, and nobody needs to open it.’ Mika lets go of the board slowly."
     "Jay moved the closed tin from the gutter onto the cloth."
     :after #("pad-board")
     :reveal #(#(tin.id cloth))
     :pattern "settle the tin on the board with ?thing")

    (Beat "board-end" "board-end" mika.id
     "Mika looks at the blue oval on the white cloth, then looks up at Jay instead of reaching for it. ‘I'll wait,’ they say. Jay tests the torn seam of their pocket and laughs. ‘Good. I have a little mending to do before I use that again.’ The tin stays on its soft place while the two of them stand together."
     "The closed tin remains on the padded board."
     :after #("set-tin")
     :pattern "leave the board plan with ?thing")

    (Beat "fold-cloth" "fold-cloth" gutter
     "You crouch and lay Zaki's cloth beside the tin in the dry gutter. Its clean edge reaches almost to the curb, with enough room for Jay to fold it around the little oval. ‘That's just where I can reach it,’ Jay says. The tin has not moved yet. Mika watches from the paving, keeping the board clear."
     "The visitor placed the cloth beside the tin."
     :after #("choose-hand")
     :carry #(cloth)
     :reveal #(#(cloth gutter))
     :pattern "lay the cloth beside ?thing")

    (Beat "wrap-tin" "wrap-tin" jay.id
     "Jay folds the cloth around the tin and lifts the bundle from the gutter with both hands. They press the ends together rather than trying the torn pocket again. A trace of dry dust remains where the tin fell. ‘I can hold this,’ Jay says. Mika offers an arm to help them stand, and Jay takes it without opening the bundle."
     "Jay wrapped and lifted the tin and holds the bundle."
     :after #("fold-cloth")
     :reveal #(#(cloth jay.id) #(tin.id jay.id))
     :pattern "lift the wrapped tin with ?thing")

    (Beat "hand-end" "hand-end" mika.id
     "Mika lets Jay take their arm, then steps back as Jay finds a comfortable grip on the bundle. ‘I know it's for me,’ Mika says, ‘and I can still wait.’ Jay tucks a loose corner of cloth under their thumb. The gutter is empty of the tin, and the board remains clear. Jay keeps the wrapped surprise in their hands."
     "Jay holds the wrapped tin; the board remains clear."
     :after #("wrap-tin")
     :pattern "leave the hand plan with ?thing")

    (Beat "jay-boundary" "jay-boundary" jay.id
     "Jay considers the question. ‘You can tell someone what I need without telling them everything I know. I asked for a dry place and a closed tin; that was enough for Zaki to understand the job.’ They smile. ‘If you don't know what's inside, you can't accidentally tell Mika. That's useful today, even if it makes you curious.’"
     "Jay described the information they were willing to share."
     :after #("message")
     :pattern "ask ?thing about the secret")

    (Beat "zaki-witness" "zaki-witness" zaki.id
     "Zaki shakes his head. ‘I was here on Pond Walk when you came to ask. I didn't see the pocket or the fall, so I'd only be guessing if I described either.’ He smooths a crease in his bag. ‘I heard what Jay wanted you to tell me, though. A clean cloth seemed useful for a closed tin.’"
     "Zaki distinguished the message from something he witnessed."
     :after #("ask-zaki")
     :pattern "ask ?thing what he saw"))
  :rooms [road.id pond.id home.id]
  :closed [home.id]
  :cast {jay.id road.id mika.id road.id zaki.id pond.id}
  :props {tin.id jay.id gutter road.id board road.id cloth zaki.id}
  :local {gutter (Entity "feature" "the dry gutter" #("gutter")
                 "A narrow dry strip beside the curb, within reach from the paving.")
          board (Entity "feature" "Mika's board" #("board")
                "A small flat wooden board that Mika brought outside.")
          cloth (Entity "item" "Zaki's cloth" #("cloth")
                "A clean piece of cotton, large enough to pad the board or wrap the small tin.")}
  :details {road.id "Nettle End bends past the front path of 27 Nettle End. The paving meets a low curb and a dry gutter."
            pond.id "Pond Walk joins Nettle End. Zaki is here with his bag."
            home.id "27 Nettle End is Jay and Mika's family home. Its front path meets the street; the home is private."
            jay.id "Jay has a light coat with a torn pocket seam. Their wire glasses catch the light when they turn."
            mika.id "Mika speaks quietly and has brought a small board outside."
            zaki.id "Zaki has a bag and a warm voice. He is Mika's neighbour."
            tin.id "Jay's small oval tin is dull blue, with a plain face and round edges."}
  :aliases {jay.id #("jay") mika.id #("mika") zaki.id #("zaki")
            tin.id #("tin" "pocket tin" "blue tin")}
  :fixtures [tin.id gutter board]
  :open-holders {gutter "in" board "on" cloth "on"}
  :answers {"where is jays pocket tin" tin-place
            "where is the cloth" cloth-place
            "what is the surprise" secret-answer
            "what happened to the tin" accident-answer
            "what help did jay ask for" help-answer
            "what did jay choose" choice-answer
            "what does mika know" mika-answer
            "what did zaki see" zaki-answer}
  :village v))

(setv common
 #("ask jay about the tin"
   "watch the pocket with jay"
   "ask mika to help without looking"
   "agree a message with jay"
   "go to pond walk"
   "tell zaki about the closed tin"
   "accept the cloth from zaki"
   "go to nettle end"
   "compare the places with jay"))

(setv walkthroughs
 {"board-end"
  (+ common #("choose the board with jay"
              "pad board with the cloth"
              "settle the tin on the board with jay"
              "leave the board plan with mika"))
  "hand-end"
  (+ common #("choose the hand plan with jay"
              "lay the cloth beside gutter"
              "lift the wrapped tin with jay"
              "leave the hand plan with mika"))})

(setv optional-walkthroughs
 {"board-end"
  (+ #("ask jay about the tin"
       "watch the pocket with jay"
       "ask mika to help without looking"
       "agree a message with jay"
       "ask jay about the secret"
       "go to pond walk"
       "tell zaki about the closed tin"
       "ask zaki what he saw"
       "accept the cloth from zaki"
       "go to nettle end"
       "compare the places with jay")
     #("choose the board with jay"
       "pad board with the cloth"
       "settle the tin on the board with jay"
       "leave the board plan with mika"))
  "hand-end"
  (+ #("ask jay about the tin"
       "watch the pocket with jay"
       "ask mika to help without looking"
       "agree a message with jay"
       "go to pond walk"
       "tell zaki about the closed tin"
       "ask zaki what he saw"
       "accept the cloth from zaki"
       "go to nettle end"
       "compare the places with jay"
       "ask jay about the secret")
     #("choose the hand plan with jay"
       "lay the cloth beside gutter"
       "lift the wrapped tin with jay"
       "leave the hand plan with mika"))})
