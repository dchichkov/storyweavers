"An arrow, a card, and a noisy turn on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "lew-cope-chalk-box")
      lew (v.fact "lew-cope")
      june (v.fact "june-cope")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-23-bell-green")
      bell (v.fact "bell-green")
      copper (v.fact "copper-way"))

(assert (and (= (box.one "owner") lew.id) (box.allowed? "lend" lew.id)))
(assert (= (box.attribute "base") "card"))
(assert (= #((get lew.fields "pronouns") (get june.fields "pronouns")
             (get selma.fields "pronouns")) #("he" "she" "she")))
(assert (and (= (bell.attribute "access") "open")
             (in copper.id (bell.targets "joins"))))
(assert (= (get home.fields "access") "family"))

(setv entry-room bell.id
      anchor-facts #("lew-cope-chalk-box" "lew-cope" "june-cope" "selma-kaur"
                     "coppermead-23-bell-green" "bell-green" "copper-way")
      patch "cope-turn-patch"
      wrong "cope-turn-wrong-arrow"
      smear "cope-turn-smear"
      arrow "cope-turn-chalk-arrow"
      chip "cope-turn-chalk-chip"
      crate "cope-turn-crate"
      card "cope-turn-card")

(defn box-place [w]
  (at-item w box.id))

(defn card-place [w]
  (at-item w card))

(defn turn-answer [w]
  (cond
    (in "card-end" w.story)
      "June has read Selma's card: turn toward Copper Way and meet her at the gravel verge."
    (in "chalk-end" w.story)
      "June has followed the chalk arrow with her eye: turn toward Copper Way and meet Selma at the gravel verge."
    (in "confirm-turn" w.story)
      "Selma said to turn toward Copper Way and meet her at the gravel verge. The far bend was not her meeting place."
    True
      "June heard something about the bend, but Selma's call was lost in the noise. You have not confirmed the turn."))

(defn wrong-answer [w]
  (if (in "wipe-wrong" w.story)
    "Lew wiped away his wrong arrow. A pale smear is still on the patch."
    "Lew's first arrow points toward the far bend. It is still on the patch."))

(defn june-answer [w]
  (cond
    (in "card-end" w.story)
      "June first heard the word bend. She has since read the card and knows Selma meant the gravel verge."
    (in "chalk-end" w.story)
      "June first heard the word bend. She has since seen the new arrow and knows Selma meant the gravel verge."
    (in "hear-june" w.story)
      "June heard what sounded like bend. She did not hear the rest of Selma's call."
    True
      "June has not yet told you what she thought she heard."))

(defn sign-answer [w]
  (cond
    (in "place-card" w.story)
      (+ "Selma's card is on the crate, with its arrow toward Copper Way. "
         (if (in "wipe-wrong" w.story) "The pale smear is still on the patch." ""))
    (in "draw-arrow" w.story)
      "A chalk arrow points toward Copper Way on the patch. A broken piece of chalk lies beside it, and the pale smear remains."
    (in "wipe-wrong" w.story)
      "The wrong arrow is gone, but its pale smear remains. There is no new arrow yet."
    True
      "Lew's first chalk arrow points toward the far bend."))

