"A welcome that travels farther than its makers expected."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "coppermead-21-copper-way-doormat")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      selma (v.fact "selma-kaur")
      bend "welcome-bend"
      gutter "welcome-gutter"
      path "welcome-walk"
      verge "welcome-verge"
      tray "welcome-tray"
      card "welcome-card")

(assert (= (mat.one "owner") home.id))
(assert (= (mat.attribute "base") "coir"))
(assert (not (mat.allowed? "shift" mira.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (= (get mira.fields "pronouns") "she")
             (= (get nila.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("coppermead-21-copper-way-doormat"
                     "coppermead-21-copper-way" "copper-way"
                     "mira-kaur" "nila-kaur" "selma-kaur"))

(defn card-place [w]
  (at-item w card))

(defn tray-place [w]
  (cond
    (in "clear-walk" w.story)
      "The tray is on the verge, clear of the paved walk."
    (in "try-tray" w.story)
      "The tray is on the paved walk. It makes the space narrower."
    True "Nila has the tray. She has not set it down."))

(defn selma-place [w]
  (if (in "late-arrival" w.story)
    "Selma has come around the bend and is with you on Copper Way."
    "Selma is still out of sight around the bend."))

(defn welcome-plan [w]
  (cond
    (in "hand-over" w.story)
      "Selma has the folded card in her hand."
    (in "display-card" w.story)
      "The open card is on the tray at the verge."
    (in "choose-hand" w.story)
      "Mira chose to hand Selma the card. It has not been handed over yet."
    (in "choose-tray" w.story)
      "Mira chose the tray for the card. It is not on the tray yet."
    (in "make-plan" w.story)
      "Mira is deciding between the tray and a card in Selma's hand."
    (in "late-arrival" w.story)
      "Selma has arrived before the welcome was ready. Mira has not chosen how to show it."
    True "Mira and Nila are preparing a surprise for Selma."))

(defn mat-story [w]
  (if (in "hear-mat" w.story)
    "Mira tried the card on the mat inside. A breeze carried it out when the door opened. The mat stayed on the floor."
    "Mira has not yet told you how the card reached the gutter."))

(defn card-story [w]
  (cond
    (in "fold-card" w.story) "The card has been folded once, with the words inside."
    (in "smooth-card" w.story) "You smoothed the card. Its writing is still readable."
    (in "lift-card" w.story) "You lifted the card, but have not smoothed it yet."
    True "The card has a damp edge and a fold from its fall."))

(setv story-type
 (connected-story
  "Selma and the Card That Would Not Wait"
  road.id
  "A card glides over Copper Way and comes to rest at the gutter. Mira reaches after it, then stops. Nila stands beside her with a small tray in her hands. Around the bend, Selma is on her way home. The sisters had meant to give her a surprise welcome; now the card is out in the open, and there is not much time."
  "Help Mira and Nila make a welcome for Selma without leaving their things in the public walk."
  {"tray-end" #("welcome-on-tray" "The card stays open on the tray at the verge.")
   "hand-end" #("welcome-in-hand" "Selma keeps the folded card in her hand.")}
  #(
    (Beat "notice-card" "notice-card" mira.id
      "Mira points at the card, her hand still out. ‘That was meant to be a surprise for Gran. It says welcome home, and I drew the three of us on it.’ A dark line of water has caught one corner. She wants the writing saved, but she does not want to step into the gutter after it without looking first."
      "Mira showed you the fallen welcome card."
      :pattern "hear about the card from ?thing")

    (Beat "try-tray" "try-tray" nila.id
      "Nila puts the tray on the paved walk. ‘There. We can set the card up high enough for Gran to see.’ A passer comes around it, taking a sideways step near the curb. Nila watches the tray wobble as a boot passes. ‘Oh. I thought there was more room than that.’ She looks at the narrow space again."
      "Nila's first place for the tray made the walk narrower."
      :after #("notice-card") :reveal #(#(tray path))
      :pattern "try the tray with ?thing")

    (Beat "clear-walk" "clear-walk" tray
      "You lift the tray from the walk and set it on the verge, beside the hedge. It sits flat there, with the paved space open again. Nila steps past it without having to turn sideways. ‘Better,’ she says. ‘I was watching the card and not the people.’ Mira smiles, but keeps an eye on the damp corner in the gutter."
      "You moved the tray from the walk to the verge."
      :after #("try-tray") :reveal #(#(tray verge))
      :pattern "shift ?thing to the verge")

    (Beat "hear-mat" "hear-mat" mira.id
      "‘I put the card on our doormat inside,’ Mira says. ‘I thought Gran would see it when she came in.’ When the door opened, a breeze lifted the paper and sent it down the front path. The brown coir mat stayed on the floor. Mira makes a face. ‘I picked a place for wiping boots, not for holding paper.’"
      "Mira explained how the card blew from the mat."
      :after #("clear-walk")
      :pattern "hear the mat story from ?thing")

    (Beat "agree-lift" "agree-lift" mira.id
      "Mira crouches where she can see the card without reaching into the gutter. ‘Please lift it by the dry side,’ she says. ‘The wet bit has the end of my drawing on it.’ Nila offers the tray for later, now that it is off the walk. Mira wants to see whether her words can still be read before deciding what to do."
      "Mira asked you to lift the card by its dry side."
      :after #("hear-mat")
      :pattern "offer to rescue the card to ?thing")

    (Beat "lift-card" "lift-card" card
      "You catch the dry edge and lift the card out of the gutter. A drop hangs from the other corner, then falls onto the paving. Mira leans close enough to read the first word. ‘Welcome is still there,’ she says. Nila keeps the tray where it is, leaving both hands free for you to hold the card."
      "You lifted the card and carry it."
      :after #("agree-lift") :reveal #(#(card "pack"))
      :pattern "lift ?thing by the dry edge")

    (Beat "smooth-card" "smooth-card" card
      "You gently smooth the fold with a fingertip. The paper is soft at one corner, but Mira's writing can be read, and the three figures still have their heads. ‘I gave Gran a very large hat,’ Mira says. Nila looks at the drawing and grins. ‘That's her hair.’ Mira turns the card toward herself and considers this."
      "You smoothed the card and found its writing readable."
      :after #("lift-card") :carry #(card)
      :pattern "smooth ?thing with a finger")

    (Beat "late-arrival" "late-arrival" nila.id
      "Nila looks up. ‘Gran! You're early.’ Selma comes around the bend, boots tapping on the paving, before the sisters have settled their surprise. She has been delayed on her way back and expected to find them at home. Mira turns the card so its writing faces her. Nila moves beside the hedge, making room for Selma to join them."
      "Selma arrived before the welcome was ready."
      :after #("smooth-card") :reveal #(#(selma.id road.id))
      :pattern "spot the arrival with ?thing")

    (Beat "greet-selma" "greet-selma" selma.id
      "Selma stops beside the sisters. ‘I meant to be back before you came looking for me,’ she says. She glances at the tray, then at Mira's face. ‘Have I arrived in the middle of something?’ Mira tries not to smile. Selma taps one boot on the paving and says she will need the mat when she goes in."
      "Selma joined the sisters and noticed their excitement."
      :after #("late-arrival")
      :pattern "welcome ?thing at the bend")

    (Beat "make-plan" "make-plan" mira.id
      "Mira whispers, ‘She is already here. We can't leave the card for her to find inside now.’ She looks from your hands to the tray. The card could stand open on the tray for Selma to read, or be folded and handed to her. ‘I want her to see the picture,’ Mira says. ‘Which way shall we show her?’"
      "Mira offered two ways to show Selma the card."
      :after #("greet-selma")
      :pattern "weigh the welcome with ?thing")

    (Beat "choose-tray" "choose-tray" mira.id
      "Mira chooses the tray. ‘Open it there, please. Gran can see all of the picture at once.’ Nila holds a hand over the tray to test the breeze, then pulls it away. Selma is watching the sisters, not the card. You still have it; choosing the tray has not put the paper down."
      "Mira chose to show the card on the tray."
      :after #("make-plan") :group "welcome-choice"
      :pattern "choose the tray welcome with ?thing")

    (Beat "display-card" "display-card" card
      "You open the card and set it on the tray at the verge. Its fold holds the two sides up, and the damp corner rests against the tray. Mira turns the tray a little so the writing faces Selma rather than the hedge. The picture is visible from the side of the walk; the paving itself remains clear."
      "You set the open card on the tray."
      :after #("choose-tray") :carry #(card)
      :reveal #(#(card tray))
      :pattern "stand ?thing on the tray")

    (Beat "beckon-selma" "beckon-selma" selma.id
      "You invite Selma to stand by the verge. Mira stays beside the tray, ready to point out the picture, while Nila gives Selma room to come close. Selma bends a little and sees the three figures before she reads the words. ‘Is that my hat?’ she asks. Mira looks at Nila, who presses her lips together."
      "Selma came close enough to see the open card."
      :after #("display-card")
      :pattern "invite ?thing to the tray")

    (Beat "tray-end" "tray-end" selma.id
      "Selma reads the welcome slowly, then puts her arms around each sister for a moment. Mira points to the figure with the large brown shape around its head. ‘It was meant to be your hair.’ Selma studies it again. ‘I see. My hair has had a very busy day.’ Her voice is quiet, but Nila's laugh carries across the clear walk."
      "Selma read the card on the tray."
      :after #("beckon-selma")
      :pattern "share the tray surprise with ?thing")

    (Beat "choose-hand" "choose-hand" mira.id
      "Mira chooses to hand Selma the card. ‘Fold it first, please, so she can open it herself.’ Nila likes that: Selma will get the surprise even though she has arrived early. Mira holds out a finger to show which side should be inside. You still have the card; Selma has not received it yet."
      "Mira chose to give Selma the card in her hand."
      :after #("make-plan") :group "welcome-choice"
      :pattern "choose the folded welcome with ?thing")

    (Beat "fold-card" "fold-card" card
      "You fold the card once along its old line, putting the words and the three figures inside. The damp corner does not quite meet the other side, but the drawing is covered. Mira taps the plain front. ‘Now she has to open it.’ Nila draws close to her sister, trying to keep a straight face."
      "You folded the card with the picture inside."
      :after #("choose-hand") :carry #(card)
      :pattern "fold ?thing along its line")

    (Beat "hand-over" "hand-over" selma.id
      "You offer Selma the folded card. She takes it by the dry side and holds it in both hands. Mira watches her thumb pause at the fold. ‘It's for you,’ she says, before Selma can ask another question. Nila edges nearer to see her open it. The tray remains empty on the verge."
      "You gave the folded card to Selma."
      :after #("fold-card") :carry #(card)
      :reveal #(#(card selma.id))
      :pattern "offer the folded card to ?thing")

    (Beat "hand-end" "hand-end" selma.id
      "Selma opens the card in her hands and reads the welcome. Mira points to the large brown shape on the third figure. ‘That's your hair. Nila thought it was a hat.’ Selma brings the picture closer, then smiles at both sisters. ‘I'll tell my hair it has been mistaken for a hat. It likes a change.’"
      "Selma opened the card and keeps it in her hand."
      :after #("hand-over")
      :pattern "share the folded surprise with ?thing")

    (Beat "ask-wish" "ask-wish" nila.id
      "Nila says she wanted Selma to have a welcome she could see before the sisters started talking over each other. ‘Mira draws. I usually say things too soon.’ She presses her lips together, then gives up and smiles. ‘That is why the card was a good idea. It can say welcome without either of us having to go first.’"
      "Nila explained why she liked the card."
      :after #("notice-card")
      :pattern "ask ?thing about the surprise")

    (Beat "ask-picture" "ask-picture" mira.id
      "Mira describes the picture she drew: Nila on one side, Mira on the other, and Selma in the middle. Their hands nearly meet, though Mira says she ran out of space at one edge. ‘I wanted it to look as if we were all coming home together,’ she says. ‘The boots were easier than the rest.’"
      "Mira described the picture she drew."
      :after #("notice-card")
      :pattern "ask ?thing about the picture")

    (Beat "ask-walk" "ask-walk" nila.id
      "Nila points to the paved walk and then to the verge. ‘When I set the tray down, I was looking for a place Gran would notice. I didn't see how little room was left until someone came past.’ She rocks back on her heels. ‘The hedge doesn't need the whole walk. I don't think the tray does either.’"
      "Nila remembered what the passer did at the tray."
      :after #("clear-walk")
      :pattern "ask ?thing about the passer")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {mira.id road.id nila.id road.id selma.id bend}
  :props {mat.id home.id
          bend road.id gutter road.id path road.id verge road.id
          tray nila.id card gutter}
  :local {bend (Entity "feature" "the bend" #("bend")
                  "The street bends out of sight.")
          gutter (Entity "feature" "the gutter" #("gutter")
                    "A shallow gutter runs beside the paving.")
          path (Entity "feature" "the paved walk" #("walk")
                  "The public walk runs along Copper Way.")
          verge (Entity "feature" "the verge" #("verge")
                   "A small space beside the hedge, clear of the walk.")
          tray (Entity "feature" "the small tray" #("tray")
                  "A small tray with a flat bottom.")
          card (Entity "item" "the welcome card" #("card")
                  "A folded paper card with a damp corner.")}
  :fixtures [mat.id bend gutter path verge tray card]
  :open-holders {gutter "on" path "on" verge "on" tray "on"}
  :aliases {mira.id #("mira") nila.id #("nila") selma.id #("selma")
            mat.id #("doormat" "mat")}
  :answers {"where is the card" card-place
            "where is the tray" tray-place
            "where is selma" selma-place
            "what is the welcome plan" welcome-plan
            "what happened at the mat" mat-story
            "what happened to the card" card-story
            "who can shift the mat"
              (fn [w] "The mat stays on the floor at 21 Copper Way. Its record gives nobody permission to shift it.")}
  :village v))

(setv common
  #("hear about the card from mira"
    "try the tray with nila"
    "shift tray to the verge"
    "hear the mat story from mira"
    "offer to rescue the card to mira"
    "lift card by the dry edge"
    "smooth card with a finger"
    "spot the arrival with nila"
    "welcome selma at the bend"
    "weigh the welcome with mira"))

(setv walkthroughs
  {"tray-end"
    (+ common #("choose the tray welcome with mira"
                "stand card on the tray"
                "invite selma to the tray"
                "share the tray surprise with selma"))
   "hand-end"
    (+ common #("choose the folded welcome with mira"
                "fold card along its line"
                "offer the folded card to selma"
                "share the folded surprise with selma"))})

(setv optional-walkthroughs
  {"tray-end"
    #("hear about the card from mira"
      "where is the card?"
      "where is the tray?"
      "what happened at the mat?"
      "ask nila about the surprise"
      "ask mira about the picture"
      "try the tray with nila"
      "where is the tray?"
      "shift tray to the verge"
      "where is the tray?"
      "ask nila about the passer"
      "hear the mat story from mira"
      "what happened at the mat?"
      "offer to rescue the card to mira"
      "lift card by the dry edge"
      "where is the card?"
      "smooth card with a finger"
      "what happened to the card?"
      "where is selma?"
      "spot the arrival with nila"
      "where is selma?"
      "welcome selma at the bend"
      "weigh the welcome with mira"
      "what is the welcome plan?"
      "choose the tray welcome with mira"
      "what is the welcome plan?"
      "stand card on the tray"
      "where is the card?"
      "what is the welcome plan?"
      "invite selma to the tray"
      "share the tray surprise with selma")})
