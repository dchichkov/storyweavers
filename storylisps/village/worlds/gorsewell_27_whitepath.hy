(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (get eva.fields "pronouns") "she"))
(assert (= (get ott.fields "pronouns") "he"))
(assert (and (in ott.id (home.targets "residents"))
             (in eva.id (ott.targets "parent"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("gorsewell-27-whitepath" "whitepath" "eva-piper" "ott-piper")
      tray "whitepath-bridge-tray"
      patch "whitepath-bridge-patch"
      bridge "whitepath-bridge-model"
      fragment "whitepath-bridge-fragment"
      band "whitepath-bridge-band"
      card "whitepath-bridge-card"
      chalk "whitepath-bridge-chalk")

(defn fragment-place [w]
  (at-item w fragment))

(defn band-place [w]
  (at-item w band))

(defn bridge-place [w]
  (at-item w bridge))

(defn plan-state [w]
  (cond
    (in "fix-end" w.story)
      "Ott chose the repair. The bridge is together on the tray, with the band over the joint."
    (in "preserve-end" w.story)
      "Ott chose to keep the broken edge visible. The piece is on the card beside the bridge."
    (in "wind-band" w.story)
      "Ott chose the repair. The band now holds the piece against the bridge."
    (in "fit-fragment" w.story)
      "Ott chose the repair. The piece is against the bridge, but the band is not around it yet."
    (in "choose-fix" w.story)
      "Ott chose a repair, but choosing it did not move the piece."
    (in "choose-evidence" w.story)
      "Ott chose to keep the broken edge visible, but choosing it did not move the piece."
    (in "discuss-choice" w.story)
      "Ott has two possibilities in mind and has not chosen either."
    True
      "Ott has not chosen what to do with the broken bridge."))

(defn joint-state [w]
  (cond
    (in "wind-band" w.story)
      "The piece is held against the bridge. The band covers the broken edge, so that edge cannot be seen from outside."
    (in "fit-fragment" w.story)
      "The piece is against the bridge, with its broken edge meeting the other edge. It is not held by the band yet."
    (in "settle-fragment" w.story)
      "The bridge and piece are apart. The piece lies on the card with its broken edge visible."
    (or (in "lift-fix" w.story) (in "lift-evidence" w.story))
      "The visitor has lifted the piece. The bridge remains on the tray."
    (in "nudge-bridge" w.story)
      "Ott's push sent the loose piece onto the patch beside the tray. The broken edge is visible."
    True
      "The piece is loose on the tray beside the broken bridge."))

(defn ott-memory [w]
  (cond
    (in "nudge-bridge" w.story)
      "Ott saw the piece slip off the tray when he pushed the bridge. He noticed the pale notch after it landed."
    (in "hear-ott" w.story)
      "Ott says he pulled at the end because he thought it was a handle. The bridge broke, and the piece fell onto the tray."
    True
      "Ott has not yet told you how he broke the bridge."))

(defn drawing-state [w]
  (cond
    (in "draw-edge" w.story)
      "Eva drew the notch on the card beside the piece. The chalk is on the tray."
    (in "settle-fragment" w.story)
      "The piece is on the card, but Eva has not drawn its edge yet."
    True
      "There is no drawing of the broken edge on the card."))

(defn eva-view [w]
  (cond
    (in "wind-band" w.story)
      "Eva can see the band around the joint. She saw the broken edge earlier, before the band covered it."
    (in "fit-fragment" w.story)
      "Eva can see the piece against the bridge. She saw its separate broken edge before it was fitted."
    (in "settle-fragment" w.story)
      "Eva can see the separate piece on the card and the bridge beside it."
    (or (in "lift-fix" w.story) (in "lift-evidence" w.story))
      "The visitor has the piece. Eva saw the pale notch after it fell onto the patch."
    (in "nudge-bridge" w.story)
      "Eva can see the piece on the patch. The fall exposed a pale notch on its edge."
    True
      "Eva can see the loose piece beside the bridge on the tray."))

(setv story-type
  (connected-story
    "Ott's Bridge and the Pale Notch"
    street.id
    "Crack! A small wooden bridge has come apart on a tray outside 27 Whitepath. Ott looks at the loose end; Eva catches the tray before it tips. The piece lies beside the bridge. Ott wants his bridge back, but Eva has noticed something on the broken edge. A pale band, a card and a piece of chalk are nearby."
    "Help Ott decide whether to repair his bridge now or keep the broken edge visible."
    {"fix-end" #("bridge-repaired" "The little bridge stays on the tray, its joint held by the band.")
     "preserve-end" #("break-kept-visible" "The piece stays on the card, beside Eva's drawing and the separate bridge.")}
    #(
      (Beat "suggest-fix" "suggest-fix" eva.id
        "You suggest putting the loose end straight back. Eva shakes her head. ‘Not yet. I want to see why it came away before we cover the edge.’ Ott presses his lips together. ‘But my bridge has a gap.’ Eva lowers her voice. ‘I know. Let's hear what happened first, and then you can decide what matters most to you.’"
        "Eva wants to see the break before a repair covers it."
        :pattern "suggest a quick repair to ?thing")

      (Beat "hear-ott" "hear-ott" ott.id
        "Ott points to the little end of the bridge. ‘I thought it was a handle. I pulled, and it came off.’ He spreads his hands to show how far. Eva had been holding the tray; she heard the crack but did not see his fingers. Ott wants the bridge to reach across the gap again, even if its end looks a little different."
        "Ott described pulling the end, which he thought was a handle."
        :after #("suggest-fix")
        :pattern "ask ?thing how the bridge broke")

      (Beat "nudge-bridge" "nudge-bridge" ott.id
        "Ott thinks the loose end is still caught on the bridge. At your invitation he gives the bridge a tiny push. The piece slides away, taps the tray and drops onto a clear patch of paving. ‘Oh! It wasn't caught at all.’ On the edge now facing up is a pale notch. Eva crouches beside him and asks you both to let it lie."
        "Ott's push sent the piece from the tray to the paving."
        :after #("hear-ott")
        :reveal #(#(fragment patch))
        :pattern "nudge the bridge with ?thing")

      (Beat "compare-edge" "compare-edge" eva.id
        "You crouch beside Eva. The notch on the piece is pale, while the end still on the tray has a matching rough edge. Eva holds a finger close without touching. ‘I saw the crack, not the pull. Now I can see where the wood gave way.’ Ott bends down too. He says the two edges look like a little hill and a hollow."
        "Eva and Ott compared the visible broken edges."
        :after #("nudge-bridge")
        :pattern "compare the edges with ?thing")

      (Beat "discuss-choice" "discuss-choice" ott.id
        "Ott sets one boot beside the tray and studies the gap. ‘Could we make it a bridge again? Or could we keep that funny hill where I can see it?’ Eva shows him a soft band and a card. The band could hold the end in place; the card could keep the piece beside a drawing. Ott asks you to help him choose."
        "Ott considered a repair with a band and a visible piece on a card."
        :after #("compare-edge")
        :pattern "weigh the two plans with ?thing")

      (Beat "ask-handle" "ask-handle" ott.id
        "‘It looked like a handle from my side,’ Ott says. He curls his fingers as he did earlier, then opens them again. ‘I didn't know it was the end of the bridge.’ He does not claim that Eva saw the pull; she was holding the tray and heard the crack. He smiles a little. ‘It was a very small handle, anyway.’"
        "Ott explained why he thought the end was a handle."
        :after #("hear-ott")
        :pattern "ask ?thing about the handle")

      (Beat "ask-notch" "ask-notch" eva.id
        "Eva makes a hill and a hollow with her two hands. ‘The pale bit is fresh wood. The little notch fits the rough edge I saw on the bridge.’ She keeps her hands apart to show their shapes. ‘I can't tell you everything that happened from that alone. Ott's account of the pull helps me understand the sound I heard.’"
        "Eva described the shapes and distinguished them from Ott's account."
        :after #("compare-edge")
        :pattern "ask ?thing about the pale notch")

      (Beat "ask-band" "ask-band" eva.id
        "Eva stretches her fingers and shows how a soft band can go around a joint. ‘It can hold an end against a bridge without making the wood whole again. The band has to cross the break, so it will cover the edge there.’ Ott holds up his own fingers like the two ends. ‘Holding it close,’ he says."
        "Eva explained how the band would hold and cover the joint."
        :after #("discuss-choice")
        :pattern "ask ?thing about the band")

      (Beat "ask-card" "ask-card" ott.id
        "Ott points to the card. ‘The hill could go there. Then I could show Eva which bit I pulled.’ He draws a shape in the air with one finger, making its top much too round. ‘Not like that! It has a little corner.’ Eva laughs softly and makes a corner with her finger. Ott nods; that is closer."
        "Ott described why he likes the idea of a card."
        :after #("discuss-choice")
        :pattern "ask ?thing about the card")

      (Beat "ask-sound" "ask-sound" eva.id
        "‘I heard one sharp crack while I was holding the tray,’ Eva says. ‘I didn't see which way Ott's hand moved.’ She taps the side of the tray once with a nail. The little sound is nothing like the crack, and Ott tells her so. ‘You're right,’ she says. ‘That was only me trying to remember how sudden it was.’"
        "Eva remembered the sound without claiming to have seen the pull."
        :after #("hear-ott")
        :pattern "ask ?thing about the sound")

      (Beat "ask-name" "ask-name" ott.id
        "Ott says the bridge is for a little wooden animal he likes to move from one side of the tray to the other. ‘The animal is at home today. It doesn't have to cross right now.’ He holds two fingers apart as if they were the sides of a stream. ‘But I like making a way across,’ he adds, bringing them together."
        "Ott explained what he likes to do with the bridge."
        :after #("hear-ott")
        :pattern "ask ?thing about the crossing")

      (Beat "choose-fix" "choose-fix" ott.id
        "You ask Ott which he wants. He watches the gap between his fingers, then brings them together. ‘The bridge, please. I want to make a way across.’ Eva nods, although she would have liked more time with the broken edge. ‘We have seen the notch. I can help you hold it together.’ The piece has not moved from the patch."
        "Ott chose the repair without moving the piece."
        :after #("discuss-choice")
        :group "bridge-choice"
        :pattern "choose the repair with ?thing")

      (Beat "lift-fix" "lift-fix" ott.id
        "Ott points to the piece on the paving. ‘Please lift it by the smooth side, not the little hill.’ You pick it up and hold it where he and Eva can see. The pale edge catches the light. Eva brings the bridge closer on its tray, while Ott watches your hand. The piece is yours to hold for the next step."
        "The visitor lifted the piece for the chosen repair."
        :after #("choose-fix")
        :reveal #(#(fragment "pack"))
        :pattern "lift the repair end with ?thing")

      (Beat "fit-fragment" "fit-fragment" eva.id
        "With Eva pointing out the hill and hollow, you set the piece against the bridge on the tray. The edges meet, though a thin line remains. Ott peers along the top. ‘It reaches!’ Eva keeps a hand near the end, not on it. ‘It is only resting there. The band can hold it, but it will hide that little line.’"
        "The visitor fitted the piece against the bridge."
        :after #("lift-fix")
        :carry #(fragment)
        :reveal #(#(fragment bridge))
        :pattern "fit the bridge with ?thing")

      (Beat "wind-band" "wind-band" eva.id
        "You hold the bridge steady while Eva wraps the soft band around the joint. She tucks its end under the last turn. The band covers the pale broken edge; the little bridge stays together when she takes her hand away. Ott holds his fingers above it. ‘Now the animal can cross,’ he says. Eva asks him to give the band a moment to settle."
        "Eva wound the band over the joint while the visitor steadied the bridge."
        :after #("fit-fragment")
        :reveal #(#(band bridge))
        :pattern "wind the band with ?thing")

      (Beat "fix-end" "finish-fix" ott.id
        "Ott moves two fingers carefully across the top of the bridge. At the band he slows, then carries on to the far end. ‘That can be the animal for today.’ Eva smiles at the little crossing. The band stays in place, and the broken edge is hidden beneath it. Ott leaves the bridge on the tray where they can both see it."
        "Ott tested a crossing and left the bridge with its band on the tray."
        :after #("wind-band")
        :pattern "try the crossing with ?thing")

      (Beat "choose-evidence" "choose-evidence" ott.id
        "You ask Ott which he wants. He looks at the gap, then at the pale notch. ‘Keep the hill where I can see it. The animal can wait.’ Eva looks pleased. ‘We can put it on the card and draw what we noticed.’ Ott agrees, though he still wants his bridge to reach across another day. The piece remains on the patch."
        "Ott chose to keep the broken edge visible without moving the piece."
        :after #("discuss-choice")
        :group "bridge-choice"
        :pattern "choose the visible edge with ?thing")

      (Beat "lift-evidence" "lift-evidence" ott.id
        "Ott points to the smooth side of the piece. ‘Can you pick it up there? I don't want a finger over the hill.’ You lift the little piece from the paving and hold it so the pale notch faces him. Eva turns the card toward you on the tray. Ott leans in, then gives you room to carry the piece over."
        "The visitor lifted the piece for the card."
        :after #("choose-evidence")
        :reveal #(#(fragment "pack"))
        :pattern "lift the evidence end with ?thing")

      (Beat "settle-fragment" "settle-fragment" ott.id
        "You lower the piece onto the card beside the bridge, with the pale notch facing up. Ott checks it from his side of the tray. ‘There's the corner. Don't turn it over.’ Eva leaves the soft band where it is. The bridge still has a gap, but the separate edge can be seen without lifting the piece again."
        "The visitor placed the piece on the card with its notch visible."
        :after #("lift-evidence")
        :carry #(fragment)
        :reveal #(#(fragment card))
        :pattern "settle the fragment with ?thing")

      (Beat "draw-edge" "draw-edge" eva.id
        "Eva takes the chalk she has been holding and draws a line on the card beside the piece. Ott stops her at the corner. ‘A little sharper there.’ She adds a short stroke, then sets the chalk on the tray. The drawing sits beside the actual edge, not over it. Ott bends close and follows both shapes with his eyes."
        "Eva drew the edge on the card and set the chalk on the tray."
        :after #("settle-fragment")
        :reveal #(#(chalk tray))
        :pattern "draw the notch with ?thing")

      (Beat "preserve-end" "finish-evidence" ott.id
        "Ott holds one finger above the chalk line and another above the piece. ‘That corner and that corner.’ Eva follows his fingers and sees the small change she nearly missed. He leaves the piece on its card rather than fitting it back. The bridge still waits beside it on the tray, and the pale broken edge remains open to view."
        "Ott compared the drawing with the visible edge."
        :after #("draw-edge")
        :pattern "show the matching corners to ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {eva.id street.id ott.id street.id}
    :props {tray street.id patch street.id bridge tray fragment tray
            band tray card tray chalk eva.id}
    :local
      {tray (Entity "feature" "the bridge tray" #("tray")
         "A small tray with room for the bridge and a card.")
       patch (Entity "feature" "the clear patch" #("patch")
         "A clear patch of paving beside the tray.")
       bridge (Entity "feature" "the wooden bridge" #("bridge")
         "A small wooden bridge with an end that can be fitted against it.")
       fragment (Entity "item" "the bridge fragment" #("fragment")
         "A little wooden end with a pale notch on its broken edge.")
       band (Entity "feature" "the soft band" #("band")
         "A pale soft band, long enough to wind around the little bridge.")
       card (Entity "feature" "the small card" #("card")
         "A small card with room for a piece and a drawing.")
       chalk (Entity "feature" "the white chalk" #("chalk")
         "A short piece of white chalk.")}
    :fixtures [tray patch bridge fragment band card chalk]
    :open-holders {tray "on" patch "on" bridge "on" card "on"}
    :holder-covers {bridge band}
    :aliases {eva.id #("eva") ott.id #("ott")}
    :details
      {street.id "The paved street runs past the stone front of 27 Whitepath. Eva and Ott have brought a small tray outside."
       home.id "The wooden door of 27 Whitepath is shut."}
    :answers
      {"where is the fragment" fragment-place
       "where is the band" band-place
       "where is the bridge" bridge-place
       "what is the plan" plan-state
       "what happened to the joint" joint-state
       "what did ott notice" ott-memory
       "what is on the card" drawing-state
       "what can eva see" eva-view}
    :village v))

(setv common
  #("suggest a quick repair to eva"
    "ask ott how the bridge broke"
    "where is the fragment"
    "nudge the bridge with ott"
    "where is the fragment"
    "compare the edges with eva"
    "weigh the two plans with ott"))

(setv fix-route
  #("what is the plan"
    "choose the repair with ott"
    "what is the plan"
    "where is the fragment"
    "lift the repair end with ott"
    "where is the fragment"
    "what happened to the joint"
    "fit the bridge with eva"
    "what happened to the joint"
    "where is the band"
    "wind the band with eva"
    "where is the band"
    "try the crossing with ott"))

(setv evidence-route
  #("what is the plan"
    "choose the visible edge with ott"
    "what is the plan"
    "where is the fragment"
    "lift the evidence end with ott"
    "where is the fragment"
    "where is the fragment"
    "settle the fragment with ott"
    "where is the fragment"
    "what is on the card"
    "draw the notch with eva"
    "what is on the card"
    "show the matching corners to ott"))

(setv walkthroughs
  {"fix-end" (+ common fix-route)
   "preserve-end" (+ common evidence-route)})

(setv optional-walkthroughs
  {"preserve-end"
    (+ common
       #("ask ott about the handle"
         "ask eva about the pale notch"
         "ask eva about the band"
         "ask ott about the card"
         "ask eva about the sound"
         "ask ott about the crossing")
       evidence-route)})