(setv story-type
  (connected-story
    "Lew's Arrow at the Noisy Turn"
    bell.id
    "A cart rattles over Bell Green just as Selma calls from Copper Way. June catches only the word ‘bend’. Lew, holding his cream chalk box, has already drawn an arrow toward the far bend. Selma waves both arms. ‘No, not that way!’ The noise of the wheels covers the rest. June wants to join Selma at a place where they can draw together. Lew wants his arrow to help, not send her away. Selma is waiting near the junction."
    "Find out where Selma means, clear up the wrong turn, and help June get a useful direction."
    {"chalk-end" #("chalk-turn" "June can follow the chalk arrow toward Selma's place at the gravel verge.")
     "card-end" #("card-turn" "June can read Selma's card on the crate before she turns toward Copper Way.")}
    #(
      (Beat "hear-june" "hear-june" june.id
        "June puts a hand to her ear as the cart clatters away. ‘I thought Selma said the bend. I couldn't hear what came after it.’ She looks at Lew's arrow, then at the far end of the street. ‘I don't want to make her wait while I go the wrong way. Would you ask her? She was waving at us from Copper Way.’"
        "June heard bend but missed the rest."
        :pattern "ask ?thing what she heard")

      (Beat "confirm-turn" "confirm-turn" selma.id
        "Selma stands at the Copper Way junction, her voice warm but a little out of breath. ‘Not the far bend! Come toward Copper Way. I'll be at the gravel verge on Bell Green, close to this junction.’ She has a card in her hand. ‘There's room there for us to draw, and June can see me when she gets near.’"
        "Selma gave the turn and the meeting place."
        :after #("hear-june")
        :pattern "ask ?thing where to meet")

      (Beat "tell-lew" "tell-lew" lew.id
        "You tell Lew what Selma actually said. He looks down at his arrow and then back toward Copper Way. ‘Oh. I heard June say bend and thought she was sure.’ His quick smile disappears. ‘I drew it before I asked.’ The arrow points the other way. Lew keeps hold of his box while he considers the mark on the paving."
        "Lew learned that his arrow points the wrong way."
        :after #("confirm-turn")
        :pattern "tell ?thing about the turn")

      (Beat "wipe-wrong" "wipe-wrong" lew.id
        "You point to the wrong arrow and Lew rubs it with his sleeve. Chalk comes away in a soft white cloud. The point disappears, though a pale smear stays on the paving. ‘That's better than sending Mum to the bend,’ he says. He shakes the dust from his cuff. There is still no mark showing June which way to turn."
        "Lew wiped away the wrong arrow, leaving a smear."
        :after #("tell-lew")
        :reveal #(#(wrong None) #(smear patch))
        :pattern "clear the wrong arrow with ?thing")

      (Beat "compare" "compare" lew.id
        "Lew studies the clear space beside the smear. ‘You could draw a new arrow with my chalk,’ he says. ‘Or Selma could give you her card for the crate. June could read it there.’ He taps the closed box. ‘The chalk is quick, but some of it is short already.’ The card is still with Selma; neither plan has been started."
        "Lew offered a chalk arrow or Selma's card."
        :after #("wipe-wrong")
        :pattern "weigh the two signs with ?thing")

      (Beat "box-talk" "box-talk" lew.id
        "Lew turns his cream box in his hands. Its gray trim follows a round edge, and the card feels light when he taps it. ‘It's mine,’ he says. ‘I brought it out because Selma and June want to draw. If you need it, ask me first.’ He smiles at the box. ‘Please don't squeeze the short bits too hard.’"
        "Lew described his chalk box and asked to be consulted."
        :pattern "ask ?thing about his chalk box")

      (Beat "june-time" "june-time" june.id
        "June looks down the street, then back at you. ‘I can wait a little. Selma said she'd bring something to draw on, and Lew has chalk.’ She rubs a spot from her thumb. ‘I like a direction I can check for myself. If I only hear half of it again, I might still turn at the wrong place.’"
        "June wants a direction she can check."
        :pattern "ask ?thing about waiting")

      (Beat "selma-call" "selma-call" selma.id
        "Selma gives a small laugh. ‘I saw Lew point down Bell Green. I tried to tell him that wasn't where I meant, but the cart was louder than both of us.’ She cups her hands, then lets them fall. ‘I'm glad you came close enough to ask. I couldn't tell from here what June had heard.’"
        "Selma described what she saw and what she could not hear."
        :after #("confirm-turn")
        :pattern "ask ?thing about her call")

      (Beat "selma-card" "selma-card" selma.id
        "Selma shows you the small card she brought. One side is plain, with enough room for a word and an arrow. ‘I was going to draw on it later,’ she says, ‘but June finding the place comes first.’ She points back toward Bell Green. ‘The crate is easy to see from the path. The card would need to stay there for her to read it.’"
        "Selma offered the card as a possible sign."
        :after #("confirm-turn")
        :pattern "ask ?thing about the card")

      (Beat "patch-talk" "patch-talk" lew.id
        "Lew crouches beside the patch. ‘The smear doesn't point anywhere now,’ he says. He traces a line in the air, not on the stone. ‘A new arrow could point past the crate, toward Copper Way. June should read it from this side, so the point needs to face away from us.’ He stands without making a new mark."
        "Lew showed where a new arrow could point."
        :after #("wipe-wrong")
        :pattern "study the patch with ?thing")

      (Beat "choose-chalk" "choose-chalk" lew.id
        "You choose the chalk arrow. Lew nods and holds the box against his coat. ‘All right. I'll lend it to you if you ask me for it, and then you can draw where June will see.’ He glances at the smear. ‘Make the point toward Copper Way, not the far bend like mine.’ The box is still in his hands."
        "The visitor chose chalk; Lew still has the box."
        :after #("compare")
        :group "sign-choice"
        :pattern "choose chalk with ?thing")

      (Beat "lend-box" "lend-box" lew.id
        "‘May I use your chalk box?’ you ask. Lew opens it a little to show the short sticks, then passes the whole box to you. The light card sides feel firm in your hands. ‘Please give it back when you're done,’ he says. He leaves you room beside the patch. The new arrow has not been drawn yet."
        "Lew lent his actual chalk box to the visitor."
        :after #("choose-chalk")
        :reveal #(#(box.id "pack"))
        :pattern "ask ?thing to lend the box")

      (Beat "draw-arrow" "draw-arrow" lew.id
        "You take a short stick from Lew's box and draw a broad arrow toward Copper Way. Halfway along the point, the chalk snaps with a dry click. One piece lands beside the mark. Lew's face twists. ‘That was my last long bit of white,’ he says. The arrow is clear, but the broken piece is too small for the long line he had planned to draw with June."
        "The visitor drew the arrow and broke a piece of chalk."
        :after #("lend-box")
        :carry #(box.id)
        :reveal #(#(arrow patch) #(chip patch))
        :pattern "draw the arrow with ?thing")

      (Beat "return-box" "return-box" lew.id
        "You close Lew's box and hand it back. He takes it carefully, then looks at the small piece by the arrow. ‘I can still use the other colors,’ he says. ‘I didn't think that bit would break quite so soon.’ He holds the box against his side and leaves the piece where it fell, next to the new white point."
        "Lew has his box back; the broken piece remains beside the arrow."
        :after #("draw-arrow")
        :carry #(box.id)
        :reveal #(#(box.id lew.id))
        :pattern "return the box to ?thing")

      (Beat "chalk-end" "chalk-end" june.id
        "You bring June to the patch and point out the new arrow. She follows its line with her eyes. ‘Toward Copper Way, then the gravel verge. I can see Selma from there.’ Lew stands beside her with his box. June notices the small broken piece and says, ‘We can make our long line another color.’ Lew's smile comes back."
        "June read the chalk direction and can reach Selma."
        :after #("return-box")
        :pattern "show the chalk turn to ?thing")

      (Beat "choose-card" "choose-card" selma.id
        "You choose the card for the crate. Selma looks toward the junction and nods. ‘June can stop and read it before she turns. There's space for an arrow and a few words.’ She keeps the card in her hand while you settle on the plan. ‘Ask me for it when you're ready. I haven't written anything on it yet.’"
        "The visitor chose a card; Selma still has it."
        :after #("compare")
        :group "sign-choice"
        :pattern "choose the card with ?thing")

      (Beat "receive-card" "receive-card" selma.id
        "Selma gives you her plain card. It is light and a little stiff at the corners. ‘Use this side,’ she says, showing you the clear space. ‘Write Copper Way and draw the point toward the junction. I'll wait at the gravel verge, where June can see me once she has turned.’ You carry the card back toward Bell Green."
        "Selma gave the visitor her card."
        :after #("choose-card")
        :reveal #(#(card "pack"))
        :pattern "ask ?thing for the card")

      (Beat "write-card" "write-card" lew.id
        "You hold the card steady while Lew lends you a short piece of chalk from his box. You write ‘Copper Way’ and draw an arrow beneath the words, with its point toward the junction. Lew takes the chalk back. ‘That looks much better than my first arrow,’ he says. The card is still in your hand; June has not read it yet."
        "The visitor wrote the turn on Selma's card."
        :after #("receive-card")
        :carry #(card)
        :pattern "write the card with ?thing")

      (Beat "place-card" "place-card" june.id
        "You set the card on top of the crate, with the writing facing June and the point toward Copper Way. Its stiff corners lift for a moment, then settle. June leans closer. ‘I can read that without guessing,’ she says. Lew keeps his box closed under his arm. The card is on the crate rather than in your hand."
        "The visitor placed the written card on the crate."
        :after #("write-card")
        :carry #(card)
        :reveal #(#(card crate))
        :pattern "set the card on the crate with ?thing")

      (Beat "read-card" "read-card" june.id
        "June reads the words aloud and follows the arrow with one finger, stopping short of touching the chalk. ‘Copper Way. Then Selma is at the gravel verge, near the junction.’ She looks up toward that end of the street. ‘I can see someone waving now.’ Lew laughs. ‘That's a better thing to follow than my first mark.’"
        "June read the card and recognized the direction."
        :after #("place-card")
        :pattern "read the card beside ?thing")

      (Beat "card-end" "card-end" june.id
        "June leaves the card on the crate so she can check it again before she turns. She calls toward Selma, then gives you a quick smile. ‘I'll go toward the junction, not the bend.’ Lew opens his box to look at the colors still inside. ‘Maybe we can draw a longer arrow together when we get there,’ he says."
        "June has the card's direction and Lew kept his chalk."
        :after #("read-card")
        :pattern "finish the card turn with ?thing")
      )
    :rooms [bell.id copper.id home.id]
    :closed [home.id]
    :cast {lew.id bell.id june.id bell.id selma.id copper.id}
    :props {box.id lew.id
            patch bell.id wrong patch smear None arrow None chip None
            crate bell.id card selma.id}
    :local {patch (Entity "feature" "the paving patch" #("patch")
                    "A flat patch of paving beside the path.")
            wrong (Entity "feature" "the wrong arrow" #("wrong arrow")
                    "A white chalk arrow points toward the far bend.")
            smear (Entity "feature" "the pale smear" #("smear")
                    "A pale chalk smear remains on the paving.")
            arrow (Entity "feature" "the chalk arrow" #("chalk arrow" "new arrow")
                    "A broad white arrow points toward Copper Way.")
            chip (Entity "feature" "the broken chalk" #("broken chalk" "chalk piece")
                    "A small broken piece of white chalk.")
            crate (Entity "feature" "the small crate" #("crate")
                    "A small crate beside the path has a flat top.")
            card (Entity "feature" "Selma's card" #("card")
                    "A small, stiff card with room for a few words and an arrow.")}
    :fixtures [patch wrong smear arrow chip crate card]
    :open-holders {patch "on" crate "on"}
    :aliases {lew.id #("lew") june.id #("june") selma.id #("selma")
              box.id #("chalk box" "box")}
    :answers {"where is lews chalk box" box-place
              "where is selmas card" card-place
              "where should june turn" turn-answer
              "what happened to the wrong arrow" wrong-answer
              "what did june hear" june-answer
              "what sign is visible" sign-answer}
    :village v))

(setv common
  #("ask june what she heard"
    "go to copper way"
    "ask selma where to meet"
    "go to bell green"
    "tell lew about the turn"
    "clear the wrong arrow with lew"
    "weigh the two signs with lew"))

(setv walkthroughs
  {"chalk-end"
    (+ common
      #("choose chalk with lew"
        "ask lew to lend the box"
        "draw the arrow with lew"
        "return the box to lew"
        "show the chalk turn to june"))
   "card-end"
    (+ common
      #("go to copper way"
        "choose the card with selma"
        "ask selma for the card"
        "go to bell green"
        "write the card with lew"
        "set the card on the crate with june"
        "read the card beside june"
        "finish the card turn with june"))})

(setv optional-walkthroughs
  {"chalk-end"
    #("ask lew about his chalk box"
      "ask june about waiting"
      "ask june what she heard"
      "go to copper way"
      "ask selma where to meet"
      "ask selma about her call"
      "ask selma about the card"
      "go to bell green"
      "tell lew about the turn"
      "clear the wrong arrow with lew"
      "study the patch with lew"
      "weigh the two signs with lew"
      "choose chalk with lew"
      "ask lew to lend the box"
      "draw the arrow with lew"
      "return the box to lew"
      "show the chalk turn to june")})
