"Dev's ring and the reading that got bigger."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "dev-patel-key-ring")
      dev (v.fact "dev-patel")
      meera (v.fact "meera-patel")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      road (v.fact "haw-lane"))

(assert (= (ring.one "owner") dev.id))
(assert (and (= (ring.attribute "base") "steel")
             (ring.allowed? "shift" dev.id)
             (= (get ring.fields "slot") "hook")))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get meera.fields "pronouns") "she")
             (= (get usha.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("dev-patel-key-ring" "dev-patel" "meera-patel"
                     "usha-patel" "gorsewell-23-well-steps" "well-steps"
                     "haw-lane")
      board "ring-reading-board"
      tray "ring-reading-tray"
      scale "ring-reading-scale"
      pencil "ring-reading-pencil"
      blank "ring-reading-blank"
      prediction "ring-reading-prediction"
      outline "ring-reading-outline"
      strip "ring-reading-strip")

(defn ring-place [w]
  (at-item w ring.id))

(defn prediction-state [w]
  (if (in "predict" w.story)
    "Your prediction says the same way of measuring will give thirteen again. The slip is on the board."
    "You haven't written a prediction yet."))

(defn reading-state [w]
  (cond
    (in "compare-ends" w.story)
      "The ring runs from ten to thirteen on the scale. The difference is three centimeters, not thirteen."
    (in "find-start" w.story)
      "Dev found that the near end was at ten. Meera hasn't compared the two ends yet."
    (in "repeat-reading" w.story)
      "Meera repeated her reading: the far end is at thirteen. The near end still needs a close look."
    True
      "Meera's first reading was thirteen centimeters. Nobody has repeated it on the tray yet."))

(defn made-state [w]
  (cond
    (in "make-outline" w.story)
      "The blank has become an outline card on the board."
    (in "make-strip" w.story)
      "The blank has become a three centimeter strip on the board."
    (in "choose-outline" w.story)
      "You chose an outline card. The blank is still on the tray."
    (in "choose-strip" w.story)
      "You chose a measuring strip. The blank is still on the tray."
    True
      "The blank is still on the tray; nothing has been made from it."))

(defn blank-state [w]
  (cond
    (in "make-outline" w.story) "The blank was used to make the outline card."
    (in "make-strip" w.story) "The blank was used to make the measuring strip."
    True (at-item w blank)))

(defn pencil-place [w]
  (at-item w pencil))

(setv story-type
  (connected-story
    "Thirteen for Dev's Ring"
    street.id
    "‘Thirteen centimeters!’ Meera says. Dev opens his hand. His small steel key ring is nowhere near that long. Usha, outside with a tray and a piece of card, laughs once, then looks at the scale. ‘Show me how you got that.’ On Well Steps, the three of them have time to repeat the reading and make something from the card."
    "Find out why the reading got bigger, then make and try one useful thing."
    {"outline-end" #("outline-made" "The outline card stays on the board, and Dev has his ring.")
     "strip-end" #("strip-made" "The measuring strip stays on the board, and Dev has his ring.")}
    #(
      (Beat "hear-number" "hear-number" meera.id
        "Meera holds up her hands, far apart. ‘That was the number at the far end. I know it looks wrong, but that's what I read.’ Dev's quick smile disappears as he looks at the little oval in his palm. Usha sets a tray beside the board. ‘Don't change the story yet,’ she says. ‘Let's see the same thing again.’"
        "Meera described the reading she wants to repeat."
        :pattern "hear the number from ?thing")
      (Beat "predict" "predict-thirteen" meera.id
        "You write thirteen on a small slip: your prediction for repeating Meera's method. Meera puts the slip on the board where everyone can see it. ‘I think it'll be thirteen again too,’ she says. Dev raises an eyebrow. The prediction is about the number they will read, not a claim that his ring is thirteen centimeters long."
        "The visitor predicted a repeated reading of thirteen."
        :after #("hear-number")
        :reveal #(#(prediction board))
        :pattern "predict thirteen with ?thing")
      (Beat "set-ring" "set-ring-out" dev.id
        "Dev sets his own ring on the tray beside the paper scale. Its plain, dull steel catches a little of the soft light. He lines the near end up with ten, as Meera remembers doing, and leaves the far end by the marks. ‘I'll keep an eye on it,’ he says. The ring has not been lent or taken."
        "Dev placed his ring on the tray at the remembered starting mark."
        :after #("predict")
        :reveal #(#(ring.id tray))
        :pattern "set the ring out with ?thing")
      (Beat "repeat-reading" "repeat-reading" meera.id
        "Meera bends close to the tray. ‘The far end is at thirteen. There it is again!’ She points, then glances at your slip and grins. The repeated reading matches your prediction, though the little ring still looks much shorter than thirteen centimeters. Dev puts a finger beside the other end of the oval without moving it."
        "The same method produced a reading of thirteen again."
        :after #("set-ring")
        :pattern "repeat the reading with ?thing")
      (Beat "find-start" "find-start" dev.id
        "Dev lifts the pencil from the board and lays its point beside the near end of the ring. ‘I was looking at the far end too,’ he says. ‘Look where we started.’ The pencil points to ten, not zero. Meera's smile gives way to a long look at the marks. The ring stays where Dev set it."
        "Dev showed that the near end starts at ten."
        :after #("repeat-reading")
        :reveal #(#(pencil tray))
        :pattern "find the missing start with ?thing")
      (Beat "compare-ends" "compare-ends" meera.id
        "Meera counts the spaces from ten to thirteen, touching the tray beside each one. ‘One, two, three. Oh. I read the end as if we had started at zero.’ Dev nods. The ring is three centimeters along its longest outside dimension in this test. Usha turns the blank card over. ‘Now there's a number we can use.’"
        "Meera found a three centimeter difference between the marks."
        :after #("find-start")
        :pattern "compare the ends with ?thing")
      (Beat "consider-card" "consider-card" usha.id
        "Usha taps the blank card. ‘We could draw around the ring, so Dev can see its shape. Or cut a strip with marks three centimeters apart, so Meera can try that length against other things.’ Meera wants the strip; Dev likes the outline. Usha offers you the choice. The card is still whole on the tray."
        "Usha offered an outline card or a measuring strip."
        :after #("compare-ends")
        :pattern "consider the card with ?thing")
      (Beat "choose-outline" "choose-outline" dev.id
        "You choose the outline. Dev turns to Meera. ‘I like being able to see the oval, not just a number.’ Meera makes a face, then says an outline could show where the ends were measured. Usha leaves the blank on the tray for now. Dev keeps the ring beside the scale while they get ready to draw."
        "The visitor chose an outline; the blank has not moved."
        :after #("consider-card")
        :group "card-choice"
        :pattern "choose the outline with ?thing")
      (Beat "choose-strip" "choose-strip" meera.id
        "You choose the measuring strip. Meera holds two fingers apart. ‘Three centimeters we can take to another thing,’ she says. Dev agrees that the strip will make the difference between the two marks easy to see. Usha leaves the blank on the tray for now. Nothing has been cut or moved by the choice."
        "The visitor chose a strip; the blank has not moved."
        :after #("consider-card")
        :group "card-choice"
        :pattern "choose the strip with ?thing")
      (Beat "make-outline" "make-outline" dev.id
        "Dev holds the ring still on the tray while you draw around its outside on the blank card. He lifts the ring clear, and you set the finished outline card on the board. The pencil line is a little uneven at one end. ‘That's my hand,’ you say. Dev smiles. ‘It still looks much more like the ring than thirteen centimeters did.’"
        "The blank became an outline card on the board."
        :after #("choose-outline")
        :reveal #(#(blank None) #(outline board))
        :pattern "draw the oval with ?thing")
      (Beat "test-outline" "test-outline" meera.id
        "Meera takes the card as Dev lifts his ring. He sets the ring on the drawn oval, and Meera returns the card to the board with the ring resting on it. The line peeps out at the uneven end, but the other edges sit close. ‘We can see my start and finish now,’ she says, pointing along the longest way across."
        "Dev set his ring on the outline card for a comparison."
        :after #("make-outline")
        :reveal #(#(ring.id outline))
        :pattern "match the oval with ?thing")
      (Beat "outline-return" "return-from-outline" dev.id
        "Dev lifts his ring off the outline and closes his hand around it. The drawn oval remains visible on the card. ‘That line won't unlock anything,’ he says, ‘but it'll remind me what we measured.’ Usha leans over the board and follows the pencil mark with her eyes. Meera points to the uneven end and offers to draw more slowly next time."
        "Dev took his ring back from the outline card."
        :after #("test-outline")
        :reveal #(#(ring.id dev.id))
        :pattern "return the outlined ring to ?thing")
      (Beat "outline-end" "finish-outline" meera.id
        "Meera places the prediction slip beside the outline card without covering it. ‘Thirteen was what the scale said at one end,’ she tells Usha. ‘Three was the distance between the ends.’ Dev turns the ring in his hand and smiles at the two different shapes on the board: the little oval and the large number on your slip."
        "The outline remains visible, with Dev holding his ring."
        :after #("outline-return")
        :pattern "finish the outline with ?thing")
      (Beat "make-strip" "make-strip" meera.id
        "Meera draws two marks three centimeters apart on the blank, using the spaces on the paper scale. You help her cut a narrow strip from the card, and she sets it on the board. Usha picks up the remaining scraps. ‘A small piece after so big a number,’ she says. Meera laughs and points to the two clear marks."
        "The blank became a measuring strip on the board."
        :after #("choose-strip")
        :reveal #(#(blank None) #(strip board))
        :pattern "make the strip with ?thing")
      (Beat "test-strip" "test-strip" dev.id
        "Dev lifts his ring from the tray and sets it across the marks on the strip. The outside ends reach the two marks. Meera checks the long way across, then tries her little finger beside the strip. ‘That's shorter,’ she says. Dev leaves the ring resting on the strip for a moment so Usha can see the comparison too."
        "Dev set his ring across the marks on the strip."
        :after #("make-strip")
        :reveal #(#(ring.id strip))
        :pattern "test the strip with ?thing")
      (Beat "strip-return" "return-from-strip" dev.id
        "Dev lifts the ring off the strip and slips it into his hand. Meera can now see both marks without the steel over them. She holds her fingers at each mark and looks toward the edge of the board. ‘I want to try this on something else,’ she says. Usha asks her to show the new start as well as the finish."
        "Dev took his ring back from the strip."
        :after #("test-strip")
        :reveal #(#(ring.id dev.id))
        :pattern "return the measured ring to ?thing")
      (Beat "strip-end" "finish-strip" meera.id
        "Meera sets her finger at one mark on the strip, then at the other. The strip stays on the board beside your prediction slip. ‘I can carry that distance to something else,’ she says. Usha offers her the edge of the tray to try next. Dev has his ring again and watches Meera choose where to start."
        "The measuring strip remains visible, with Dev holding his ring."
        :after #("strip-return")
        :pattern "finish the strip with ?thing")
      (Beat "usha-bread" "ask-bread" usha.id
        "Usha brushes a little flour from her sleeve. ‘I use a card when I'm working with dough,’ she says. ‘Today I brought this blank for Meera, not for the bread.’ She likes a shape she can see at a glance, but she also wants Meera to have something she can use herself. ‘You two can make the choice,’ she says."
        "Usha explained why she brought a blank card."
        :pattern "ask ?thing about the card")
      (Beat "dev-steel" "ask-steel" dev.id
        "Dev describes the ring he brought out from home: small, plain and steel, with a round edge. ‘I usually keep it on a hook,’ he says. ‘I use it to unlock, so I want to know where it is.’ He is happy to let you help with the card while he handles his own ring."
        "Dev described his ring and why he keeps track of it."
        :pattern "ask ?thing about the steel")
      (Beat "meera-first" "ask-first-reading" meera.id
        "‘I saw thirteen at the far end the first time,’ Meera says. ‘I didn't look at the mark by the other end before I called it the length.’ She holds her hands apart again, then brings them much closer. ‘I thought the scale had to be right. The marks were right; I was answering a different question.’"
        "Meera explained what she saw during her first reading."
        :after #("repeat-reading")
        :pattern "ask ?thing about her first reading")
      (Beat "usha-use" "ask-use" usha.id
        "Usha traces an oval in the air, then holds her fingers apart. ‘An outline would show the shape. A strip would show a distance between two marks. They aren't quite the same thing.’ She leaves her hands open. ‘Either could be useful. I'd like the result where we can see it, rather than a number called out from across the street.’"
        "Usha compared the two possible uses for the card."
        :after #("compare-ends")
        :pattern "ask ?thing about the two uses")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {dev.id street.id meera.id street.id usha.id street.id}
    :props {ring.id dev.id board street.id tray street.id scale tray
            pencil board blank tray prediction None outline None strip None}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A board beside the tray, with a clear surface for card.")
            tray (Entity "feature" "the measuring tray" #("tray")
                   "A shallow tray beside the board.")
            scale (Entity "feature" "the paper scale" #("scale")
                    "A paper scale with centimeter marks, including zero, ten and thirteen.")
            pencil (Entity "feature" "the tray pencil" #("pencil")
                     "A pencil with a fine point.")
            blank (Entity "feature" "the blank card" #("blank" "card")
                    "A piece of plain card, big enough for either plan.")
            prediction (Entity "feature" "the prediction slip" #("slip")
                         "A small slip with thirteen written on it.")
            outline (Entity "feature" "the outline card" #("outline")
                      "A card with a pencil outline of the ring.")
            strip (Entity "feature" "the measuring strip" #("strip")
                    "A narrow strip with two marks three centimeters apart.")}
    :fixtures [ring.id board tray scale pencil blank prediction outline strip]
    :open-holders {board "on" tray "on" outline "on" strip "on"}
    :aliases {dev.id #("dev") meera.id #("meera") usha.id #("usha")
              ring.id #("key ring" "ring")}
    :answers {"where is devs key ring" ring-place
              "what is the prediction" prediction-state
              "what did the measurement show" reading-state
              "what has been made" made-state
              "where is the blank card" blank-state
              "where is the pencil" pencil-place}
    :village v))

(setv q-ring "where is devs key ring"
      q-prediction "what is the prediction"
      q-reading "what did the measurement show"
      q-made "what has been made"
      q-pencil "where is the pencil"
      common #("hear the number from meera"
               "what did the measurement show"
               "what is the prediction"
               "predict thirteen with meera"
               "what is the prediction"
               "where is devs key ring"
               "set the ring out with dev"
               "where is devs key ring"
               "repeat the reading with meera"
               "what did the measurement show"
               "where is the pencil"
               "find the missing start with dev"
               "where is the pencil"
               "what did the measurement show"
               "compare the ends with meera"
               "what did the measurement show"
               "consider the card with usha")
      outline-route #("what has been made"
                      "choose the outline with dev"
                      "what has been made"
                      "draw the oval with dev"
                      "what has been made"
                      "where is devs key ring"
                      "match the oval with meera"
                      "where is devs key ring"
                      "return the outlined ring to dev"
                      "where is devs key ring"
                      "finish the outline with meera")
      strip-route #("what has been made"
                    "choose the strip with meera"
                    "what has been made"
                    "make the strip with meera"
                    "what has been made"
                    "where is devs key ring"
                    "test the strip with dev"
                    "where is devs key ring"
                    "return the measured ring to dev"
                    "where is devs key ring"
                    "finish the strip with meera")
      extras #("ask usha about the card"
               "ask dev about the steel"
               "ask meera about her first reading"
               "ask usha about the two uses"))

(setv walkthroughs
  {"outline-end" (+ common outline-route)
   "strip-end" (+ common strip-route)}
  optional-walkthroughs
  {"outline-end" (+ common extras outline-route)
   "strip-end" (+ common extras strip-route)})
