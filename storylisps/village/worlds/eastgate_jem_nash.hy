"A loose chip and a choice on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      ned (v.fact "ned-lloyd")
      avenue (v.fact "east-avenue")
      walk (v.fact "market-walk")
      home (v.fact "eastgate-29-east-avenue"))

(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (= (get ned.fields "pronouns") "he")))
(assert (and (= (get jem.fields "role") "grocer")
             (= (get bina.fields "role") "painter")))
(assert (and (in bina.id (jem.targets "neighbor"))
             (in ned.id (jem.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (avenue.attribute "access") "open")))
(assert (and (in walk.id (avenue.targets "joins"))
             (in avenue.id (walk.targets "joins"))))

(setv entry-room avenue.id
      anchor-facts #("jem-nash" "bina-gray" "ned-lloyd"
                     "east-avenue" "market-walk" "eastgate-29-east-avenue")
      frame "jem-split-frame"
      chip "jem-split-chip"
      card "jem-split-card"
      cloth "jem-split-cloth"
      tape "jem-split-tape"
      support "jem-split-support"
      arrow "jem-split-arrow")

(defn chip-place [w] (at-item w chip))
(defn card-place [w] (at-item w card))
(defn tape-place [w] (at-item w tape))
(defn frame-place [w] (at-item w frame))

(defn test-state [w]
  (cond
    (in "test-slope" w.story)
      "The visitor predicted that the chip would stay. When Bina tipped the frame, the card caught the chip and both slid onto the cloth."
    (in "predict" w.story)
      "The visitor predicted that the chip would stay on the frame. The slope has not yet been tested."
    True "No one has made a prediction or tested the slope yet."))

(defn plan-state [w]
  (cond
    (in "choose-fix" w.story)
      "Jem chose to brace the split now. The choice itself did not move the chip."
    (in "choose-evidence" w.story)
      "Jem chose to keep the broken edge and the chip visible. The choice itself did not move the chip."
    (in "weigh-plans" w.story)
      "Jem has heard both plans but has not chosen one."
    True "Jem has not yet compared the two plans."))

(defn frame-state [w]
  (cond
    (in "tape-frame" w.story)
      "The chip is seated in the split, with tape over the joint. The frame has a temporary brace."
    (in "seat-chip" w.story)
      "Jem has seated the chip in the split, but the joint has not yet been taped."
    (in "rest-frame" w.story)
      "The broken frame rests on the support. Its split edge remains uncovered."
    (in "test-slope" w.story)
      "The frame is still split, and the chip came away in the test."
    True "The frame has a split at its folding joint, with a loose chip along the edge."))

(defn arrow-state [w]
  (if (in "mark-chip" w.story)
    "Bina's paper arrow is on the sample card beside the chip."
    "Bina has not placed her paper arrow beside the chip."))

