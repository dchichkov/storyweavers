"A quiet ring and two ways to call attention."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "enzo-lane-key-ring")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      home (v.fact "eastgate-23-market-walk")
      shed (v.fact "market-repair-shed")
      road (v.fact "market-walk")
      mat "quiet-ring-mat"
      card "quiet-ring-card"
      tray "quiet-ring-tray")

(assert (= (ring.one "owner") enzo.id))
(assert (ring.allowed? "lend" enzo.id))
(assert (= (ring.attribute "sound") "none"))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (in enzo.id (ciro.targets "parent"))))
(assert (in "east-avenue" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("enzo-lane-key-ring" "enzo-lane" "ciro-lane"
                     "eastgate-23-market-walk" "market-repair-shed" "market-walk"))

(defn ring-place [w]
  (at-item w ring.id))

(defn cue-choice [w]
  (cond
    (in "choose-sight" w.story) "You chose the yellow card as the cue."
    (in "choose-sound" w.story) "You chose the taps on the tray as the cue."
    True "You haven't chosen between the card and the taps."))

(defn cue-result [w]
  (cond
    (in "see-card" w.story) "Ciro saw the ring on the yellow card."
    (in "hear-tray" w.story) "Ciro heard Enzo tap the tray."
    (in "choose-sight" w.story) "The card was chosen, but Ciro hasn't checked the cue yet."
    (in "choose-sound" w.story) "The taps were chosen, but Ciro hasn't checked the cue yet."
    (in "fall" w.story) "Ciro missed the expected taps; the new cue hasn't been tested."
    True "Ciro is waiting for the familiar taps."))

(defn fall-result [w]
  (if (in "fall" w.story)
    "Enzo thought Ciro had heard him. The ring slipped onto the mat; Ciro hadn't heard the taps."
    "Enzo and Ciro haven't tried the handoff yet."))

(setv story-type
 (connected-story "The Taps That Didn't Come" road.id
  "Enzo holds out his left hand, then stops. Ciro is watching the paving instead of reaching for him. ‘I didn't hear it,’ Ciro says. A gray mat, a yellow card and a small metal tray lie beside them on Market Walk. Enzo wants to pass his key ring to Ciro. They ask you to help choose a cue they can both notice."
  "Find out what went wrong, then choose and test a cue for the key ring."
  {"sight-end" #("card-handoff" "Ciro has Enzo's ring; the yellow card remains beside the mat.")
   "sound-end" #("tap-handoff" "Enzo has his ring back; the metal tray remains beside the mat.")}
  #((Beat "ask-enzo" "ask-enzo" enzo.id
     "Enzo opens his hand just enough to show the small gray ring. ‘It's mine. I want Ciro to hold it for a moment while I fix my cuff.’ His bright voice drops. ‘I usually tap the tray twice before I offer it. Today I thought he was ready, but he didn't put out his hand.’"
     "Enzo wants Ciro to hold his ring." :pattern "ask ?thing about the ring")
    (Beat "ask-ciro" "ask-ciro" ciro.id
     "Ciro gives a quick smile. ‘The taps tell me to look up. I was watching a line in the paving and didn't hear them this time.’ He points to the tray. ‘I can hold the ring if Dad asks. I don't want him to think my hand is there when it isn't.’"
     "Ciro explains the cue he expected." :after #("ask-enzo") :pattern "ask ?thing about the taps")
    (Beat "fall" "fall" enzo.id
     "Enzo makes a small movement with his free hand and thinks Ciro has heard the taps. He opens his other hand too soon. The ring slips past Ciro's sleeve and lands on the gray mat without the sound they expected. Ciro looks up at Enzo's sharp breath. ‘Oh. You hadn't heard,’ Enzo says."
     "Enzo was mistaken about Ciro's attention; the ring fell." :after #("ask-ciro")
     :reveal #(#(ring.id mat)) :pattern "try the handoff with ?thing")
    (Beat "notice" "notice" ciro.id
     "Ciro bends toward the mat, then stops. ‘It's there, but it almost matches.’ He points rather than reaching. The ring is a small, dull steel oval, plain on both sides; the mat is gray too. Enzo looks where Ciro points. ‘I was waiting for your hand. You were waiting for a sound.’"
     "Ciro spots the ring against the gray mat." :after #("fall")
     :pattern "find the ring with ?thing")
    (Beat "compare" "compare" enzo.id
     "Enzo lays his finger beside the yellow card, then taps the empty tray. ‘We could make the ring easy to see, or I could make the taps clear before Ciro takes it.’ Ciro nods. ‘Let our visitor choose. Then let's actually try it, not just say it would work.’ The ring remains on the mat."
     "Enzo offers a sight cue and a sound cue." :after #("notice")
     :pattern "compare the cues with ?thing")

    (Beat "choose-sight" "choose-sight" ciro.id
     "You choose the yellow card. Ciro holds it still against the paving with one finger. ‘That yellow is much easier to see than the mat,’ he says. Enzo agrees to place his ring on it, then take the ring back and offer it to Ciro. For now the ring is still on the gray mat."
     "The card is chosen; the ring has not moved." :after #("compare")
     :group "cue-choice" :pattern "choose the bright card with ?thing")
    (Beat "place-card" "place-card" enzo.id
     "Enzo picks up his ring from the mat and sets it flat on the yellow card. The dull gray oval stands out against the bright surface. ‘There,’ he says, drawing his hand away. A breeze lifts one corner of the card, and Ciro steadies it again. Neither of them has taken the ring from the card yet."
     "Enzo placed the ring on the card." :after #("choose-sight")
     :reveal #(#(ring.id card)) :pattern "set the ring on the card with ?thing")
    (Beat "see-card" "see-card" ciro.id
     "Ciro turns his face away while Enzo points to the card. At Enzo's word he looks back. ‘Gray ring, yellow card. I can see it,’ he says. He points to the oval without touching it. Enzo smiles. ‘Good. I'll pick it up before I offer it; the card tells you where to look.’"
     "Ciro saw the ring on the card." :after #("place-card")
     :pattern "check the bright cue with ?thing")
    (Beat "lift-card" "lift-card" enzo.id
     "Enzo lifts the ring from the card and holds it in his left hand. Ciro looks at the empty yellow patch, then at Enzo's hand. ‘I saw you pick it up,’ he says. Enzo straightens his cuff with his free hand and turns toward him. The card stays beside the mat."
     "Enzo picked the ring up from the card." :after #("see-card")
     :reveal #(#(ring.id enzo.id)) :pattern "lift the ring from the card with ?thing")
    (Beat "sight-end" "sight-end" enzo.id
     "Enzo opens his hand where Ciro can see it. ‘Will you hold this now?’ Ciro says yes and takes the ring from him. Enzo pulls his cuff straight while Ciro closes his fingers around the small oval. ‘The yellow helped me find it,’ Ciro says. The empty card is still on the paving."
     "Enzo handed the ring to Ciro." :after #("lift-card")
     :reveal #(#(ring.id ciro.id)) :pattern "offer the ring by sight with ?thing")

    (Beat "choose-sound" "choose-sound" ciro.id
     "You choose the taps. Ciro draws the metal tray closer to the edge of the mat. Enzo agrees that Ciro may put the ring on the tray, pick it up after the taps, and pass it back to him. ‘Two clear taps,’ Ciro says. The ring is still on the mat while they agree."
     "The taps are chosen; the ring has not moved." :after #("compare")
     :group "cue-choice" :pattern "choose the tray taps with ?thing")
    (Beat "place-tray" "place-tray" ciro.id
     "With Enzo's agreement, Ciro picks the ring up from the gray mat and sets it in the metal tray. It lies still at one side. Enzo puts a finger on the opposite edge of the tray. ‘I'll tap here, not shake the ring,’ he says. Ciro turns his head toward the street to wait."
     "Ciro placed the ring in the tray." :after #("choose-sound")
     :reveal #(#(ring.id tray)) :pattern "set the ring in the tray with ?thing")
    (Beat "hear-tray" "hear-tray" enzo.id
     "Enzo taps the empty side of the tray twice: tap, tap. Ciro turns back at once. ‘That time I heard it,’ he says. Enzo keeps his finger away from the ring, which is still in the tray. The two taps came from the tray, not from the quiet ring in his hand."
     "Ciro heard Enzo tap the tray." :after #("place-tray")
     :pattern "sound the tray with ?thing")
    (Beat "lift-tray" "lift-tray" ciro.id
     "Ciro reaches into the tray and lifts the ring. He holds it up for Enzo to see. ‘I heard you, and now I've got it.’ Enzo offers his open hand but doesn't take it yet. The empty tray rests beside the mat, with a little patch of sunlight along its rim."
     "Ciro lifted the ring from the tray." :after #("hear-tray")
     :reveal #(#(ring.id ciro.id)) :pattern "lift the ring from the tray with ?thing")
    (Beat "sound-end" "sound-end" ciro.id
     "Ciro places the ring in Enzo's open hand. Enzo closes his fingers over it, then gives the empty tray one more light tap. ‘I like hearing where to look,’ Ciro says. Enzo grins and straightens his cuff. The tray stays on the paving; the ring is back in its owner's hand."
     "Ciro handed the ring back to Enzo." :after #("lift-tray")
     :reveal #(#(ring.id enzo.id)) :pattern "return the ring after taps with ?thing")

    (Beat "ask-mistake" "ask-mistake" enzo.id
     "Enzo rubs his thumb across his cuff. ‘I thought my little movement meant the same as the taps. It didn't make the sound Ciro was waiting for.’ He laughs softly at himself. ‘I opened my hand before I checked.’ He is talking about the first attempt, not claiming to know what Ciro will hear next."
     "Enzo describes his mistaken first attempt." :after #("fall")
     :pattern "ask ?thing about the first attempt")
    (Beat "ask-preference" "ask-preference" ciro.id
     "Ciro points first to the card and then to the tray. ‘The card makes a quiet thing easier to find. The tray makes a sound even if the ring itself is quiet.’ He smiles at Enzo. ‘They're different ideas. I want to try the one our visitor picks, rather than guess which one I'll notice.’"
     "Ciro explains the two ideas." :after #("compare")
     :pattern "ask ?thing how the cues differ"))
  :rooms [road.id "east-avenue" home.id shed.id]
  :closed [home.id shed.id]
  :cast {enzo.id road.id ciro.id road.id}
  :props {ring.id enzo.id mat road.id card road.id tray road.id}
  :local {mat (Entity "feature" "the gray mat" #("mat")
                "A small gray mat lies on the paving.")
          card (Entity "feature" "the yellow card" #("card")
                 "A bright yellow card lies beside the mat.")
          tray (Entity "feature" "the metal tray" #("tray")
                 "A small metal tray lies beside the mat.")}
  :fixtures [ring.id mat card tray]
  :open-holders {mat "on" card "on" tray "in"}
  :aliases {enzo.id #("enzo") ciro.id #("ciro") ring.id #("ring" "key ring")}
  :answers {"where is enzos key ring" ring-place
            "which cue did i choose" cue-choice
            "what did ciro notice" cue-result
            "what happened on the first attempt" fall-result}
  :village v))

(setv common #("ask enzo about the ring"
               "ask ciro about the taps"
               "try the handoff with enzo"
               "find the ring with ciro"
               "compare the cues with enzo")
      sight #("choose the bright card with ciro"
              "set the ring on the card with enzo"
              "check the bright cue with ciro"
              "lift the ring from the card with enzo"
              "offer the ring by sight with enzo")
      sound #("choose the tray taps with ciro"
              "set the ring in the tray with ciro"
              "sound the tray with enzo"
              "lift the ring from the tray with ciro"
              "return the ring after taps with ciro")
      walkthroughs {"sight-end" (+ common sight)
                    "sound-end" (+ common sound)}
      optional-walkthroughs
      {"sight-end" (+ common #("ask enzo about the first attempt"
                              "ask ciro how the cues differ") sight)
       "sound-end" (+ common #("ask enzo about the first attempt"
                              "ask ciro how the cues differ") sound)})
