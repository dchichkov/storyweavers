"Ruth and the Card Cradle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ruth-lang-rain-hat")
      ruth (v.fact "ruth-lang")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-23-clock-lane")
      street (v.fact "clock-lane")
      road (v.fact "hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      crate "rain-cradle-crate"
      patch "rain-cradle-patch"
      cloth "rain-cradle-cloth"
      card "rain-cradle-card")

(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (hat.one "owner") ruth.id)
             (hat.allowed? "shift" ruth.id)
             (hat.allowed? "lend" ruth.id)))
(assert (and (= (get ruth.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (in road.id (street.targets "joins"))
             (in huw.id (bindery.targets "workers"))))

(setv entry-room street.id
      anchor-facts #("ruth-lang-rain-hat" "ruth-lang" "huw-lang"
                     "hazelcross-23-clock-lane" "clock-lane"
                     "hazel-crescent" "clock-lane-bookbindery"))

(defn hat-place [w]
  (at-item w hat.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn card-place [w]
  (at-item w card))

(defn support-thought [w]
  (cond
    (in "test-card" w.story)
      "Ruth felt the card give at its crease. She is willing to try it as a support, though she still likes taking turns."
    (in "compare" w.story)
      "Ruth is not sure about a support. She thinks a hard edge might flatten her cap."
    True
      "Ruth has not yet compared a support with taking turns."))

(defn seam-state [w]
  (cond
    (or (in "turn-wipe" w.story) (in "support-wipe" w.story))
      "Ruth wiped the damp line inside the cap."
    (in "show-seam" w.story)
      "Ruth found a damp line inside the cap. It has not been wiped yet."
    True
      "Ruth noticed drops inside her cap, but has not yet shown you the seam."))

(defn work-state [w]
  (cond
    (in "support-end" w.story)
      "The cap rests on the card support; Ruth and Huw have finished wiping it."
    (in "turn-end" w.story)
      "Ruth has her cap back after you took turns holding and wiping it."
    (in "support-wipe" w.story)
      "Ruth has wiped the seam while the cap rests on the card."
    (in "rest-cap" w.story)
      "The cap rests on the card, ready for Ruth to wipe."
    (in "set-card" w.story)
      "The folded card is on the crate. The cap is still on the cloth."
    (in "fold-card" w.story)
      "You are holding the folded card. The cap is still on the cloth."
    (in "choose-support" w.story)
      "Ruth chose the support; nobody has moved the cap for that plan yet."
    (in "swap" w.story)
      "Ruth holds the cap and you hold the cloth."
    (in "turn-wipe" w.story)
      "You hold the cap while Ruth has the cloth."
    (in "hold-cap" w.story)
      "You hold the cap open for Ruth."
    (in "choose-turns" w.story)
      "Ruth chose to take turns; the cap is still on the cloth."
    (in "lift-cap" w.story)
      "You lifted the cap from the patch onto the cloth."
    (in "try-alone" w.story)
      "Huw's first try ended with the cap on the patch."
    True
      "Ruth has her cap. Huw has not tried to wipe it yet."))

(setv story-type
  (connected-story
    "Ruth and the Card Cradle"
    street.id
    "A drop lands inside Ruth's green rain hat. Then another lands on her nose. She has just brought the cap out from home, and now she holds it upside down on Clock Lane, looking at the damp line inside. Huw has a cloth and a small crate beside him. Ruth wants her hat back on; Huw wants to wipe it without pressing its edge flat."
    "Help Ruth and Huw find a way to wipe the cap together."
    {"turn-end" #("cap-in-ruths-hand"
                  "Ruth holds her cap by its edge. The cloth lies on the crate, ready to be folded.")
     "support-end" #("cap-on-card"
                     "The cap rests open on its card support. Ruth can see the seam without holding it.")}
    #(
      (Beat "drip" "hear-drip" ruth.id
        "Ruth tips the cap toward you. Two drops have run down the inside to its seam. ‘I was going to wear it,’ she says. ‘Now it'll feel cold on my head.’ She holds the green edge between finger and thumb. Huw brings the cloth closer, but Ruth doesn't hand the cap over until she has shown you where the water went."
        "Ruth showed you the drops in her cap."
        :pattern "ask ?thing about the drip")

      (Beat "try-alone" "try-alone" huw.id
        "‘I can do it,’ Huw says. Ruth lets him try. He spreads the cloth on the crate, holds the cap with one hand and tries to wipe with the other. The soft edge folds in; as he changes his grip, the cap slips onto a clear patch beside the crate. Ruth takes a quick breath. Huw looks at his empty hand. ‘I think I need help.’"
        "Huw tried alone; the cap slipped onto the patch."
        :after #("drip")
        :reveal #(#(cloth crate) #(hat.id patch))
        :pattern "watch ?thing try alone")

      (Beat "show-seam" "show-seam" ruth.id
        "You point to the line of water inside the cap. Ruth crouches beside you, careful not to step on its edge. ‘There, along the seam,’ she says. ‘Please don't press it flat. I like the way it sits on my head.’ Huw says the cloth can take up the water, but someone will have to keep the cap open while someone else wipes."
        "Ruth found the damp seam and asked you to keep the edge in shape."
        :after #("try-alone")
        :pattern "show ?thing the seam")

      (Beat "lift-cap" "lift-cap" ruth.id
        "Ruth asks you to lift her cap by its edge and set it on the cloth. You do, and the little green oval is clear of the patch. The cloth lies across the crate, with the damp side of the cap facing up. Ruth leans close without touching it. ‘That's better,’ she says. ‘Now how do we hold it open?’"
        "You lifted Ruth's cap from the patch onto the cloth."
        :after #("show-seam")
        :reveal #(#(hat.id cloth))
        :pattern "lift the cap for ?thing")

      (Beat "compare" "compare-plans" huw.id
        "Huw points to a piece of card on the crate. ‘We could fold that to hold the cap open. Or you and Ruth could take turns: one holds, one wipes, then you swap.’ Ruth puts a finger on the round edge of the cap. ‘A hard support might press it out of shape,’ she says. ‘I'd rather use hands.’ Huw leaves the card where it is."
        "Huw offered two plans; Ruth was unsure about a support."
        :after #("lift-cap")
        :pattern "compare the plans with ?thing")

      (Beat "test-card" "test-card" ruth.id
        "You press the card at its old crease, away from the cap. It bends easily and moves partway back. Ruth tries a fingertip too. ‘Oh. I thought it would be hard all the way across.’ Huw shows her how two sides could stand up with the soft crease between them. Ruth smiles. ‘I'd try that. Or we can still take turns.’"
        "Ruth felt the crease bend easily and became willing to try a support."
        :after #("compare")
        :pattern "test the card with ?thing")

      (Beat "choose-turns" "choose-turns" ruth.id
        "‘Let's take turns,’ Ruth says. She points to the cap on the cloth. ‘You hold it open first and I'll wipe inside. Then I'll hold it and you can wipe the edge.’ Huw moves his hands back to give you room. The cap is still on the cloth; Ruth waits for you to pick it up before she starts."
        "Ruth chose to take turns; the cap stayed on the cloth."
        :after #("test-card") :group "work-choice"
        :pattern "choose turns with ?thing")

      (Beat "hold-cap" "hold-cap" ruth.id
        "At Ruth's nod, you lift the cap from the cloth and hold its two sides apart. Its nylon feels light between your fingers. Ruth looks into the opening and points out the line again. ‘Just like that,’ she says. Huw picks up one corner of the cloth to show her where it is, then leaves it for her to take."
        "You lifted and held Ruth's cap open."
        :after #("choose-turns")
        :reveal #(#(hat.id "pack"))
        :pattern "hold the cap for ?thing")

      (Beat "turn-wipe" "turn-wipe" ruth.id
        "Ruth takes the cloth from the crate and reaches into the cap while you hold it. She wipes along the seam in small strokes, turning her wrist rather than pulling at the edge. ‘There,’ she says, and lifts the cloth so you can see the damp line on it. Huw watches the cap keep its shape between your hands."
        "Ruth wiped the seam while you held the cap."
        :after #("hold-cap")
        :reveal #(#(cloth ruth.id))
        :pattern "wipe the seam with ?thing")

      (Beat "swap" "swap-hands" ruth.id
        "Ruth offers you the cloth and takes the cap by its edge. For a moment you both hold it; then you let go. She keeps the opening facing you while you wipe the gray trim. ‘My turn to hold still,’ she says, though her fingers want to follow every stroke. Huw laughs softly when she catches herself and stops moving."
        "Ruth took the cap and you took the cloth to wipe its trim."
        :after #("turn-wipe")
        :reveal #(#(hat.id ruth.id) #(cloth "pack"))
        :pattern "swap hands with ?thing")

      (Beat "turn-end" "finish-turns" ruth.id
        "You lay the cloth back on the crate. Ruth turns the cap in her hands, looking at the seam and then the gray edge. ‘I can put it on when I'm ready,’ she says. She holds it up to Huw, who makes an oval with his fingers to match it. Ruth grins and makes the oval smaller, just her size."
        "Ruth kept her cap after the two of you took turns."
        :after #("swap")
        :reveal #(#(cloth crate))
        :pattern "finish the turns with ?thing")

      (Beat "choose-support" "choose-support" ruth.id
        "Ruth looks from the card to the cap. ‘Let's make the support,’ she says. ‘I want to see the seam without holding the cap the whole time.’ Huw agrees to show you the folds. Nobody moves the cap yet; it remains on the cloth while Ruth points to the space on the crate where the card can stand."
        "Ruth chose the support; the cap stayed on the cloth."
        :after #("test-card") :group "work-choice"
        :pattern "choose a support with ?thing")

      (Beat "fold-card" "fold-card" huw.id
        "You pick up the card. Huw, who folds things at the bookbindery, shows you where to make two short folds on either side of the old crease. You press them with your thumbs. The middle bends gently between the raised sides. ‘Not too sharp there,’ he says. Ruth watches the card rather than the cap, following each fold with her finger in the air."
        "You folded the card and hold it in your hands."
        :after #("choose-support")
        :reveal #(#(card "pack"))
        :pattern "fold the card with ?thing")

      (Beat "set-card" "set-card" huw.id
        "You set the folded card on the clear side of the crate. Huw touches one raised side; it gives a little and comes back. He touches the other, and the card stays where you put it. ‘A little bed,’ Ruth says. The cap is still on the cloth beside it. There is room for the round edge to rest across both sides."
        "You set the folded card on the crate."
        :after #("fold-card")
        :reveal #(#(card crate))
        :pattern "set the card with ?thing")

      (Beat "rest-cap" "rest-cap" ruth.id
        "Ruth asks you to move her cap onto the card. You lift it from the cloth and lower the edge across the two raised sides. The soft middle of the card gives under it, and the opening stays wide. Ruth bends to see. ‘It isn't pressed out of shape,’ she says, with some surprise. Huw keeps his hands beside the crate, not on the cap."
        "You moved the cap from the cloth onto the card support."
        :after #("set-card")
        :reveal #(#(hat.id card))
        :pattern "rest the cap with ?thing")

      (Beat "support-wipe" "wipe-on-card" ruth.id
        "Ruth takes the cloth and wipes along the seam. The cap moves a little on the card, so you steady one raised side while she finishes. She lifts the cloth and shows you the damp mark it has picked up. ‘I can see all the way in,’ she says. Huw looks too, careful not to lean on either of the folds."
        "Ruth wiped the seam while you steadied the card."
        :after #("rest-cap")
        :reveal #(#(cloth ruth.id))
        :pattern "wipe the cap on the card with ?thing")

      (Beat "support-end" "finish-support" ruth.id
        "Ruth gives the gray trim a last wipe and puts the cloth on the crate. The cap stays open on its card bed. She looks at the folds from one side, then the other. ‘I thought that would press too hard,’ she says. Huw taps the crate beside the card. ‘You found out before we put the cap on it.’ Ruth nods."
        "The wiped cap remained on the card support."
        :after #("support-wipe")
        :reveal #(#(cloth crate))
        :pattern "finish the support with ?thing")

      (Beat "hat-story" "hear-hat-story" ruth.id
        "‘It's mine,’ Ruth says of the cap. ‘I keep it on a hook at home. I brought it out because I thought I might need it, and then the drops went inside instead of outside.’ She makes a face at the thought. ‘Huw can help me with it. I want to be the one who decides when it goes on my head.’"
        "Ruth explained where she keeps her cap and what she wants to decide."
        :after #("drip")
        :pattern "ask ?thing about her cap")

      (Beat "huw-mistake" "hear-mistake" huw.id
        "Huw holds up the hand he used for the cap. ‘I thought I could keep the edge open and wipe at the same time. When I changed my grip, I let it tilt.’ He looks at Ruth. ‘Sorry about that.’ She says, ‘You did catch it with your eyes, even if you didn't catch it with your hand.’ Huw smiles at her."
        "Huw explained why his first attempt went wrong."
        :after #("try-alone")
        :pattern "ask ?thing about his try")

      (Beat "seam-detail" "hear-seam-detail" ruth.id
        "Ruth draws a short line in the air. ‘The water ran along there. I could feel a cold spot when I touched it.’ She presses her fingertips together. ‘I don't mind a little water on the outside. I don't like it just over my ear.’ Huw says he hadn't known which part bothered her until she showed him."
        "Ruth explained why the damp seam bothered her."
        :after #("show-seam")
        :pattern "ask ?thing about the cold spot")

      (Beat "fold-detail" "hear-fold-detail" huw.id
        "Huw runs a finger through the air as if following a fold. ‘At work I sometimes make a crease before I need it,’ he says. ‘Then I can feel where the card wants to bend.’ Ruth says the old crease in this piece gave her a surprise. ‘I thought all card was stiff,’ she admits. Huw says different pieces can feel quite different."
        "Huw described how a crease can change the feel of card."
        :after #("test-card")
        :pattern "ask ?thing about a crease")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ruth.id street.id huw.id street.id}
    :props {hat.id ruth.id cloth huw.id card crate
            crate street.id patch street.id}
    :local {crate (Entity "feature" "the small crate" #("crate")
                    "A small crate with a clear top.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the crate.")
            cloth (Entity "feature" "the wiping cloth" #("cloth")
                    "A soft cloth for wiping.")
            card (Entity "feature" "the piece of card" #("card")
                   "A piece of card with an old crease across its middle.")}
    :details {hat.id "A small green nylon cap with gray trim and a round edge."}
    :aliases {ruth.id #("ruth") huw.id #("huw") hat.id #("cap" "rain hat")}
    :fixtures [hat.id cloth card crate patch]
    :open-holders {crate "on" patch "on" cloth "on" card "on"}
    :answers {"where is ruths rain hat" hat-place
              "where is the cloth" cloth-place
              "where is the card" card-place
              "what does ruth think of the support" support-thought
              "what happened to the seam" seam-state
              "how are they working" work-state}
    :village v))

