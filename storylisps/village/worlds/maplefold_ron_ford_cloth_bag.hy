"A paper crown gives Ron's bag two very different parts to play."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "ron-ford-cloth-bag")
      ron (v.fact "ron-ford")
      erin (v.fact "erin-muir")
      home (v.fact "maplefold-31-red-sill")
      street (v.fact "red-sill")
      crate "sill-tale-crate"
      stool "sill-tale-stool"
      mat "sill-tale-mat"
      crown "sill-tale-crown")

(assert (and (= (bag.one "owner") ron.id) (bag.allowed? "shift" ron.id)))
(assert (= (bag.attribute "base") "cloth"))
(assert (= (get ron.fields "pronouns") "he"))
(assert (= (get erin.fields "pronouns") "she"))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in ron.id (erin.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("ron-ford-cloth-bag" "ron-ford" "erin-muir"
                     "maplefold-31-red-sill" "red-sill"))

(defn bag-place [w] (at-item w bag.id))
(defn crown-place [w] (at-item w crown))

(defn permission-state [w]
  (if (in "permission" w.story)
    "Ron agreed that you may shift his bag for this story. He wants it ready for his next trip to the shop."
    "Ron hasn't yet agreed to let you shift his bag."))

(defn tale-state [w]
  (cond
    (in "low-voice" w.story)
      "In the story the king fell, and the bag caught his crown. The crown stayed with him."
    (in "high-voice" w.story)
      "In the story the king kept his high seat, with his crown beside him."
    (in "catch-crown" w.story)
      "The paper crown is in the bag. Erin is ready to give the fallen king a voice."
    (in "seat-crown" w.story)
      "The paper crown is beside the bag on the stool. Ron is ready to give the king a voice."
    (in "hear-endings" w.story)
      "The king needs an ending: a high seat or a fall with a chance to catch his crown."
    (in "mistake" w.story)
      "Ron found that the cloth king wouldn't stand by himself. The story needs another turn."
    (in "begin" w.story)
      "A king of buns has left his crown behind and is looking for a place to sit."
    True "Ron has a story about a king of buns, but he hasn't begun it yet."))

(defn mistake-state [w]
  (if (in "mistake" w.story)
    "Earlier, Ron tried to stand the bag on its end. It fell sideways on the crate; a cloth bag wasn't a stiff king."
    "Ron hasn't yet tried to stand the bag on its end."))

(defn choice-state [w]
  (cond
    (in "choose-high" w.story)
      "You chose the high seat for the king."
    (in "choose-low" w.story)
      "You chose the fall and the chance to catch the crown."
    (in "hear-endings" w.story)
      "Erin has offered both endings; you haven't chosen one."
    True "Erin hasn't yet offered the two endings."))

