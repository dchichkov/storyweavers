"A blue edge on Dock Leaf."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "asha-finn-satchel")
      asha (v.fact "asha-finn")
      orla (v.fact "orla-finn")
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      curb "asha-edge-curb"
      stone "asha-edge-stone"
      slip "asha-edge-slip"
      card "asha-edge-card")

(assert (and (= (satchel.one "owner") asha.id)
             (= (satchel.one "kept-at") home.id)
             (satchel.allowed? "shift" asha.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "face") "plain")
             (= (satchel.attribute "back") "plain")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))
(assert (and (= (get asha.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")
             (in asha.id (orla.targets "child"))))

(setv entry-room street.id
      anchor-facts #("asha-finn-satchel" "asha-finn" "orla-finn"
                     "northmere-25-dock-leaf" "dock-leaf"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn slip-place [w]
  (at-item w slip))

(defn card-place [w]
  (at-item w card))

(defn line-story [w]
  (cond
    (in "read-edge" w.story)
      "The blue arrow was on the slip, not on the satchel. You saw it before Asha tucked the slip inside."
    (in "lift-satchel" w.story)
      "The blue edge is on the slip under the satchel. You haven't read the edge yet."
    (in "orla-guess" w.story)
      "Orla thought the blue edge might be a thread in the satchel's seam. She hasn't seen the whole edge."
    True
      "A little blue edge shows beside the satchel. You can't yet tell what it belongs to."))

(defn choice-story [w]
  (cond
    (in "stone-slip" w.story)
      "Asha set the satchel and the slip on the low stone. The slip is spread beside the bag."
    (in "stone-bag" w.story)
      "Asha set the satchel on the low stone and took the slip into her hand."
    (in "stone-choice" w.story)
      "Asha agreed to use the stone, but she hasn't moved the satchel there yet."
    (in "hand-slip" w.story)
      "Asha gave you the slip. She kept the satchel."
    (in "hand-open" w.story)
      "Asha took the slip out and has it in her hand. She kept the satchel."
    (in "hand-choice" w.story)
      "Asha agreed to keep the satchel and give you the slip, but she hasn't taken the slip out yet."
    True
      "Asha hasn't chosen where to leave the slip for the next look."))

(defn view-story [w]
  (cond
    (in "test-seam" w.story)
      "From one place the card's shadow crossed the seam; from the other it did not. Asha turned the bag as well."
    (in "shift-card" w.story)
      "You moved the card to the stone. From one place its shadow crossed the seam; from the other it did not."
    (in "read-edge" w.story)
      "You saw the arrow on the slip. You haven't tried the card against the seam."
    True
      "You haven't yet compared the seam from the two places."))

(setv story-type
  (connected-story
    "Asha and the Blue Edge"
    street.id
    "Asha's gray satchel gives a little jump on the curb. A blue edge sticks out from under it, and Orla says, ‘Oh! Is that coming out of your bag?’ Asha reaches for the edge as the breeze lifts it. You are on Dock Leaf, outside the Finn family home. A low stone and a white card lie nearby."
    "Find out what the blue edge belongs to, then help Asha make a place for another look."
    {"stone-end" #("slip-on-stone" "The slip lies open beside Asha's satchel on the stone.")
     "hand-end" #("slip-in-hand" "You have the folded slip; Asha has her satchel.")}
    #(
      (Beat "steady-corner" "steady-corner" asha.id
        "You hold one finger on the little corner before it can lift again. The satchel stays where it is. Asha crouches beside you, her black hair falling forward. ‘Thanks. I only put my bag down for a moment,’ she says. ‘I didn't see that underneath it.’ Orla bends to look, careful not to put her foot on the corner."
        "You held the loose corner against the curb."
        :pattern "hold the corner with ?thing")

      (Beat "orla-guess" "orla-guess" orla.id
        "Orla peers over the rounded edge of the bag. ‘It looks like a blue thread coming out of the seam,’ she says softly. ‘Perhaps the bag is coming apart.’ Asha presses her lips together. ‘But my bag is gray all over.’ From where you stand, the blue and the seam seem to meet. Neither of you can see what is under the bag."
        "Orla guessed that the blue edge was a thread in the seam."
        :after #("steady-corner")
        :pattern "guess the blue line with ?thing")

      (Beat "lift-satchel" "lift-satchel" asha.id
        "‘I'll lift it,’ Asha says. She takes her satchel off the curb and holds it against her side. A small paper slip lies where the bag was, its blue edge now clear of the seam. Orla gives a short laugh. ‘I was wrong. That isn't your thread at all.’ The breeze begins to turn one corner of the slip."
        "Asha lifted her satchel, revealing the slip."
        :after #("orla-guess")
        :reveal #(#(satchel.id asha.id))
        :pattern "lift the satchel with ?thing")

      (Beat "read-edge" "read-edge" slip
        "You lean close. The blue line ends in a point: it is an arrow along the edge of the slip, not a loose thread. Before you can turn the paper over, the breeze lifts it. Asha catches it and tucks it into her satchel. ‘I don't want it to blow away while we work this out,’ she says. The arrow is hidden again."
        "You saw the blue arrow before Asha tucked the slip into her satchel."
        :after #("lift-satchel")
        :reveal #(#(slip satchel.id))
        :pattern "read the blue edge on ?thing")

      (Beat "shift-card" "shift-card" card
        "The white card is still on the paving. You set it against the low stone, where its edge throws a narrow shadow. Asha holds her satchel near it. From beside the curb, the shadow crosses the seam; from beside the stone, it falls clear. Orla moves between the two places and says, ‘There! I would have said that line belonged to the bag, too.’"
        "You moved the card to the stone and compared its shadow from two places."
        :after #("read-edge")
        :reveal #(#(card stone))
        :pattern "set the shadow with ?thing")

      (Beat "test-seam" "test-seam" asha.id
        "Asha turns the satchel slowly in her hands while you stay beside the stone. The shadow slides across the gray cloth and off its round edge. ‘That line moves, but my seam doesn't,’ she says. Orla steps back toward the curb and sees the two meet again for a moment. Asha grins. ‘Now I can make it look joined on purpose.’"
        "Asha turned the satchel while you watched the shadow and seam."
        :after #("shift-card")
        :pattern "turn the seam with ?thing")

      (Beat "compare-plans" "compare-plans" asha.id
        "‘I want another look at the arrow,’ Asha says, ‘but I want my bag close, too.’ She points to the low stone. She could set both there, with the paper spread beside the bag. Or she could keep the bag and hand you the slip to fold and hold. Orla says the stone has room for both. Asha asks which way you would like to help."
        "Asha offered two ways to keep the slip and satchel close."
        :after #("test-seam")
        :pattern "weigh the two places with ?thing")

      (Beat "stone-choice" "stone-choice" asha.id
        "You suggest the stone. Asha looks at its broad top and nods. ‘Then I can see the arrow and the bag together,’ she says. Orla shifts a little so Asha has room to reach it. The satchel is still in Asha's hands and the slip is still inside it. Asha asks you to keep the card where it is for the moment."
        "Asha chose the stone; neither the satchel nor the slip has moved yet."
        :after #("compare-plans")
        :group "edge-choice"
        :pattern "choose the stone with ?thing")

      (Beat "stone-bag" "stone-bag" asha.id
        "Asha takes the slip out of the satchel and holds it in one hand. With the other she sets her bag on the stone, clear of the card. The cloth settles against the cool surface. ‘It fits,’ she says, then lifts the slip so its edge won't catch under the bag again. Orla watches the paper, ready to say if the breeze catches it."
        "Asha put the satchel on the stone and took the slip into her hand."
        :after #("stone-choice")
        :reveal #(#(satchel.id stone) #(slip asha.id))
        :pattern "settle the satchel with ?thing")

      (Beat "stone-slip" "stone-slip" asha.id
        "Asha spreads the slip on the stone beside her satchel. The blue arrow points along the paper's edge, away from the bag. She rests one finger on the other end until the breeze falls. ‘Now there's a gap between them,’ she says. You can see the paper and the plain gray cloth separately, without asking her to lift the bag again."
        "Asha spread the slip beside the satchel on the stone."
        :after #("stone-bag")
        :reveal #(#(slip stone))
        :pattern "spread the slip with ?thing")

      (Beat "stone-view" "stone-view" orla.id
        "Orla looks from the curb and then from the stone. ‘The arrow still points the same way,’ she says. ‘It's only my place that's changed.’ Asha lets her lift her finger from the slip; it stays flat for this look. The card's shadow reaches across one corner of the stone, but it does not join the paper to the bag."
        "Orla checked the spread slip from both places."
        :after #("stone-slip")
        :pattern "check the open view with ?thing")

      (Beat "stone-end" "stone-end" asha.id
        "Asha smiles at the small space between the two things. ‘I like being able to see both at once,’ she says. She leaves the satchel and the slip on the stone for now. Orla points out the arrow's blue tip, and Asha traces its direction in the air without touching the paper. The card remains propped at the other end."
        "Asha left her satchel and the open slip on the stone."
        :after #("stone-view")
        :pattern "finish beside the stone with ?thing")

      (Beat "hand-choice" "hand-choice" asha.id
        "You offer to hold the slip while Asha keeps her bag. ‘Yes, please,’ she says. ‘Then I can carry the bag without putting the paper under it again.’ Orla offers to hold the card steady if the breeze returns. Asha still has the satchel, and the slip is still tucked inside. She has not handed the paper to you yet."
        "Asha chose to keep the satchel and let you hold the slip."
        :after #("compare-plans")
        :group "edge-choice"
        :pattern "choose the folded slip with ?thing")

      (Beat "hand-open" "hand-open" asha.id
        "Asha opens her satchel and takes the slip out. She holds it by two corners, with the blue arrow facing you, while the bag rests against her side. ‘There it is again,’ she says. Orla comes nearer for a look but keeps her hands at her sides. The arrow is still on the paper, although the satchel has turned since you first saw it."
        "Asha took the slip from her satchel and held it up."
        :after #("hand-choice")
        :reveal #(#(slip asha.id))
        :pattern "bring out the arrow with ?thing")

      (Beat "hand-slip" "hand-slip" asha.id
        "Asha passes the slip into your hand. You take it by the plain end, leaving the blue arrow uncovered. ‘You can fold it if you like,’ she says. ‘I can still see which way it points.’ She keeps the satchel against her side. Orla watches the handoff and then steps away from the card, which stays against the stone."
        "Asha handed you the slip and kept her satchel."
        :after #("hand-open")
        :reveal #(#(slip "pack"))
        :pattern "receive the slip from ?thing")

      (Beat "hand-fold" "hand-fold" slip
        "You fold the plain end of the slip over once, leaving the blue point showing. It fits between your fingers without covering the arrow. Asha tips her head to see it from beside the curb, then joins you beside the stone. ‘It still looks like an arrow from here,’ she says. Orla smiles. ‘That is a better guess than mine was.’"
        "You folded the slip with its blue point still showing."
        :after #("hand-slip")
        :carry #(slip)
        :pattern "fold the plain end of ?thing")

      (Beat "hand-end" "hand-end" asha.id
        "Asha touches the round edge of her satchel. ‘I'll keep this with me. Can you hold the slip a little longer?’ You show her the blue point between your fingers. Orla makes a small arrow in the air with hers, this time well away from the bag. Asha laughs and follows its direction toward the open stretch of Dock Leaf."
        "You kept the folded slip while Asha held her satchel."
        :after #("hand-fold")
        :pattern "finish with the folded slip with ?thing")

      (Beat "bag-voice" "bag-voice" asha.id
        "‘My satchel is small, but it carries what I need,’ Asha says. ‘I know the feel of the cloth. When Orla said a thread was coming out, I wanted to look before I pulled anything.’ She draws a round shape in the air with her finger. ‘The edge is easy to follow. I just couldn't see what was under it.’"
        "Asha explained why she wanted a closer look at her satchel."
        :after #("orla-guess")
        :pattern "ask ?thing about her satchel")

      (Beat "wrong-guess" "wrong-guess" orla.id
        "Orla gives you a quick smile. ‘I saw the blue beside the seam and thought they were joined. I spoke before Asha lifted the bag.’ She touches her own sleeve, then lets it fall. ‘When she lifted it, the blue stayed with the paper. I didn't have to pull at her bag to find that out.’"
        "Orla described her earlier guess and what changed her mind."
        :after #("lift-satchel")
        :pattern "ask ?thing about her guess")

      (Beat "arrow-memory" "arrow-memory" asha.id
        "Asha points along an imaginary edge on her palm. ‘The blue went this way, and the point was at the end. For a moment I thought it was just a line, too.’ She turns her palm over. ‘We didn't see the other side before I caught it. I'm glad you had time to see the point.’"
        "Asha recalled the arrow and the side you saw."
        :after #("read-edge")
        :pattern "ask ?thing about the arrow")

      (Beat "shadow-memory" "shadow-memory" orla.id
        "‘I liked that bit with the card,’ Orla says. ‘From beside the curb, the shadow and the seam met. From beside the stone, I could see the space between them.’ She moves her finger across her palm and stops short of the edge. ‘I had to move myself to see the difference, not just lean closer from the same place.’"
        "Orla described the two places used to check the shadow."
        :after #("shift-card")
        :pattern "ask ?thing about the shadow")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {asha.id street.id orla.id street.id}
    :props {satchel.id curb
            curb street.id
            stone street.id
            slip curb
            card street.id}
    :local {curb (Entity "feature" "the curb" #("curb")
                   "A low curb beside the paving.")
            stone (Entity "feature" "the low stone" #("stone")
                    "A broad, low stone beside the public path.")
            slip (Entity "item" "the paper slip" #("slip" "paper")
                   "A small paper slip with a blue arrow along one edge.")
            card (Entity "feature" "the white card" #("card")
                   "A plain white card with a straight edge.")}
    :details {satchel.id "A small gray cloth satchel, with a plain face, a plain back and a round edge."
              street.id "Paving runs past 25 Dock Leaf. A low curb and a stone catch the soft light."}
    :aliases {asha.id #("asha")
              orla.id #("orla")
              satchel.id #("satchel" "bag")}
    :fixtures [satchel.id curb stone slip card]
    :open-holders {curb "on" stone "on"}
    :holder-covers {curb satchel.id}
    :answers {"where is ashas satchel" satchel-place
              "where is the slip" slip-place
              "where is the card" card-place
              "what is the blue line" line-story
              "what did asha choose" choice-story
              "what changed the view" view-story}
    :village v))

(setv common
  #("hold the corner with asha"
    "where is ashas satchel"
    "where is the slip"
    "guess the blue line with orla"
    "what is the blue line"
    "lift the satchel with asha"
    "where is ashas satchel"
    "where is the slip"
    "what is the blue line"
    "read the blue edge on slip"
    "where is the slip"
    "what is the blue line"
    "where is the card"
    "set the shadow with card"
    "where is the card"
    "what changed the view"
    "turn the seam with asha"
    "weigh the two places with asha"))

(setv walkthroughs
  {"stone-end"
    (+ common
      #("choose the stone with asha"
        "what did asha choose"
        "where is ashas satchel"
        "where is the slip"
        "settle the satchel with asha"
        "where is ashas satchel"
        "where is the slip"
        "what did asha choose"
        "spread the slip with asha"
        "where is the slip"
        "what did asha choose"
        "check the open view with orla"
        "finish beside the stone with asha"))
   "hand-end"
    (+ common
      #("choose the folded slip with asha"
        "what did asha choose"
        "where is the slip"
        "bring out the arrow with asha"
        "where is the slip"
        "what did asha choose"
        "receive the slip from asha"
        "where is the slip"
        "where is ashas satchel"
        "what did asha choose"
        "fold the plain end of slip"
        "finish with the folded slip with asha"))})

(setv optional-walkthroughs
  {"stone-end"
    (+ common
      #("ask asha about her satchel"
        "ask orla about her guess"
        "ask asha about the arrow"
        "ask orla about the shadow"
        "choose the stone with asha"
        "settle the satchel with asha"
        "spread the slip with asha"
        "check the open view with orla"
        "finish beside the stone with asha"))
   "hand-end"
    (+ common
      #("choose the folded slip with asha"
        "bring out the arrow with asha"
        "receive the slip from asha"
        "ask asha about her satchel"
        "ask orla about her guess"
        "ask asha about the arrow"
        "ask orla about the shadow"
        "fold the plain end of slip"
        "finish with the folded slip with asha"))})
