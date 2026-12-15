"Roar's bark changes the last word of a street rehearsal."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "northmere-roar-lead")
      kim (v.fact "kim-ross")
      roar (v.fact "northmere-roar")
      aled (v.fact "aled-pond")
      gita (v.fact "gita-sen")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn"))

(assert (and (= (get kim.fields "pronouns") "they")
             (= (get aled.fields "pronouns") "he")
             (= (get gita.fields "pronouns") "she")))
(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") kim.id)
             (= (lead.one "used-with") roar.id)))
(assert (and (lead.allowed? "take" kim.id)
             (lead.allowed? "lend" kim.id)
             (lead.allowed? "shift" kim.id)))
(assert (= (roar.one "owner") kim.id))
(assert (and (= (lane.attribute "access") "open")
             (in turn.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("northmere-roar-lead" "kim-ross" "northmere-roar"
                     "aled-pond" "gita-sen" "northmere-lane" "mirror-turn")
      card "roar-rehearsal-card"
      gutter "roar-rehearsal-gutter"
      tray "roar-rehearsal-tray"
      board "roar-rehearsal-board")

(defn card-place [w]
  (at-item w card))

(defn lead-place [w]
  (at-item w lead.id))

(defn last-word [w]
  (cond
    (in "reconsider" w.story)
      "Gita wants to keep the word home. Aled heard how his own early word covered it."
    (in "retry" w.story)
      "On the second try Aled spoke over Gita's last word, even without a bark."
    (in "gita-line" w.story)
      "Gita says the last word is home. She is thinking of cutting it because Aled missed it."
    (in "repeat" w.story)
      "Aled spoke before Gita finished, and her last word was lost under his."
    (in "notice" w.story)
      "Aled missed Gita's last word when Roar gave a bark. They haven't tried the line again."
    True
      "Roar's bark interrupted Gita's line. Aled hasn't said what he heard yet."))

(defn card-plan [w]
  (cond
    (in "give-card" w.story)
      "Gita holds the cue card. She can lift it when she wants Aled to wait."
    (in "set-card" w.story)
      "The cue card is on the board, where Aled can see the word wait."
    (in "choose-hand" w.story)
      "Gita chose to hold the card, but nobody has handed it to her yet."
    (in "choose-board" w.story)
      "Aled chose the board, but the card is still on the tray."
    (in "reconsider" w.story)
      "Gita will keep her last word. The card could be set on the board or held by Gita."
    (in "rescue" w.story)
      "The card is on the tray. Nobody has chosen how to use it."
    True
      "The card has fallen beside the gutter. Nobody has chosen how to use it."))

(defn earlier-sight [w]
  (cond
    (in "kim-sight" w.story)
      "Kim saw Gita stop after the bark and saw Aled begin before she was ready. That was before the later tries."
    (in "notice" w.story)
      "Kim was watching Gita during the interruption, but hasn't yet told you what they saw."
    True
      "Kim was beside Roar when the bark interrupted the line."))

(defn rehearsal-state [w]
  (cond
    (in "hand-end" w.story)
      "Gita has the card, and Aled waited for her hand before speaking."
    (in "board-end" w.story)
      "The card is on the board, and Aled waited until Gita finished the word home."
    (in "hand-response" w.story)
      "Gita lowered the card after her word, and Aled answered."
    (in "board-response" w.story)
      "Aled waited through Gita's word and answered on the board-card try."
    (in "reconsider" w.story)
      "Gita is keeping her last word; the group is ready to choose a cue."
    (in "retry" w.story)
      "The second try showed that Aled could cover the last word even without a bark."
    (in "repeat" w.story)
      "On the first try after the bark, Aled spoke too soon."
    True
      "The rehearsal has stopped at Gita's interrupted line."))

(setv story-type
  (connected-story
    "The Bark Before Home"
    lane.id
    "‘Wait, then—’ A bark cuts across Gita's line. Aled says ‘Go!’ and a card slides off their tray toward the gutter. Kim has Roar beside them on Northmere Lane, with the gray lead in their hand. Gita looks after the card. ‘That was the last word of my little scene,’ she says. ‘Or it was going to be.’"
    "Save the cue card, find out what covered Gita's last word, and help the group try a different cue."
    {"board-end" #("card-on-board" "The card stays on the board for the next rehearsal.")
     "hand-end" #("card-in-hand" "Gita keeps the card for the next rehearsal.")}
    #(
      (Beat "notice" "hear-interruption" aled.id
        "Aled watches the card wobble beside the gutter. ‘I heard wait, and then Roar. I thought Gita had finished, so I came in with go.’ Gita folds her arms, but not tightly. ‘You came in all right,’ she says. ‘My last word didn't.’ Kim gives Roar a little room beside them. Aled asks you to help before the card slips any farther."
        "Aled described what he heard and asked for help with the card."
        :pattern "listen to ?thing")

      (Beat "rescue" "slide-card" card
        "You slide the card away from the gutter and onto the small tray. Its lower edge is damp, but the thick letters are still clear: WAIT on one side, HOME on the other. Aled lets out a breath. ‘I made that for our scene,’ he says. ‘It was meant to help me come in at the right time, not go for a walk on its own.’"
        "The visitor moved the card from the gutter to the tray."
        :after #("notice") :reveal #(#(card tray))
        :pattern "slide ?thing onto the tray")

      (Beat "repeat" "try-line" aled.id
        "At your request, Aled tries the line again with Gita. She says, ‘Wait, then home.’ He says ‘Go!’ at once, right over home. Roar is quiet this time, but the two voices get mixed up. Aled blinks. ‘I was listening for wait,’ he says. Gita looks at the card rather than at him. ‘Maybe home is one word too many.’"
        "Aled spoke over Gita's last word on a quiet try."
        :after #("rescue") :pattern "try the line with ?thing")

      (Beat "gita-line" "ask-last-word" gita.id
        "‘Home is the word I wanted,’ Gita says. ‘In the scene, someone hears a sound and waits before going home. It's a small thing, but I like the way it ends.’ She taps her boot against the paving. ‘If nobody can hear it, though, perhaps I should cut it and let Aled say go. I don't want him guessing all afternoon.’"
        "Gita named her last word and considered cutting it."
        :after #("repeat") :pattern "ask ?thing about the last word")

      (Beat "kim-sight" "ask-what-kim-saw" kim.id
        "Kim looks toward Gita. ‘When Roar gave a bark, I saw you stop with your mouth open. Aled started while you were still waiting to speak. On the quiet try, he came in as soon as he heard wait.’ They smile at Aled. ‘I think you're watching for a starting word, not an ending.’ Aled rubs his chin. ‘That sounds like me.’"
        "Kim separated what they saw at the bark from the quiet try."
        :after #("repeat") :pattern "ask ?thing what they saw")

      (Beat "retry" "test-ending" gita.id
        "You ask Gita to say the line once more while Aled listens for its end. She says, ‘Wait, then home.’ Aled's lips form go after wait, but he catches himself and lets her finish. ‘Home,’ he says afterward, surprised. ‘I could hear it when I stopped making my own sound.’ Gita's boot goes still. Kim gives a small, warm laugh."
        "Aled held back and heard Gita finish the word home."
        :after #("gita-line" "kim-sight") :pattern "test the ending with ?thing")

      (Beat "reconsider" "keep-word" gita.id
        "‘Then home stays,’ Gita says. ‘I thought the word was too soft, but you heard it when you waited.’ She turns to Aled. ‘Would a sign help you give me that little bit of time?’ He looks from the card on the tray to the board beside it. Kim suggests Gita could hold the card instead. Neither card nor board moves yet."
        "Gita kept her last word and offered two ways to cue Aled."
        :after #("retry") :pattern "settle the last word with ?thing")

      (Beat "choose-board" "choose-board-cue" aled.id
        "Aled points at the board. ‘If the card stands there, I can see wait without looking away from Gita for long. Let me try that.’ Gita agrees, though she wants him to listen for home as well as read. The card remains flat on the tray. You can move it to the board when they are ready; pointing has not moved it."
        "Aled chose the board cue; the card is still on the tray."
        :after #("reconsider") :group "cue-choice"
        :pattern "choose the board cue with ?thing")

      (Beat "set-card" "set-card-on-board" card
        "You lift the card from the tray and set it against the board, with WAIT facing Aled. The damp edge leaves a little dark line on the wood. He moves his head until he can see both the card and Gita. ‘There,’ he says. ‘I don't have to look down at my feet.’ Gita takes a breath for the next try."
        "The visitor moved the card from the tray onto the board."
        :after #("choose-board") :reveal #(#(card board))
        :pattern "set ?thing against the board")

      (Beat "board-cue" "begin-board-try" gita.id
        "Gita begins slowly: ‘You hear a sound. Wait, then home.’ The card stays where you set it. Aled sees WAIT, keeps his mouth shut, and hears home at the end. Kim watches his face rather than giving him a sign. Gita does not turn the card over; she wants Aled to answer the word he hears, not a word he reads."
        "Gita spoke the line with the card visible on the board."
        :after #("set-card") :pattern "begin the board try with ?thing")

      (Beat "board-response" "answer-board-line" aled.id
        "‘Go,’ Aled says after home. His voice is quiet, but it comes in the space Gita left for it. He grins. ‘I wanted to race the card at first. Then I saw wait and listened for your last word.’ Gita repeats home under her breath, pleased with its sound. Roar looks up at Kim as the voices stop."
        "Aled answered after hearing home in the board-card try."
        :after #("board-cue") :pattern "answer the board line with ?thing")

      (Beat "board-end" "finish-board-scene" gita.id
        "Gita lets the last sound settle before she smiles. ‘Keep the card there for the next time,’ she tells Aled. ‘I can see you looking at it, and that gives me time to finish.’ A breeze lifts one corner but the card stays against the board. Aled gives it a quick look, then looks back at her, ready to begin again."
        "The card remains on the board after the rehearsal."
        :after #("board-response") :pattern "finish the board scene with ?thing")

      (Beat "choose-hand" "choose-hand-cue" gita.id
        "Gita offers her hand toward the tray but does not take the card yet. ‘I'd rather hold it. I can keep WAIT up while I speak, then lower it when I'm done.’ Aled likes that he will be looking at her rather than at a board. Kim nods. The card is still on the tray until you hand it over."
        "Gita chose to hold the cue; the card is still on the tray."
        :after #("reconsider") :group "cue-choice"
        :pattern "choose the hand cue with ?thing")

      (Beat "give-card" "give-cue-card" card
        "You pick up the card from the tray and give it to Gita. She holds it with WAIT toward Aled and the damp edge between her fingers. ‘I can feel which way is up,’ she says. Aled finds a place where he can see both her face and her hand. The tray is empty; Gita has the one card they brought."
        "The visitor transferred the card from the tray to Gita."
        :after #("choose-hand") :reveal #(#(card gita.id))
        :pattern "hand ?thing to gita")

      (Beat "hand-cue" "begin-hand-try" gita.id
        "Gita holds the card up and begins: ‘You hear a sound. Wait, then home.’ Her hand stays raised through home. Aled watches her face, with the card at the edge of his sight. Only after the word does she lower it. Kim leans forward a little. Gita's hand makes the end of the line clear without making another sound."
        "Gita held up the card through home, then lowered it."
        :after #("give-card") :pattern "begin the hand try with ?thing")

      (Beat "hand-response" "answer-hand-line" aled.id
        "Aled says ‘Go’ after Gita lowers the card. ‘That was easier,’ he says. ‘I could watch you and still hear the word.’ Gita lifts the card again, just a little, and he stops himself before saying go a second time. She lowers it, and they both laugh. Kim gives Roar a gentle word while their laughs fade away."
        "Aled answered after Gita lowered her card."
        :after #("hand-cue") :pattern "answer the hand line with ?thing")

      (Beat "hand-end" "finish-hand-scene" gita.id
        "Gita keeps the card in her hand. ‘I'll give you the end, then you'll give me go,’ she says. Aled makes an open hand toward her, ready but not speaking. She raises the card once more for the next try. Kim stands with Roar beside them, listening as Gita draws breath. This time nobody has to rush the word home."
        "Gita keeps the card for another hand-cue rehearsal."
        :after #("hand-response") :pattern "finish the hand scene with ?thing")

      (Beat "about-roar" "ask-about-bark" kim.id
        "‘Roar heard something and gave a bark,’ Kim says. ‘I didn't see what caught its attention.’ They rub the dog's short gray coat, and Roar turns its head toward their hand. ‘I heard Gita stop, too. That doesn't tell me what Roar will do next, but it did make me look up from our walk.’ Aled says the sound really got his attention."
        "Kim described the bark without claiming to know its cause."
        :after #("notice") :pattern "ask ?thing about the bark")

      (Beat "about-lead" "ask-about-lead" kim.id
        "Kim holds up a little of Roar's gray nylon lead. ‘This is mine, and I'll keep hold of it,’ they say. The strap has a plain face and a rounded edge. Roar stands beside them while they let the lead settle back into their hand. ‘We were out for a walk when we stopped to listen to Gita and Aled.’"
        "Kim described their lead and kept it in their own hand."
        :after #("notice") :pattern "ask ?thing about roars lead")

      (Beat "about-card" "ask-about-card" aled.id
        "Aled describes the card he made: WAIT on one face, HOME on the other, both in thick letters. ‘I thought a big word would do all the work for me,’ he says. ‘But I still have to hear Gita's line.’ He runs a finger through the air as if making a letter. ‘The card can help me remember; it can't listen for me.’"
        "Aled described the two faces of the card."
        :after #("retry") :pattern "ask ?thing about the card")

      (Beat "about-scene" "ask-about-scene" gita.id
        "‘It's only a little scene,’ Gita says, ‘about hearing something on the way home. I like that the sound gives the person a reason to wait, not just a reason to hurry.’ She tries the words quietly, giving home its own bit of air. ‘Aled's go comes afterward. It's meant to sound like an answer, not the end of my sentence.’"
        "Gita explained the sound and answer in her scene."
        :after #("gita-line") :pattern "ask ?thing about the scene")

      (Beat "about-listening" "ask-about-listening" aled.id
        "Aled holds up a finger and then puts it down. ‘I kept catching wait and getting ready to speak. By the time home came, my mouth was already moving.’ He shakes his head at himself. ‘I wasn't trying to cover Gita. I just thought I knew where the line ended.’ He listens as she says home once, without adding go."
        "Aled explained why he had spoken too early."
        :after #("retry") :pattern "ask ?thing about listening")
    )
    :rooms [lane.id turn.id]
    :cast {kim.id lane.id aled.id lane.id gita.id lane.id roar.id lane.id}
    :props {lead.id kim.id card gutter gutter lane.id tray lane.id board lane.id}
    :local {
      card (Entity "item" "the cue card" #("cue card" "card")
        "A card with WAIT in thick letters on one face and HOME on the other.")
      gutter (Entity "feature" "the gutter edge" #("gutter" "gutter edge")
        "The edge of the gutter beside the paved lane.")
      tray (Entity "feature" "the small tray" #("tray" "small tray")
        "A small tray the group brought out for the rehearsal.")
      board (Entity "feature" "the rehearsal board" #("board" "rehearsal board")
        "A small board set beside the tray, with a lower edge that can support a card.")}
    :details {
      lane.id "Northmere Lane is paved and open, with a low curb and a wide sky. The group has made a little space beside the path."
      turn.id "Mirror Turn joins Northmere Lane. The rehearsal is back along the lane."
      lead.id "A small gray nylon lead with a plain face and a rounded edge."
      roar.id "Roar is a small gray dog with a blue collar and long tail."
      kim.id "Kim has a warm voice and stands beside Roar."
      aled.id "Aled speaks quietly and watches Gita with an eager look."
      gita.id "Gita has silver waves of hair and a warm voice."}
    :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita")
              roar.id #("roar") lead.id #("lead" "roars lead")}
    :fixtures [lead.id roar.id card gutter tray board]
    :open-holders {gutter "on" tray "on" board "on"}
    :answers {
      "where is the cue card" card-place
      "where is roars lead" lead-place
      "what happened to the last word" last-word
      "how will they use the card" card-plan
      "what did kim see" earlier-sight
      "how is the rehearsal going" rehearsal-state}
    :village v))

(setv common
  #("listen to aled"
    "where is the cue card"
    "slide cue card onto the tray"
    "where is the cue card"
    "try the line with aled"
    "ask gita about the last word"
    "ask kim what they saw"
    "test the ending with gita"
    "settle the last word with gita"))

(setv walkthroughs
  {"board-end"
    (+ common
      #("how will they use the card"
        "choose the board cue with aled"
        "how will they use the card"
        "where is the cue card"
        "set cue card against the board"
        "where is the cue card"
        "how will they use the card"
        "begin the board try with gita"
        "answer the board line with aled"
        "finish the board scene with gita"))
   "hand-end"
    (+ common
      #("how will they use the card"
        "choose the hand cue with gita"
        "how will they use the card"
        "where is the cue card"
        "hand cue card to gita"
        "where is the cue card"
        "how will they use the card"
        "begin the hand try with gita"
        "answer the hand line with aled"
        "finish the hand scene with gita"))})

(setv optional-walkthroughs
  {"board-end"
    #("listen to aled"
      "ask kim about the bark"
      "ask kim about roars lead"
      "where is roars lead"
      "go to mirror turn"
      "go to northmere lane"
      "slide cue card onto the tray"
      "try the line with aled"
      "ask gita about the last word"
      "ask gita about the scene"
      "ask kim what they saw"
      "what did kim see"
      "test the ending with gita"
      "ask aled about the card"
      "ask aled about listening"
      "settle the last word with gita"
      "choose the board cue with aled"
      "set cue card against the board"
      "begin the board try with gita"
      "answer the board line with aled"
      "finish the board scene with gita")})
