"A brush, a box, and a finish on Copper Way that isn't settled."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "coppermead-cedar-brush")
      ren (v.fact "ren-tan")
      jay (v.fact "jay-north")
      cedar (v.fact "coppermead-cedar")
      home (v.fact "coppermead-29-copper-way")
      shed (v.fact "bell-play-shed")
      road (v.fact "copper-way"))

(assert (= (brush.one "owner") ren.id))
(assert (and (= (brush.one "used-with") cedar.id)
             (= (brush.attribute "base") "wood")
             (brush.allowed? "shift" ren.id)))
(assert (and (= (get ren.fields "pronouns") "he")
             (= (get jay.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (get shed.fields "access") "staff")
             (shed.allowed? "manage" ren.id)))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)
             (= (shed.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("coppermead-cedar-brush" "ren-tan" "jay-north"
                     "coppermead-cedar" "coppermead-29-copper-way"
                     "bell-play-shed" "copper-way")
      patch "brush-game-back-patch"
      side "brush-game-side-patch"
      box "brush-game-box"
      red "brush-game-red-disk"
      blue "brush-game-blue-disk"
      target "brush-game-target"
      tray "brush-game-winner-tray"
      board "brush-game-score-board"
      stone "brush-game-score-stone"
      stripe "brush-game-chalk-stripe"
      test-disk "brush-game-test-disk")

(defn box-place [w]
  (if (= (.get w.positions box) patch)
      "The box is on the back patch, with the red disk hidden behind it."
      "The box is on the side patch. The back patch is clear of the box."))

(defn red-place [w]
  (if (= (.get w.positions box) patch)
      "The red disk stopped behind the box; you can't see it from here."
      (at-item w red)))

(defn blue-place [w] (at-item w blue))

(defn brush-place [w] (at-item w brush.id))

(defn rule-state [w]
  (cond
    (in "choose-crossing" w.story)
      "The players chose to count the first disk across the line, even if it stopped out of sight."
    (in "choose-landing" w.story)
      "The players chose to count the disk closest to the target when both stopped."
    (in "compare-calls" w.story)
      "The players have two proposed rules, but haven't chosen one."
    True
      "They haven't settled how to count the turn they don't agree on."))

(defn winner-state [w]
  (cond
    (in "score-crossing" w.story) "Ren won by the crossing rule."
    (in "score-landing" w.story) "Jay won by the landing rule."
    True "The turn they don't agree on has no score yet."))

(defn test-place [w] (at-item w test-disk))
(defn stripe-place [w] (at-item w stripe))

(setv story-type
  (connected-story
    "Ren's Brush and the Hidden Disk"
    road.id
    "A red disk darts past a chalk line and vanishes behind a box on Copper Way. ‘I won!’ says Ren. ‘You can't see where it stopped,’ Jay says. Their blue disk rests on the target. Ren has Cedar's small brush in one hand, and the box is between the players and the red disk. Both want the turn counted, but they don't agree what should count."
    "Help Ren and Jay settle the turn they don't agree on and see what their rule does to the result."
    {"crossing-end" #("ren-wins" "The red disk is on the tray for the winner, and Ren has the brush.")
     "landing-end" #("jay-wins" "The blue disk is on the tray for the winner, and Ren has the brush.")}
    #(
      (Beat "hear-jay" "hear-jay" jay.id
        "Jay points at the blue disk on the target. ‘Mine stopped there. I saw Ren's go past the line, but then it went behind that box. We said the first disk to the target wins. Does getting past the line count if it doesn't stay near the target?’ They want to see the red disk before anyone calls the game."
        "Jay questioned what reaching the target meant."
        :pattern "ask ?thing about the finish")

      (Beat "hear-ren" "hear-ren" ren.id
        "Ren lifts the small cream brush a little. ‘I was taking this back to Cedar's hook. Jay asked me to play one turn on the way.’ He keeps the brush in his hand. ‘My disk crossed the line first. I thought that was enough.’ His soft voice turns a little uncertain as he looks toward the box."
        "Ren explained his call and kept Cedar's brush."
        :after #("hear-jay")
        :pattern "ask ?thing about his call")

      (Beat "move-box" "move-box" ren.id
        "‘Please slide the box to the side,’ Ren says. ‘I've got the brush, and I don't want to set it on the ground.’ You push the box onto the side patch. It scrapes over the paving. The red disk appears on the back patch, beyond the line but well away from the target. Jay crouches to see its edge."
        "You shifted the box and uncovered the red disk."
        :after #("hear-jay" "hear-ren")
        :reveal #(#(box side))
        :pattern "slide the box with ?thing")

      (Beat "red-story" "red-story" jay.id
        "Jay puts a finger near the chalk line without touching the red disk. ‘It crossed here first. I saw that much. Then the box hid it, and I couldn't tell where it stopped.’ They look from the disk to the target. ‘It went past the line, but it didn't finish close.’ Ren nods at the first part and studies the second."
        "Jay separated the red disk's crossing from its stopping place."
        :after #("move-box")
        :pattern "trace the red turn with ?thing")

      (Beat "blue-story" "blue-story" ren.id
        "Ren points with his free hand. ‘Jay's disk came after mine. It crossed the line and stopped on the target.’ He checks the space between the two disks, then smiles at Jay. ‘I called the game before we could see both finishes. I was sure the first crossing had to be the finish.’ Jay says being sure didn't make the box clear."
        "Ren admitted that he called the result before seeing both disks at rest."
        :after #("red-story")
        :pattern "trace the blue turn with ?thing")

      (Beat "compare-calls" "compare-calls" jay.id
        "Jay draws two short lines in the air. ‘We could count the first crossing, even if the disk rolls out of sight. That gives it to Ren. Or we could count the disk closest to the target after both stop. That gives it to me.’ Ren agrees to play this turn by whichever rule you help them choose. Neither disk moves."
        "The players offered two rules, each with a different winner."
        :after #("blue-story")
        :pattern "compare the rules with ?thing")

      (Beat "choose-crossing" "choose-crossing" jay.id
        "‘Count the first crossing,’ you say. Jay takes a breath, then nods. ‘All right. Even when a disk goes behind something, crossing first counts.’ Ren agrees that this is the rule for the turn. He doesn't move either disk. Jay looks once more at the blue disk on the target, then makes room beside the score board."
        "The players chose the crossing rule without moving a disk."
        :after #("compare-calls")
        :group "finish-rule"
        :pattern "choose the crossing with ?thing")

      (Beat "score-crossing" "score-crossing" ren.id
        "Ren sets a small stone on the score board. ‘Red crossed first, so this one is mine.’ Jay watches the stone settle. ‘I don't like losing with my disk on the target,’ they say, ‘but I can see why that rule gives it to you.’ The red disk remains where the box had hidden it."
        "Ren set the score for the turn by the crossing rule."
        :after #("choose-crossing")
        :reveal #(#(stone board))
        :pattern "count the crossing with ?thing")

      (Beat "show-red" "show-red" ren.id
        "Ren asks you to lift the red disk onto the little tray for the winner. You pick it up from the back patch and set it down with a light tap. The box stays on the side patch. Jay looks at the tray, then at their blue disk. ‘Next time I want to know the rule before we throw,’ they say."
        "You moved the red disk that won to the tray."
        :after #("score-crossing")
        :reveal #(#(red tray))
        :pattern "show the red winner with ?thing")

      (Beat "crossing-end" "crossing-end" jay.id
        "Jay gives the tray a small push with one finger, not enough to move it. ‘That was a fast crossing,’ they tell Ren. ‘My disk had a better landing, though.’ Ren laughs. ‘It did. Let's say which part matters before the next turn.’ He keeps Cedar's brush in his hand while they look at the two disks."
        "Ren won the turn; the red disk is displayed."
        :after #("show-red")
        :pattern "finish the crossing game with ?thing")

      (Beat "choose-landing" "choose-landing" jay.id
        "‘Count the landing,’ you say. Jay's face lights up. Ren considers the red disk beyond the line, then nods. ‘Closest to the target after both stop. All right.’ Jay agrees too. The choice doesn't move either disk: red remains on the back patch, and blue remains on the target. Ren leaves the score stone where it is for now."
        "The players chose the landing rule without moving a disk."
        :after #("compare-calls")
        :group "finish-rule"
        :pattern "choose the landing with ?thing")

      (Beat "score-landing" "score-landing" ren.id
        "Ren sets a small stone on the score board. ‘Blue is on the target. Jay wins.’ He looks again at the red disk. ‘I called mine too soon.’ Jay grins, then points at the line. ‘Yours did cross first. This time we're counting where it stopped.’ Neither player needs to shift a disk to see the result."
        "Ren set the score for the turn by the landing rule."
        :after #("choose-landing")
        :reveal #(#(stone board))
        :pattern "count the landing with ?thing")

      (Beat "show-blue" "show-blue" jay.id
        "Jay asks you to lift the blue disk from the target onto the little tray for the winner. You set it down with a light tap. The target is bare now, and the red disk stays on the back patch. Ren bends to look at the tray. ‘That was a good landing,’ he says. Jay gives a quick, pleased bow."
        "You moved the blue disk that won to the tray."
        :after #("score-landing")
        :reveal #(#(blue tray))
        :pattern "show the blue winner with ?thing")

      (Beat "landing-end" "landing-end" ren.id
        "Ren points at the bare target. ‘I wanted the first crossing to win, but I can see where Jay's disk stopped.’ Jay taps the side of the tray. ‘Let's say which part matters before the next turn.’ Ren smiles and raises Cedar's brush in a small wave. The blue disk stays on the tray."
        "Jay won the turn; the blue disk is displayed."
        :after #("show-blue")
        :pattern "finish the landing game with ?thing")

      (Beat "brush-detail" "brush-detail" ren.id
        "Ren turns the brush in his hand. The small wooden back is plain, cream and gray, with a round edge. ‘It belongs with Cedar's things,’ he says. ‘I had it out for grooming, and I'm taking it back to its hook.’ He keeps a firm grip on it while Jay asks whether a brush could play a turn. ‘Not this one,’ he says."
        "Ren described Cedar's brush and kept hold of it."
        :after #("hear-ren")
        :pattern "ask ?thing about cedars brush")

      (Beat "box-memory" "box-memory" jay.id
        "‘I saw the red disk go behind the box,’ Jay says. ‘I didn't see it stop. Ren called out before we moved the box, so I wanted another look.’ They hold their hands apart to show the gap between what they saw and what they guessed. ‘I thought it might have reached the target. I was wrong about that.’"
        "Jay described what they saw before the box moved."
        :after #("move-box")
        :pattern "ask ?thing what the box hid")

      (Beat "line-mark" "line-mark" jay.id
        "Jay offers you their chalk and points to the faint crossing line. You draw a short fresh stripe beside it, then give the chalk back. The white mark stands out against the dark paving. ‘There,’ Jay says. ‘We can see the line without having to guess where it was.’ The stripe marks the same crossing, not a new finish."
        "You made the crossing line easier to see."
        :after #("move-box")
        :reveal #(#(stripe patch))
        :pattern "mark the crossing with ?thing")

      (Beat "test-roll" "test-roll" jay.id
        "Jay finds a spare test disk and rolls it toward the box from the other side. It stops on the side patch. From your place you can see it, but Jay has to lean around the box. ‘There it is! I thought it had gone farther,’ they say. This is a separate test; it doesn't change either disk in the turn they don't agree on."
        "Jay tested how the box blocks a view."
        :after #("move-box")
        :reveal #(#(test-disk side))
        :pattern "test the hidden side with ?thing")

      (Beat "ask-target" "ask-target" jay.id
        "Jay points to the edge of the target. ‘I like a game where the landing matters. You can try to stop close, not just send a disk as hard as you can.’ They make a little rolling motion with their hand. ‘But if we're racing across a line, that's a different game. I'd like to know before I throw.’"
        "Jay explained why they like a landing game."
        :after #("compare-calls")
        :pattern "ask ?thing about the target")

      (Beat "ask-line" "ask-line" ren.id
        "‘A crossing is quick to call if you can see the line,’ Ren says. ‘You don't have to wait for a disk to stop.’ He pauses and glances toward the box. ‘But I called this turn before I knew what Jay meant by reaching the target. Those aren't quite the same words.’ He rubs his thumb along the smooth back of the brush."
        "Ren explained the benefit and the trouble of a crossing call."
        :after #("compare-calls")
        :pattern "ask ?thing about the line")

      (Beat "ask-distance" "ask-distance" ren.id
        "Ren stretches his free arm toward the back patch, then lets it fall short. ‘From where I was standing, the box was in the way. I could see the line but not the place behind it.’ He looks toward Jay. ‘I should have asked what they saw instead of calling out straight away.’ His brush stays clear of the paving."
        "Ren described his earlier view and the blocked stopping place."
        :after #("move-box")
        :pattern "ask ?thing about his view")

      (Beat "ask-next" "ask-next" jay.id
        "Jay draws a small circle in the air. ‘Another turn could use the line or the target. I don't mind trying both, but not at the same time without saying so.’ They look at Ren, who gives a quick nod. ‘And we could move the box first if we both want to watch the disks stop.’"
        "Jay suggested naming the aim before another turn."
        :after #("compare-calls")
        :pattern "ask ?thing about another turn")
    )
    :rooms [road.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {ren.id road.id jay.id road.id}
    :props {brush.id ren.id
            patch road.id side road.id box patch red patch
            target road.id blue target tray road.id board road.id
            stone None stripe None test-disk None}
    :local {
      patch (Entity "feature" "the back patch" #("back patch")
                    "A patch of paving beyond the chalk line.")
      side (Entity "feature" "the side patch" #("side patch")
                   "A patch of paving to one side of the game.")
      box (Entity "feature" "the box" #("box")
                  "A broad box, high enough to hide a small disk from a person standing on the other side.")
      red (Entity "feature" "the red disk" #("red disk")
                  "A flat red disk from Ren's turn.")
      blue (Entity "feature" "the blue disk" #("blue disk")
                   "A flat blue disk from Jay's turn.")
      target (Entity "feature" "the target" #("target")
                     "A small flat target beyond the crossing line.")
      tray (Entity "feature" "the winner's tray" #("winners tray" "tray")
                   "A little tray with room for a disk that wins.")
      board (Entity "feature" "the score board" #("score board" "board")
                    "A small board with room for one score stone.")
      stone (Entity "feature" "the score stone" #("score stone" "stone")
                    "A smooth stone for the score of the turn they don't agree on.")
      stripe (Entity "feature" "the chalk stripe" #("chalk stripe" "stripe")
                     "A fresh white stripe beside the crossing line.")
      test-disk (Entity "feature" "the test disk" #("test disk")
                        "A spare disk used to test the view around the box.")}
    :fixtures [brush.id patch side box red blue target tray board stone stripe test-disk]
    :open-holders {patch "on" side "on" target "on" tray "on" board "on"}
    :holder-covers {patch box}
    :aliases {ren.id #("ren") jay.id #("jay") brush.id #("brush")}
    :answers {"where is the box" box-place
              "where is the red disk" red-place
              "where is the blue disk" blue-place
              "where is cedars brush" brush-place
              "what is the rule" rule-state
              "who is winning" winner-state
              "where is the test disk" test-place
              "where is the chalk stripe" stripe-place}
    :village v))

(setv common
  #("ask jay about the finish"
    "ask ren about his call"
    "where is the box"
    "where is the red disk"
    "slide the box with ren"
    "where is the box"
    "where is the red disk"
    "trace the red turn with jay"
    "trace the blue turn with ren"
    "compare the rules with jay"
    "what is the rule"
    "who is winning"))

(setv crossing
  #("choose the crossing with jay"
    "what is the rule"
    "who is winning"
    "count the crossing with ren"
    "who is winning"
    "where is the red disk"
    "show the red winner with ren"
    "where is the red disk"
    "finish the crossing game with jay"))

(setv landing
  #("choose the landing with jay"
    "what is the rule"
    "who is winning"
    "count the landing with ren"
    "who is winning"
    "where is the blue disk"
    "show the blue winner with jay"
    "where is the blue disk"
    "finish the landing game with ren"))

(setv walkthroughs
  {"crossing-end" (+ common crossing)
   "landing-end" (+ common landing)})

(setv optional-walkthroughs
  {"crossing-end"
    (+ common
       #("ask ren about cedars brush"
         "where is cedars brush"
         "ask jay what the box hid"
         "where is the chalk stripe"
         "mark the crossing with jay"
         "where is the chalk stripe"
         "where is the test disk"
         "test the hidden side with jay"
         "where is the test disk"
         "ask jay about the target"
         "ask ren about the line"
         "ask ren about his view"
         "ask jay about another turn")
       crossing)
   "landing-end"
    (+ common
       #("ask ren about cedars brush"
         "ask jay what the box hid"
         "where is the test disk"
         "test the hidden side with jay"
         "where is the test disk"
         "where is the chalk stripe"
         "mark the crossing with jay"
         "where is the chalk stripe"
         "ask ren about his view"
         "ask jay about the target"
         "ask ren about the line"
         "ask jay about another turn")
       landing)})
