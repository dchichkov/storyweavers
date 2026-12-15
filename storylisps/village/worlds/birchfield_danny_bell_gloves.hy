"Two ways to call Lee across Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "danny-bell-gloves")
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      road (v.fact "kite-rise")
      street-access (street.attribute "access")
      lee-pronouns (get lee.fields "pronouns")
      tray "bell-cue-tray"
      stone "bell-cue-stone"
      tin "bell-cue-tin"
      card "bell-cue-card"
      pebble "bell-cue-pebble")

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") danny.id)))
(assert (gloves.allowed? "shift" danny.id))
(assert (and (= lee-pronouns "they") (= (get danny.fields "pronouns") "he")))
(assert (and (= street-access "open") (= (get home.fields "access") "family")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("danny-bell-gloves" "danny-bell" "lee-bell"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn tin-place [w]
  (at-item w tin))

(defn card-place [w]
  (at-item w card))

(defn pebble-place [w]
  (at-item w pebble))

(defn cue-choice [w]
  (cond
    (in "sound-plan" w.story) "Lee chose the ringing cue. The choice alone did not move the tin."
    (in "sight-plan" w.story) "Lee chose the red card. The choice alone did not move the card."
    (in "compare-cues" w.story) "Lee has considered both cues but has not chosen one yet."
    True "Lee has not chosen a new cue yet."))

(defn missed-tap [w]
  (cond
    (in "bare-rim" w.story)
      "Earlier, Lee missed Danny's soft tap. Close up, you found that a bare finger could make the tin ring; Danny changed his mind about simply calling louder."
    (in "soft-test" w.story)
      "Earlier, Lee missed Danny's tap. The wool made another soft sound against the tin, but you have not tried the bare rim yet."
    (in "notice-tap" w.story)
      "Lee missed Danny's tap and stepped away. Danny thought they had stopped listening."
    True "Danny has just tapped the tin, but Lee has not yet answered."))

(defn signal-state [w]
  (cond
    (in "ring-rim" w.story) "You rang the tin on the stone, and Lee heard it from their place."
    (in "show-card" w.story) "You showed Lee the red card on the stone, and they saw it from their place."
    (in "sound-place" w.story) "The tin is on the stone; you have not tried the ringing cue from there yet."
    (in "sight-place" w.story) "The red card is on the stone; Lee has not tested the view from their place yet."
    True "No new cue has been tested from Lee's place yet."))

(setv story-type
 (connected-story
  "Danny and the Quiet Tin"
  street.id
  "Tap. Danny Bell's hand comes down on a small tin, but Lee keeps walking. A boot scrapes the paving; Lee turns, surprised. Danny has just brought his gray wool gloves from home and put them on. On a cloth-lined tray nearby lie the tin and a red card. A flat stone stands beside the path. Danny wants warm hands; Lee wants to know when to come back."
  "Find out why Lee missed the tap, then make a cue Lee can use."
  {"sound-end" #("ringing-tin" "The tin stays on the stone. Danny keeps his gloves, and Lee has a ring to listen for.")
   "sight-end" #("red-card" "The card stays on the stone. Danny keeps his gloves, and Lee has a red cue to watch for.")}
  #(
   (Beat "notice-tap" "notice-tap" lee.id
    "Lee stops at the edge of the path and looks back. ‘Was that it? I heard your boots, not the tin.’ Danny's quick smile goes away. He had thought Lee was no longer listening. Lee points at the wool on his hands. ‘I was waiting for the little ring. That was more like a tap.’ Danny taps his fingertips together and listens."
    "Lee missed the soft tap; Danny thought they had stopped listening."
    :pattern "notice the missed tap with ?thing")

   (Beat "glove-story" "glove-story" danny.id
    "Danny holds up his gray hands. ‘These are mine. I brought them from the hook at home because my hands were cold.’ The wool is plain, with a round edge at each fingertip. He rubs his palms together. ‘I'd rather not leave them off. But I can set them here for a moment if that helps us find the sound.’"
    "Danny wants his own wool gloves for warmth."
    :after #("notice-tap") :pattern "ask ?thing about the gloves")

   (Beat "set-gloves" "set-gloves" danny.id
    "Danny pulls off both gloves and sets the pair on the tray beside the tin. The gray wool makes no sound on the cloth. He tucks his bare hands under his arms and gives you a quick smile. ‘There. I can wait a moment.’ Lee comes close enough to see the edge of the tin without standing in front of Danny."
    "Danny set his gloves on the tray."
    :after #("glove-story")
    :reveal #(#(gloves.id tray))
    :pattern "settle the gloves with ?thing")

   (Beat "soft-test" "soft-test" lee.id
    "Lee asks Danny to press a wool fingertip against the rim of the tin, then tap as he did before. He folds a fingertip of one glove over the edge while the pair stays on the tray. Tap. The cloth under the tin shifts a little, but there is no clear ring. Lee bends close. ‘I heard that because I was waiting right here.’"
    "The wool tap was soft close up."
    :after #("set-gloves") :pattern "test the soft tap with ?thing")

   (Beat "bare-rim" "bare-rim" lee.id
    "You touch the bare rim with one finger and flick it. A small, clear ring comes through the sound of footsteps. Lee's eyes open wider. ‘There it is! I thought the tin had gone quiet.’ Danny looks at the wool, then at the cloth under the tin. ‘And I thought I should just call louder. I was wrong; we can change what makes the sound.’"
    "A bare finger made the rim ring; Danny changed his mind."
    :after #("soft-test") :pattern "try the bare rim with ?thing")

   (Beat "warm-hands" "warm-hands" danny.id
    "Danny slips the gloves back on, working each finger into the soft wool. ‘Much better,’ he says, opening and closing his hands. He does not try to make the same bare-finger sound through them. Instead he points to you and the tin. ‘You could make it, if Lee wants a ring. Or we could find something they can see.’ Lee considers the red card."
    "Danny put his gloves back on and offered two possibilities."
    :after #("bare-rim")
    :reveal #(#(gloves.id danny.id))
    :pattern "warm the hands with ?thing")

   (Beat "compare-cues" "compare-cues" lee.id
    "Lee stands a few paces away and looks from the tin to the card. ‘I like the ring because I don't have to watch all the time. But if the card is where I can see it, red is quick.’ Danny points out the hard stone beside the path. You could set either thing there. Lee asks you to help with the one they choose."
    "Lee considered a ring and a visible red card."
    :after #("warm-hands") :pattern "compare the cues with ?thing")

   (Beat "sound-plan" "sound-plan" lee.id
    "‘The ring, please,’ Lee says. ‘I want to be able to look down while I walk.’ Danny nods and holds up his gloved hands. You offer to make the sound yourself. Lee points to the hard stone, away from the cloth lining. The tin is still on the tray; choosing a sound has not moved it. Danny waits for you to try."
    "Lee chose a ring; the tin remains on the tray."
    :after #("compare-cues") :group "cue-choice"
    :pattern "choose the ringing cue with ?thing")

   (Beat "sound-place" "sound-place" lee.id
    "You lift the small tin from the cloth-lined tray and set it on the flat stone. It gives a little clink against the hard surface. Lee takes a few steps back to their waiting place. Danny watches your bare hand and keeps his own wool gloves on. ‘Now the tin isn't resting in that soft cloth,’ he says. ‘Let's hear it from there.’"
    "You moved the tin from the tray to the stone."
    :after #("sound-plan")
    :reveal #(#(tin stone))
    :pattern "set the tin on stone with ?thing")

   (Beat "ring-rim" "ring-rim" tin
    "You flick the rim of the tin with a bare finger. The ring is small but clear on the hard stone. Lee turns at once and comes back, their boots quick on the paving. ‘That one reached me,’ they say. Danny's smile returns. He taps his wool fingers together, then lets you keep the place beside the tin. The tin stays where you set it."
    "Lee heard the tin ring from their waiting place."
    :after #("sound-place") :pattern "ring the rim of ?thing")

   (Beat "sound-end" "sound-end" lee.id
    "Lee walks back to their place once more, looking down at the paving. You ring the tin, and they turn toward you. Danny gives a small bow with both warm hands held out. ‘That's a much better sound than my tap.’ Lee laughs. ‘And I didn't have to keep looking back.’ The tin remains on the stone for the next call."
    "The ringing tin remains on the stone."
    :after #("ring-rim") :pattern "finish the ringing cue with ?thing")

   (Beat "sight-plan" "sight-plan" lee.id
    "‘The red card,’ Lee says. ‘I'll look back when I'm ready.’ Danny likes that he can see it too, even with his hands tucked into his gloves. You offer to set the card where Lee can see it from the path. Lee points to the flat stone. The card is still on the tray; nobody has moved it merely by choosing it."
    "Lee chose the card; it remains on the tray."
    :after #("compare-cues") :group "cue-choice"
    :pattern "choose the red cue with ?thing")

   (Beat "sight-place" "sight-place" lee.id
    "You lift the card from the tray and lay it red side up on the flat stone. The bright patch stands out against the gray. Lee walks to their waiting place while Danny keeps his gloved hands at his sides. A breeze touches the card's edge, but it stays flat. The tin remains on the soft tray, close enough to catch a little light."
    "You moved the red card from the tray to the stone."
    :after #("sight-plan")
    :reveal #(#(card stone))
    :pattern "set the card on stone with ?thing")

   (Beat "show-card" "show-card" card
    "You point to the red card without covering it. Lee looks back from their place and raises a hand. ‘I can see it from here. I have to turn, but I know where to look.’ Danny steps to one side so that he is not between Lee and the stone. The card stays red side up; no sound is needed for this try."
    "Lee saw the red card from their waiting place."
    :after #("sight-place") :pattern "show the red face of ?thing")

   (Beat "sight-end" "sight-end" lee.id
    "Lee walks a little way, turns, and spots the red card again. They come back with a hand raised. Danny answers with a wave of gray wool. ‘I can keep my hands warm and see it too,’ he says. Lee smiles. ‘I'll remember to look back.’ The card remains on the stone, while the tin rests on the cloth-lined tray."
    "The red card remains on the stone."
    :after #("show-card") :pattern "finish the red cue with ?thing")

   (Beat "clear-stone" "clear-stone" danny.id
    "A small pebble sits on the flat stone. Danny notices you looking at it and makes room. You lift it onto the edge of the tray, where it gives the tin a faint tick. ‘That would make either thing sit a little crooked,’ he says. Lee squints at the clear stone. ‘Now there's room for the whole card, not just a corner.’"
    "You moved the pebble from the stone to the tray."
    :after #("notice-tap")
    :reveal #(#(pebble tray))
    :pattern "clear the stone with ?thing")

   (Beat "lee-earlier" "lee-earlier" lee.id
    "Lee shows you where they were looking when Danny first tapped. ‘At my feet. There's a pale line in the paving, and I was trying to step along it.’ They set one boot beside the line. ‘I wasn't trying to get away. I was listening for a ring, and I didn't hear one.’ Danny gives them a little nod to say sorry."
    "Lee explained where they were looking during the missed tap."
    :after #("notice-tap") :pattern "ask ?thing about the pale line")

   (Beat "danny-warmth" "danny-warmth" danny.id
    "Danny bends his fingers. ‘Cold hands make me want to put them in my pockets,’ he says. ‘Then I'm not ready to do much at all.’ He is shy about saying it, but Lee waits without interrupting. ‘The wool helps. I don't need anyone else to wear my gloves; I just want to keep them near when I need them.’"
    "Danny explained why keeping his gloves near matters."
    :after #("glove-story") :pattern "ask ?thing about warm hands")

   (Beat "lee-distance" "lee-distance" lee.id
    "Lee walks to the waiting place and points back toward the tray and stone. ‘From here the edge of the tin looks tiny. The card is much easier to see.’ They turn one ear toward you. ‘A ring could reach me without my looking, though. I want to try the real thing, not guess from right beside it.’"
    "Lee described what distance changes for each cue."
    :after #("compare-cues") :pattern "ask ?thing about the waiting place")

   (Beat "danny-cloth" "danny-cloth" danny.id
    "Danny touches the cloth lining with a wool fingertip. ‘It's soft underneath as well as on my hand. That may have made the first tap harder to hear.’ He presses the cloth and releases it. ‘I didn't notice that part when I was busy watching Lee walk away.’ Lee looks at the tray, thinking, rather than reaching for the tin."
    "Danny noticed the soft cloth beneath the tin."
    :after #("soft-test") :pattern "ask ?thing about the cloth")

   (Beat "lee-card" "lee-card" lee.id
    "Lee holds a hand above the red card without touching it. ‘It's bright, but I have to be facing it. If I look the other way, it can't call me back by itself.’ They lower their hand and look at you. ‘That's all right if I remember to turn. A sound and a sight aren't quite the same kind of help.’"
    "Lee explained what seeing the card requires."
    :after #("notice-tap") :pattern "ask ?thing about seeing red")
  )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {danny.id street.id lee.id street.id}
  :props {gloves.id danny.id
          tray street.id stone street.id
          tin tray card tray pebble stone}
  :local {
    tray (Entity "feature" "cloth lined tray" #("tray")
          "A shallow tray with a soft cloth lining.")
    stone (Entity "feature" "flat stone" #("stone")
           "A flat, hard stone beside the public path.")
    tin (Entity "feature" "small tin" #("tin")
         "A small metal tin with a thin rim.")
    card (Entity "feature" "red card" #("card")
          "A card with a red face and a white back.")
    pebble (Entity "feature" "small pebble" #("pebble")
            "A small, rounded pebble.")
  }
  :fixtures [gloves.id tray stone tin card pebble]
  :open-holders {tray "on" stone "on"}
  :aliases {danny.id #("danny") lee.id #("lee") gloves.id #("gloves")}
  :answers {
    "where are dannys gloves" glove-place
    "where is the small tin" tin-place
    "where is the red card" card-place
    "where is the small pebble" pebble-place
    "what cue did lee choose" cue-choice
    "what happened to the first tap" missed-tap
    "what happened in the test" signal-state
  }
  :village v))

(setv common
 #("notice the missed tap with lee"
   "what happened to the first tap"
   "ask danny about the gloves"
   "where are dannys gloves"
   "settle the gloves with danny"
   "where are dannys gloves"
   "test the soft tap with lee"
   "try the bare rim with lee"
   "what happened to the first tap"
   "where are dannys gloves"
   "warm the hands with danny"
   "where are dannys gloves"
   "compare the cues with lee"
   "what cue did lee choose"))

(setv sound-steps
 #("choose the ringing cue with lee"
   "what cue did lee choose"
   "where is the small tin"
   "set the tin on stone with lee"
   "where is the small tin"
   "what happened in the test"
   "ring the rim of tin"
   "what happened in the test"))

(setv sight-steps
 #("choose the red cue with lee"
   "what cue did lee choose"
   "where is the red card"
   "set the card on stone with lee"
   "where is the red card"
   "what happened in the test"
   "show the red face of card"
   "what happened in the test"))

(setv walkthroughs
 {"sound-end" (+ common sound-steps #("finish the ringing cue with lee"))
  "sight-end" (+ common sight-steps #("finish the red cue with lee"))})

(setv optional-common
 #("where is the small pebble"
   "clear the stone with danny"
   "where is the small pebble"
   "ask lee about the pale line"
   "ask danny about warm hands"
   "ask danny about the cloth"
   "ask lee about seeing red"
   "ask lee about the waiting place"))

(setv optional-walkthroughs
 {"sound-end" (+ common optional-common sound-steps #("finish the ringing cue with lee"))
  "sight-end" (+ common optional-common sight-steps #("finish the red cue with lee"))})
