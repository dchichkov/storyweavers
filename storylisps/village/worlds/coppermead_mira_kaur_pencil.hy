"An early invitation and a pencil on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "mira-kaur-pencil")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      invitation "mira-invite-paper"
      sheet "mira-invite-sheet"
      slab "mira-invite-slab"
      stone "mira-invite-stone")

(assert (and (= (pencil.one "owner") mira.id)
             (= (pencil.one "kept-at") home.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (pencil.allowed? "take" mira.id)
             (pencil.allowed? "lend" mira.id)
             (pencil.allowed? "shift" mira.id)))
(assert (and (= (get mira.fields "pronouns") "she")
             (= (get nila.fields "pronouns") "she")
             (in nila.id (mira.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("mira-kaur-pencil" "mira-kaur" "nila-kaur"
                     "coppermead-21-copper-way" "copper-way"))

(defn pencil-place [w] (at-item w pencil.id))
(defn invitation-place [w] (at-item w invitation))
(defn sheet-place [w] (at-item w sheet))
(defn stone-place [w] (at-item w stone))

(defn nila-thought [w]
  (cond
    (in "read-invitation" w.story)
    "Nila thought she should wait for Mira to make the first mark. She now knows that Mira wanted her to help choose how the picture would begin."
    (in "signal-mira" w.story)
    "Nila thinks she may have got Mira's invitation wrong, but she has not yet explained why."
    True
    "Nila has arrived early. She has not yet said what she thought the invitation meant."))

(defn pencil-offer [w]
  (cond
    (in "curve-end" w.story)
    "Mira lent her pencil to Nila for the first curve."
    (in "point-end" w.story)
    "Mira lent her pencil to you for the first point."
    (in "curve-loan" w.story)
    "Mira has agreed to lend her pencil to Nila. She has not handed it over yet."
    (in "point-loan" w.story)
    "Mira has agreed to lend her pencil to you. She has not handed it over yet."
    (in "compare-starts" w.story)
    "Mira is willing to lend her pencil for either start. She still has it."
    True
    "Mira has not yet offered to lend her pencil."))

(defn picture-state [w]
  (cond
    (in "curve-end" w.story)
    "Nila made a long curve on the sheet. The sheet is on the slab, with the stone on one corner."
    (in "point-end" w.story)
    "You made a small point on the sheet where Nila pointed. Nila holds the sheet."
    True
    "There is no pencil mark on the drawing sheet yet."))

(defn chosen-start [w]
  (cond
    (in "point-end" w.story)
    "Nila held the sheet and you made the first point with Mira's pencil."
    (in "curve-end" w.story)
    "The sheet stayed on the slab and Nila made the first curve with Mira's pencil."
    (in "lift-sheet" w.story)
    "Nila holds the sheet for the start you chose. Mira still has her pencil."
    (in "weigh-sheet" w.story)
    "The stone is on a corner of the sheet for the start you chose. Mira still has her pencil."
    (in "choose-point" w.story)
    "You chose to make a point where Nila tells you to. The sheet has not moved for that plan yet."
    (in "choose-curve" w.story)
    "You chose Nila's curve. The sheet has not moved for that plan yet."
    True
    "The start has not been chosen."))

(setv story-type
  (connected-story
    "Mira's First Mark"
    street.id
    "A folded invitation snaps in the breeze on Copper Way. Nila has come early, just as it asked, but she looks as if she would rather hide it. Mira stands beside her with an empty hand. On a paving slab nearby is a small stone. Nila has brought paper, though she has kept it folded. Both sisters turn to you at once."
    "Find out what the invitation meant, then help the sisters make a first mark together."
    {"curve-end" #("nila-starts"
                    "The curve is there for the next part of the picture, and Nila has Mira's pencil.")
     "point-end" #("visitor-starts"
                    "The point is there for the next part of the picture, and you have Mira's pencil.")}
    #(
      (Beat "signal-mira" "signal-mira" mira.id
        "You point to the invitation as it flaps in Nila's hand. ‘I came early,’ Nila says, ‘but I think I did it wrong.’ Mira's quick smile goes still. ‘You came! That's the part I wanted.’ Nila keeps hold of the paper, though one corner tugs at her fingers. Mira looks from it to you. ‘Will you help us work out what I wrote?’"
        "Mira hears that Nila is unsure about the invitation."
        :pattern "signal ?thing about the paper")

      (Beat "anchor-invitation" "anchor-invitation" nila.id
        "You offer Nila the flat space beside the stone. She bends and lays the invitation on the paving slab, with one edge against the stone. The breeze lifts the other edge, then lets it fall. ‘There,’ she says. ‘I can show you without it flying away.’ Mira crouches on the other side. Neither sister covers the writing with her hand."
        "Nila placed the invitation on the slab."
        :after #("signal-mira")
        :reveal #(#(invitation slab))
        :pattern "anchor the invitation with ?thing")

      (Beat "read-invitation" "read-invitation" nila.id
        "Nila reads aloud: ‘Come early and help me start.’ She presses a finger beside the words. ‘I thought you would make the first mark, and I should wait until you did. So I came out and waited.’ Mira blinks. ‘Oh! I meant we could choose a start together.’ Nila looks at the folded sheet in her hand. ‘I could have been thinking of one.’"
        "Nila explained why she waited; Mira explained what she meant."
        :after #("anchor-invitation")
        :pattern "read the invitation with ?thing")

      (Beat "hear-picture" "hear-picture" mira.id
        "‘A picture of a road,’ Mira says, drawing a bend in the air with her finger. ‘Not a real one. It can go anywhere we like.’ She wants a beginning that leaves room for the rest, rather than a tiny picture shut in one corner. Nila's face lights up. ‘A road could go round water. Or the water could go round the road.’ Mira laughs. ‘Both!’"
        "Mira described the picture she wants to begin."
        :after #("read-invitation")
        :pattern "hear the picture from ?thing")

      (Beat "trace-bend" "trace-bend" slab
        "You trace a broad bend with your fingertip on the cool paving slab. It leaves no mark, but both sisters follow the movement. Mira tries the same bend in the air and makes it much smaller. ‘That one could fit on the paper,’ she says. Nila points to the space inside your bend. ‘And there's room here for water, if we want it.’"
        "The visitor showed a possible bend without marking the slab."
        :after #("hear-picture")
        :pattern "trace a bend on ?thing")

      (Beat "invite-bend" "invite-bend" nila.id
        "You ask Nila where she would begin. She points near one edge of the folded sheet, then changes her mind and points near the middle. ‘Here. A long curve first, and we can decide later which side is water.’ Mira holds out her own finger beside Nila's. ‘Or we could start with one little point and find the curve from there.’ Nila considers both."
        "Nila suggested a curve and Mira suggested a point."
        :after #("trace-bend")
        :pattern "invite ?thing to choose a bend")

      (Beat "fetch-pencil" "fetch-pencil" mira.id
        "Mira pats her pocket and finds it empty. ‘My pencil is still on my desk. Wait here; I'll get it.’ She goes home and returns to the street with her cream pencil in her hand. ‘It's mine,’ she says, showing you the round, smooth wood. ‘I can lend it for our picture.’ Nila holds her folded sheet while Mira settles beside the slab again."
        "Mira brought her own pencil from home."
        :after #("invite-bend")
        :reveal #(#(pencil.id mira.id))
        :pattern "ask ?thing to fetch her pencil")

      (Beat "unfold-sheet" "unfold-sheet" nila.id
        "Nila opens the sheet and lays it on the slab. A fold runs across the middle; she presses it with the side of her hand. ‘I brought this out when I came early,’ she says. ‘I kept it folded because I thought I had to wait.’ Mira reaches toward the fold, then stops short. ‘You could have chosen the whole picture by now,’ she says, with a smile."
        "Nila unfolded her sheet on the slab."
        :after #("fetch-pencil")
        :reveal #(#(sheet slab))
        :pattern "unfold the sheet with ?thing")

      (Beat "compare-starts" "compare-starts" mira.id
        "Mira holds the pencil across her palm. ‘Nila could make her curve while the paper is flat,’ she says. ‘Or you could make a point where Nila tells you, while she holds the sheet.’ Nila tries holding her hands apart as if the paper were already there. ‘I'd like either. The curve is striking. The point leaves more to find out.’ They ask you to choose."
        "Mira and Nila offered two different starts."
        :after #("unfold-sheet")
        :pattern "compare the starts with ?thing")

      (Beat "choose-curve" "choose-curve" nila.id
        "You choose Nila's long curve. She grins and spreads her hands wide, then brings them closer together to fit the sheet. ‘Not quite that long,’ she says. Mira offers the small stone for the corner so the paper can stay flat. Nila likes that idea, but leaves the stone where it is for now. Mira still holds her pencil; the sheet remains on the slab."
        "The visitor chose Nila's curve."
        :after #("compare-starts")
        :group "first-mark"
        :pattern "choose the curve with ?thing")

      (Beat "weigh-sheet" "weigh-sheet" mira.id
        "You slide the small stone from the slab onto one corner of the sheet. The paper settles with a soft sound. Mira tests the free edge with a fingertip; it lifts a little, but the corner stays. ‘That leaves this side clear for Nila's hand,’ she says. Nila crouches beside the open space and tries the curve in the air again, this time close to the paper."
        "The visitor moved the stone onto the sheet."
        :after #("choose-curve")
        :reveal #(#(stone sheet))
        :pattern "weigh the sheet with ?thing")

      (Beat "plan-curve" "plan-curve" nila.id
        "Nila follows the fold with her finger, then swings away from it before touching the sheet. ‘I'll start here and come round this way. If the road is on the inside, there's a place for water outside it.’ Mira watches the finger rather than making a mark herself. ‘Leave me a little room at the end,’ she says. Nila nods and makes the turn less sharp."
        "Nila planned a curve with room for Mira to continue."
        :after #("weigh-sheet")
        :pattern "plan the curve with ?thing")

      (Beat "curve-loan" "curve-loan" mira.id
        "You ask Mira if Nila may use the pencil for the first curve. Mira turns it between her fingers and says yes. ‘Just for the start, then I'd like a turn too.’ Nila agrees at once. Mira holds the pencil out where Nila can see it, but keeps it in her own hand while Nila settles beside the paper. The stone keeps its corner in place."
        "Mira agreed to lend the pencil to Nila."
        :after #("plan-curve")
        :pattern "request a curve loan from ?thing")

      (Beat "curve-end" "curve-end" nila.id
        "Mira puts her pencil into Nila's hand. Nila sets its point on the sheet and draws a long curve, slow at first and then sure. The line bends away from the fold, leaving space on both sides. ‘Water there,’ she says, pointing outside it. Mira leans close. ‘And my road here. Can I have the next turn?’ Nila holds the pencil up for her to see."
        "Nila received Mira's pencil and drew the curve."
        :after #("curve-loan")
        :reveal #(#(pencil.id nila.id))
        :pattern "start the curve with ?thing")

      (Beat "choose-point" "choose-point" nila.id
        "You choose the small point. ‘Then I'll be the one who says where,’ Nila says. She holds a finger above the sheet without touching it. Mira likes the idea of finding the road from a single beginning. Nila suggests holding the sheet up so she can show you the place, but she has not lifted it yet. Mira keeps her pencil in her own hand."
        "The visitor chose a point directed by Nila."
        :after #("compare-starts")
        :group "first-mark"
        :pattern "choose the point with ?thing")

      (Beat "lift-sheet" "lift-sheet" nila.id
        "You steady one edge while Nila lifts the sheet from the slab. She holds it with both hands, the fold running across her palms. The stone stays on the slab beside the invitation. ‘I can turn it a little if that helps,’ she says. She tips the paper toward you, and Mira steps to one side so both of you can see Nila's finger."
        "Nila lifted and holds the sheet."
        :after #("choose-point")
        :reveal #(#(sheet nila.id))
        :pattern "lift the sheet with ?thing")

      (Beat "find-point" "find-point" nila.id
        "Nila puts one fingertip near the middle of the sheet. ‘Here, please. Not at the very edge. I want room for the water to go round it.’ You bring your own finger near hers without marking the paper. Mira squints along the fold. ‘And room for a road on the other side,’ she says. Nila shifts her finger a little and holds it there."
        "Nila showed the visitor where to make the point."
        :after #("lift-sheet")
        :pattern "find the point with ?thing")

      (Beat "point-loan" "point-loan" mira.id
        "You ask to borrow Mira's pencil for the point. ‘All right,’ she says. ‘One point, and then let's see where the road wants to go.’ She keeps the pencil in her hand while Nila gets a firm grip on the sheet. Nila's fingertip is still beside the place she chose. ‘I'll tell you if the paper moves,’ she says. Mira turns the pencil toward you."
        "Mira agreed to lend the pencil to the visitor."
        :after #("find-point")
        :pattern "request a point loan from ?thing")

      (Beat "point-end" "point-end" mira.id
        "Mira passes her pencil to you. Nila holds the sheet steady and points beside the place she chose. You touch the pencil down once, making a small dark point. ‘There!’ Nila says. She turns the sheet toward herself to study it. ‘The water could start here and go this way.’ Mira leans around her shoulder. ‘Then my road can meet it farther on.’"
        "The visitor received Mira's pencil and made the point."
        :after #("point-loan")
        :reveal #(#(pencil.id "pack"))
        :pattern "start the point with ?thing")

      (Beat "why-wait" "why-wait" nila.id
        "‘I didn't want to spoil Mira's start,’ Nila says. ‘I thought arriving early meant I could be ready when she needed me, not that I could make anything up myself.’ She gives a short laugh. ‘I had plenty of time to think about the water, though. Next time I can ask what sort of help she means.’ Mira says, ‘And I can say it better.’"
        "Nila explained why she had waited."
        :after #("read-invitation")
        :pattern "ask ?thing why she waited")

      (Beat "mira-meaning" "mira-meaning" mira.id
        "Mira taps the air, as if the words were written there. ‘I thought help me start meant help me choose, not stand by until I was ready.’ She gives Nila a quick smile. ‘I like your water idea. I didn't have one before you said it.’ Nila answers, ‘I didn't have the road. It needs both, or it might not go anywhere at all.’"
        "Mira explained the invitation she had intended."
        :after #("hear-picture")
        :pattern "ask ?thing what she meant")

      (Beat "listen-street" "listen-street" slab
        "You pause beside the slab. Steps sound on the paving farther along Copper Way, and the breeze brushes the edge of the invitation. Nila listens too. ‘That sounds like someone taking a very long way round,’ she says. Mira makes a quiet tapping sound with two fingers. ‘Those can be the steps on our road.’ For a moment they listen to the real steps together."
        "The visitor and sisters listened to the street."
        :after #("anchor-invitation")
        :pattern "listen beside ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mira.id street.id nila.id street.id}
    :props {pencil.id home.id invitation nila.id sheet nila.id
            slab street.id stone slab}
    :local {invitation (Entity "feature" "the invitation" #("invitation" "paper")
                         "The folded invitation says: Come early and help me start.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing sheet")
                    "A sheet of paper for a picture.")
            slab (Entity "feature" "the paving slab" #("slab" "paving slab")
                   "A flat paving slab beside the public way.")
            stone (Entity "feature" "the small stone" #("stone" "small stone")
                    "A small, smooth stone.")}
    :details {pencil.id "Mira's cream pencil is small, oval and made of wood."}
    :aliases {mira.id #("mira") nila.id #("nila") pencil.id #("pencil")}
    :fixtures [pencil.id invitation sheet slab stone]
    :open-holders {slab "on" sheet "on"}
    :answers {"where is the pencil" pencil-place
              "where is the invitation" invitation-place
              "where is the drawing sheet" sheet-place
              "where is the stone" stone-place
              "what did nila think" nila-thought
              "what did mira offer" pencil-offer
              "what has been drawn" picture-state
              "what did they choose" chosen-start}
    :village v))

(setv common
  #("signal mira about the paper"
    "where is the invitation"
    "anchor the invitation with nila"
    "where is the invitation"
    "read the invitation with nila"
    "hear the picture from mira"
    "trace a bend on slab"
    "invite nila to choose a bend"
    "where is the pencil"
    "ask mira to fetch her pencil"
    "where is the pencil"
    "where is the drawing sheet"
    "unfold the sheet with nila"
    "where is the drawing sheet"
    "compare the starts with mira"))

(setv curve-route
  #("choose the curve with nila"
    "what did they choose"
    "where is the stone"
    "weigh the sheet with mira"
    "where is the stone"
    "plan the curve with nila"
    "request a curve loan from mira"
    "where is the pencil"))

(setv point-route
  #("choose the point with nila"
    "what did they choose"
    "where is the drawing sheet"
    "lift the sheet with nila"
    "where is the drawing sheet"
    "find the point with nila"
    "request a point loan from mira"
    "where is the pencil"))

(setv walkthroughs
  {"curve-end" (+ common curve-route
                  #("start the curve with nila" "where is the pencil"))
   "point-end" (+ common point-route
                  #("start the point with mira" "where is the pencil"))})

(setv optional-walkthroughs
  {"curve-end" (+ common curve-route
                  #("ask nila why she waited"
                    "ask mira what she meant"
                    "listen beside slab"
                    "start the curve with nila"
                    "where is the pencil"))
   "point-end" (+ common point-route
                  #("listen beside slab"
                    "ask mira what she meant"
                    "ask nila why she waited"
                    "start the point with mira"
                    "where is the pencil"))})