(setv story-type
  (connected-story
    "Jem and the Chip That Travelled"
    avenue.id
    "A wooden sign frame clacks against the curb on East Avenue. A thin chip stands up at its folding joint. Jem catches the frame before it falls again; Bina reaches for the chip, then stops. ‘I thought that was only a bit on the surface,’ she says. Jem needs the sign, but wants to know what broke."
    "Test what the loose chip does, then help Jem either brace the frame or keep the broken edge visible."
    {"fix-end" #("frame-braced" "The chip is under the tape, and Jem has a frame they can use for now.")
     "evidence-end" #("edge-kept" "The split edge is uncovered, and the chip rests on the dark card beside Bina's arrow.")}
    #(
      (Beat "offer-hand" "offer-hand" jem.id
        "Jem steadies the little frame with a boot. ‘It folded when I was bringing it out. I wanted a sign people could read, not a puzzle.’ Their low voice is easy, but they keep one hand near the joint. Bina crouches beside the curb. Jem asks you to help them find out whether the thin chip is really loose."
        "Jem asked the visitor to help investigate the loose chip."
        :pattern "offer a hand to ?thing")

      (Beat "predict" "predict-chip" bina.id
        "Bina holds a dark sample card near the wood without touching it. ‘I thought the chip was just sitting on top. If we slide the card along the edge and tip the frame, will it stay?’ You predict that the chip will stay on the frame. Bina nods. ‘Good. Let's see, rather than both of us guessing.’"
        "The visitor predicted that the chip would stay on the frame."
        :after #("offer-hand")
        :pattern "predict the chip will stay with ?thing")

      (Beat "lend-card" "lend-card" jem.id
        "Jem takes the dark card from Bina and hands it to you. ‘The edge is straight enough for this,’ they say. ‘Slide it gently, and leave it where it stops. Bina can tip the frame while I hold the other end.’ The chip still stands at the joint. The card is in your hand, not under the chip yet."
        "Jem lent the visitor the sample card."
        :after #("predict")
        :reveal #(#(card "pack"))
        :pattern "ask ?thing to lend the sample")

      (Beat "slide-card" "slide-card" frame
        "You slide the dark card across the frame toward the joint. Its leading edge catches under the raised end of the chip, but neither piece falls. Jem keeps the other end steady with two fingers. ‘I can see the pale wood against that card,’ Bina says. You leave the card on the frame, with its edge just under the chip."
        "The visitor slid the card onto the frame and under the chip."
        :after #("lend-card")
        :carry #(card)
        :reveal #(#(card frame))
        :pattern "slide the sample across ?thing")

      (Beat "test-slope" "test-slope" bina.id
        "Bina lifts her end a little. The card slides; the chip travels with it and lands with a soft click on the cloth below. ‘Oh,’ she says. ‘I was wrong about that being only a bit on top.’ The chip has a rough side that fits the gap at the joint. Your prediction did not match what happened."
        "The card caught the chip; both slid onto the cloth."
        :after #("slide-card")
        :reveal #(#(card cloth) #(chip cloth))
        :pattern "test the slope with ?thing")

      (Beat "hear-ned" "hear-ned" ned.id
        "On Market Walk, Ned listens as you describe the card catching the chip. He presses a finger against his thumb. ‘A broken edge can tell you more while it's still open,’ he says. ‘But Jem may need that frame today.’ He has not seen the test from here; he is thinking about what you have just told him."
        "Ned heard the visitor's account and suggested keeping the edge visible."
        :after #("test-slope")
        :pattern "ask ?thing about the catch")

      (Beat "weigh-plans" "weigh-plans" jem.id
        "Back on East Avenue, you give Jem Ned's thought. Jem studies the joint and the chip. ‘I could seat that piece and tape over the split. The frame would stand for a while. Or I could leave it open so we can show how it broke.’ Bina wants the rough edge visible. Jem wants a sign that stands. They ask you to help choose."
        "Jem compared a temporary brace with keeping the broken edge visible."
        :after #("hear-ned")
        :pattern "weigh the two plans with ?thing")

      (Beat "jem-morning" "remember-morning" jem.id
        "‘This morning I wanted the frame for a sign,’ Jem says. ‘I had not even written the words when the joint gave way.’ They smile at the blank space. ‘I could still tell people what I wanted to say. I just thought a sign would let me get on with my other work.’"
        "Jem described why they brought the frame out."
        :after #("offer-hand")
        :pattern "ask ?thing about this morning")

      (Beat "bina-mistake" "recall-mistake" bina.id
        "Bina rubs a finger against her palm. ‘Before the test, I thought that pale bit was something lying on the surface. I'm a painter; I see plenty of loose bits. This one caught under the card and came from the edge.’ She gives a small laugh. ‘My first look was too quick.’"
        "Bina explained her mistaken first impression."
        :after #("test-slope")
        :pattern "ask ?thing about her first look")

      (Beat "ned-edge" "remember-edge" ned.id
        "Ned holds his hands apart as if they were two sides of a joint. ‘If you cover the break, you can still say where it was. But the next person can't see the rough edge in the same way.’ He lowers his hands. ‘That doesn't mean a working frame is worth nothing. Ask Jem what they need.’"
        "Ned explained why an uncovered edge could be useful."
        :after #("hear-ned")
        :pattern "ask ?thing why the edge matters")

      (Beat "bina-card" "recall-card" bina.id
        "‘Dark behind pale makes the edge easier to see,’ Bina says. ‘That's why I had the card near the frame. I didn't expect the card to take the chip with it.’ She points to her own sleeve, then stops herself before touching anything. ‘A small arrow could show someone which bit to look at.’"
        "Bina explained the dark card and suggested an arrow."
        :after #("test-slope")
        :pattern "ask ?thing about the dark sample")

      (Beat "choose-fix" "choose-fix" jem.id
        "You suggest bracing the frame now. Jem looks from the open joint to the blank sign and nods. ‘Yes. I can use it today if the joint holds.’ Bina would rather keep the edge open, but she agrees that Jem needs the frame. The chip remains on the cloth. No one has seated it or touched the tape to the wood."
        "Jem chose a temporary brace; the chip remained on the cloth."
        :after #("weigh-plans")
        :group "frame-choice"
        :pattern "choose the brace with ?thing")

      (Beat "lend-tape" "lend-tape" jem.id
        "Jem brings out a short strip of tape and gives it to you. ‘I can fit the chip back with these fingers. Will you press the tape over it when I say?’ The strip catches on your fingertip before you get a good grip. Bina holds the frame steady, keeping her hand away from the open joint."
        "Jem gave the visitor the tape for the brace."
        :after #("choose-fix")
        :reveal #(#(tape "pack"))
        :pattern "ask ?thing for the tape")

      (Beat "seat-chip" "seat-chip" jem.id
        "Jem picks up the chip from the cloth and turns its rough side toward the gap. It takes two tries to match the narrow end. On the second, the piece sits in the split. ‘There,’ they say, keeping a finger beside it. The chip is on the frame again, but nothing holds it there yet."
        "Jem seated the chip in the split without yet taping it."
        :after #("choose-fix")
        :reveal #(#(chip frame))
        :pattern "ask ?thing to seat the chip")

      (Beat "tape-frame" "tape-frame" frame
        "At Jem's signal, you press the tape across the seated chip and the joint. Bina holds the frame while you smooth the end down. Jem lets go, then gently shifts the frame. The joint stays together for this small movement. ‘That will do for now,’ they say. The tape covers the rough break and keeps the chip in place."
        "The visitor taped over the chip, temporarily bracing the joint."
        :after #("lend-tape" "seat-chip")
        :carry #(tape)
        :reveal #(#(tape frame))
        :pattern "press the tape across ?thing")

      (Beat "fix-end" "finish-brace" jem.id
        "Jem tests the frame with one careful fold and opens it again. The tape holds through that movement. ‘I'll use it today and see to it again later,’ they say. Bina touches the blank part of the sign, away from the tape. ‘Leave me room for the letters.’ Jem grins and turns the frame toward her."
        "Jem accepted the temporary brace and offered Bina room to letter the sign."
        :after #("tape-frame")
        :pattern "finish the brace with ?thing")

      (Beat "choose-evidence" "choose-evidence" jem.id
        "You suggest keeping the broken edge open. Jem runs a thumb along the unbroken side of the frame, then nods. ‘The sign can wait. I want someone to see where it gave way before I cover it.’ Bina smiles. The chip remains on the cloth, and the frame has not been moved onto the support."
        "Jem chose to preserve the visible break; nothing moved yet."
        :after #("weigh-plans")
        :group "frame-choice"
        :pattern "choose the open edge with ?thing")

      (Beat "save-chip" "save-chip" chip
        "You lift the chip from the cloth and set it on the dark sample card. The pale rough side faces up. Bina bends close, but does not touch it. ‘There. Someone can see the long edge and the small end that caught.’ The card stays on the cloth, separate from the open joint."
        "The visitor placed the chip on the sample card."
        :after #("choose-evidence")
        :reveal #(#(chip card))
        :pattern "set ?thing on the sample card")

      (Beat "rest-frame" "rest-frame" frame
        "You lift the frame onto the small support and lean it against the upright. Jem steadies the other side until it rests. The split faces outward, where the light reaches it. The chip remains on the card below. ‘I can show both parts without trying to fit them together again,’ Jem says."
        "The visitor rested the frame on the support with the split visible."
        :after #("save-chip")
        :reveal #(#(frame support))
        :pattern "rest ?thing on the support")

      (Beat "mark-chip" "mark-chip" bina.id
        "Bina takes a small paper arrow from her pocket and sets it on the card beside the chip. Its point faces the rough side without covering it. ‘Not a label for the whole story,’ she says. ‘Just a way to find the edge.’ Jem leans over and can see the pale wood at once."
        "Bina placed an arrow beside the chip on the card."
        :after #("save-chip")
        :reveal #(#(arrow card))
        :pattern "ask ?thing to mark the chip")

      (Beat "evidence-end" "finish-evidence" jem.id
        "Jem looks from the chip on the dark card to the gap in the frame. ‘I can show someone exactly what came away,’ they say. Bina's arrow points to the rough side. Jem leaves the frame on its support and the chip separate. The sign cannot stand on its own yet, but the break is there to see."
        "Jem kept the chip and the uncovered break visible."
        :after #("rest-frame" "mark-chip")
        :pattern "finish the display with ?thing")
    )
    :rooms [avenue.id walk.id home.id]
    :closed [home.id]
    :cast {jem.id avenue.id bina.id avenue.id ned.id walk.id}
    :props {frame avenue.id chip frame card jem.id cloth avenue.id
            tape jem.id support avenue.id arrow bina.id}
    :local {
      frame (Entity "feature" "frame sign" #("frame" "sign")
              "A small wooden sign frame with a folding joint and a narrow edge.")
      chip (Entity "feature" "wood chip" #("chip")
             "A thin pale chip of wood with a rough side and a narrow end.")
      card (Entity "item" "sample card" #("card" "sample")
             "A dark card with a straight edge.")
      cloth (Entity "feature" "ground cloth" #("cloth")
              "A cloth spread beside the curb.")
      tape (Entity "item" "tape strip" #("tape" "strip")
             "A short strip of tape for the frame.")
      support (Entity "feature" "small support" #("support")
                "A small support with an upright for the frame to lean against.")
      arrow (Entity "feature" "paper arrow" #("arrow")
              "A small paper arrow.")
    }
    :fixtures [frame chip card cloth tape support arrow]
    :open-holders {frame "on" cloth "on" card "on" support "on"}
    :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned")}
    :details {
      avenue.id "East Avenue has a paved walk and a low curb. Market Walk joins it nearby."
      walk.id "Market Walk bends away from East Avenue. Ned is here on the public walk."
      jem.id "Jem Nash has a low voice and a quick smile."
      bina.id "Bina Gray is a painter with a quiet voice."
      ned.id "Ned Lloyd speaks in a low voice and listens closely."
    }
    :answers {
      "where is the chip" chip-place
      "where is the sample card" card-place
      "where is the tape" tape-place
      "where is the frame sign" frame-place
      "what happened in the test" test-state
      "what is jems plan" plan-state
      "what is the state of the frame" frame-state
      "where is the arrow" arrow-state
    }
    :village v))

