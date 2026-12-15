"Fia's wide gift has two ways to meet Salma."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "salma-saab-key-ring")
      salma (v.fact "salma-saab")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road"))

(assert (and (= (ring.one "owner") salma.id)
             (ring.allowed? "shift" salma.id)
             (= (ring.attribute "base") "steel")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")))
(assert (and (in salma.id (fia.targets "parent"))
             (in beni.id (fia.targets "parent"))))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("salma-saab-key-ring" "salma-saab" "beni-saab"
                     "fia-saab" "kingfisher-21-kingfisher-way"
                     "kingfisher-way" "leat-road")
      picture "wide-gift-picture"
      trestle "wide-gift-trestle"
      patch "wide-gift-patch"
      cloth "wide-gift-cloth"
      band "wide-gift-band"
      stand "wide-gift-stand"
      tray "wide-gift-tray"
      smear "wide-gift-smear")

(defn places [w]
  (+ "You are at " (w.name w.location) ". "
     (at-item w picture) " "
     (at-item w ring.id) " "
     (at-item w beni.id) " "
     (at-item w fia.id) " "
     (at-item w salma.id)))

(defn gift-plan [w]
  (cond
    (in "meet-end" w.story)
      "Salma came to the picture, which is on the trestle."
    (in "carry-end" w.story)
      "Beni and Fia brought the picture to Salma on Leat Road."
    (in "invite-salma" w.story)
      "Fia chose to ask Salma to come to the picture."
    (in "carry-choice" w.story)
      "Fia chose to bring the picture to Salma with Beni."
    (in "compare" w.story)
      "Fia has two plans, but hasn't chosen one yet."
    True
      "Fia meant to bring her picture to Salma on Leat Road."))

(defn picture-state [w]
  (cond
    (in "carry-picture" w.story)
      "The picture reached the stand, but a hand left a smear in the wet paint."
    (in "raise-picture" w.story)
      "The picture is back on the trestle. The wet corner is still clear."
    (in "slide-cloth" w.story)
      "The picture rests on the folded cloth. Its wet corner is still clear."
    (in "try-lift" w.story)
      "The picture slipped onto the clear patch. The wet corner is still clear."
    True
      "The picture is on the trestle. One corner of its paint is still wet."))

(defn ring-plan [w]
  (if (in "rest-ring" w.story)
    (+ "Salma set her ring on the tray while she looked at the picture. "
       (at-item w ring.id))
    (+ "Salma brought her ring from its hook at home and wants to return it there later. "
       (at-item w ring.id))))

(defn attempt-state [w]
  (cond
    (in "admit-mistake" w.story)
      "Beni said he was wrong to think Fia could carry the picture alone. It slipped, and the wet corner nearly touched the ground."
    (in "try-lift" w.story)
      "Fia tried to carry the picture alone. It slipped onto the patch before she could get her arms around it."
    True
      "Fia hasn't tried to lift the picture yet."))

(setv story-type
  (connected-story
    "Fia's Wide Gift"
    street.id
    "A painted bird tips toward you. Fia catches the edge of a picture almost as wide as her arms. It is a gift for Salma, who is waiting on Leat Road with her key ring. Fia meant to carry the picture to her, but the frame sticks out on both sides. Beni catches the other edge before it can fall from the trestle."
    "Help Fia get her gift and Salma to the same place."
    {"meet-end" #("salma-comes" "Salma is beside Fia's gift on Kingfisher Way.")
     "carry-end" #("picture-travels" "Fia's gift is beside Salma on Leat Road.")}
    #(
      (Beat "notice" "notice-gift" fia.id
        "Fia catches her breath. ‘That's the present. I wanted to bring it to Mum before she went home.’ Blue birds fill the wide picture, and one green corner still shines wet. The frame rests on a low trestle beside the public path. Beni steadies it with one hand. ‘I thought she could carry it,’ he says. Fia puts her arms out to show you how far apart the edges are."
        "Fia showed you her wide gift."
        :pattern "notice the gift with ?thing")

      (Beat "measure" "size-gift" beni.id
        "Beni holds his hands against the ends of the frame. ‘It's wider than I remembered,’ he says in a low voice. Fia turns sideways and tries to reach both ends without lifting. Her fingers touch, but her arms are stretched straight. Beni still thinks she might manage if she holds the middle. ‘Let me try it first,’ Fia says. She wants Salma to see the birds today."
        "Beni compared the frame with Fia's reach."
        :after #("notice") :pattern "size the frame with ?thing")

      (Beat "try-lift" "try-lifting" fia.id
        "Fia grips the middle and lifts. For a moment the birds rise level; then the far end drops. Beni catches that edge, but the frame slides from Fia's hands onto a clear patch of ground. The wet corner stops just above the paving. ‘Oh!’ Fia kneels beside it. She cannot get a good hold around the wide frame by herself, and she has not carried it away."
        "Fia's lift on her own failed; the picture slipped onto the patch."
        :after #("measure") :reveal #(#(picture patch))
        :pattern "try the lift with ?thing")

      (Beat "admit-mistake" "admit-error" beni.id
        "Beni crouches and looks along the edge. The paint is close to the paving, but the green corner has not touched it. ‘I was wrong,’ he tells Fia. ‘Reaching the ends isn't the same as carrying them.’ She lets out a breath. ‘And I thought you meant it would be easy.’ He asks you to help them find a way to rest the frame before they try anything else."
        "Beni admitted his mistake about carrying it alone."
        :after #("try-lift") :pattern "discuss the slip with ?thing")

      (Beat "slide-cloth" "cushion-picture" cloth
        "You fold the cloth and slide it under the low edge while Beni lifts that edge a little. Fia watches the wet corner. The frame settles on the cloth rather than against the paving, and there is still a small clear space under the green paint. Fia tests the edge with one finger, away from the paint. ‘That's better. We can stop holding our breath now.’"
        "You and Beni rested the picture on folded cloth."
        :after #("admit-mistake")
        :reveal #(#(cloth patch) #(picture cloth))
        :pattern "slide ?thing under the picture")

      (Beat "compare" "weigh-options" fia.id
        "Fia points along the street. ‘Beni could ask Mum to come here. We could put the picture back on the trestle for her.’ Then she points the other way. ‘Or Beni and I could carry it together to her on Leat Road.’ Beni says the second plan will take both their hands, and the paint is still wet. Fia studies the birds. Neither plan has moved the picture."
        "Fia compared bringing Salma here with carrying the picture to her."
        :after #("slide-cloth") :pattern "weigh the two plans with ?thing")

      (Beat "birds" "ask-birds" fia.id
        "‘Those two are each meant to be a kingfisher,’ Fia says. One bird is bright blue; the other has a much wider wing. ‘I didn't want them to look exactly alike. Mum can tell me which one she likes, but she isn't allowed to say they each look like a duck.’ Fia grins at Beni. He looks at the picture for a long moment and keeps his answer to himself."
        "Fia described the birds she painted."
        :after #("notice") :pattern "ask ?thing why birds")

      (Beat "mistake" "ask-mistake" beni.id
        "Beni rubs a thumb against his palm. ‘I saw Fia reach the ends and thought that was enough. Then I watched the other end go down.’ He doesn't blame her for trying. ‘Next time I say a thing is easy, you can ask me to show you how I'd hold it.’ Fia says she will. His low laugh is short and a little surprised."
        "Beni explained what he learned from the slipped frame."
        :after #("admit-mistake") :pattern "ask ?thing about the mistake")

      (Beat "wish" "ask-wish" fia.id
        "Fia says Salma likes to stop and watch birds, even when she is on her way somewhere else. ‘I made this so she could have some at home too.’ Fia wants to see her mum's face when she first sees it. She also wants the green corner to stay green. ‘I know it's only paint,’ she says, ‘but I spent a long time on that bit.’"
        "Fia explained why the picture matters to her."
        :after #("notice") :pattern "ask ?thing about salma")

      (Beat "invite-salma" "choose-visitor" fia.id
        "Fia looks from the wet corner to the trestle. ‘Let's ask Mum to come here. I don't want to carry it all the way while the paint is wet.’ Beni can find Salma on Leat Road and ask her, but first he and Fia can lift the frame back onto the trestle. Fia hasn't moved it yet. She presses her hands together, then holds them ready at one end."
        "Fia chose to invite Salma to the picture."
        :after #("compare") :group "gift-route"
        :pattern "choose the visit with ?thing")

      (Beat "raise-picture" "raise-gift" fia.id
        "You steady the trestle while Fia and Beni lift the frame, one at each end. They set it down with the painted side facing the path. The green corner clears the wood and stays untouched. Fia steps back, then moves one end a little so the birds stand straight. The folded cloth remains on the patch. ‘Now she can see it as soon as she gets here,’ Fia says."
        "Fia and Beni put the picture back on the trestle."
        :after #("invite-salma") :reveal #(#(picture trestle))
        :pattern "raise the picture with ?thing")

      (Beat "send-beni" "fetch-salma" beni.id
        "Beni looks once at the frame, then starts toward Leat Road. ‘I'll ask her, not tell her there's an urgent problem,’ he says. Fia tells him not to give away the birds. He walks to the next road and finds Salma there with her small key ring. You can follow him. Fia stays by the trestle, watching the green paint and keeping the surprise to herself."
        "Beni went to Leat Road to ask Salma."
        :after #("raise-picture") :reveal #(#(beni.id road.id))
        :pattern "send ?thing to find salma")

      (Beat "return-salma" "walk-with-salma" salma.id
        "Salma listens to Beni's careful invitation. ‘A surprise on my way home? All right, but don't tell me what it is.’ She keeps her key ring in her hand and walks with him to Kingfisher Way. The keys make a small sound against one another. From there she can see Fia waiting by the trestle. Salma's quick smile comes before she has had a close look at the picture."
        "Salma and Beni walked to Fia on Kingfisher Way."
        :after #("send-beni")
        :reveal #(#(salma.id street.id) #(beni.id street.id))
        :pattern "invite ?thing along the way")

      (Beat "rest-ring" "rest-keys" salma.id
        "Salma comes close to the trestle and holds the steel ring up. ‘I brought this from its hook at home. Let me set it here while I have a proper look.’ She places her ring on the small tray beside the trestle herself. Both hands are free now, though she keeps them away from the wet paint. Fia waits with her chin lifted, trying not to ask what Salma thinks."
        "Salma set her key ring on the tray."
        :after #("return-salma") :reveal #(#(ring.id tray))
        :pattern "offer the tray to ?thing")

      (Beat "meet-end" "show-at-home" fia.id
        "Fia points out the two birds without touching the paint. Salma bends close. ‘That one looks as if it has just seen something good,’ she says of the bird with the wide wing. Fia laughs. ‘It has. There's a fish, but I haven't painted it yet.’ Salma asks if she may watch Fia finish it. Her ring remains visible on the tray beside them."
        "Salma saw the picture on the trestle."
        :after #("rest-ring") :pattern "show the birds to salma with ?thing")

      (Beat "carry-choice" "choose-carry" fia.id
        "Fia looks down the way Salma is waiting. ‘I still want to bring it to her. Beni and I can take an end each.’ Beni nods, then points to a long cloth band lying beside the trestle. They can place it around the frame to give their hands a better grip. The picture stays on the folded cloth while Fia decides where the band should go."
        "Fia chose to carry the picture to Salma with Beni."
        :after #("compare") :group "gift-route"
        :pattern "choose the carry with ?thing")

      (Beat "fit-band" "fit-grip" band
        "You pass the cloth band around the dry edges of the frame. Beni holds one end while Fia draws the other through. It gives them something broad to hold without putting their fingers on the painted front. Fia tries the grip without lifting. ‘I can hold this end,’ she says. The wet green corner is still clear, and the picture remains on the folded cloth."
        "You fitted the band around the frame of the picture."
        :after #("carry-choice") :reveal #(#(band picture))
        :pattern "fit ?thing around the frame")

      (Beat "carry-picture" "carry-gift" beni.id
        "Beni and Fia lift together and carry the frame to Leat Road. At the bend Fia changes her grip; her hand brushes the wet corner. A green smear runs across the edge of one blue wing. They reach the waiting stand and set the picture on it. Fia looks hard at the mark. Salma is there, but Fia hasn't yet shown her the rest of the picture."
        "Beni and Fia carried the picture to the stand; wet paint smudged."
        :after #("fit-band")
        :reveal #(#(picture stand) #(beni.id road.id) #(fia.id road.id) #(smear picture))
        :pattern "carry the picture with ?thing")

      (Beat "see-smear" "study-smear" fia.id
        "Fia points to the green line across the wing. ‘That was my hand. I thought the band would keep it away.’ Beni looks without touching. ‘The band helped us hold the frame, but your hand still had to change place at the bend.’ Fia is quiet for a moment. ‘I can paint that wing again. I didn't want to spend the afternoon doing it, though.’"
        "Fia discovered that the carry cost her a painted wing."
        :after #("carry-picture") :pattern "study the green mark with ?thing")

      (Beat "carry-end" "show-on-road" salma.id
        "Salma looks at the whole picture before she looks at the smear. ‘Two birds, and both of them have somewhere to go,’ she says. Fia points out the wing she must paint again. Salma holds her key ring in her hand and asks if Fia would like company while she does it. Fia nods. The picture stays on the stand, with the green mark visible."
        "Salma saw the carried picture and the smear on its wing."
        :after #("see-smear") :pattern "show the birds on the road to ?thing")

      (Beat "ring-story" "ask-ring" salma.id
        "Salma says the small steel ring belongs to her. She took it from its hook at home before coming out and wants to return it there when she goes back. ‘It's easy to miss when I'm thinking about something else,’ she says. ‘I like knowing where I've left it.’ She smiles at the sound the keys made when she was walking."
        "Salma explained her plan for her key ring."
        :after #("notice") :pattern "ask ?thing about the key ring")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {fia.id street.id beni.id street.id salma.id road.id}
    :props {ring.id salma.id
            picture trestle
            trestle street.id
            patch street.id
            cloth street.id
            band street.id
            stand road.id
            tray street.id
            smear None}
    :local {
      picture (Entity "feature" "the bird picture" #("picture" "frame" "gift")
        "A wide picture in a frame, showing two blue birds. One green corner was painted not long ago.")
      trestle (Entity "feature" "the low trestle" #("trestle")
        "A low trestle beside the path, with room for the wide frame.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the trestle.")
      cloth (Entity "feature" "the folded cloth" #("cloth")
        "A soft cloth that can be folded under an edge.")
      band (Entity "feature" "the cloth band" #("band")
        "A long, broad band of cloth.")
      stand (Entity "feature" "the roadside stand" #("stand")
        "A low stand on Leat Road with room for the picture.")
      tray (Entity "feature" "the small tray" #("tray")
        "A small tray beside the trestle.")
      smear (Entity "feature" "the green smear" #("smear" "mark")
        "A green line across the edge of a blue wing.")}
    :fixtures [ring.id picture trestle patch cloth band stand tray smear]
    :open-holders {trestle "on" patch "on" cloth "on" picture "on"
                   stand "on" tray "on"}
    :aliases {fia.id #("fia") beni.id #("beni") salma.id #("salma")
              ring.id #("key ring" "ring")}
    :answers {
      "where are the gift and the ring" places
      "where is the picture" (fn [w] (at-item w picture))
      "where is salmas key ring" (fn [w] (at-item w ring.id))
      "what is the plan for the gift" gift-plan
      "what happened to the paint" picture-state
      "what is salmas plan for the ring" ring-plan
      "what happened when fia lifted" attempt-state}
    :village v))

(setv common
  #("notice the gift with fia"
    "where are the gift and the ring"
    "size the frame with beni"
    "try the lift with fia"
    "where are the gift and the ring"
    "discuss the slip with beni"
    "slide cloth under the picture"
    "where are the gift and the ring"
    "weigh the two plans with fia"))

(setv meet-tail
  #("choose the visit with fia"
    "where are the gift and the ring"
    "raise the picture with fia"
    "where are the gift and the ring"
    "send beni to find salma"
    "where are the gift and the ring"
    "go to leat road"
    "where are the gift and the ring"
    "invite salma along the way"
    "where are the gift and the ring"
    "go to kingfisher way"
    "where are the gift and the ring"
    "offer the tray to salma"
    "where are the gift and the ring"
    "show the birds to salma with fia"))

(setv carry-tail
  #("choose the carry with fia"
    "where are the gift and the ring"
    "fit band around the frame"
    "where are the gift and the ring"
    "carry the picture with beni"
    "where are the gift and the ring"
    "go to leat road"
    "where are the gift and the ring"
    "study the green mark with fia"
    "show the birds on the road to salma"))

(setv walkthroughs
  {"meet-end" (+ common meet-tail)
   "carry-end" (+ common carry-tail)})

(setv optional-common
  (+ common #("ask fia why birds"
              "ask beni about the mistake"
              "ask fia about salma")))

(setv optional-walkthroughs
  {"meet-end"
    (+ optional-common
       #("choose the visit with fia"
         "where are the gift and the ring"
         "raise the picture with fia"
         "where are the gift and the ring"
         "send beni to find salma"
         "where are the gift and the ring"
         "go to leat road"
         "where are the gift and the ring"
         "ask salma about the key ring"
         "invite salma along the way"
         "where are the gift and the ring"
         "go to kingfisher way"
         "where are the gift and the ring"
         "offer the tray to salma"
         "where are the gift and the ring"
         "what is salmas plan for the ring"
         "show the birds to salma with fia"))
   "carry-end"
    (+ optional-common
       #("choose the carry with fia"
         "where are the gift and the ring"
         "fit band around the frame"
         "where are the gift and the ring"
         "carry the picture with beni"
         "where are the gift and the ring"
         "go to leat road"
         "where are the gift and the ring"
         "ask salma about the key ring"
         "study the green mark with fia"
         "what happened to the paint"
         "show the birds on the road to salma"))})
