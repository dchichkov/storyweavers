"The stripe in front of Lily's lead."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "birchfield-lily-lead")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      lily (v.fact "birchfield-lily")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold")
      corner (v.fact "orchard-bank")
      ledge "lily-stripe-ledge"
      card "lily-stripe-card"
      patch "lily-stripe-patch"
      tray "lily-stripe-tray"
      stone "lily-stripe-stone")

(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (get lily.fields "pronouns") "it")))
(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.attribute "trim") "gray")))
(assert (and (= (lead.one "owner") anwar.id)
             (= (lead.one "used-with") lily.id)
             (lead.allowed? "shift" anwar.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in corner.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("birchfield-lily-lead" "anwar-hess" "naji-hess"
                     "birchfield-lily" "birchfield-25-lime-fold"
                     "lime-fold" "orchard-bank"))

(defn lead-place [w]
  (at-item w lead.id))

(defn card-place [w]
  (at-item w card))

(defn naji-place [w]
  (at-item w naji.id))

(defn stripe-state [w]
  (cond
    (in "move-card" w.story)
      "The striped card is off the ledge. The lead is no longer hidden by it."
    (in "move-lead" w.story)
      "The lead is on the tray, away from the striped card. The card remains on the ledge."
    (in "side-view" w.story)
      "From beside the ledge you saw that the dark stripe was on the card in front of the lead."
    (in "corner-view" w.story)
      "From the corner Naji could see a dark line, but not which thing it was on."
    True
      "A dark line seems to cross the lead. You haven't checked which thing the line is on."))

(defn naji-view [w]
  (cond
    (in "side-view" w.story)
      "At the corner Naji couldn't tell which thing held the line. Later, beside the ledge, he saw the card in front of the lead."
    (in "corner-view" w.story)
      "At the corner Naji saw the dark line, but he couldn't tell whether it was on the lead or the card."
    (in "send-corner" w.story)
      "Naji went to the corner to check his first guess. You haven't heard what he saw there yet."
    (in "first-line" w.story)
      "Naji first thought the lead had split where the dark line showed."
    True
      "Naji is looking at a dark line near Lily's lead."))

(defn chosen-plan [w]
  (cond
    (in "stone-card" w.story)
      "The card is on the patch with a stone on it; the lead is on the ledge."
    (in "move-card" w.story)
      "The card is on the patch; the lead is still on the ledge."
    (in "move-lead" w.story)
      "Anwar moved the lead to the tray; the striped card is still on the ledge."
    (in "choose-card" w.story)
      "You chose to move the card. It is still on the ledge for now."
    (in "choose-tray" w.story)
      "You chose the tray. Anwar hasn't moved the lead yet."
    (in "two-ways" w.story)
      "You can move the card aside or ask Anwar to move his lead to the tray."
    True
      "No one has chosen a way to separate the lead from the card."))

(setv story-type
  (connected-story
    "The Stripe in Front of Lily's Lead"
    street.id
    "‘It's split!’ Naji points at Lily's lead. A dark line seems to cross the tan strap on a low ledge on Lime Fold. Anwar has brought the lead outside for Lily, but he stops before attaching it. A striped card stands in front of part of the strap. Lily waits beside him, its blue collar bright in the soft light."
    "Find out what the dark line belongs to, then separate the card and the lead in one of two ways."
    {"card-end" #("card-aside"
                  "The card stays on the patch under the stone. Anwar can reach the clear lead on the ledge when he is ready.")
     "tray-end" #("lead-on-tray"
                  "The lead stays on the tray, away from the card. Anwar has room to pick it up when he is ready.")}
    #(
      (Beat "first-line" "hear-line" naji.id
        "Naji bends close, then pulls back. ‘There. Doesn't that look like a split?’ His finger stops short of the strap. He wants Lily to have a walk, but he doesn't want the lead to come apart. Anwar looks where Naji points. The card hides a narrow part of the tan nylon, and its dark stripe seems to meet the line."
        "Naji thought the lead might be split."
        :pattern "ask ?thing about the line")

      (Beat "lead-owner" "hear-owner" anwar.id
        "‘It's mine,’ Anwar says, in a soft voice. ‘I brought it out for Lily. I'll move it if we need to.’ He does not pick it up. Lily noses toward his boot, and he gives it room to stand. He wants to see the strap properly before the walk, rather than decide from a dark line at a distance."
        "Anwar will handle his own lead."
        :after #("first-line")
        :pattern "ask ?thing about the lead")

      (Beat "send-corner" "send-corner" naji.id
        "Naji looks toward the corner of Orchard Bank. ‘I thought I could see it from there before I came up,’ he says. You suggest that he check again, and he walks to the corner. From the ledge his small figure is easy to see, but his face is too far away to read. Anwar stays with Lily beside the lead."
        "Naji went to the corner for another view."
        :after #("lead-owner")
        :reveal #(#(naji.id corner.id))
        :pattern "send ?thing to the corner")

      (Beat "corner-view" "compare-distance" naji.id
        "At the corner Naji squints back toward the ledge. ‘I can see a dark line. I can't see whether it's on the lead or that card.’ He gives a short laugh. ‘I said it was split too quickly.’ The card and strap are too close together to make out from here. Naji walks back to Anwar; you can follow him."
        "Naji found that distance did not settle his guess."
        :after #("send-corner")
        :reveal #(#(naji.id street.id))
        :pattern "compare the distant view with ?thing")

      (Beat "side-view" "sight-side" ledge
        "You step beside the low ledge and sight along it. From here the dark stripe is plainly on the card, which stands in front of the lead. The card still hides a narrow part of the strap. Naji leans to the same side. ‘Oh. I was looking through one thing at another,’ he says. Anwar asks how you would separate them."
        "The side view showed the stripe on the card."
        :after #("corner-view")
        :pattern "sight the lead beside ?thing")

      (Beat "two-ways" "discuss-separation" anwar.id
        "Anwar points to a clear patch beside the ledge and to a shallow tray nearby. ‘You could slide the card onto that patch,’ he says. ‘Or I could lift my lead onto the tray.’ Naji likes the tray because the strap would be easy to see against it. Anwar likes the clear ledge. Neither the card nor the lead moves while you decide."
        "Anwar offered two ways to separate the objects."
        :after #("side-view")
        :pattern "discuss the two ways with ?thing")

      (Beat "choose-card" "choose-card" anwar.id
        "You choose to move the card to the patch. ‘That leaves the lead where I set it,’ Anwar says. Naji looks at the card's lower edge and points out a way to slide it without touching the strap behind it. The card still stands on the ledge. Anwar waits beside Lily while you get a hand near the card."
        "The card was chosen for moving, but remains on the ledge."
        :after #("two-ways") :group "separation"
        :pattern "ask ?thing to clear the card")

      (Beat "move-card" "slide-card" card
        "You slide the striped card sideways and down onto the clear patch. Its edge makes a dry sound against the ledge. The lead stays where Anwar put it, no longer hidden behind the card. Naji follows the dark stripe with his finger. ‘It came away with the card!’ he says. Lily turns an ear toward the sound and stays by Anwar."
        "The card moved to the patch; the lead stayed on the ledge."
        :after #("choose-card")
        :reveal #(#(card patch))
        :pattern "slide ?thing aside")

      (Beat "card-check" "check-clear-lead" anwar.id
        "Anwar bends over the lead without moving it. He follows the tan strap with his eyes, then turns the part that had been hidden so he can see it. ‘No dark line on this part,’ he says. Naji looks too. The gray trim and plain nylon are clear of the card. Anwar leaves the lead on the ledge afterward."
        "Anwar checked the uncovered part and left the lead on the ledge."
        :after #("move-card")
        :pattern "ask ?thing to check the lead")

      (Beat "stone-card" "weight-card" stone
        "The card lifts at one corner in the breeze. You set the small stone on it, and the corner settles against the patch. Naji crouches to see the stripe under the edge of the stone. ‘Still there,’ he says. Anwar smiles. The card is away from his lead, and the stone holds it where it can be seen."
        "The stone now holds the card on the patch."
        :after #("card-check")
        :reveal #(#(stone card))
        :pattern "weight the card with ?thing")

      (Beat "card-end" "finish-card" anwar.id
        "Anwar reaches toward the ledge, then waits as Lily turns to look up at him. ‘There's no hurry,’ he says. Naji stands beside the patch, looking from the dark stripe to the plain strap. Anwar can take his lead from the ledge when he is ready; for this moment it remains there, clear of the card."
        "The card is held aside and the lead remains on the ledge."
        :after #("stone-card")
        :pattern "finish beside the clear lead with ?thing")

      (Beat "choose-tray" "choose-tray" naji.id
        "You choose Naji's tray idea. He sets a hand beside it to show Anwar the open space, but does not touch the lead. ‘The pale bottom will make it easy to see,’ he says. Anwar nods and looks for a good grip on the strap. For now the lead and the striped card are both still on the ledge."
        "The tray was chosen, but the lead remains on the ledge."
        :after #("two-ways") :group "separation"
        :pattern "ask ?thing to choose the tray")

      (Beat "move-lead" "lift-lead" anwar.id
        "Anwar lifts his lead off the ledge and lays it in the shallow tray. The strap makes a soft loop against the pale bottom. The striped card remains standing on the ledge. Naji moves closer to the tray, careful not to block Anwar's view. Lily watches Anwar's hand, then sniffs the air above the pavement."
        "Anwar moved his lead to the tray."
        :after #("choose-tray")
        :reveal #(#(lead.id tray))
        :pattern "ask ?thing to lift the lead")

      (Beat "tray-view" "sight-tray" tray
        "You look down at the loop of nylon against the tray. The part that was behind the card is visible now; there is no dark stripe across it. Naji looks from the tray to the ledge. ‘The line didn't come with the lead,’ he says. Anwar turns the loop a little, then leaves the lead in the tray."
        "The tray view showed the lead without the dark stripe."
        :after #("move-lead")
        :pattern "sight the lead on ?thing")

      (Beat "card-compare" "compare-card" naji.id
        "Naji goes to the ledge and points at the dark stripe on the card. ‘Here it is. I was so sure it was on the lead.’ From his new place he can see the card and the tray as two separate things. Anwar asks him to look once more at the strap, and Naji nods toward its plain tan face."
        "Naji compared the stripe on the card with the lead on the tray."
        :after #("tray-view")
        :pattern "compare the stripe with ?thing")

      (Beat "tray-end" "finish-tray" anwar.id
        "Anwar stands beside the tray, with Lily close to his boot. ‘I can pick it up from here,’ he says. Naji gives the card one last sideways look and grins at the dark stripe. The lead remains in its loose loop on the tray, while the card stands on the ledge. Anwar waits for Lily to look up at him."
        "The lead remains on the tray and the card on the ledge."
        :after #("card-compare")
        :pattern "finish beside the tray with ?thing")

      (Beat "nylon-detail" "ask-nylon" anwar.id
        "Anwar describes the lead he brought out: tan nylon, gray trim, and plain faces. ‘I know the feel of it in my hand,’ he says, ‘but I still want to see the part the card covered.’ He rubs a thumb against his finger as if feeling the strap. Lily watches his hand, then looks toward the street."
        "Anwar described the lead's material and appearance."
        :after #("lead-owner")
        :pattern "ask ?thing about the nylon")

      (Beat "corner-detail" "ask-corner" naji.id
        "‘From the corner it was just a dark line,’ Naji says. He holds a finger at arm's length, then brings it close to his eye. ‘I could see where to look, but not which thing had the mark. I should have said I wasn't sure.’ He sounds more interested than bothered now, and lets his hand fall."
        "Naji described the limit of his earlier view from the corner."
        :after #("corner-view")
        :pattern "ask ?thing about the corner")

      (Beat "lily-detail" "ask-lily" anwar.id
        "Anwar glances at Lily. ‘It likes to take its time with me,’ he says. Lily's ears move at his voice, and it looks up at him. He keeps his voice soft. ‘I brought the lead for a walk. We can wait a little while we look at it.’ Naji makes a quiet sound, and Lily turns toward him."
        "Anwar spoke about Lily and the planned walk."
        :after #("lead-owner")
        :pattern "ask ?thing about lily")

      (Beat "side-detail" "ask-side" naji.id
        "Naji holds one hand in front of the other. ‘From the side I could see the card was in front,’ he says. He moves his hands apart and peers between them. ‘That showed me where the stripe was. It didn't show the bit of lead the card had covered.’ He lowers his hands and looks at you for an answer."
        "Naji explained what the side view did and did not show."
        :after #("side-view")
        :pattern "ask ?thing about the side view")

      (Beat "walk-detail" "ask-walk" anwar.id
        "‘I wanted a little walk with Lily,’ Anwar says. ‘Naji called me back to look before I attached the lead.’ He smiles at Naji. ‘You were right to ask me to stop, even if that line wasn't what you thought.’ Naji lifts and lowers his shoulders a little. Lily stands between them, its long tail moving against Anwar's boot."
        "Anwar remembered why he stopped before the walk."
        :after #("corner-view")
        :pattern "ask ?thing about the walk")
      )
    :rooms [street.id corner.id home.id]
    :closed [home.id]
    :cast {anwar.id street.id naji.id street.id lily.id street.id}
    :props {lead.id ledge
            ledge street.id
            card ledge
            patch street.id
            tray street.id
            stone street.id}
    :local {ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge beside the public path, with room for the lead and card.")
            card (Entity "feature" "the striped card" #("card")
                   "A stiff card with a dark stripe.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the ledge.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a pale bottom.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone, heavy enough to hold down the card.")}
    :details {lead.id "A small tan nylon lead with gray trim and plain faces."
              lily.id "Lily is a small dog with a blue collar and a long tail."
              street.id "Lime Fold has a paved path and a low curb. Orchard Bank meets it at the corner."
              corner.id "From the corner of Orchard Bank the ledge on Lime Fold is visible at a distance."}
    :aliases {anwar.id #("anwar")
              naji.id #("naji")
              lily.id #("lily")
              lead.id #("lead")}
    :fixtures [lead.id ledge card patch tray stone]
    :open-holders {ledge "on" patch "on" tray "on" card "on"}
    :answers {"where is lilys lead" lead-place
              "where is the striped card" card-place
              "where is naji" naji-place
              "what happened to the stripe" stripe-state
              "what did naji see" naji-view
              "what is the plan" chosen-plan}
    :village v))

(setv common
  #("ask naji about the line"
    "ask anwar about the lead"
    "where is lilys lead"
    "send naji to the corner"
    "go to orchard bank"
    "compare the distant view with naji"
    "go to lime fold"
    "sight the lead beside the ledge"
    "discuss the two ways with anwar"))

(setv card-route
  #("ask anwar to clear the card"
    "what is the plan"
    "slide striped card aside"
    "where is the striped card"
    "ask anwar to check the lead"
    "weight the card with stone"
    "finish beside the clear lead with anwar"))

(setv tray-route
  #("ask naji to choose the tray"
    "what is the plan"
    "ask anwar to lift the lead"
    "where is lilys lead"
    "sight the lead on the tray"
    "compare the stripe with naji"
    "finish beside the tray with anwar"))

(setv walkthroughs
  {"card-end" (+ common card-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("ask anwar about the nylon"
        "ask naji about the corner"
        "ask anwar about lily"
        "ask naji about the side view"
        "ask anwar about the walk"
        "what did naji see"
        "what happened to the stripe")
      card-route)
   "tray-end"
   (+ common
      #("ask anwar about lily"
        "ask naji about the side view"
        "ask anwar about the walk")
      tray-route)})
