"Rosa's spoon changes hands after a round on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spoon (v.fact "hazelcross-rimmer-food-spoon")
      rosa (v.fact "rosa-dale")
      inez (v.fact "inez-vega")
      femi (v.fact "femi-blake")
      rimmer (v.fact "hazelcross-rimmer")
      home (v.fact "hazelcross-31-clock-lane")
      lane (v.fact "clock-lane"))

(assert (and (= (spoon.one "owner") rosa.id)
             (= (spoon.one "used-with") rimmer.id)
             (spoon.allowed? "lend" rosa.id)))
(assert (and (= (spoon.attribute "base") "wood")
             (= (spoon.attribute "trim") "gray")
             (= (spoon.attribute "loan") "ask")))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get rimmer.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)
             (= (lane.attribute "access") "open")))
(assert (and (= (get rimmer.fields "species") "fish")
             (= (rimmer.one "owner") rosa.id)
             (in inez.id (rosa.targets "neighbor"))
             (in femi.id (rosa.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("hazelcross-rimmer-food-spoon"
                     "rosa-dale"
                     "inez-vega"
                     "femi-blake"
                     "hazelcross-rimmer"
                     "hazelcross-31-clock-lane"
                     "clock-lane")
      left-tile "rimmer-round-left-tile"
      right-tile "rimmer-round-right-tile"
      marker "rimmer-round-red-marker"
      blocks "rimmer-round-wooden-blocks"
      tray "rimmer-round-tray"
      cloth "rimmer-round-cloth")

(defn marker-place [w]
  (at-item w marker))

(defn spoon-place [w]
  (at-item w spoon.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn listener [w]
  (cond
    (in "call-right" w.story)
      "You listened to Inez's call and answered. Inez can turn back now."
    (in "change-roles" w.story)
      "You are listening with your eyes turned away. Inez is making the calls."
    True
      "Inez is listening with her eyes turned away. Femi is making the calls."))

(defn call-history [w]
  (cond
    (in "call-right" w.story)
      "Inez made two taps. You called right, and Femi moved the marker right."
    (in "listen-again" w.story)
      "Inez made two taps for you. You have not called a side yet."
    (in "compare-sounds" w.story)
      "Inez heard a sound from the lane as well as Femi's taps. They tried the sounds again."
    (in "find-mistake" w.story)
      "Inez heard a sound from the lane and thought it was another tap."
    (in "follow-call" w.story)
      "Inez called right, and Femi moved the marker there. They have not compared the sounds yet."
    True
      "Inez called right. Femi has not moved the marker on that call yet."))

(defn loan-plan [w]
  (cond
    (in "visitor-end" w.story)
      (+ "Rosa lent the spoon to you. " (spoon-place w))
    (in "inez-end" w.story)
      (+ "Rosa lent the spoon to Inez. " (spoon-place w))
    (in "choose-visitor" w.story)
      "Rosa plans to lend the spoon to you, but has not handed it to you yet."
    (in "choose-inez" w.story)
      "Rosa plans to lend the spoon to Inez, but has not handed it to her yet."
    (in "offer-loan" w.story)
      "Rosa offered to lend the spoon to you or to Inez. No one has chosen yet."
    True
      "Rosa has not offered a loan for the end of the round yet."))

(setv story-type
  (connected-story
    "Two Taps and Rosa's Spoon"
    lane.id
    "‘Right!’ calls Inez. Femi's hand is already above the red marker, but a cart has just gone over the lane with a clack. Inez has turned away from the tiles for a listening game; she can hear the taps, not see Femi's hands. Rosa stands beside you with Rimmer's food spoon held close. The marker is on the left tile, and Femi looks ready to move it."
    "Find out what Inez heard, change places in the round, and help Rosa decide who will hold the spoon."
    {"visitor-end" #("spoon-with-visitor"
                     "The spoon is in your hand, and Rosa has both hands free for her pouch.")
     "inez-end" #("spoon-with-inez"
                  "Inez holds the spoon while Rosa has both hands free for her pouch.")}
    #(
      (Beat "halt-femi" "halt-femi" femi.id
        "You put up a hand. ‘Wait, Femi. Was that the call?’ His fingers stop above the marker. The last clack of the cart runs along the paving, and Inez keeps her face turned away. ‘She said right,’ Femi says, with a quick, uncertain smile. Rosa watches the red marker on the left tile. For the moment, it stays there."
        "Femi paused before moving the marker."
        :pattern "hold the round with ?thing")

      (Beat "follow-call" "follow-call" femi.id
        "You ask Femi to follow Inez's call. He slides the red marker from the left tile to the right, where it makes a small scrape. ‘Two taps means right,’ he says. Inez turns back and frowns. ‘I heard two, but one came from farther away.’ Femi's smile goes. He had taken her answer as proof that both sounds came from his blocks."
        "Femi moved the marker right on Inez's mistaken call."
        :after #("halt-femi")
        :reveal #(#(marker right-tile))
        :pattern "follow the call with ?thing")

      (Beat "find-mistake" "find-mistake" inez.id
        "Inez points toward the lane, not the blocks. ‘The first sound was close. The next went clack, and I thought Femi had tapped again.’ She had wanted to get the answer before the sound was gone. ‘I called too soon.’ Femi says he should have waited to hear what she meant. The red marker remains on the right tile."
        "Inez identified the sound she took for a tap."
        :after #("follow-call")
        :pattern "ask ?thing about the extra sound")

      (Beat "compare-sounds" "compare-sounds" femi.id
        "Femi taps his two wooden blocks once. The sound is short and dry. A cart passes farther down the lane, with a longer clatter from its wheels. ‘I thought the difference would be easy,’ he says. ‘I wasn't the one with my back turned.’ Inez asks for a little time after each sound before anyone moves the marker. Femi agrees."
        "Femi and Inez compared the tap with the sound from the lane."
        :after #("find-mistake")
        :pattern "compare the sounds with ?thing")

      (Beat "reset-marker" "reset-marker" femi.id
        "You point to the left tile, and Femi slides the marker back across the gap. ‘There,’ he says. ‘That's where it was before I followed the call.’ Inez watches the red edge come to rest. Rosa gives the tray a little space on the paving. Femi is ready to try again, but Inez has another idea for the round."
        "Femi returned the marker to the left tile."
        :after #("compare-sounds")
        :reveal #(#(marker left-tile))
        :pattern "restore the marker with ?thing")

      (Beat "change-roles" "change-roles" inez.id
        "‘My turn to make the sound,’ Inez says. She takes the blocks from Femi, and you agree to turn away from the tiles. Femi will move the marker only when you give an answer. Inez holds the blocks apart, waiting until the lane is quiet. ‘I won't tell you with my hands,’ she says. ‘You'll have to listen to me.’"
        "Inez became the caller and the visitor became the listener."
        :after #("reset-marker")
        :reveal #(#(blocks inez.id))
        :pattern "change the listening turn with ?thing")

      (Beat "listen-again" "listen-again" inez.id
        "With your eyes turned away, you hear a dry tap, a pause, and another dry tap. Inez does not speak over them. Somewhere behind the sound, a shoe scrapes the paving, but it is softer and does not have the same sharp edge. ‘Take your time,’ she says. Femi waits beside the marker instead of reaching for it."
        "Inez gave the visitor two taps to interpret."
        :after #("change-roles")
        :pattern "listen for the taps from ?thing")

      (Beat "call-right" "call-right" femi.id
        "‘Right,’ you tell Femi. He waits a moment, then slides the marker to the right tile. You turn back and see its red edge against the pale tile. ‘Two taps,’ Inez says, pleased. ‘You left room for the other sound.’ Femi lets out a breath. He had been ready to move at the first word, but this time he waited."
        "The visitor called right and Femi moved the marker right."
        :after #("listen-again")
        :reveal #(#(marker right-tile))
        :pattern "call right to ?thing")

      (Beat "offer-loan" "offer-loan" rosa.id
        "Rosa draws out Rimmer's small food spoon for a moment. Its brown wood has gray trim. ‘I brought it to show Inez the handle, not to tap with,’ she says. Her pouch has come loose, and she wants both hands to fasten it before going home. She offers to lend the spoon to you or to Inez while she does that."
        "Rosa offered a choice of holder for the spoon."
        :after #("call-right")
        :pattern "discuss the loose pouch with ?thing")

      (Beat "choose-visitor" "choose-visitor" rosa.id
        "You offer to hold the spoon. Rosa looks at the loose pouch and nods. ‘All right. I'll lend it to you while I fasten this.’ She keeps the spoon in her own hand for now; she wants to spread a clean cloth before she sets it down. Inez shifts the blocks apart so the tray has room beside them."
        "Rosa chose to lend the spoon to the visitor later."
        :after #("offer-loan")
        :group "spoon-holder"
        :pattern "offer to hold the spoon for ?thing")

      (Beat "spread-visitor" "spread-visitor" rosa.id
        "Rosa takes a clean cloth from her hand and spreads it on the tray. One corner curls up, so you smooth it flat with a fingertip. ‘That will do,’ she says. The spoon is still with her. Femi moves his elbow away from the tray and asks Inez to keep the blocks clear of the cloth."
        "Rosa spread the cloth on the tray."
        :after #("choose-visitor")
        :reveal #(#(cloth tray))
        :pattern "spread the cloth with ?thing")

      (Beat "set-visitor" "set-visitor" rosa.id
        "Rosa lays Rimmer's spoon on the cloth, its oval end toward the middle of the tray. The gray trim shows against the brown wood. ‘You can see it better there,’ she says. You have not taken it; Rosa has only set it down. Inez leans closer to see the handle she wanted to ask about."
        "Rosa placed the spoon on the cloth."
        :after #("spread-visitor")
        :reveal #(#(spoon.id cloth))
        :pattern "see the spoon on the cloth with ?thing")

      (Beat "ready-visitor" "ready-visitor" inez.id
        "Inez points near the handle without touching it. ‘The end is rounder than I thought. Thank you for showing me.’ She moves her hand away, leaving Rosa a clear space at the tray. You tell Rosa you are ready to hold the spoon when she offers it. Femi keeps the wooden blocks well away from the cloth."
        "The visitor made ready to receive Rosa's spoon."
        :after #("set-visitor")
        :pattern "make room at the tray with ?thing")

      (Beat "visitor-end" "visitor-end" rosa.id
        "Rosa picks the spoon up from the cloth and puts it into your waiting hand. The wood feels light, and the handle sits firmly in your fingers. ‘Just while I fasten this,’ she says. You hold it clear of the blocks as she draws the pouch together. Inez smiles at you across the tray; Femi looks at the marker for a moment, thinking."
        "Rosa lent the actual spoon to the visitor."
        :after #("ready-visitor")
        :reveal #(#(spoon.id "pack"))
        :pattern "receive the spoon from ?thing")

      (Beat "choose-inez" "choose-inez" inez.id
        "You suggest that Inez hold the spoon while Rosa fastens her pouch. ‘I can do that,’ Inez says. Rosa agrees, but keeps the spoon in her own hand for the moment. Inez puts the blocks down on the paving and clears a little space beside the tray. She is interested in the handle, and asks to see it first."
        "Rosa chose to lend the spoon to Inez later."
        :after #("offer-loan")
        :group "spoon-holder"
        :reveal #(#(blocks lane.id))
        :pattern "suggest the spoon goes to ?thing")

      (Beat "spread-inez" "spread-inez" rosa.id
        "Rosa spreads her clean cloth over the tray. Inez holds one corner until the curl settles, then takes her hand away. ‘I'd like a proper look before you pass it to me,’ she says. The spoon stays with Rosa for now. Femi lifts his foot clear of the tray and leaves the marker on its tile."
        "Rosa spread the cloth for Inez to see the spoon."
        :after #("choose-inez")
        :reveal #(#(cloth tray))
        :pattern "prepare the tray with ?thing")

      (Beat "set-inez" "set-inez" rosa.id
        "Rosa places the spoon on the cloth. Inez bends close, following the plain oval end with her eyes and then the gray trim by the handle. ‘I thought it might be metal,’ she says. ‘It's wood,’ Rosa answers, ‘and very light.’ Inez keeps her hands beside the tray. Rosa has not lent it to her yet."
        "Rosa placed the spoon on the cloth for Inez to see."
        :after #("spread-inez")
        :reveal #(#(spoon.id cloth))
        :pattern "show the spoon to inez with ?thing")

      (Beat "lift-inez" "lift-inez" rosa.id
        "Rosa lifts the spoon from the cloth again. Inez opens her hand and waits instead of reaching across the tray. ‘I was wrong about the metal,’ she says, with a soft laugh. ‘I'll keep the wood clear of the blocks.’ Rosa holds the spoon by its handle and turns toward her; the handover has not happened yet."
        "Rosa picked the spoon up from the cloth."
        :after #("set-inez")
        :reveal #(#(spoon.id rosa.id))
        :pattern "lift the spoon for inez with ?thing")

      (Beat "inez-end" "inez-end" rosa.id
        "Rosa places the spoon in Inez's open hand. Inez closes her fingers around the handle and holds it clear of the tray. ‘Lighter than the blocks,’ she says. With her hands free, Rosa draws the loose pouch together. Femi offers a quiet ‘There,’ and leaves the red marker on the right tile for the next round."
        "Rosa lent the actual spoon to Inez."
        :after #("lift-inez")
        :reveal #(#(spoon.id inez.id))
        :pattern "lend the spoon to inez with ?thing")

      (Beat "about-rimmer" "about-rimmer" rosa.id
        "‘Rimmer is my fish,’ Rosa says. ‘It has a long tail and takes flake food. I use this little spoon when I feed it.’ She smiles at the thought of it moving through the water at home. ‘Inez asked about the handle, so I brought the spoon out to show her. It isn't one of the blocks for the game.’"
        "Rosa explained why she brought Rimmer's food spoon."
        :pattern "ask ?thing about rimmer")

      (Beat "about-listening" "about-listening" inez.id
        "‘I like a sound I can wait for,’ Inez says. ‘If someone gives the answer too fast, I start trying to catch the word instead of hearing the taps.’ She gives Femi a quick smile. ‘I'm not finding fault with your voice. I want a little pause in which to decide what I heard.’"
        "Inez explained what she wants from a listening round."
        :pattern "ask ?thing about listening")

      (Beat "about-blocks" "about-blocks" femi.id
        "Femi says the wooden blocks make a dry sound when their flat sides meet. ‘I'm a carpenter, but I didn't make anything special for this game,’ he says. ‘Two bits of wood were enough to start.’ He grins. ‘I should have thought about the lane as well as the sound I could make myself.’"
        "Femi described the blocks and his first idea."
        :pattern "ask ?thing about the blocks")
      )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {rosa.id lane.id inez.id lane.id femi.id lane.id}
    :props {spoon.id rosa.id
            left-tile lane.id
            right-tile lane.id
            marker left-tile
            blocks lane.id
            tray lane.id
            cloth rosa.id}
    :local {left-tile (Entity "feature" "the left tile" #("left tile")
                        "A pale tile on the paving, to the left of its pair.")
            right-tile (Entity "feature" "the right tile" #("right tile")
                         "A pale tile on the paving, to the right of its pair.")
            marker (Entity "feature" "the red marker" #("marker")
                     "A small red marker for the listening round.")
            blocks (Entity "feature" "the wooden blocks" #("blocks")
                     "Two small pieces of wood with flat sides.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray beside the tiles.")
            cloth (Entity "feature" "the clean cloth" #("cloth")
                    "A clean cloth, large enough for the little spoon.")}
    :details {spoon.id "Rimmer's small food spoon is brown wood with gray trim and a plain oval end."
              rosa.id "Rosa Dale has a soft voice and a quick smile."
              inez.id "Inez Vega speaks softly and likes a little time to listen."
              femi.id "Femi Blake has a warm voice and a quick smile."
              lane.id "The paved lane has room beside the path for a small tray and two tiles."
              home.id "Rosa's home stands on Clock Lane."}
    :aliases {rosa.id #("rosa")
              inez.id #("inez")
              femi.id #("femi")
              spoon.id #("spoon" "food spoon")}
    :fixtures [spoon.id left-tile right-tile marker blocks tray cloth]
    :open-holders {left-tile "on" right-tile "on" tray "on" cloth "on"}
    :answers {"where is the marker" marker-place
              "where is the spoon" spoon-place
              "where is the cloth" cloth-place
              "who is listening" listener
              "what happened to the call" call-history
              "what is the loan plan" loan-plan}
    :village v))

(setv places #("where is the marker" "where is the spoon" "where is the cloth")
      common
      (+ #("hold the round with femi")
         places
         #("follow the call with femi")
         places
         #("ask inez about the extra sound"
           "compare the sounds with femi"
           "restore the marker with femi")
         places
         #("change the listening turn with inez")
         places
         #("listen for the taps from inez"
           "call right to femi")
         places
         #("discuss the loose pouch with rosa"))
      visitor-route
      (+ #("offer to hold the spoon for rosa")
         places
         #("spread the cloth with rosa")
         places
         #("see the spoon on the cloth with rosa")
         places
         #("make room at the tray with inez"
           "receive the spoon from rosa")
         places)
      inez-route
      (+ #("suggest the spoon goes to inez")
         places
         #("prepare the tray with rosa")
         places
         #("show the spoon to inez with rosa")
         places
         #("lift the spoon for inez with rosa")
         places
         #("lend the spoon to inez with rosa")
         places)
      walkthroughs
      {"visitor-end" (+ common visitor-route)
       "inez-end" (+ common inez-route)}
      optional-walkthroughs
      {"visitor-end"
        (+ #("hold the round with femi"
             "ask rosa dale about rimmer"
             "ask inez vega about listening"
             "ask femi blake about the blocks")
           places
           #("follow the call with femi")
           places
           #("ask inez about the extra sound"
             "what happened to the call"
             "compare the sounds with femi"
             "restore the marker with femi")
           places
           #("who is listening"
             "change the listening turn with inez")
           places
           #("who is listening"
             "listen for the taps from inez"
             "call right to femi")
           places
           #("discuss the loose pouch with rosa"
             "what is the loan plan")
           visitor-route)
       "inez-end"
        (+ #("hold the round with femi"
             "ask rosa about rimmer")
           places
           #("follow the call with femi")
           places
           #("ask inez about the extra sound"
             "compare the sounds with femi"
             "restore the marker with femi")
           places
           #("change the listening turn with inez")
           places
           #("ask inez about listening"
             "listen for the taps from inez"
             "call right to femi")
           places
           #("ask femi about the blocks"
             "discuss the loose pouch with rosa"
             "what is the loan plan")
           inez-route)})
