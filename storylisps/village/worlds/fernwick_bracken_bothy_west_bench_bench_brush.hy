"A contest on School Brae changes its count."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "bracken-bothy-west-bench-bench-brush")
      bothy (v.fact "bracken-bothy")
      bench (v.fact "bracken-bothy-west-bench")
      road (v.fact "school-brae")
      mara (v.fact "mara-gill")
      tom (v.fact "tom-gill")
      sam (v.fact "sam-flint"))

(assert (and (= (brush.one "owner") bothy.id)
             (= (brush.one "kept-at") bench.id)))
(assert (and (brush.allowed? "shift" mara.id)
             (brush.allowed? "lend" mara.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (get bench.fields "access") "public")))
(assert (and (= (road.attribute "access") "open")
             (= (bothy.one "street") road.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get sam.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("bracken-bothy-west-bench-bench-brush"
                     "bracken-bothy" "bracken-bothy-west-bench"
                     "school-brae" "mara-gill" "tom-gill" "sam-flint")
      mat "leaf-count-mat"
      tray "leaf-count-tray"
      side "leaf-count-side"
      seam "leaf-count-seam"
      red "leaf-count-red"
      yellow "leaf-count-yellow"
      brown "leaf-count-brown")

(defn brush-place [w] (at-item w brush.id))
(defn red-place [w] (at-item w red))
(defn yellow-place [w] (at-item w yellow))
(defn brown-place [w] (at-item w brown))

(defn trial-state [w]
  (cond
    (in "compare-trial" w.story)
      "The old count gave Tom three for touching one leaf three times, and Sam two for touching two leaves once each."
    (in "sam-trial" w.story)
      "Tom's trial had three touches on one leaf. Sam's had one touch on each of two leaves; the count has not yet been compared."
    (in "tom-trial" w.story)
      "Tom's trial had three touches on one leaf. Sam has not had their trial yet."
    True
      "The trial has not been played."))

(defn rule-state [w]
  (cond
    (in "choose-leaves" w.story)
      "The final round counts leaves swept onto the tray. Each player guides two strokes."
    (in "choose-clear" w.story)
      "The final round counts strokes needed to clear each player's patch. Fewer strokes wins."
    (in "make-offer" w.story)
      "Tom and Sam have offered two rules, but the visitor has not chosen one."
    True
      "There is no agreed rule for the final round yet."))

(defn round-state [w]
  (cond
    (in "leaves-end" w.story)
      "Tom's two leaves and Sam's one are on the tray. Tom won two to one."
    (in "clear-end" w.story)
      "All three leaves are at the side. Sam cleared their patch in one stroke; Tom needed two."
    (in "clear-tom-finish" w.story)
      "Both patches are clear. Sam needed one stroke and Tom needed two."
    (in "clear-tom-start" w.story)
      "Sam's two leaves are at the side. Tom's brown leaf is at the seam after his first stroke."
    (in "clear-sam" w.story)
      "Sam's two leaves are at the side after one stroke. Tom has not begun."
    (in "leaves-sam" w.story)
      "Tom sent two leaves to the tray and Sam sent one. Their second stroke missed."
    (in "leaves-yellow" w.story)
      "Tom's red and yellow leaves are on the tray. Sam has not played."
    (in "leaves-red" w.story)
      "Tom's red leaf is on the tray. His second stroke is still to come."
    (or (in "choose-leaves" w.story) (in "choose-clear" w.story))
      "The rule is chosen, but the final round has not started."
    True
      "The final round has not started."))

(setv story-type
  (connected-story
    "Three Taps on One Leaf"
    road.id
    "Three taps, and Tom calls out, ‘Three!’ Sam looks at the single red leaf on the paving and laughs. ‘That's one leaf.’ Mara holds the small West Bench brush, its brown wood warm in the soft light. The three have been making up a game outside Bracken Bothy. Tom wants to win; Sam wants the count to mean something. Mara offers you the last word on the final round."
    "Help the players agree what to count, then play the final round."
    {"leaves-end" #("leaves-on-tray" "The three leaves stay on the tray while Mara holds the brush.")
     "clear-end" #("patches-clear" "The leaves stay at the side of the paving while Mara holds the brush.")}
    #(
      (Beat "reach" "reach-brush" mara.id
        "You reach for the brush. Mara moves her hand back, not quickly, but enough. ‘Wait. It's the bothy's brush, and I brought it out from its shelf. Tell me what you want to do with it first.’ Tom keeps his finger on his score. Sam looks from the red leaf to the brush and says, ‘We may need a better count before we need a winner.’"
        "Mara kept the brush until the visitor asked to use it."
        :pattern "reach for the brush with ?thing")

      (Beat "borrow" "borrow-brush" mara.id
        "You ask to use the brush for the game. Mara turns the small wooden handle toward you. ‘Yes. I'll take it back when we're done.’ You accept it; the gray trim is soft against your fingers and the round handle has a firm grip. Tom points to the red leaf. ‘First, I'll show you exactly what I counted.’ Sam makes room beside him."
        "Mara lent the visitor the bothy's brush."
        :after #("reach") :reveal #(#(brush.id "pack"))
        :pattern "ask ?thing to lend the brush")

      (Beat "tom-trial" "play-tom-trial" tom.id
        "Tom points at the red leaf. At his request you touch it with the brush, lift the brush, and touch it twice more. The leaf stays on the mat. ‘One, two, three,’ he says, with a quick smile. ‘Three touches. That's what we said at the start.’ He holds up three fingers for Sam to see and waits for their turn."
        "Tom directed three brush touches on the red leaf."
        :after #("borrow") :carry #(brush.id)
        :pattern "play the three taps for ?thing")

      (Beat "sam-trial" "play-sam-trial" sam.id
        "Sam points first to the red leaf and then to the yellow one. You touch each once with the brush. Neither leaves the mat. ‘Two,’ Sam says. ‘But I reached two different leaves.’ They hold up two fingers, then put one beside each leaf. Tom looks at the fingers and at his own three. ‘I still have more,’ he says."
        "Sam directed one touch on each of two leaves."
        :after #("tom-trial") :carry #(brush.id)
        :pattern "play the two taps for ?thing")

      (Beat "compare-trial" "compare-trial" tom.id
        "You set Tom's three touches beside Sam's two. Tom starts to say he has won, then Sam points at the leaves. ‘You could tap that one all day and never reach another.’ Tom tries counting the leaves instead: one for him, two for Sam. ‘Oh. I counted the brush, not the leaves.’ He lets his three fingers fold down."
        "Tom discovered that the old count gave credit for repeated touches."
        :after #("sam-trial")
        :pattern "compare the counts with ?thing")

      (Beat "make-offer" "offer-rules" sam.id
        "Sam draws two choices in the air. ‘We could count leaves on the tray. Two strokes each. Or we could count how many strokes it takes to clear a patch; fewer wins.’ Tom studies the little group of leaves. He likes the tray, but the clear patch sounds hard enough to be fun. Mara says she will watch the strokes. Both players ask you to choose."
        "Sam offered two different rules for the final round."
        :after #("compare-trial")
        :pattern "hear the two rules from ?thing")

      (Beat "choose-leaves" "choose-leaves" tom.id
        "You choose the tray game. Tom grins. Sam agrees: each player gets two strokes, and each leaf on the tray counts once for the player who sent it there. A leaf touched twice is still one leaf. Tom will direct the first two strokes and Sam the next two. No leaf has moved for this choice. Mara watches your brush hand."
        "The players agreed to count leaves on the tray."
        :after #("make-offer") :group "final-rule"
        :pattern "choose the tray game with ?thing")

      (Beat "leaves-red" "sweep-red" tom.id
        "Tom crouches by the mat. ‘Red first. A little to the left.’ You set the brush behind the red leaf and give it one steady stroke. It slides across the paving and onto the tray with a dry whisper. Tom holds up one finger, then keeps his hand still. The yellow and brown leaves remain on the mat for the rest of the round."
        "Tom's first stroke sent the red leaf onto the tray."
        :after #("choose-leaves") :carry #(brush.id)
        :reveal #(#(red tray))
        :pattern "sweep the red leaf for ?thing")

      (Beat "leaves-yellow" "sweep-yellow" tom.id
        "Tom takes his time over the second stroke. ‘The yellow one has a curled edge. Come at it from there.’ You follow his pointing finger. The edge catches for a moment, then the yellow leaf slides onto the tray beside the red. ‘Two leaves, two strokes,’ Tom says. Mara nods toward Sam. Tom has used both of his strokes."
        "Tom's second stroke sent the yellow leaf onto the tray."
        :after #("leaves-red") :carry #(brush.id)
        :reveal #(#(yellow tray))
        :pattern "sweep the yellow leaf for ?thing")

      (Beat "leaves-sam" "sweep-brown" sam.id
        "Sam guides you toward the brown leaf. One stroke sends it onto the tray, close to Tom's red leaf. For their second stroke, Sam tries to catch a tiny loose bit at the edge of the mat, but the brush passes beside it. ‘That wasn't a leaf anyway,’ they say. The three whole leaves are on the tray; Sam has sent one there."
        "Sam sent the brown leaf onto the tray and missed with their second stroke."
        :after #("leaves-yellow") :carry #(brush.id)
        :reveal #(#(brown tray))
        :pattern "sweep the brown leaf for ?thing")

      (Beat "leaves-end" "finish-leaves" mara.id
        "Tom counts his two leaves on the tray. Sam points to their one and gives him a small bow. ‘Two to one. You win the leaf count.’ You return the brush to Mara, who takes it by the handle. Tom looks pleased, though he checks the leaves once more before speaking. ‘Good,’ he says softly. ‘I was nearly beaten by a bit.’"
        "Tom won the tray round, and Mara took back the brush."
        :after #("leaves-sam")
        :reveal #(#(brush.id mara.id))
        :pattern "finish the tray game with ?thing")

      (Beat "choose-clear" "choose-clear" sam.id
        "You choose the clear patch game. Sam agrees to take the red and yellow leaves together; Tom accepts the brown leaf on the other side of the mat. Each guides strokes until their own patch is clear. Fewer strokes wins. Tom notices the seam in his route and says he wants to try it anyway. The leaves have not moved for the choice."
        "The players agreed to count strokes needed to clear their patches."
        :after #("make-offer") :group "final-rule"
        :pattern "choose the clear patch game with ?thing")

      (Beat "clear-sam" "clear-sam-patch" sam.id
        "Sam kneels and lines up the red and yellow leaves with one finger, without moving them. ‘They're close enough. Try one long stroke.’ You sweep behind both at once. The leaves slide off the mat and come to rest together at the side of the paving. Sam looks up at Mara. ‘One,’ she says, and Sam gives a quiet little clap."
        "Sam cleared both leaves in one stroke."
        :after #("choose-clear") :carry #(brush.id)
        :reveal #(#(red side) #(yellow side))
        :pattern "clear the pair for ?thing")

      (Beat "clear-tom-start" "start-tom-patch" tom.id
        "Tom guides the brush behind the brown leaf. Your first stroke carries it across the mat, but its curled edge catches at the seam in the paving. It stops there. Tom leans close. ‘I thought it would go all the way.’ Mara holds up one finger. The leaf is off the mat, but still in Tom's marked patch."
        "Tom's first stroke moved the brown leaf to the seam."
        :after #("clear-sam") :carry #(brush.id)
        :reveal #(#(brown seam))
        :pattern "start the brown leaf for ?thing")

      (Beat "clear-tom-finish" "finish-tom-patch" tom.id
        "Tom looks at the caught edge, then points to the other side of the leaf. ‘Try it from there.’ Your second stroke lifts the edge over the seam and sends the leaf to the side, near the red and yellow ones. Mara holds up a second finger. Tom's patch is clear now. He checks Sam's empty patch and gives them a nod."
        "Tom cleared the brown leaf with a second stroke."
        :after #("clear-tom-start") :carry #(brush.id)
        :reveal #(#(brown side))
        :pattern "finish the brown leaf for ?thing")

      (Beat "clear-end" "finish-clear" mara.id
        "Sam has one stroke and Tom has two, so Sam wins this round. You give the brush back to Mara. She holds it across her palm while the three leaves rest together at the side. Tom studies the seam once more. ‘I knew it was there,’ he says. Sam smiles. ‘So did the leaf, apparently.’ Tom laughs before he can stop himself."
        "Sam won the clear patch round, and Mara took back the brush."
        :after #("clear-tom-finish")
        :reveal #(#(brush.id mara.id))
        :pattern "finish the clear patch game with ?thing")

      (Beat "ask-tom" "ask-tom-count" tom.id
        "Tom rubs his thumb along the edge of the mat. ‘I liked saying a big number,’ he admits. ‘Three sounded better than one. I didn't mean to count the same leaf as three leaves.’ He looks up at Sam. ‘Next time, tell me before I get to twenty.’ Sam says they were interested to see how long he would go on."
        "Tom explained why the first count pleased him."
        :after #("compare-trial")
        :pattern "ask ?thing why three sounded good")

      (Beat "ask-sam" "ask-sam-count" sam.id
        "‘I don't mind losing,’ Sam says, ‘but I want to know what we're counting before I start.’ They point to the paving where the trial happened. ‘I saw you touch two leaves for me. Tom saw three touches for him. We were both right about those numbers, but they weren't the same sort of number.’ Tom says that is a very long way to say two."
        "Sam explained what they wanted from the count."
        :after #("compare-trial")
        :pattern "ask ?thing what made the count odd")

      (Beat "ask-mara" "ask-mara-brush" mara.id
        "Mara remembers lifting the brush from its high shelf at West Bench before coming outside. ‘It's for sweeping. I thought a little game might make us pay attention to what a sweep actually does.’ She smiles at Tom. ‘I didn't expect three taps on one leaf.’ The brush has a plain wooden back, without a mark to count by."
        "Mara explained where she brought the brush from."
        :after #("borrow")
        :pattern "ask ?thing where the brush came from")

      (Beat "ask-seam" "ask-tom-seam" tom.id
        "Tom points to the narrow seam in the paving. ‘I saw that before we started the final round. I thought a leaf might slide over it if the brush came in straight.’ He turns his hand sideways to show the angle he had in mind. ‘Or it might catch. I think that's why trying it is more interesting than just saying it will work.’"
        "Tom described what he noticed about the seam."
        :after #("make-offer")
        :pattern "ask ?thing about the paving seam")

      (Beat "ask-turn" "ask-sam-turn" sam.id
        "Sam holds out two fingers, then folds one down. ‘A stroke is one sweep of the brush. Lifting it and sweeping again is another. A touch in the trial was different: we were only tapping.’ They smile at Mara. ‘You can keep the stroke count if my fingers get busy.’ Mara says she can manage two or more."
        "Sam distinguished a stroke from a trial touch."
        :after #("make-offer")
        :pattern "ask ?thing how a stroke counts")
      )
    :rooms [road.id]
    :cast {mara.id road.id tom.id road.id sam.id road.id}
    :props {brush.id mara.id
            mat road.id tray road.id side road.id seam road.id
            red mat yellow mat brown mat}
    :local {
      mat (Entity "feature" "the game mat" #("mat")
            "A small mat marks the place where the three leaves began.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray sits beside the mat.")
      side (Entity "feature" "the paving side" #("side")
             "A clear strip at the side of the paving.")
      seam (Entity "feature" "the paving seam" #("seam")
             "A narrow seam crosses the brown leaf's route.")
      red (Entity "feature" "the red leaf" #("red leaf")
            "A dry red leaf with a broad, flat face.")
      yellow (Entity "feature" "the yellow leaf" #("yellow leaf")
               "A yellow leaf with one curled edge.")
      brown (Entity "feature" "the brown leaf" #("brown leaf")
              "A brown leaf with a curled edge.")}
    :fixtures [mat tray side seam red yellow brown]
    :open-holders {mat "on" tray "on" side "on" seam "on"}
    :aliases {mara.id #("mara") tom.id #("tom") sam.id #("sam")
              brush.id #("brush" "bench brush")}
    :answers {
      "where is the brush" brush-place
      "where is the red leaf" red-place
      "where is the yellow leaf" yellow-place
      "where is the brown leaf" brown-place
      "what happened in the trial" trial-state
      "what is the rule" rule-state
      "how is the final round going" round-state}
    :village v))

(setv common
  #("reach for the brush with mara"
    "ask mara to lend the brush"
    "play the three taps for tom"
    "play the two taps for sam"
    "compare the counts with tom"
    "hear the two rules from sam"))

(setv tray-route
  #("choose the tray game with tom"
    "sweep the red leaf for tom"
    "sweep the yellow leaf for tom"
    "sweep the brown leaf for sam"
    "finish the tray game with mara"))

(setv clear-route
  #("choose the clear patch game with sam"
    "clear the pair for sam"
    "start the brown leaf for tom"
    "finish the brown leaf for tom"
    "finish the clear patch game with mara"))

(setv walkthroughs
  {"leaves-end" (+ common tray-route)
   "clear-end" (+ common clear-route)})

(setv optional-walkthroughs
  {"leaves-end"
   (+ common
      #("ask tom why three sounded good"
        "ask sam what made the count odd"
        "ask mara where the brush came from"
        "ask tom about the paving seam"
        "ask sam how a stroke counts")
      tray-route)
   "clear-end"
   (+ common
      #("ask mara where the brush came from"
        "ask sam what made the count odd"
        "ask tom why three sounded good"
        "ask sam how a stroke counts"
        "ask tom about the paving seam")
      clear-route)})