(setv story-type
  (connected-story
    "Ron Ford and the Fallen King"
    street.id
    "A paper crown sails off Ron Ford's head when he sneezes. It lands on the flat edge of a small open crate on Red Sill. Erin Muir laughs so hard she has to hold the little stool beside her. Ron, who has his cream cloth bag in one hand, says, ‘That was the king's entrance. His ending hasn't gone much better.’ Erin wants to hear the rest, and she wants you to change it."
    "Help Erin give Ron's king a new ending, using the bag and crown."
    {"high-end" #("king-on-the-stool"
                  "The bag and paper crown remain together on the stool.")
     "low-end" #("king-and-the-caught-crown"
                 "The bag rests on the mat with the paper crown inside.")}
    #(
      (Beat "begin" "begin-tale" ron.id
        "Ron gives a little cough and looks at the crown on the crate. ‘Once there was a king made of buns. He was very fine until a bird ate his chair.’ He waits until Erin stops laughing. ‘The king said, “I shall sit somewhere even higher.” Then he found that he'd left his crown behind.’ Ron looks at you. ‘That's where you come in.’"
        "Ron began the story of the king of buns."
        :pattern "hear the king with ?thing")

      (Beat "invite" "invite-listener" erin.id
        "Erin points at the crown. ‘I don't want him to get it back just because he's a king. Make him do something funny first.’ She gives the little stool a tap with her boot. Ron says a king made of buns may not have boots. ‘Then he can borrow yours,’ she says, and Ron looks down at his feet."
        "Erin wants a funny turn before the king gets his crown."
        :after #("begin") :pattern "invite an idea from ?thing")

      (Beat "set-bag" "set-tale-bag" ron.id
        "Ron sets his bag on the open crate beside the crown. ‘Here's the king,’ he says. The cream cloth folds softly against the wood. ‘He's been to the shop, and now he's looking for a seat.’ Erin peers at the plain bag. ‘He doesn't look very fine.’ Ron answers, ‘He hasn't had his breakfast yet.’"
        "Ron placed his bag on the crate as the king."
        :after #("invite") :reveal #(#(bag.id crate))
        :pattern "set the king with ?thing")

      (Beat "mistake" "test-tale-king" ron.id
        "Ron tries to stand the bag on its end. For a moment he holds it upright, then lets go. It falls sideways on the crate. ‘Oh,’ he says. ‘I thought the king could stand by himself.’ Erin puts a hand over her mouth. ‘He's had a very big breakfast.’ Ron gives the soft side a look. ‘Or a very small chair.’"
        "Ron tried to stand the bag on end, but it fell over."
        :after #("set-bag") :pattern "test the king with ?thing")

      (Beat "permission" "request-bag-shift" ron.id
        "Ron smooths the edge of his bag. ‘It's mine, and I use it for the shop. You may shift it for the story, if you like.’ He points to the stool and the mat beside it. ‘Those are both here. I'd like the bag ready for the shop afterward, not left out in the rain.’ Erin says, ‘The king accepts these terms.’"
        "Ron allowed the visitor to shift his bag for the story."
        :after #("mistake") :pattern "ask ?thing to lend the king")

      (Beat "hear-endings" "hear-tale-endings" erin.id
        "Erin holds up two fingers. ‘One: the king gets the high stool and keeps his crown beside him. Two: he falls on the mat, and perhaps the bag can catch the crown.’ Ron considers the mat. ‘A king who falls?’ ‘Yes,’ Erin says. ‘He might find out what his bag is good for.’ She lets you choose; nothing moves yet."
        "Erin offered a high seat or a fall that might catch the crown."
        :after #("permission") :pattern "hear the endings from ?thing")

      (Beat "choose-high" "choose-high-seat" erin.id
        "You choose the high stool. Erin gives a little bow toward it. ‘A fine seat for a king who can't stand,’ she says. Ron looks at the bag on the crate and smiles. The choice hasn't moved the bag or the crown. You can now make the high seat part of the story, while Ron watches his bag."
        "The visitor chose the high seat without moving a prop."
        :after #("hear-endings") :group "sill-tale-ending"
        :pattern "choose the high seat with ?thing")

      (Beat "raise-bag" "raise-tale-bag" ron.id
        "With Ron's permission, you lift the cloth bag from the crate and set it on the little stool. It folds into a low pile instead of standing tall. Ron steps back to look. ‘Well,’ he says, ‘the seat is high, even if the king isn't.’ Erin gives the stool a deep bow. The paper crown remains on the crate."
        "The visitor moved Ron's bag from the crate to the stool."
        :after #("choose-high") :reveal #(#(bag.id stool))
        :pattern "raise the bag with ?thing")

      (Beat "seat-crown" "seat-tale-crown" ron.id
        "You pick up the paper crown and set it on the stool beside the bag. It won't stay on the soft cloth, but the flat seat holds it. Ron looks from the crown to the bag. ‘The king has put it down while he eats,’ he says. Erin asks whether a king made of buns eats buns. Ron says that's a very difficult question."
        "The visitor placed the crown beside the bag on the stool."
        :after #("raise-bag") :reveal #(#(crown stool))
        :pattern "seat the crown with ?thing")

      (Beat "high-voice" "voice-high-king" ron.id
        "Ron gives the king a very small voice. ‘I am high up, and nobody can eat my chair.’ Erin answers for the bird: ‘I only ate it because you sat on my breakfast.’ Ron pauses. ‘The king had not thought of that.’ He looks at the bag and crown on the stool. ‘He asks the bird to share the next loaf.’"
        "The king kept the high seat and offered the bird some bread."
        :after #("seat-crown") :pattern "give the high king a voice with ?thing")

      (Beat "high-end" "finish-high-tale" erin.id
        "Erin sits back on her heels and makes the sound of a bird taking one very polite bite. Ron says, ‘That's a much better chair than the first one.’ The bag and crown stay on the stool while they look at them. Erin tells you the king may be small, but he has learned to share his breakfast, if nothing else."
        "The high-seat story ended with the props on the stool."
        :after #("high-voice") :pattern "finish the high story with ?thing")

      (Beat "choose-low" "choose-soft-fall" erin.id
        "You choose the mat and the fall. Ron looks surprised. ‘That's hard on a king.’ Erin points to the bag. ‘Soft on this one, though. And the crown might stay with him instead of blowing away.’ Ron gives a quiet laugh. The bag and crown are still on the crate; choosing the fall hasn't moved either one."
        "The visitor chose the fall without moving a prop."
        :after #("hear-endings") :group "sill-tale-ending"
        :pattern "choose the soft fall with ?thing")

      (Beat "lower-bag" "lower-tale-bag" ron.id
        "With Ron's permission, you lift the bag from the crate and lay it on the mat, with its opening turned up. ‘Down he goes,’ Erin says, making a small sound of disappointment. Ron watches the soft cloth settle. ‘He's fallen a very short way.’ The crown is still on the crate, above the open bag."
        "The visitor moved Ron's bag from the crate to the mat."
        :after #("choose-low") :reveal #(#(bag.id mat))
        :pattern "lower the bag with ?thing")

      (Beat "catch-crown" "catch-tale-crown" erin.id
        "You lift the paper crown from the crate and let it fall into the open bag. It lands with a faint rustle. Erin gives a little shout. ‘The king fell, but he caught it!’ Ron bends to see. The sides of the bag hold the light paper instead of letting it slide off a seat or travel along the street."
        "The visitor dropped the crown into the bag on the mat."
        :after #("lower-bag") :reveal #(#(crown bag.id))
        :pattern "let the crown fall with ?thing")

      (Beat "low-voice" "voice-low-king" ron.id
        "Erin gives the fallen king a small, surprised voice. ‘My crown! I meant to do that.’ Ron answers as the bird: ‘Of course you did. Shall I bring your chair down too?’ The king says no, thank you; he has found a soft place for himself and his crown. Ron laughs. ‘He looks less fine, but he hasn't lost his hat.’"
        "The fallen king kept his crown inside the bag."
        :after #("catch-crown") :pattern "give the fallen king a voice with ?thing")

      (Beat "low-end" "finish-low-tale" ron.id
        "Ron looks into the bag at the paper crown. ‘I was sorry to see him fall,’ he says, ‘but that worked better than my standing king.’ Erin makes the bird give a very low bow. The bag stays on the mat with the crown inside, where both can be seen. Ron says the bird may keep the old chair."
        "The fallen king's story ended with the crown in the bag."
        :after #("low-voice") :pattern "finish the fallen story with ?thing")

      (Beat "shop-detail" "ask-bag-purpose" ron.id
        "‘I take the bag to the shop,’ Ron says. ‘It's light, and I can hold it in one hand.’ He rubs his thumb against a finger as if feeling the cloth. ‘It doesn't have to look fine. It only has to do its job.’ Erin says the king might learn something from that. Ron says the king is listening."
        "Ron explained what he uses his cloth bag for."
        :after #("begin") :pattern "ask ?thing about the shop")

      (Beat "audience-detail" "ask-listener-wish" erin.id
        "‘I like a story where I can answer back,’ Erin says. ‘If Ron says the king must sit high, I want to know what happens if he doesn't.’ Ron says she always asks a question just when he's ready to stop. ‘That's because you stop at the interesting bit,’ she says. He gives her a very small bow."
        "Erin explained why she wants to change the story."
        :after #("invite") :pattern "ask ?thing about listening")

      (Beat "seam-detail" "trace-bag-seam" bag.id
        "You trace the round edge of the cloth bag with a fingertip. The seam gives under your hand. It's a light, plain bag, not a stiff box. Ron says, ‘I should have remembered that before I made him a king.’ Erin says a soft king can still have a crown. The bag stays where it is."
        "The visitor felt the bag's seam give under a fingertip."
        :after #("permission") :pattern "trace the seam of ?thing")

      (Beat "mistake-detail" "ask-earlier-mistake" ron.id
        "Ron lifts one hand and lets his fingers fold. ‘Earlier, I expected the bag to stand up on the crate. It went like that instead.’ He smiles at Erin. ‘I was so ready to see a king that I forgot to look at the bag.’ Erin says she liked how it fell. Ron says she would."
        "Ron described his earlier mistake with the bag."
        :after #("mistake") :pattern "ask ?thing about his mistake")

      (Beat "crown-detail" "ask-paper-crown" erin.id
        "‘I made the crown from a piece of paper,’ Erin says. ‘It looked very fine on Ron until he sneezed.’ Ron says the king ought to have been warned about the wind. ‘It wasn't the wind,’ Erin tells him. She folds her hands in front of her face and gives a tiny pretend sneeze."
        "Erin explained the first flight of the paper crown."
        :after #("invite") :pattern "ask ?thing about the paper crown")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ron.id street.id erin.id street.id}
    :props {bag.id ron.id crate street.id stool street.id mat street.id crown crate}
    :local {
      crate (Entity "feature" "the open crate" #("crate")
              "A small open crate with a flat edge and room for a light bag.")
      stool (Entity "feature" "the little stool" #("stool")
              "A low wooden stool with a flat seat.")
      mat (Entity "feature" "the soft mat" #("mat")
            "A small soft mat beside the stool.")
      crown (Entity "feature" "the paper crown" #("crown")
              "A light paper crown with an uneven edge.")}
    :details {
      bag.id "A small cream cloth bag with gray trim and a round edge. Ron uses it for the shop."
      ron.id "Ron Ford has a silver braid and a quick smile."
      erin.id "Erin Muir has a warm voice and a quick smile."
      street.id "The paved street runs past a row of buildings. A crate, a stool and a soft mat stand near Ron and Erin."}
    :aliases {ron.id #("ron") erin.id #("erin") bag.id #("bag")}
    :fixtures [bag.id crate stool mat crown]
    :open-holders {crate "on" stool "on" mat "on" bag.id "in"}
    :answers {
      "where is rons bag" bag-place
      "where is the crown" crown-place
      "what has ron allowed" permission-state
      "what happens in the story" tale-state
      "what did ron discover" mistake-state
      "what has erin offered" choice-state}
    :village v))

(setv questions #("where is rons bag" "where is the crown")
      common
        (+ #("hear the king with ron"
             "invite an idea from erin")
           questions
           #("set the king with ron")
           questions
           #("test the king with ron"
             "ask ron to lend the king"
             "hear the endings from erin")))

(setv high-route
  (+ #("choose the high seat with erin")
     questions
     #("raise the bag with ron")
     questions
     #("seat the crown with ron")
     questions
     #("give the high king a voice with ron"
       "finish the high story with erin"))
  low-route
  (+ #("choose the soft fall with erin")
     questions
     #("lower the bag with ron")
     questions
     #("let the crown fall with erin")
     questions
     #("give the fallen king a voice with ron"
       "finish the fallen story with ron")))

(setv walkthroughs {
  "high-end" (+ common high-route)
  "low-end" (+ common low-route)})

(setv optional-walkthroughs {
  "high-end"
    (+ common
       #("ask ron about the shop"
         "ask erin about listening"
         "trace the seam of bag"
         "ask ron about his mistake"
         "ask erin about the paper crown")
       high-route)
  "low-end"
    (+ common
       #("ask ron about the shop"
         "ask erin about listening"
         "trace the seam of bag"
         "ask ron about his mistake"
         "ask erin about the paper crown")
       low-route)})
