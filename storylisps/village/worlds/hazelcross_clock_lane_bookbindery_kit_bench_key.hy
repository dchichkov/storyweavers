"Two claims beside the bookbindery."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "clock-lane-bookbindery-kit-bench-key")
      bindery (v.fact "clock-lane-bookbindery")
      street (v.fact "hazel-crescent")
      lena (v.fact "lena-vega")
      huw (v.fact "huw-lang")
      patch "bench-key-scene-patch"
      card "bench-key-scene-card"
      tray "bench-key-scene-tray"
      hook "bench-key-scene-hook"
      stone "bench-key-scene-stone")

(assert (and (= (key.attribute "base") "steel")
             (= (key.attribute "shape") "oval")
             (= (key.attribute "tag") "none")))
(assert (and (= (key.one "owner") bindery.id)
             (= (key.one "kept-at") bindery.id)))
(assert (and (key.allowed? "shift" lena.id)
             (key.allowed? "lend" lena.id)))
(assert (and (= (get bindery.fields "access") "staff")
             (= (street.attribute "access") "open")
             (= (bindery.one "street") street.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (in bindery.id (huw.targets "works-at"))
             (in lena.id (bindery.targets "stewards"))))

(setv entry-room street.id
      anchor-facts #("clock-lane-bookbindery-kit-bench-key"
                     "clock-lane-bookbindery"
                     "hazel-crescent"
                     "lena-vega"
                     "huw-lang"))

(defn key-place [w]
  (at-item w key.id))

(defn card-place [w]
  (at-item w card))

(defn claim-state [w]
  (cond
    (in "hear-ring" w.story)
      "Huw's missing key and Lena's bench key could both fit what they can see. Huw knows he guessed about the sound; neither claim has been proved."
    (in "compare-key" w.story)
      "The plain oval shape fits both accounts. The key has no tag to settle the question."
    (in "lena-claim" w.story)
      "Lena thinks it could be the bench key. Huw thinks it could be his missing key."
    (in "huw-claim" w.story)
      "Huw thinks the key could be his. Lena hasn't yet told you what she remembers."
    True
      "Huw is reaching toward a key. You haven't heard either account yet."))

(defn sound-state [w]
  (cond
    (in "hear-ring" w.story)
      "Huw heard a little metal sound and first thought his ring had dropped the key. He later found that his satchel buckle could make the same sound; he didn't see the key fall."
    (in "huw-claim" w.story)
      "Huw heard metal and thought the key had fallen from his ring. He hasn't tested that guess."
    True
      "You haven't asked Huw about the sound."))

(defn plan-state [w]
  (cond
    (in "hook-end" w.story)
      "Lena put the key on the workshop hook. The card outside says the claim is still uncertain."
    (in "hook-move" w.story)
      "Lena put the key on the workshop hook; the card outside hasn't yet been moved to the tray."
    (in "wait-end" w.story)
      "The key is on the outside tray under Lena's care, with the card held by a stone."
    (in "wait-move" w.story)
      "Lena put the key on the outside tray and is staying with it."
    (in "choose-hook" w.story)
      "Lena and Huw agreed to try the workshop hook. The key is still on the patch."
    (in "choose-wait" w.story)
      "Lena and Huw agreed to wait outside with the key. It is still on the patch."
    (in "make-plans" w.story)
      "They have two plans: the workshop hook or a tray outside. They haven't chosen."
    True
      "They haven't made a plan for the key yet."))

(defn card-words [w]
  (cond
    (in "hook-end" w.story)
      "The card says the key is on the workshop hook and that its owner is not yet certain."
    (in "wait-note" w.story)
      "The card says the key is waiting outside with Lena and that its owner is not yet certain."
    True
      "The pale side of the card has no new words about the key yet."))

