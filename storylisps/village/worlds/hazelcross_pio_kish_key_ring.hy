"A small ring takes an unexpected road across a tray."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "pio-kish-key-ring")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      card "pio-ring-card"
      tray "pio-ring-tray"
      stop "pio-ring-stop"
      strip "pio-ring-strip")

(assert (= (ring.one "owner") pio.id))
(assert (and (ring.allowed? "shift" pio.id)
             (ring.allowed? "take" pio.id)))
(assert (and (= (ring.attribute "base") "steel")
             (= (ring.attribute "shape") "oval")))
(assert (and (= (get pio.fields "pronouns") "he")
             (= (get aki.fields "pronouns") "they")
             (= (get hana.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("pio-kish-key-ring" "pio-kish" "aki-kish"
                     "hana-kish" "hazelcross-25-long-paddock"
                     "long-paddock"))

(defn ring-place [w]
  (at-item w ring.id))

(defn tray-place [w]
  (at-item w tray))

(defn strip-place [w]
  (at-item w strip))

(defn promise-state [w]
  (if (in "promise" w.story)
    "Pio remembered his promise to keep his key ring in his own care. He agreed to move it himself, not to lend it for the test."
    "Pio hasn't yet told you what he promised about his key ring."))

(defn prediction-state [w]
  (cond
    (in "first-roll" w.story)
      "Aki thought the ring would stay near the middle. On the first try it went across the tray to the stop."
    (in "predict" w.story)
      "Aki thinks the ring will stay near the middle after a little push. The first try hasn't happened yet."
    True
      "Aki hasn't made a prediction about the ring yet."))

(defn test-state [w]
  (cond
    (in "strip-test" w.story)
      "On the second try the ring rolled off the tilted tray and came to rest on the paper strip."
    (in "level-test" w.story)
      "On the second try the ring stayed near the middle of the level tray."
    (in "first-roll" w.story)
      "On the first try the ring crossed the tray and reached the stop. Aki's prediction was wrong."
    (in "set-ring" w.story)
      "Pio has set the ring on the tray, but he hasn't given it the first push."
    True
      "The ring hasn't been tested on the tray yet."))

(defn choice-state [w]
  (cond
    (in "choose-level" w.story)
      "Hana's plan is to take the card from under the tray and try the ring on a level surface."
    (in "choose-strip" w.story)
      "Aki's plan is to leave the tray tilted and put a paper strip at the stop."
    (in "compare" w.story)
      "Hana wants to level the tray. Aki wants to leave it tilted and add a paper strip at the stop."
    True
      "The two plans haven't both been offered yet."))

(setv story-type
 (connected-story
  "Pio's Ring Takes a Turn"
  street.id
  "A small red ring slips from Pio's fingers, catches against his cuff, and stays there. ‘That was close,’ he says. Aki has a tray on a card on the paving; Hana has a paper strip and a low stop beside it. They were about to guess how the ring would move. Pio catches it in his hand before anyone can reach for it."
  "Make a prediction, watch Pio try his ring, and help test one of two ways to change what happens."
  {"level-end" #("level-tray" "The ring remains on the level tray while Pio and Hana look at it.")
   "strip-end" #("paper-stop" "The ring rests on the paper strip at the stop while Pio and Aki look at it.")}
  #(
   (Beat "promise" "remember-promise" pio.id
    "Pio closes his hand around the ring. ‘I promised I'd keep this in my own care,’ he says. ‘I'll move it for the test, but I won't lend it.’ Aki nods. They had nearly reached for it when it caught on his cuff. ‘I forgot for a moment,’ they say. Pio smiles. ‘You can still tell me what to try.’"
    "Pio remembered his promise and will move his own ring."
    :pattern "remember the promise with ?thing")

   (Beat "predict" "predict-ring" aki.id
    "Aki crouches beside the tray and looks at the red ring in Pio's hand. ‘If he lays it down and gives it a little push, I think it'll stay near the middle,’ they say. Hana lifts an eyebrow. ‘Even with the card under that side?’ Aki looks again but keeps their guess. Pio waits for you to notice where everyone is looking."
    "Aki predicted that the ring would stay near the middle."
    :after #("promise") :pattern "predict the ring with ?thing")

   (Beat "set-ring" "set-ring" pio.id
    "Pio lowers his hand to the tray and sets the ring near its middle. The red surface has no shine and looks dark beside the pale card. He lifts his fingers away. The ring lies still for now, with the tray resting on the card under one edge. Hana holds the paper strip clear; Aki leans close enough to see without touching anything."
    "Pio set the ring on the tray."
    :after #("predict") :reveal #(#(ring.id tray))
    :pattern "ask ?thing to set the ring")

   (Beat "first-roll" "first-roll" pio.id
    "Pio gives the edge of the ring a small push. It turns, travels across the tray and slips off onto the low stop with a soft clink. ‘Oh!’ Aki says. ‘I thought it would stay there.’ Hana points to the raised edge of the tray. ‘I think the card made a slope.’ Pio watches the ring where it came to rest."
    "The ring crossed the tilted tray and reached the stop."
    :after #("set-ring") :reveal #(#(ring.id stop))
    :pattern "ask ?thing for the first push")

   (Beat "compare" "compare-plans" aki.id
    "Aki rubs a finger along the paper strip. ‘Leave the tray tilted. Let's see where the ring stops if we add this.’ Hana has another idea: move the tray off the card and see whether the ring stays near the middle. Pio says he can set and push his ring for either test. He leaves it at the stop while you choose."
    "Aki and Hana offered different tests."
    :after #("first-roll") :pattern "compare the tests with ?thing")

   (Beat "choose-level" "choose-level" hana.id
    "‘The level tray,’ Hana says when you point to it. ‘Then we can see what happens without the card lifting one side.’ Aki agrees to watch the middle rather than the edge. Pio is ready to set the ring again once the tray is moved. For the moment the ring is still at the stop, and the tray is still on the card."
    "Hana's level tray test was chosen."
    :after #("compare") :group "ring-test"
    :pattern "choose the level test with ?thing")

   (Beat "level-tray" "level-tray" tray
    "You lift the empty tray just enough to slide it off the card and set it on the paving beside the card. It no longer rocks on the raised edge. Hana puts her eye close to the surface. ‘That looks better. Now ask Pio to set his ring there again.’ Aki holds their hands behind their back and watches."
    "The tray was moved off the card onto the paving."
    :after #("choose-level") :reveal #(#(tray street.id))
    :pattern "level the tray at ?thing")

   (Beat "level-reset" "level-reset" pio.id
    "Pio picks his ring up from the stop and places it near the middle of the level tray. His fingers leave it lying flat, much as they did before the first push. ‘Same little push?’ he asks. Hana nods, and Aki moves to the side for a clear view. The card remains beside the tray rather than underneath it."
    "Pio moved the ring from the stop to the level tray."
    :after #("level-tray") :reveal #(#(ring.id tray))
    :pattern "ask ?thing to reset on the level tray")

   (Beat "level-test" "level-test" pio.id
    "Pio nudges the ring. It turns a little, then settles near the middle instead of reaching the edge. Aki bends down to check. ‘That's what I thought would happen the first time,’ they say. Hana taps the paving beside the card. ‘This time the tray isn't resting on that.’ Pio leaves the ring where it stopped so you can see."
    "The ring stayed near the middle of the level tray."
    :after #("level-reset") :pattern "ask ?thing to try the level tray")

   (Beat "level-end" "finish-level" hana.id
    "Hana points from the card to the ring. ‘I wanted to see what taking that lift away would do. Now we have.’ Aki grins. ‘I was right about this try, but not the first one.’ Pio holds out his empty hand, then waits; the ring is still visible on the tray. There is time to look before he picks it up."
    "The ring remains on the level tray."
    :after #("level-test") :pattern "finish the level test with ?thing")

   (Beat "choose-strip" "choose-strip" aki.id
    "‘The paper strip,’ Aki says when you point to the stop. ‘I want to leave the slope alone and see where the ring lands.’ Hana agrees to watch the edge of the tray. Pio is ready to set the ring again after the strip is in place. For now the ring is still at the stop and the strip is beside it."
    "Aki's paper strip test was chosen."
    :after #("compare") :group "ring-test"
    :pattern "choose the paper test with ?thing")

   (Beat "place-strip" "place-strip" strip
    "You slide the paper strip onto the low stop, beside the ring, with one end close to the edge of the tilted tray. The strip makes a pale landing place against the darker stop. Aki presses a corner flat. ‘Now we can see the exact spot,’ they say. You leave the ring alone for Pio to move."
    "The paper strip was placed on the stop."
    :after #("choose-strip") :reveal #(#(strip stop))
    :pattern "place the paper at ?thing")

   (Beat "strip-reset" "strip-reset" pio.id
    "Pio picks up his ring from beside the strip and puts it near the middle of the tray again. The card still lifts one side. ‘I'll give it a little push as before,’ he says. Aki watches the strip, while Hana watches the tray edge. Neither reaches for the ring as Pio lifts his fingers away."
    "Pio moved the ring from the stop back to the tilted tray."
    :after #("place-strip") :reveal #(#(ring.id tray))
    :pattern "ask ?thing to reset on the tilted tray")

   (Beat "strip-test" "strip-test" pio.id
    "Pio nudges the ring. It turns across the tray, slips over the edge and settles on the paper strip. The paper gives a faint rustle instead of the first clink. ‘There!’ Aki says. Hana points to the line where the strip meets the tray. Pio leaves the ring on the paper, and all three can see the place it reached."
    "The ring rolled from the tilted tray onto the paper strip."
    :after #("strip-reset") :reveal #(#(ring.id strip))
    :pattern "ask ?thing to try the paper stop")

   (Beat "strip-end" "finish-strip" aki.id
    "Aki puts a finger beside the strip, not on the ring. ‘It reached the stop again, but I can see where it landed this time.’ Hana listens to the paper settle. ‘And it sounded different.’ Pio smiles at them both. His ring remains on the strip for a moment longer, bright against the pale paper."
    "The ring remains on the paper strip at the stop."
    :after #("strip-test") :pattern "finish the paper test with ?thing")

   (Beat "hear-hana" "hear-hana" hana.id
    "Hana points out the card under one edge of the tray. ‘I put it there so the tray wouldn't wobble on the paving,’ she says. ‘I didn't notice I'd lifted the edge that much.’ She wants to find out whether the lift matters, not just say it must be the answer. Aki says a small lift can be hard to see."
    "Hana explained why she put the card under the tray."
    :after #("promise") :pattern "hear the card story from ?thing")

   (Beat "ask-care" "ask-care" pio.id
    "‘I keep the ring with me or on its hook at home,’ Pio says. ‘When I promised to take care of it, I meant I wouldn't pass it around and lose track of it.’ He is happy to listen to ideas and move it himself. ‘You don't have to hold a thing to help me see what it does.’"
    "Pio explained how his promise matters to the test."
    :after #("promise") :pattern "ask ?thing about his promise")

   (Beat "hear-guess" "hear-guess" aki.id
    "Aki explains their first guess. ‘The ring is small, and Pio said he'd only give it a little push. I thought it would turn and stop without going very far.’ They press a fingertip against the paving to show a tiny movement. ‘I didn't put the card into my guess. Next time I want to look at what's underneath too.’"
    "Aki explained the reason for their first prediction."
    :after #("first-roll") :pattern "hear the first guess from ?thing")

   (Beat "hear-first" "hear-first" hana.id
    "‘I saw it turn across the tray on that first try,’ Hana says. ‘Then it went over the edge and made a little sound at the stop.’ She holds her thumb and finger close together. ‘The push looked small to me. I can't tell from that alone exactly how much the slope helped, but I'd like to find out.’"
    "Hana described what she saw on the first try."
    :after #("first-roll") :pattern "ask ?thing what she saw first")

   (Beat "ask-ring" "ask-ring" pio.id
    "Pio describes the ring while you listen. ‘It's steel, and it has that red finish. It's small enough for my hand, and the edge is round.’ He traces an oval in the air rather than reaching for it. ‘I use it to unlock things. Today I'm interested in how it moves, not in opening a door.’"
    "Pio described his steel ring and its use."
    :after #("promise") :pattern "ask ?thing about the ring")

   (Beat "hear-sound" "hear-sound" aki.id
    "‘That first clink was louder than I expected,’ Aki says. They make the sound again softly and Hana laughs. ‘The stop caught it before it could go any farther. I want to know where it reaches, not just hear it arrive.’ Aki's hand stays beside their knee; their description is of the first try, not a claim about another one."
    "Aki recalled the sound of the first landing."
    :after #("first-roll") :pattern "ask ?thing about the first sound")

   (Beat "ask-small" "ask-small" hana.id
    "Hana holds her hands a little apart. ‘I nearly called the tray flat because the lift was so small. Then I looked along the edge instead of down at it.’ She smiles at Aki. ‘You don't have to agree with my idea yet. We can make a change and let Pio try the ring again.’"
    "Hana described how she noticed the small lift."
    :after #("first-roll") :pattern "ask ?thing about the small lift")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {pio.id street.id aki.id street.id hana.id street.id}
  :props {ring.id pio.id card street.id tray card stop street.id strip street.id}
  :local {card (Entity "feature" "the card" #("card")
                 "A small card on the paving.")
          tray (Entity "feature" "the tray" #("tray")
                 "A shallow tray with a smooth surface.")
          stop (Entity "feature" "the low stop" #("stop")
                 "A low stop beside the tray.")
          strip (Entity "feature" "the paper strip" #("strip" "paper strip")
                  "A pale strip of paper.")}
  :fixtures [ring.id card tray stop strip]
  :open-holders {card "on" tray "on" stop "on" strip "on"}
  :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana")
            ring.id #("ring" "key ring")}
  :answers {"where is pios key ring" ring-place
            "where is the tray" tray-place
            "where is the paper strip" strip-place
            "what did pio promise" promise-state
            "what did aki predict" prediction-state
            "what happened in the test" test-state
            "what are the plans" choice-state}
  :village v))

(setv common #("remember the promise with pio"
               "predict the ring with aki"
               "ask pio to set the ring"
               "ask pio for the first push"
               "compare the tests with aki")
      level-route #("choose the level test with hana"
                    "level the tray at tray"
                    "ask pio to reset on the level tray"
                    "ask pio to try the level tray"
                    "finish the level test with hana")
      strip-route #("choose the paper test with aki"
                    "place the paper at paper strip"
                    "ask pio to reset on the tilted tray"
                    "ask pio to try the paper stop"
                    "finish the paper test with aki")
      extra #("hear the card story from hana"
              "ask pio about his promise"
              "ask pio about the ring"
              "hear the first guess from aki"
              "ask hana what she saw first"
              "ask aki about the first sound"
              "ask hana about the small lift"))

(setv walkthroughs
 {"level-end" (+ common level-route)
  "strip-end" (+ common strip-route)}
 optional-walkthroughs
 {"level-end" (+ common extra level-route)
  "strip-end" (+ common extra strip-route)})
