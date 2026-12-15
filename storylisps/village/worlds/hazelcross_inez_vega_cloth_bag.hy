"An unexpected stop on Hazel Crescent."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "inez-vega-cloth-bag")
      inez (v.fact "inez-vega")
      lena (v.fact "lena-vega")
      santi (v.fact "santi-vega")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      lane (v.fact "clock-lane")
      patch "vega-stop-patch"
      cloth "vega-stop-cloth"
      tray "vega-stop-tray"
      card "vega-stop-card"
      star "vega-stop-star")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.one "owner") inez.id)
             (bag.allowed? "shift" inez.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get inez.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get santi.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))
(assert (= (bag.one "kept-at") home.id))

(setv entry-room street.id
      anchor-facts #("inez-vega-cloth-bag" "inez-vega" "lena-vega"
                     "santi-vega" "hazelcross-21-hazel-crescent"
                     "hazel-crescent" "clock-lane"))

(defn bag-place [w]
  (at-item w bag.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn card-place [w]
  (at-item w card))

(defn surprise-place [w]
  (cond
    (or (in "tray-end" w.story) (in "hand-end" w.story))
      "Santi has the folded paper star. Inez gave it to him."
    (in "prepare-star" w.story)
      "Inez has the folded surprise in her hand; she has not shown it to Santi yet."
    True "The surprise is inside Inez's bag. She has not shown it to Santi yet."))

(defn lena-knowledge [w]
  (cond
    (or (in "tray-end" w.story) (in "hand-end" w.story))
      "Lena saw Inez give Santi a folded paper star."
    (in "tell-enough" w.story)
      "Inez told Lena the bag holds a small folded paper surprise. Lena has not seen its shape."
    True "Lena knows Inez wants to keep something in the bag a surprise, but does not know what help it needs."))

(defn bag-plan [w]
  (cond
    (in "tray-end" w.story) "The bag is on the tray, and Santi has his surprise."
    (in "hand-end" w.story) "Inez holds the bag, and Santi has his surprise."
    (in "set-on-tray" w.story) "Inez set the bag on the tray."
    (in "lift-to-hand" w.story) "Inez lifted the bag and holds it herself."
    (in "choose-tray" w.story) "Inez chose the tray. The bag has not moved yet."
    (in "choose-hand" w.story) "Inez chose to hold the bag. The bag has not moved yet."
    (in "compare" w.story) "Inez can choose the tray or her own hand. The bag is still on the patch."
    True "The bag is on the patch. Inez has not chosen where to move it."))

(defn first-idea [w]
  (if (in "try-slide" w.story)
    "You tried to slide the bag away from the curb. Lena stopped you before it moved."
    "You have not tried to slide the bag."))

(setv story-type
  (connected-story
    "The Star Behind the Card"
    street.id
    "A small blue bag drops from Inez's hand onto a cloth by the curb. Santi makes a quick grab for it, but Inez catches his sleeve first. ‘Not yet,’ she says with a smile. ‘There's a surprise in there.’ Lena bends to help. Inez thinks the cloth is dry; a dark edge beside the paving says it might not be."
    "Help Inez keep her surprise while Lena makes room for the bag."
    {"tray-end" #("star-by-the-tray" "Santi holds the star beside the tray. The blue bag stays where Inez set it.")
     "hand-end" #("star-from-the-hand" "Santi holds the star. Inez keeps the blue bag in her own hand.")}
    #(
      (Beat "try-slide" "try-slide" lena.id
        "You reach to slide the bag farther from the curb. Lena puts her hand in your way. ‘Wait. That cloth has a dark edge, and sliding might pull the bag through it.’ Inez looks down. ‘I thought the cloth was dry.’ Your hand stops short; the bag does not move. Santi peers around Lena's arm and asks, ‘Is it blue inside too?’"
        "Lena stopped the proposed slide before the bag moved."
        :pattern "try sliding the bag with ?thing")

      (Beat "ask-help" "ask-help" inez.id
        "‘I can move my bag,’ Inez says softly. ‘I need a little room first, and I'd like Santi not to see inside until I'm ready.’ She looks at Lena. ‘I haven't told you enough, have I?’ Lena shakes her head. ‘I can make room, but I need to know what might come out if the bag tips.’ Santi counts their boots."
        "Inez wants room to move her bag without showing Santi its contents."
        :after #("try-slide") :pattern "ask ?thing for a little help")

      (Beat "test-cloth" "test-cloth" lena.id
        "Lena points to the edge of the cloth, away from the bag. You lift that corner and give it to her. She turns it over: underneath, a dark damp patch has spread against the paving. ‘I was wrong about dry,’ Inez says. ‘Good thing we didn't slide it.’ The bag stays on the clear part of the patch, while Lena holds the cloth."
        "The visitor lifted the damp cloth and gave it to Lena."
        :after #("ask-help") :reveal #(#(cloth lena.id))
        :pattern "test the cloth with ?thing")

      (Beat "tell-enough" "tell-enough" lena.id
        "Inez bends close to Lena and speaks just above a whisper. ‘It's folded paper. Small and light. I'd rather Santi didn't know the shape yet.’ Lena nods. ‘That helps. I'll keep the bag level, or make a place where you can set it level.’ Santi hears the whisper and whispers back, ‘Little boots,’ to his own feet."
        "Inez told Lena enough to help without naming the shape."
        :after #("test-cloth") :pattern "ask ?thing what she needs")

      (Beat "brace-tray" "brace-tray" lena.id
        "You bring the little tray beside the bag and brace it on the clear patch. Lena presses one edge while you press the other. It rocks once on a seam in the paving; together you turn it until it sits flat. ‘There,’ Lena says. ‘That's a place for the bag if Inez wants it.’ You have not moved the bag onto it."
        "The visitor and Lena placed the tray on the patch."
        :after #("tell-enough") :reveal #(#(tray patch))
        :pattern "brace the tray with ?thing")

      (Beat "keep-shape" "keep-shape" inez.id
        "Inez holds a finger against her lips, then smiles at Santi. ‘You can know it's paper,’ she tells him. ‘The shape is the surprise.’ He makes a round shape with his hands and then a very long one. ‘Maybe!’ she says. To you she adds, ‘If I open the bag, please help me keep the little card between him and my hand until I say ready.’"
        "Inez wants to keep the paper's shape hidden until she is ready."
        :after #("brace-tray") :pattern "ask ?thing how much to tell")

      (Beat "compare" "compare" lena.id
        "Lena points to the tray and then to Inez's hands. ‘You could set the bag here, or you could hold it yourself while we move the tray aside.’ Inez tries the reach with an empty hand. Santi likes the sound of the tray and taps its edge once. ‘Your choice,’ Lena tells Inez. Neither the tap nor the talk moves the bag."
        "Lena offered Inez a tray or her own hand for the bag."
        :after #("keep-shape") :pattern "compare the choices with ?thing")

      (Beat "choose-tray" "choose-tray" inez.id
        "‘The tray, please,’ Inez says. ‘I'd like both hands free when I open it.’ Lena holds the tray steady while Inez looks at the space between its edges. Santi puts his hands behind his back without being asked, then lets one hand out again to point. The bag remains on the patch; Inez has not lifted it yet."
        "Inez chose the tray without moving the bag."
        :after #("compare") :group "bag-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "set-on-tray" "set-on-tray" inez.id
        "Inez takes the bag by its firm grip and lifts it clear of the patch. She lowers it onto the tray Lena is holding. The blue cloth settles without tipping, and the gray trim lies against the wood. ‘That gives me room,’ Inez says. Santi bends to see, but the bag is closed. Lena lets go of the tray."
        "Inez moved her bag onto the tray."
        :after #("choose-tray") :reveal #(#(bag.id tray))
        :pattern "ask ?thing to set the bag")

      (Beat "stand-card" "stand-card" lena.id
        "You fold the little card along its old crease and stand it on the tray, between Santi and the bag's opening. It leans; Lena touches one corner until you have both edges resting on the wood. Santi moves his head to one side. ‘I can see the blue,’ he says. ‘But not inside,’ Lena replies, and he grins."
        "The visitor stood the card on the tray."
        :after #("set-on-tray") :reveal #(#(card tray))
        :pattern "stand the card with ?thing")

      (Beat "prepare-star" "prepare-star" inez.id
        "Inez opens the bag behind the card. There is a faint paper rustle. She reaches in and lifts something small into her hand, with her fingers curled, keeping it below the card's top edge. Lena sees the folded paper but not its shape. ‘Ready?’ Inez asks. Santi hops in his boots. The bag stays on the tray, with its opening toward Inez."
        "Inez lifted the folded surprise from the bag into her hand."
        :after #("stand-card") :reveal #(#(star inez.id))
        :pattern "ask ?thing to prepare the surprise")

      (Beat "tray-end" "tray-finish" inez.id
        "Inez lifts her hand above the card. A small folded paper star opens against her fingers, blue on one side and plain on the other. ‘For you, Santi.’ He takes it with both hands and turns it toward the light. Lena laughs at his round eyes. The bag remains on the tray, and the card stands beside it."
        "Inez gave Santi the star; her bag remains on the tray."
        :after #("prepare-star") :reveal #(#(star santi.id))
        :pattern "invite ?thing to show the star")

      (Beat "choose-hand" "choose-hand" inez.id
        "Inez looks at the tray, then closes her fingers around the air as if testing the grip. ‘I'll hold the bag,’ she says. ‘You can move the tray out of Santi's way.’ Lena steps back to give her room. Santi holds out a hand too, but Inez shakes her head gently. Her bag has not moved yet."
        "Inez chose to hold the bag without moving it."
        :after #("compare") :group "bag-place-choice"
        :pattern "choose a hand with ?thing")

      (Beat "lift-to-hand" "lift-to-hand" inez.id
        "Inez bends, takes the grip, and lifts her blue bag from the patch. She holds it close, level in her hand. Santi watches the gray trim swing once and settle. ‘It smells like wood,’ he says. ‘A little,’ Inez agrees. Lena looks at the clear patch where the bag was and reaches for the edge of the tray."
        "Inez lifted her bag and holds it herself."
        :after #("choose-hand") :reveal #(#(bag.id inez.id))
        :pattern "ask ?thing to lift her bag")

      (Beat "move-tray" "move-tray" lena.id
        "You lift the empty tray with Lena and set it on the paving beside the patch. Santi steps onto the space it leaves and spreads his feet. ‘I'm a big star,’ he says. Inez's quick smile gives nothing away. The tray is out of the way, and Inez still holds her bag rather than setting it down."
        "The visitor and Lena moved the empty tray onto the street."
        :after #("lift-to-hand") :reveal #(#(tray street.id))
        :pattern "shift the tray with ?thing")

      (Beat "place-card" "place-card" lena.id
        "You bring the folded card onto the patch and hold it up. Lena kneels beside Santi, inviting him to guess what shape might be behind it. He says, ‘A boot!’ Inez brings the opening of the bag behind the card, where she can reach inside without showing him. You set the card upright and keep a hand near it."
        "The visitor moved the card to the patch as a screen."
        :after #("move-tray") :reveal #(#(card patch))
        :pattern "set the card with ?thing")

      (Beat "hand-end" "hand-finish" inez.id
        "Inez reaches into the bag behind the card and brings out a folded paper star. ‘Not a boot after all.’ Santi takes it, turns it over, and holds it high enough for Lena to see. The paper makes a little dry sound in his hand. Inez keeps hold of the blue bag; the empty tray rests on the paving."
        "Inez gave Santi the star while keeping her bag in hand."
        :after #("place-card") :reveal #(#(star santi.id))
        :pattern "invite ?thing to open her hand")

      (Beat "bag-story" "bag-story" inez.id
        "‘I use that bag for the shop,’ Inez tells you. ‘It usually hangs on a hook at home. Today I brought it out for something smaller than shopping.’ She runs a finger along her own sleeve. ‘The cloth is light, and I know its grip well. I like things I can hold without having to think about their weight.’"
        "Inez described her shop bag and its usual hook."
        :after #("try-slide") :pattern "ask ?thing about her bag")

      (Beat "lena-work" "lena-work" lena.id
        "Lena points along Hazel Crescent toward the bookbindery. ‘I visit there and help manage the place,’ she says. ‘Paper can look quite different after a fold. I like seeing a flat piece become something that will stand up.’ She folds her hands together, then opens them like a little book. Santi tries it and makes a loud closing sound."
        "Lena described her interest in folded paper."
        :after #("try-slide") :pattern "ask ?thing about folded paper")

      (Beat "santi-game" "santi-game" santi.id
        "Santi shows you a game with his hands. First he makes a circle, then a long narrow shape, then a shape with a gap in the middle. ‘This one's a window,’ he says. He peers through it at Lena, who peers back. When you make a window too, he moves his hands to make his own one much smaller."
        "Santi showed the visitor his hand shapes."
        :after #("try-slide") :pattern "play shapes with ?thing")

      (Beat "santi-guess" "santi-guess" santi.id
        "‘Can paper be a hat?’ Santi asks. You fold your hands over your head to show him one. He tries it, finds he cannot see Lena, and laughs. ‘A very big hat.’ Lena says a paper hat might need a head smaller than his. Santi puts his hands over his head again and asks whether yours would fit."
        "Santi and the visitor imagined a paper hat."
        :after #("try-slide") :pattern "imagine a hat with ?thing")
    )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {inez.id street.id lena.id street.id santi.id street.id}
    :props {bag.id patch patch street.id cloth patch tray street.id
            card street.id star bag.id}
    :local {
      patch (Entity "feature" "the curb patch" #("patch")
              "A patch of paving beside the curb, with room for the little tray.")
      cloth (Entity "feature" "the small cloth" #("cloth")
              "A small cloth with a dark edge.")
      tray (Entity "feature" "the little tray" #("tray")
             "A shallow wooden tray with room for Inez's bag.")
      card (Entity "feature" "the folded card" #("card")
              "A small card with an old crease down its middle.")
      star (Entity "feature" "the paper star" #("star")
              "A small folded paper star, blue on one side and plain on the other.")}
    :fixtures [bag.id patch cloth tray card star]
    :open-holders {patch "on" tray "on"}
    :details {bag.id "A small, light blue cloth bag with gray trim and a firm grip."}
    :aliases {inez.id #("inez") lena.id #("lena") santi.id #("santi")
              bag.id #("blue bag" "bag")}
    :answers {"where is the bag" bag-place
              "where is the cloth" cloth-place
              "where is the card" card-place
              "where is the surprise" surprise-place
              "what does lena know" lena-knowledge
              "what is the plan" bag-plan
              "what did i try" first-idea}
    :village v))

(setv common
  #("try sliding the bag with lena"
    "where is the bag"
    "ask inez for a little help"
    "where is the cloth"
    "test the cloth with lena"
    "where is the cloth"
    "what does lena know"
    "ask lena what she needs"
    "what does lena know"
    "brace the tray with lena"
    "where is the bag"
    "ask inez how much to tell"
    "compare the choices with lena"))

(setv tray-route
  #("what is the plan"
    "choose the tray with inez"
    "what is the plan"
    "where is the bag"
    "ask inez to set the bag"
    "where is the bag"
    "where is the card"
    "stand the card with lena"
    "where is the card"
    "where is the surprise"
    "ask inez to prepare the surprise"
    "where is the surprise"
    "invite inez to show the star"))

(setv hand-route
  #("what is the plan"
    "choose a hand with inez"
    "what is the plan"
    "where is the bag"
    "ask inez to lift her bag"
    "where is the bag"
    "shift the tray with lena"
    "where is the card"
    "set the card with lena"
    "where is the card"
    "where is the surprise"
    "invite inez to open her hand"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("ask inez about her bag"
         "ask lena about folded paper"
         "play shapes with santi"
         "imagine a hat with santi"
         "go to clock lane"
         "go to hazel crescent")
       tray-route)
   "hand-end"
    (+ common
       #("play shapes with santi"
         "ask inez about her bag"
         "go to clock lane"
         "go to hazel crescent"
         "ask lena about folded paper"
         "imagine a hat with santi")
       hand-route)})