(setv story-type
  (connected-story
    "Lena and Huw's Plain Oval Key"
    street.id
    "A little key lies on the paving outside the bookbindery. Huw is bending to pick it up. ‘That's mine,’ he says, but Lena catches his eye. ‘Wait. I know a key like that too.’ A card lifts in the breeze from Huw's hand. You have a moment to stop him and find out why they both think they know the key."
    "Test the two claims, then help Lena and Huw decide where the key should wait."
    {"hook-end" #("key-on-hook" "The key waits on the workshop hook; the card outside leaves the question open.")
     "wait-end" #("key-on-tray" "The key waits on the outside tray with Lena and Huw's note.")}

    #((Beat "stop-huw" "stay-huw" huw.id
       "You ask Huw to stop before his fingers reach the key. He draws his hand back and lets out a breath. ‘I nearly had it,’ he says. Lena points to the paving between their boots. The key stays where it fell. The breeze lifts the corner of Huw's card again, and he catches it against his coat."
       "Huw stopped without moving the key."
       :pattern "ask ?thing to wait")

      (Beat "huw-claim" "hear-huw" huw.id
       "‘I lost a key off my ring,’ Huw says. ‘It was plain, and about that size. I heard metal just now and thought it had come off again.’ He looks at the key, then at his pocket. ‘I'd like it back if it's mine. I don't want to keep looking for something that's right here.’"
       "Huw claimed the key might be his."
       :after #("stop-huw") :pattern "hear the claim from ?thing")

      (Beat "lena-claim" "hear-lena" lena.id
       "Lena crouches on the other side of the patch. ‘The bench key at the bookbindery is plain too,’ she says. ‘I remember its oval shape. I'd like it back on its hook if this is the one.’ Huw opens his mouth, then shuts it. Lena doesn't touch the key; she looks to you and asks what they can compare."
       "Lena offered a second possible claim."
       :after #("huw-claim") :pattern "hear the other claim from ?thing")

      (Beat "lay-card" "lay-card" huw.id
       "Huw offers the card with its pale side up. You lay it on the paving beside the key, leaving a little space between them. Against the pale card, the key's cream color and oval shape are easier to see. ‘That's better than both of us reaching at once,’ Huw says. The card gives a small flap in the breeze."
       "The visitor placed Huw's card beside the key."
       :after #("lena-claim") :reveal #(#(card patch))
       :pattern "lay the card beside the key with ?thing")

      (Beat "compare-key" "compare-key" lena.id
       "You point out the rounded edge and the plain face. Lena bends close. ‘Steel, and no tag,’ she says. Huw nods slowly. ‘Mine was plain too. I can't say that a plain face makes it mine.’ The key is dull in the soft light, with no name on it. Neither account has quite won the test."
       "The visible details fit both accounts."
       :after #("lay-card") :pattern "compare the key with ?thing")

      (Beat "hear-ring" "test-sound" huw.id
       "Huw touches his ring in his pocket, then moves his satchel. Its buckle gives a small metal click. He does it again, and the sound is much like the one he heard. ‘Oh. I said it fell from my ring, but I didn't see that happen.’ His ears grow red. The key on the paving hasn't moved."
       "Huw found another source for the sound and corrected his guess."
       :after #("compare-key") :pattern "test the sound with ?thing")

      (Beat "make-plans" "weigh-plans" lena.id
       "Lena points toward the bookbindery. ‘I can put it on the workshop hook while we find out more. Or I can stay here with it on this tray.’ Huw looks at the little tray by the wall. ‘If it goes inside, please leave a word outside. I don't want the question to disappear with it.’ Lena asks you which plan they should try."
       "Lena offered a hook or an outside tray."
       :after #("hear-ring") :pattern "weigh the plans with ?thing")

      (Beat "choose-hook" "choose-hook" lena.id
       "You suggest the workshop hook. Lena looks at Huw before she agrees. ‘I can put it there for now, not call it settled.’ Huw rubs his thumb across his palm. ‘All right, if the card says where it is and that we're not sure.’ The key remains on the patch; Lena has not picked it up yet."
       "They chose the hook without moving the key."
       :after #("make-plans") :group "key-plan"
       :pattern "choose the hook with ?thing")

      (Beat "hook-move" "move-hook" lena.id
       "Lena picks up the key and carries it into the bookbindery. You and Huw wait outside. A moment later she comes back and says she has set it on the workshop hook. Her hand is empty. Huw looks through the window but can't see the hook from here. The patch beside the card is clear."
       "Lena moved the key from the patch to the workshop hook."
       :after #("choose-hook") :reveal #(#(key.id hook))
       :pattern "ask ?thing to use the hook")

      (Beat "hook-check" "check-hook" huw.id
       "‘I didn't see where she hung it,’ Huw says. Lena tells him which hook she used and says he can ask her about it when they next have a chance to look together. He nods. ‘Then let's put that on the card, along with the part we don't know.’ He keeps his hands in his pockets."
       "Lena told Huw where she had put the key."
       :after #("hook-move") :pattern "check the hook account with ?thing")

      (Beat "hook-end" "finish-hook" huw.id
       "Huw writes on the card: ‘Key on workshop hook. Owner not yet certain.’ You carry the card to the outside tray and set the small stone on it. The breeze lifts one edge but can't carry it away. Lena reads the words and smiles at Huw. ‘That leaves us something to find out,’ she says."
       "The card on the tray records the hook and the uncertainty."
       :after #("hook-check") :reveal #(#(card tray) #(stone card))
       :pattern "leave the hook note with ?thing")

      (Beat "choose-wait" "choose-wait" lena.id
       "You suggest waiting outside. Lena looks at the key and then at the tray. ‘I can stay with it here for a while,’ she says. Huw agrees; he wants another chance to think about his missing key before either of them puts this one away. The key is still on the patch. Lena hasn't lifted it yet."
       "They chose to wait outside without moving the key."
       :after #("make-plans") :group "key-plan"
       :pattern "choose to wait outside with ?thing")

      (Beat "wait-move" "move-tray" lena.id
       "Lena picks up the key and sets it on the tray by the wall. It makes a light tap against the wood. She stands beside the tray, where she can watch it. Huw follows the movement with his eyes. ‘I can see it there,’ he says. The patch beside the card is clear now."
       "Lena moved the key from the patch to the outside tray."
       :after #("choose-wait") :reveal #(#(key.id tray))
       :pattern "ask ?thing to use the tray")

      (Beat "wait-note" "write-wait" huw.id
       "Huw kneels beside the card and writes on its pale side: ‘Key waiting outside with Lena. Owner not yet certain.’ He reads it aloud, then hands the card to you for the short move to the tray. You set it beside the key. Lena keeps her place by the wall while the card flutters at one corner."
       "Huw wrote the uncertain claim; the visitor placed the card on the tray."
       :after #("wait-move") :reveal #(#(card tray))
       :pattern "write the waiting note with ?thing")

      (Beat "wait-end" "finish-wait" lena.id
       "You set the small stone on the card. Its corner rises and falls in the breeze, but the words stay beside the key. Lena rests a hand on the wall, not on the tray. ‘I'll stay a while,’ she says. Huw smiles. ‘And I'll think before I say I saw something I only heard.’"
       "The stone holds the card beside the key on the tray."
       :after #("wait-note") :reveal #(#(stone card))
       :pattern "hold the waiting note with ?thing")

      (Beat "detail-noise" "discuss-noise" huw.id
       "Huw makes the little buckle sound again with his hand. ‘That's what caught my ear,’ he says. ‘I was already thinking about my missing key, so I made the sound fit my thought.’ He gives a short laugh. ‘I can still be right about the key, but that click doesn't tell me I am.’"
       "Huw explained why the sound had led him wrong."
       :after #("hear-ring") :pattern "discuss the click with ?thing")

      (Beat "detail-hook" "discuss-hook" lena.id
       "‘The workshop has a hook for the bench key,’ Lena says. ‘I remember seeing a plain oval key there, but I can't see a name on this one to prove it is the same key.’ She points toward the bookbindery, then lowers her hand. ‘A place for a key isn't a mark on the key itself.’"
       "Lena distinguished the hook from proof of identity."
       :after #("lena-claim") :pattern "ask ?thing about the hook")

      (Beat "detail-loss" "discuss-loss" huw.id
       "Huw describes looking through his pockets for the missing key. ‘I remember its shape better than the last place I had it,’ he says. ‘I wish I could tell you more.’ He presses a finger to his pocket and thinks for a moment. ‘I won't call a guess a sighting just because I want the search to be over.’"
       "Huw remembered the missing key's shape but not its last place."
       :after #("huw-claim") :pattern "ask ?thing about the missing key")

      (Beat "detail-face" "discuss-face" lena.id
       "Lena holds her fingers apart to show the size she remembers. ‘The bench key is light enough to hold like this,’ she says. ‘But size isn't a name either.’ She looks at Huw. ‘If you remember something different about yours, tell me. I don't mind changing my mind.’ Huw says he will keep thinking."
       "Lena left room for a better detail to identify it."
       :after #("compare-key") :pattern "ask ?thing about the plain face")

      (Beat "detail-card" "discuss-card" huw.id
       "‘That card was in my hand when we stopped,’ Huw says. ‘I gave it to you so we could see the key against it.’ He smiles at the thought. ‘I was so ready to pick the key up that I nearly let the card blow away instead. It turned out to be useful after all.’"
       "Huw recalled offering his card for the comparison."
       :after #("lay-card") :pattern "ask ?thing about the card")

      (Beat "detail-time" "discuss-time" lena.id
       "Lena says she has time to wait outside for a while if they need her to. ‘The hook is useful too, but it is inside, so anyone looking from here would need to know where the key went.’ Huw agrees that a few written words could help. Neither of them says that waiting alone will identify the key."
       "Lena explained the time and sight needed for the two plans."
       :after #("make-plans") :pattern "ask ?thing about the time"))

    :rooms [street.id bindery.id]
    :closed [bindery.id]
    :cast {lena.id street.id huw.id street.id}
    :props {key.id patch patch street.id card huw.id tray street.id
            hook bindery.id stone patch}
    :local
      {patch (Entity "feature" "the paving patch" #("patch")
               "A clear patch of paving outside the bookbindery.")
       card (Entity "item" "Huw's card" #("card")
              "A small card with a pale side.")
       tray (Entity "feature" "the outside tray" #("tray")
              "A small wooden tray beside the wall.")
       hook (Entity "feature" "the workshop hook" #("hook")
              "A hook inside the bookbindery.")
       stone (Entity "item" "the small stone" #("stone")
               "A small, flat stone.")}
    :details
      {key.id "A light steel key, cream in color, with a plain oval shape and no tag."
       bindery.id "The bookbindery has a blue trim and a wide window. The workshop is inside."
       street.id "Paving curves past the bookbindery on Hazel Crescent. Soft light falls across the wall."}
    :aliases {lena.id #("lena") huw.id #("huw") key.id #("key")}
    :fixtures [key.id patch card tray hook stone]
    :open-holders {patch "on" tray "on" hook "on" card "on"}
    :answers
      {"where is the key" key-place
       "where is the card" card-place
       "what do they know about the key" claim-state
       "what happened to the sound" sound-state
       "what is the plan" plan-state
       "what is written on the card" card-words}
    :village v))

(setv common
  #("ask huw to wait"
    "where is the key"
    "hear the claim from huw"
    "hear the other claim from lena"
    "where is the card"
    "lay the card beside the key with huw"
    "where is the card"
    "compare the key with lena"
    "test the sound with huw"
    "weigh the plans with lena"))

(setv hook-route
  #("choose the hook with lena"
    "where is the key"
    "ask lena to use the hook"
    "where is the key"
    "check the hook account with huw"
    "leave the hook note with huw"))

(setv wait-route
  #("choose to wait outside with lena"
    "where is the key"
    "ask lena to use the tray"
    "where is the key"
    "write the waiting note with huw"
    "hold the waiting note with lena"))

(setv walkthroughs
  {"hook-end" (+ common hook-route)
   "wait-end" (+ common wait-route)})

(setv extra
  #("discuss the click with huw"
    "ask lena about the hook"
    "ask huw about the missing key"
    "ask lena about the plain face"
    "ask huw about the card"
    "ask lena about the time"
    "what do they know about the key"
    "what happened to the sound"
    "what is the plan"))

(setv optional-walkthroughs
  {"hook-end" (+ common extra hook-route)
   "wait-end" (+ common extra wait-route)})