(setv q "where is ruths rain hat"
      common #("ask ruth about the drip"
               "where is ruths rain hat"
               "watch huw try alone"
               "where is ruths rain hat"
               "show ruth the seam"
               "where is ruths rain hat"
               "lift the cap for ruth"
               "where is ruths rain hat"
               "compare the plans with huw"
               "where is ruths rain hat"
               "test the card with ruth"
               "where is ruths rain hat")
      turns #("choose turns with ruth"
              "where is ruths rain hat"
              "hold the cap for ruth"
              "where is ruths rain hat"
              "wipe the seam with ruth"
              "where is ruths rain hat"
              "swap hands with ruth"
              "where is ruths rain hat"
              "finish the turns with ruth")
      support #("choose a support with ruth"
                "where is ruths rain hat"
                "fold the card with huw"
                "where is ruths rain hat"
                "set the card with huw"
                "where is ruths rain hat"
                "rest the cap with ruth"
                "where is ruths rain hat"
                "wipe the cap on the card with ruth"
                "where is ruths rain hat"
                "finish the support with ruth")
      walkthroughs {"turn-end" (+ common turns)
                    "support-end" (+ common support)}
      optional-walkthroughs
        {"support-end"
         (+ common
            #("ask ruth about her cap"
              "ask huw about his try"
              "ask ruth about the cold spot"
              "ask huw about a crease"
              "what does ruth think of the support"
              "where is the cloth"
              "where is the card")
            support)})