(setv qchip "where is the chip"
      qcard "where is the sample card"
      qtape "where is the tape"
      qframe "where is the frame sign"
      qarrow "where is the arrow"
      common #(
        "offer a hand to jem"
        "where is the chip"
        "predict the chip will stay with bina"
        "where is the sample card"
        "ask jem to lend the sample"
        "where is the sample card"
        "slide the sample across frame"
        "where is the sample card"
        "where is the chip"
        "test the slope with bina"
        "where is the chip"
        "where is the sample card"
        "what happened in the test"
        "go to market walk"
        "ask ned about the catch"
        "go to east avenue"
        "weigh the two plans with jem"))

(setv walkthroughs
  {"fix-end"
    (+ common #(
      "choose the brace with jem"
      "where is the tape"
      "ask jem for the tape"
      "where is the tape"
      "where is the chip"
      "ask jem to seat the chip"
      "where is the chip"
      "where is the tape"
      "press the tape across frame"
      "where is the tape"
      "what is the state of the frame"
      "finish the brace with jem"))
   "evidence-end"
    (+ common #(
      "choose the open edge with jem"
      "where is the chip"
      "set chip on the sample card"
      "where is the chip"
      "where is the frame sign"
      "rest frame on the support"
      "where is the frame sign"
      "where is the arrow"
      "ask bina to mark the chip"
      "where is the arrow"
      "what is the state of the frame"
      "finish the display with jem"))})

(setv optional-walkthroughs
  {"evidence-end"
    (+ common #(
      "ask jem about this morning"
      "ask bina about her first look"
      "ask bina about the dark sample"
      "go to market walk"
      "ask ned why the edge matters"
      "go to east avenue"
      "choose the open edge with jem"
      "where is the chip"
      "set chip on the sample card"
      "where is the chip"
      "where is the frame sign"
      "rest frame on the support"
      "where is the frame sign"
      "where is the arrow"
      "ask bina to mark the chip"
      "where is the arrow"
      "finish the display with jem"))})
