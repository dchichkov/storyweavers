"An uncertain tin on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "rana-moss-pocket-tin")
      rana (v.fact "rana-moss")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      patch "tin-moss-patch"
      tray "tin-moss-tray"
      paper "tin-moss-paper"
      pebble "tin-moss-pebble")

(assert (= (tin.one "owner") rana.id))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "mark") "none")
             (tin.allowed? "shift" rana.id)))
(assert (and (= (get rana.fields "pronouns") "she")
             (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))
(assert (and (in rana.id (reem.targets "child"))
             (in "reem-moss-pocket-tin" (reem.targets "owns"))))

(setv entry-room street.id
      anchor-facts #("rana-moss-pocket-tin" "rana-moss" "reem-moss"
                     "faris-moss" "eastgate-21-east-avenue" "east-avenue"))

(defn tin-place [w]
  (at-item w tin.id))

(defn paper-place [w]
  (at-item w paper))

(defn sound-state [w]
  (if (in "trace-sound" w.story)
    "Faris said his pebble made the clink. He set the pebble on the patch."
    "Reem heard a clink, but nobody has yet found what made it."))

(defn claim-state [w]
  (cond
    (in "compare-claim" w.story)
      "Reem thought the tin might be hers, but the clink was not a good reason. She is no longer sure."
    (in "signal-reem" w.story)
      "Reem thinks the tin might be hers. She has a pocket tin too, and she heard a clink."
    True
      "Reem has just said the tin might be hers. Rana is looking at it too."))

(defn plan-state [w]
  (cond
    (in "hand-finish" w.story)
      "Rana has the tin, with the folded paper inside."
    (in "tray-finish" w.story)
      "The tin is on the tray, with the paper inside; Reem and Rana plan to wait nearby."
    (in "tuck-paper" w.story)
      "Rana has the tin and has tucked the paper inside."
    (in "lift-tin" w.story)
      "Rana has lifted the tin. The paper is still on the patch."
    (in "slide-paper" w.story)
      "The tin is on the tray, with the paper inside."
    (in "place-tin" w.story)
      "Rana has placed the tin on the tray. The paper is still on the patch."
    (in "choose-hand" w.story)
      "Rana plans to hold the tin. It is still on the patch."
    (in "choose-tray" w.story)
      "Rana plans to place the tin on the tray. It is still on the patch."
    (in "weigh-wishes" w.story)
      "Rana could hold the tin, or place it on the tray while they wait. No one has chosen yet."
    True
      "No one has settled what to do with the tin."))

(defn paper-state [w]
  (cond
    (in "unfold-paper" w.story)
      "The paper has a little leaf drawn on it. No one is sure who drew it."
    (in "open-tin" w.story)
      "There is folded blue paper in the tin. No one has unfolded it yet."
    True
      "No one has looked inside the tin yet."))

