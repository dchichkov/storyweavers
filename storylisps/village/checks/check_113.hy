"The Turn You Hear, a Hazelcross delivery game with a choice of signals."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      aki (village.fact "aki-kish")
      hana (village.fact "hana-kish")
      kish-home (village.one aki.id "home")
      satchel (village.fact "aki-kish-satchel")
      hat (village.fact "aki-kish-rain-hat")
      pencil (village.fact "aki-kish-pencil")
      rope (village.fact "hana-kish-jump-rope")
      gloves (village.fact "hana-kish-gloves")
      bottle (village.fact "hana-kish-water-bottle")
      cloth (village.fact "hana-kish-cloth-bag")
      lune (village.fact "hazelcross-lune")
      brush (village.fact "hazelcross-lune-brush")
      mat (village.fact "hazelcross-27-cross-piece-doormat")
      deniz (village.one lune.id "owner")
      lowe-home (village.one deniz.id "home")
      oded (village.one deniz.id "child")
      paddock (village.one kish-home.id "street")
      cross (village.one lowe-home.id "street")
      doorway "lowe-inner-box"
      rug "lowe-back-rug"
      turn "lowe-path-turn"
      stool "lowe-signal-stool"
      low-marker "lowe-turn-ledge"
      arrow "aki-arrow-sheet"
      parcel "oded-practice-parcel")