(setv story-type
  (connected-story
    "Rana and the Leaf in the Tin"
    street.id
    "Clink! A small tan tin lies on a clear patch of East Avenue. No one saw it fall. Reem bends toward it. ‘That might be mine,’ she says. Rana looks up at her. ‘Mine, maybe.’ Faris stands with one hand in his pocket and watches them both. A shallow tray rests nearby, where Reem set it down."
    "Find out what the clink and the paper can tell you, then help Rana decide where the tin should wait."
    {"hand-finish" #("tin-with-rana" "Rana holds the tin close while the three stay together on East Avenue.")
     "tray-finish" #("tin-on-tray" "The open tin and its paper wait on the tray beside the three on East Avenue.")}
    #(
      (Beat "signal-reem" "signal-reem" reem.id
        "You point to the tin. Reem stops with her hand above it. ‘I have a pocket tin too. I heard that clink, and I thought it must have fallen from me.’ She checks her pocket again, then shakes her head. ‘I can't find mine there. But I didn't see this one fall.’ Rana crouches beside the patch, her curls falling forward."
        "Reem explained why she thought the tin might be hers."
        :pattern "signal ?thing by the tin")

      (Beat "invite-rana" "invite-rana" rana.id
        "Rana points at the round end. ‘My tin is little,’ she says. ‘I had paper.’ She puts her hand beside the tin without picking it up, then looks at Reem. Reem says that little tins can look alike. Rana presses her lips together. ‘I want to see,’ she says, but she waits while Faris leans closer to the curb."
        "Rana remembered paper and wanted to see inside."
        :after #("signal-reem")
        :pattern "invite ?thing to describe the tin")

      (Beat "trace-sound" "trace-sound" faris.id
        "‘I made a sound,’ Faris says softly. He takes a pebble from his pocket and sets it on the patch beside the tin. ‘It hit the curb. I picked it up before you looked.’ He taps the curb with one finger: clink. Reem raises the hair above her eyes. She looks from the pebble to her empty pocket and then back at the tin."
        "Faris showed the pebble that made the clink."
        :after #("invite-rana")
        :reveal #(#(pebble patch))
        :pattern "trace the sound with ?thing")

      (Beat "compare-claim" "compare-claim" reem.id
        "Reem gives a short laugh. ‘I was quick. The sound I heard wasn't the tin at all.’ She folds her hands into her sleeves. ‘I still don't know where my tin is, so this might be it. But the clink doesn't tell us that.’ Rana nods at the lid. Faris moves his pebble with one finger, making a much softer sound."
        "Reem gave up the clink as a reason for her claim."
        :after #("trace-sound")
        :pattern "compare the claim with ?thing")

      (Beat "open-tin" "open-tin" rana.id
        "‘May I see your paper idea?’ you ask. Rana puts both hands on the tin and lifts its lid. Inside is a small fold of blue paper. She smiles, then stops. ‘Blue,’ she says. Reem bends to see without reaching in. ‘You did say paper. I can't remember what I left in my tin, though. That could still be mine.’"
        "Rana opened the tin and found folded blue paper."
        :after #("compare-claim")
        :reveal #(#(paper tin.id))
        :pattern "invite ?thing to open the tin")

      (Beat "unfold-paper" "unfold-paper" rana.id
        "Rana takes the paper out and opens it on the patch. A little leaf has been drawn in one corner, with three short lines beside it. ‘Leaf,’ she says, pleased. Faris crouches down. ‘I draw leaves sometimes,’ he says. ‘But I don't know if I drew this one.’ Reem studies it too. There is no name on the paper."
        "Rana unfolded the paper; its leaf did not settle the claim."
        :after #("open-tin")
        :reveal #(#(paper patch))
        :pattern "unfold the paper with ?thing")

      (Beat "weigh-wishes" "weigh-wishes" reem.id
        "‘I don't want to take it just because I spoke first,’ Reem says. Rana taps her own chest. ‘I hold it?’ Reem points to the tray. ‘Or you could put it there while we stay and think.’ Faris likes the tray because everyone could see the tin. Rana likes holding things close. The tin and paper remain on the patch."
        "Reem and Rana considered holding the tin or leaving it on the tray."
        :after #("unfold-paper")
        :pattern "weigh the two wishes with ?thing")

      (Beat "choose-hand" "choose-hand" rana.id
        "You ask Rana if she would rather hold the tin. ‘Yes, please,’ she says, and puts her hands ready on either side of her knees. Reem agrees to stay with her and look for her own tin later. Faris looks at the tray, then moves it a little farther from the patch. Rana has not lifted the tin yet."
        "Rana chose to hold the tin, but it remains on the patch."
        :after #("weigh-wishes")
        :group "tin-place-choice"
        :pattern "choose the hand with ?thing")

      (Beat "lift-tin" "lift-tin" rana.id
        "Rana grips the round sides and lifts the tin into her hands. The lid rests open against her sleeve. ‘It's light,’ she says. Reem keeps her hands to herself and watches Rana find a grip that feels good. Faris points to the blue paper still lying on the patch. A breeze lifts one corner and lets it fall again."
        "Rana lifted and holds the tin."
        :after #("choose-hand")
        :reveal #(#(tin.id rana.id))
        :pattern "lift the tin with ?thing")

      (Beat "tuck-paper" "tuck-paper" rana.id
        "You hold the paper flat while Rana folds it along its old lines. She lifts it from the patch and tucks it back into the tin in her hands. ‘Leaf goes in,’ she says. Reem watches the blue corner disappear beneath the lid. Faris smiles at the empty patch, then checks that his pebble is still beside it."
        "Rana folded the paper and tucked it into the tin she holds."
        :after #("lift-tin")
        :reveal #(#(paper tin.id))
        :pattern "tuck the leaf with ?thing")

      (Beat "watch-grip" "watch-grip" rana.id
        "Rana takes a careful step, holding the tin against her coat. It tips a little, and she stops to close the lid with her thumb. ‘There,’ she says. She takes another step without asking anyone else to carry it. Reem stays beside her. Faris holds out his hands as if he has a tin too, then walks one very small step."
        "Rana adjusted her grip and closed the lid."
        :after #("tuck-paper")
        :pattern "watch the grip with ?thing")

      (Beat "hand-finish" "hand-finish" rana.id
        "Rana settles beside Reem with the tin in both hands. ‘I can hold it now,’ she says. Reem nods. She will look for her own tin later, and she does not ask Rana to hand this one over. Faris peers at Rana's closed hands. ‘Maybe the leaf owns it,’ he says quietly. Rana considers that for a moment."
        "Rana kept the tin in her hands."
        :after #("watch-grip")
        :pattern "settle beside ?thing")

      (Beat "choose-tray" "choose-tray" rana.id
        "You ask Rana about the tray. She looks at it, then at Reem. ‘There, please. We can see it.’ Reem says she will stay nearby while they decide what to do next. Faris turns the tray so its shallow edge faces the patch. Rana reaches toward the tin but waits for the tray to be still. The tin remains on the patch."
        "Rana chose the tray, but the tin remains on the patch."
        :after #("weigh-wishes")
        :group "tin-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "place-tin" "place-tin" rana.id
        "Rana lifts the tin with both hands and sets it in the middle of the tray. The lid is still open. The tin makes a small, flat sound against the tray, quite different from the pebble's clink. Faris grins at that. Reem points to the blue paper on the patch. ‘That still needs a place,’ she says."
        "Rana moved the open tin onto the tray."
        :after #("choose-tray")
        :reveal #(#(tin.id tray))
        :pattern "place the tin with ?thing")

      (Beat "slide-paper" "slide-paper" reem.id
        "At Reem's invitation, you fold the paper along its old lines and slide it into the open tin. A blue corner stays above the rim. ‘I can still see it,’ Rana says. Reem asks her whether that is how she wants it. Rana presses the corner down just a little, leaving enough blue to show against the tan metal."
        "The paper was folded into the open tin on the tray."
        :after #("place-tin")
        :reveal #(#(paper tin.id))
        :pattern "slide the paper with ?thing")

      (Beat "watch-tray" "watch-tray" faris.id
        "Faris crouches to see the tray from the side. ‘The edge is higher than the paper,’ he says. He gives the tray a tiny tap, and the tin stays where Rana put it. Reem asks him not to tap it again; he puts his hands behind his back. Rana likes the blue corner showing. She points it out to each of you."
        "Faris saw that the tray edge kept the tin in place after a tap."
        :after #("slide-paper")
        :pattern "watch the tray with ?thing")

      (Beat "tray-finish" "tray-finish" reem.id
        "Reem sits down beside the tray, leaving Rana a place next to her. ‘We'll stay here a little,’ she says. ‘I can look for my tin later.’ Rana sits and watches the blue corner in the open tin. Faris sits on her other side. After a quiet moment he says, ‘Maybe the leaf owns it.’ Rana looks at the tin with a straight face."
        "The open tin stayed on the tray while the three sat nearby."
        :after #("watch-tray")
        :pattern "rest by the tray with ?thing")

      (Beat "leaf-memory" "leaf-memory" faris.id
        "Faris draws a leaf in the air with one finger, then draws another with a longer point. ‘I make them both ways,’ he says. ‘Rana draws them too. Sometimes mine have lines and sometimes they don't.’ He looks at the place where Rana opened the paper earlier. ‘I can't tell who made that one just by looking.’"
        "Faris explained why the leaf did not identify its maker."
        :after #("unfold-paper")
        :pattern "ask ?thing about the leaf")

      (Beat "pocket-memory" "pocket-memory" reem.id
        "Reem turns out the pocket she checked when you first pointed to the tin. There is a little dust at the bottom and nothing else. ‘I know my tin isn't in this pocket,’ she says. ‘That doesn't tell me where I left it. I could have put it somewhere else before I came out.’ She brushes the dust from her fingers."
        "Reem checked the same pocket again without finding her tin."
        :after #("compare-claim")
        :pattern "ask ?thing about the pocket")

      (Beat "paper-memory" "paper-memory" rana.id
        "‘I like blue,’ Rana says. She makes a small square with her hands and folds it in the air. ‘Paper goes fold, fold.’ Reem asks whether Rana remembers drawing the leaf. Rana thinks, then shakes her head. ‘Maybe Faris,’ she says. Faris says he might have drawn it, but he cannot remember doing it either."
        "Rana remembered that she liked blue paper, not who drew the leaf."
        :after #("unfold-paper")
        :pattern "ask ?thing about the blue paper")

      (Beat "tray-memory" "tray-memory" faris.id
        "Faris puts a finger against the tray's shallow edge. ‘A little thing can stay here without rolling away,’ he says. He shows you the flat middle and the raised sides, then lifts his hand. ‘But someone has to put it here first.’ Rana gives the edge a tap of her own. Reem smiles at the two different sounds their fingers make."
        "Faris showed the tray's flat middle and shallow edge."
        :after #("weigh-wishes")
        :pattern "ask ?thing about the tray")

      (Beat "sound-memory" "sound-memory" reem.id
        "‘I heard the clink before I saw the tin,’ Reem tells you. ‘I put those two things together too quickly.’ She points to the curb where Faris said his pebble struck. ‘He knew what he'd done. I didn't think to ask him at first.’ Faris gives a shy smile. ‘It was a good clink,’ he says."
        "Reem recalled hearing the clink before seeing the tin."
        :after #("trace-sound")
        :pattern "ask ?thing about the clink")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rana.id street.id reem.id street.id faris.id street.id}
    :props {tin.id patch
            patch street.id
            tray street.id
            paper None
            pebble faris.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved walk.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A small tray with a flat middle and a shallow edge.")
            paper (Entity "feature" "the blue paper" #("paper")
                    "A small piece of blue paper.")
            pebble (Entity "feature" "the pebble" #("pebble")
                     "A small pebble with a hard edge.")}
    :details {tin.id "A small, light, tan tin with a plain face and round edges."}
    :aliases {rana.id #("rana")
              reem.id #("reem")
              faris.id #("faris")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id patch tray paper pebble]
    :open-holders {patch "on" tray "on" tin.id "in"}
    :answers {"where is ranas pocket tin" tin-place
              "where is the blue paper" paper-place
              "what made the sound" sound-state
              "what did reem say" claim-state
              "what is the plan" plan-state
              "what is on the paper" paper-state}
    :village v))

(setv q "where is ranas pocket tin"
      common #("signal reem by the tin"
               "where is ranas pocket tin"
               "invite rana to describe the tin"
               "where is ranas pocket tin"
               "trace the sound with faris"
               "where is ranas pocket tin"
               "compare the claim with reem"
               "where is ranas pocket tin"
               "invite rana to open the tin"
               "where is ranas pocket tin"
               "unfold the paper with rana"
               "where is ranas pocket tin"
               "weigh the two wishes with reem"
               "where is ranas pocket tin")
      hand-route #("choose the hand with rana"
                   "where is ranas pocket tin"
                   "lift the tin with rana"
                   "where is ranas pocket tin"
                   "tuck the leaf with rana"
                   "where is ranas pocket tin"
                   "watch the grip with rana"
                   "where is ranas pocket tin"
                   "settle beside rana"
                   "where is ranas pocket tin")
      tray-route #("choose the tray with rana"
                   "where is ranas pocket tin"
                   "place the tin with rana"
                   "where is ranas pocket tin"
                   "slide the paper with reem"
                   "where is ranas pocket tin"
                   "watch the tray with faris"
                   "where is ranas pocket tin"
                   "rest by the tray with reem"
                   "where is ranas pocket tin")
      extra-route #("ask faris about the leaf"
                    "ask reem about the pocket"
                    "ask rana about the blue paper"
                    "ask faris about the tray"
                    "ask reem about the clink"))

(setv walkthroughs
  {"hand-finish" (+ common hand-route)
   "tray-finish" (+ common tray-route)}
  optional-walkthroughs
  {"hand-finish" (+ common extra-route hand-route)
   "tray-finish" (+ common extra-route tray-route)})