(assert (in hana.id (aki.targets "sibling")))
(assert (= lowe-home.id (lune.one "home") (oded.one "home")))
(assert (= lune.id (brush.one "used-with")))
(assert (= (village.initial-placement mat.id) #(lowe-home.id "floor")))
(assert (not (mat.allowed? "shift" aki.id)))
(assert (in cross.id (paddock.targets "joins")))
(for [[thing owner home slot] [[satchel aki kish-home "hook"] [hat aki kish-home "hook"] [pencil aki kish-home "desk"]
                               [rope hana kish-home "hook"] [gloves hana kish-home "hook"] [bottle hana kish-home "shelf"]
                               [cloth hana kish-home "hook"] [brush deniz lowe-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn game-answer [world]
  (cond
    (in "deliver-by-voice" world.story)
      "Hana called the turns and Oded followed them with the practice parcel. He handed it over at the stool."
    (= (.get world.positions parcel) low-marker)
      "Oded chose and displayed the arrow. Hana read it and found the low delivery ledge without a call."
    True "Oded is trying out spoken and drawn signals."))

(setv TurnYouHear
  (connected-story
    "The Turn You Hear" kish-home.id
    "You are Aki Kish. Hana said you'd help Oded play at delivering things. The last time he tried, you called 'turn' while he was still looking at the wrong corner. He says the parcel was already somewhere else by then. Everybody is meeting again at 27 Cross Piece, and light rain is starting."
    "Find a signal that helps Oded or Hana find the turn. Play a round and see who gets to decide where the parcel goes."
    {"deliver-by-voice" #("the-turn-called-out" "Oded hears Hana say 'now' halfway through a breath. He waits for the whole word this time before bringing the parcel round.")
     "deliver-by-arrow" #("the-turn-shown" "Hana puts the parcel down without looking over her shoulder. Oded turns the arrow back before she can ask how he did it.")}
    #((Beat "packed-a-signal" "get-pencil-ready" satchel.id
         "You put your pencil in the front of your satchel with a folded scrap of paper. Your rain hat comes off the hook next. The brim keeps drops off the paper, but you have to tip your chin up to see something held high."
         "Aki brought their satchel, pencil and hat for making a visible cue."
         :reveal #(#(satchel.id "pack") #(hat.id "pack") #(pencil.id "pack") #(arrow "pack"))
         :pattern "get the signals ready with ?thing")
      (Beat "saw-hana-kit" "ask-for-kit" hana.id
         "Hana brings her cloth bag with her gloves and bottle inside, and her rope coiled over the handle. She pulls one glove on and tries tapping the side of the bag. “You can hear that from here? I'll use my voice if that's the signal. We could use the rope to show your feet where to start.”"
         "Hana brought her own rope, gloves, bag and water. She can call while Aki draws the signs."
         :after #("packed-a-signal")
         :reveal #(#(cloth.id hana.id) #(rope.id cloth.id) #(gloves.id hana.id) #(bottle.id cloth.id) #(hana.id cross.id))
         :pattern "ask ?thing what she brought")
      (Beat "let-cat-settle" "ask-about-doorway" deniz.id
         "Deniz wipes their shoes at the mat and reaches in for Lune's brush. Lune has its eyes on the moving bag. “Play out here and leave the door shut while I brush it,” they say. “The mat stays so people can still wipe their feet.” They show you the dry bit beside the path, a few paces from the door."
         "Deniz kept Lune inside and showed where there was space to play without blocking the mat."
         :after #("saw-hana-kit") :reveal #(#(brush.id deniz.id) #(lune.id rug))
         :pattern "ask ?thing how to leave the doorway clear")
      (Beat "tested-two-signals" "find-the-turn" oded.id
         "Hana lays the folded rope next to the starting stone. Oded holds an empty parcel under his elbow. You say 'turn' before he reaches the stone. He turns there and bumps the parcel on his hip. You draw an arrow instead and hold it up. He looks right past it. When you lower it below your hat brim, he stops and points in the same direction."
         "The spoken cue needs to come at the stone. A drawn cue works low enough for the player to look at it."
         :after #("let-cat-settle") :carry #(arrow pencil.id)
         :reveal #(#(rope.id turn) #(parcel oded.id)) :pattern "test both kinds of signal with ?thing")
      (Beat "chose-game" "check-who-calls" hana.id
         "Hana sets down her bag and has some water. “If I call at the stone, Oded can carry the parcel straight to me. If he wants to choose the turn, give him the paper and I can be the one to carry it.” Oded says he wants to walk in either game. He also wants to see what it feels like to make somebody turn without saying anything."
         "Either Hana gives the cue while Oded carries, or Oded makes the cue while Hana carries."
         :after #("tested-two-signals")
         :reveal #(#(cloth.id stool)) :pattern "ask ?thing how to switch jobs")

      (Beat "voice-setup" "choose-call" hana.id
         "You ask Hana to call. Oded takes two steps back. As his shoe comes up alongside the rope, Hana tries the word once and lets him stop on the same stone. You take the paper out of the way and slip it into your satchel. Oded nods before the second go."
         "Hana will call at the starting stone. Aki put the test arrow away."
         :after #("chose-game") :group "kind-of-signal"
         :reveal #(#(arrow satchel.id)) :pattern "ask ?thing to call the turn")
      (Beat "deliver-by-voice" "follow-call" stool
         "This time Hana says 'now' as Oded's foot comes down. He follows her voice around past the rope to the stool and hands the parcel over. When you ask him to show the way again, he does it in two strides. Hana passes the parcel back so he can try being the person who says when."
         "Oded followed Hana's timed call and made the delivery. Hana gave the parcel back for another turn."
         :after #("voice-setup")
         :reveal #(#(parcel oded.id) #(brush.id lowe-home.id) #(lune.id doorway))
         :pattern "finish the called turn at ?thing")

      (Beat "arrow-setup" "choose-arrow" oded.id
         "You give Oded the paper and pencil. He flips the sheet and draws one arrow pointing toward the low ledge. Hana gives him her bottle to hold the paper down at the turn. She takes the empty parcel and walks back to the starting stone. “I'll look low,” she says."
         "Oded chose the destination and fixed the arrow at eye level. Hana has the practice parcel."
         :after #("chose-game") :group "kind-of-signal" :carry #(arrow)
         :reveal #(#(arrow turn) #(bottle.id turn) #(pencil.id oded.id) #(parcel hana.id))
         :pattern "ask ?thing to make the arrow")
      (Beat "deliver-by-arrow" "follow-arrow" low-marker
         "Hana reaches the rope and looks down at Oded's arrow. She turns the way it points and sets the parcel on the ledge. Oded holds his words until her hand is off the box, then tells you he drew the arrow all by himself. Through the glass, Lune is still lying where Deniz finished brushing it."
         "Hana followed Oded's visual signal and left the parcel on the low ledge."
         :after #("arrow-setup") :reveal #(#(parcel low-marker) #(brush.id lowe-home.id))
         :pattern "finish the arrow turn at ?thing"))
    :rooms [kish-home.id paddock.id cross.id lowe-home.id]
    :cast {hana.id kish-home.id deniz.id cross.id oded.id cross.id}
    :props {satchel.id None hat.id None pencil.id None rope.id None gloves.id None bottle.id None cloth.id None
            lune.id doorway brush.id None mat.id None doorway lowe-home.id rug lowe-home.id
            turn cross.id stool cross.id low-marker cross.id arrow None parcel None}
    :local {doorway (Entity "feature" "Lune's box" #("box") "A place to lie down inside the closed door.")
            rug (Entity "feature" "the brushing rug" #("rug") "Where Deniz can brush Lune inside.")
            turn (Entity "feature" "the turning stone" #("stone") "A clear edge beside the start of the route.")
            stool (Entity "feature" "the delivery stool" #("stool") "A place to hand over the empty parcel beside the path.")
            low-marker (Entity "feature" "the low delivery ledge" #("ledge") "The place Oded can point to while keeping the mat clear.")
            arrow (Entity "item" "the arrow paper" #("arrow") "A direction a player can see at the turning stone.")
            parcel (Entity "item" "the empty parcel" #("parcel") "A light box with which to practice a delivery.")}
    :aliases {deniz.id #("deniz") hana.id #("hana") oded.id #("oded")}
    :fixtures [satchel.id hat.id pencil.id rope.id gloves.id bottle.id cloth.id brush.id mat.id parcel]
    :closed [lowe-home.id]
    :open-holders {satchel.id "in" cloth.id "in" turn "on" stool "on" low-marker "on" doorway "in" rug "on"}
    :answers {"which signal worked" game-answer
              "where is the arrow" (fn [world] (at-item world arrow))
              "where is the parcel" (fn [world] (at-item world parcel))
              "where is the water bottle" (fn [world] (at-item world bottle.id))
              "where is lune" (fn [world] (at-item world lune.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TurnYouHear
    {"deliver-by-voice" [["Which signal worked?" "Hana called the turns"]
                         ["Where is the arrow?" "in Aki's satchel"]
                         ["Where is the parcel?" "Oded Lowe has"]
                         ["Where is the water bottle?" "in Hana's cloth bag"]
                         ["Where is Lune?" "in Lune's box"]]
     "deliver-by-arrow" [["Which signal worked?" "Oded chose and displayed the arrow"]
                         ["Where is the arrow?" "on the turning stone"]
                         ["Where is the parcel?" "on the low delivery ledge"]
                         ["Where is the water bottle?" "on the turning stone"]
                         ["Where is Lune?" "on the brushing rug"]]}))
