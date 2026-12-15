"An escape through the bottom of Miles's pouch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "miles-knox-key-ring")
      miles (v.fact "miles-knox")
      beth (v.fact "beth-knox")
      ewan (v.fact "ewan-knox")
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      fern-road (v.fact "fern-road"))

(assert (= (ring.attribute "base") "steel"))
(assert (and (= (ring.one "owner") miles.id)
             (ring.allowed? "shift" miles.id)
             (= (ring.one "kept-at") home.id)))
(assert (and (= (get miles.fields "pronouns") "he")
             (= (get beth.fields "pronouns") "she")
             (= (get ewan.fields "pronouns") "he")
             (= (get home.fields "access") "family")))
(assert (and (= (home.one "street") road.id)
             (in fern-road.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("miles-knox-key-ring" "miles-knox" "beth-knox"
                     "ewan-knox" "fernwick-27-bracken-hill"
                     "bracken-hill" "fern-road")
      patch "pouch-escape-patch"
      tray "pouch-escape-tray"
      pouch "pouch-escape-pouch"
      card "pouch-escape-card")

(defn ring-place [w]
  (setv place (.get w.positions ring.id))
  (cond
    (= place patch) "Miles's key ring is on the dry patch by the curb."
    (= place tray) "Miles's key ring is on the tray, where it can be seen."
    (= place pouch)
      (if (= (.get w.positions pouch) miles.id)
        "The key ring is in the pouch Miles holds. It is out of sight."
        "The key ring is in the pouch on the tray.")
    True (at-item w ring.id)))

(defn card-place [w]
  (setv place (.get w.positions card))
  (cond
    (= place patch) "The small card is on the dry patch."
    (= place tray) "The small card is on the tray."
    (= place pouch)
      (cond
        (in "line-pouch" w.story) "The folded card lines the bottom of the pouch."
        (in "prop-mouth" w.story) "The card holds the pouch mouth open on the tray."
        True "The card is in the pouch, with an edge showing through the gap.")
    True (at-item w card)))

(defn gap-state [w]
  (cond
    (in "test-gap" w.story)
      "The card went through a gap in the bottom seam. That test showed a way out of the pouch, not a break in the key ring."
    (in "spot-gap" w.story)
      "You saw a pale edge in the bottom seam. It looked like an opening, but it has not been tested yet."
    True
      "Nobody has checked the bottom of the pouch yet."))

(defn plan-state [w]
  (cond
    (in "pouch-end" w.story)
      "Miles holds the pouch with the folded card and his key ring inside."
    (in "tray-end" w.story)
      "The key ring remains visible on the tray while the pouch is held open beside it."
    (in "choose-pouch" w.story)
      "Miles chose the pouch and the folded card. The choice itself did not move the ring."
    (in "choose-tray" w.story)
      "Miles chose to leave the ring in view on the tray. The choice itself did not move the ring."
    (in "compare" w.story)
      "Miles has two ways to deal with the ring, but has not chosen one."
    True
      "Miles has not yet decided what to do with the ring."))

(defn test-state [w]
  (if (in "test-gap" w.story)
    "Ewan watched the card pass through the seam. It was the card, not the ring, that he saw pass through."
    "Ewan has not yet seen a card test."))

(defn fall-state [w]
  (+ "Miles tipped his pouch because he thought the ring was still inside. The ring fell onto the dry patch. "
     (ring-place w)))

(setv story-type
  (connected-story
    "The Gap in Miles's Pouch"
    road.id
    "Clink! Miles tips his pouch over a tray on Bracken Hill, and his key ring skips onto the pavement. A small card follows it. ‘I thought I could still feel the ring in there,’ he says. Beth catches the tray before it tilts, and Ewan points at the curb. The ring has stopped on a dry patch, but a drain is close by."
    "Find out how the ring got out, then help Miles decide where to keep it for now."
    {"pouch-end" #("ring-in-pouch" "Miles holds the lined pouch, with his ring inside.")
     "tray-end" #("ring-on-tray" "The ring stays in sight on the tray beside the open pouch.")}
    #(
      (Beat "ask-fall" "ask-fall" miles.id
        "Miles looks from the empty pouch to the ring. ‘I felt something at the bottom and thought it was the key ring. So I tipped the pouch to show Beth, and out it came.’ His voice is soft, but his hand stops short of the curb. ‘That drain is closer than I thought. Can we work out what happened first?’"
        "Miles described the mistaken tip."
        :pattern "ask ?thing about the fall")

      (Beat "slide-card" "slide-card" beth.id
        "You slide the card away from the curb and onto Beth's tray. It is only a little piece of card, with a fold at one end; the breeze had started to lift it. Beth steadies the tray with one hand. ‘There. We can see it now.’ The key ring remains on the dry patch, just where it fell."
        "The visitor slid the card onto the tray."
        :after #("ask-fall")
        :reveal #(#(card tray))
        :pattern "slide the card with ?thing")

      (Beat "spot-gap" "spot-gap" miles.id
        "Miles holds the pouch open on the tray while you look. A pale edge shows at the bottom seam. ‘Is that the inside?’ he asks. Beth leans nearer. ‘It might be a gap. Don't pull it yet; let's see what will pass through.’ Miles turns the pouch so the seam faces up, leaving the ring where it is."
        "The visitor noticed a possible gap in the seam."
        :after #("slide-card")
        :pattern "show the seam to ?thing")

      (Beat "test-gap" "test-gap" ewan.id
        "You feed the card into the open pouch while Ewan watches the seam. Its folded end appears through the gap. ‘There!’ he says, and bends until his glasses nearly touch the tray. Miles had felt the card, not necessarily the ring. The card stays partly inside the pouch, with its end showing; no one has moved the key ring."
        "The card passed through the gap in the pouch seam."
        :after #("spot-gap")
        :reveal #(#(card pouch))
        :pattern "test the gap with ?thing")

      (Beat "draw-card" "draw-card" beth.id
        "You ease the card back out and lay it flat on the tray. Beth holds the pouch still rather than pulling at the loose seam. The little fold has opened a little, but the card is whole. ‘That was a useful test,’ she says. Ewan studies the card and then the gap, turning an idea over in his head."
        "The visitor returned the test card to the tray."
        :after #("test-gap")
        :reveal #(#(card tray))
        :pattern "draw the card out with ?thing")

      (Beat "compare" "compare" miles.id
        "Ewan suggests folding the card into the bottom of the pouch before Miles puts the ring back. Beth offers the tray instead: the ring would stay in sight, and she could leave the pouch open to study the seam. ‘The tray means waiting,’ Miles says. ‘The pouch means relying on that little card for now.’ He asks you which to try."
        "Miles considered a lined pouch and a visible ring on the tray."
        :after #("draw-card")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-pouch" "choose-pouch" miles.id
        "You point to the pouch. Miles nods. ‘I want it together, if the card will cover that gap.’ Beth holds the pouch open for Ewan, who starts planning a fold. Miles has not picked up the ring; it still rests on the dry patch. He waits for the card to be in place before reaching for it."
        "Miles chose to line the pouch."
        :after #("compare")
        :group "ring-choice"
        :pattern "choose the pouch with ?thing")

      (Beat "line-pouch" "line-pouch" ewan.id
        "You help Ewan fold the card across the bottom of the pouch. He presses it flat with a fingertip, covering the gap from inside. ‘It fits, just,’ he says. Beth turns the pouch a little so Miles can see the card before he uses it. The ring is still on the patch; the fold has not been tested by carrying it."
        "The folded card now lines the pouch."
        :after #("choose-pouch")
        :reveal #(#(card pouch))
        :pattern "fold the card with ?thing")

      (Beat "lift-ring" "lift-ring" miles.id
        "Miles reaches from the far side of the dry patch and picks up his key ring. The small steel oval is dull in the soft light. He lowers it into the lined pouch on the tray, rather than dropping it from above. Ewan watches the bottom. Nothing comes through while the pouch rests there, though Miles has not lifted it yet."
        "Miles moved his ring into the lined pouch."
        :after #("line-pouch")
        :reveal #(#(ring.id pouch))
        :pattern "lift the ring with ?thing")

      (Beat "pouch-end" "finish-pouch" miles.id
        "Miles gathers the pouch and lifts it from the tray. He keeps it upright in his hand. Ewan watches the bottom for a moment, then grins. ‘Still there.’ Beth touches the loose seam lightly. ‘I want to look at that properly later.’ Miles smiles back. ‘For now I'll carry it like this, not by the bottom.’"
        "Miles holds the pouch containing the ring."
        :after #("lift-ring")
        :reveal #(#(pouch miles.id))
        :pattern "finish with the pouch beside ?thing")

      (Beat "choose-tray" "choose-tray" miles.id
        "You point to the tray. Miles takes a breath. ‘I'd rather have the ring with me, but I can wait a little if I can see it.’ Beth smiles. With the pouch empty, she can get a better look at its seam. The ring has not moved yet; it is still on the dry patch by the curb."
        "Miles chose to keep the ring visible on the tray."
        :after #("compare")
        :group "ring-choice"
        :pattern "choose the tray with ?thing")

      (Beat "place-ring" "place-ring" miles.id
        "Miles picks up his own key ring and sets it on the tray, clear of the pouch. The steel makes a small, flat sound. ‘Not as quick as putting it away,’ he says, ‘but I can see it.’ Beth draws the tray a little nearer to all three of you, keeping it level on the pavement."
        "Miles moved his ring onto the tray."
        :after #("choose-tray")
        :reveal #(#(ring.id tray))
        :pattern "set the ring on the tray with ?thing")

      (Beat "prop-mouth" "prop-mouth" ewan.id
        "Ewan bends the card and you set it across the mouth of the empty pouch. It holds the sides apart, so Beth can see down to the loose seam without putting a hand inside. ‘That card keeps finding another job,’ Ewan says. The ring stays beside the pouch on the tray, visible against its plain surface."
        "The card now holds the pouch mouth open."
        :after #("place-ring")
        :reveal #(#(card pouch))
        :pattern "prop the pouch open with ?thing")

      (Beat "tray-end" "finish-tray" beth.id
        "Beth bends over the open pouch and traces the seam with her eye. ‘I can see both ends of the gap now. I couldn't do that with the ring tucked inside.’ Miles stays beside the tray, looking at his ring. Ewan sits back on his heels. The pouch can wait there while Beth works out how to mend it."
        "The ring remains visible while the pouch is held open."
        :after #("prop-mouth")
        :pattern "finish with the open pouch beside ?thing")

      (Beat "card-talk" "card-talk" ewan.id
        "Ewan points to the little fold he saw when the card was first on the pavement. ‘I thought it was just a bit of paper at first. Then the end stood up in the breeze.’ He likes finding out where things fit, he says, though he admits he would rather not do it beside a drain."
        "Ewan described the card on the pavement."
        :after #("slide-card")
        :pattern "ask ?thing about the card")

      (Beat "gap-talk" "gap-talk" beth.id
        "‘That pale edge was easy to miss,’ Beth says. ‘From above, it looked like part of the bottom. Turning the seam toward the light made the edge stand out.’ She holds a finger and thumb a little way apart. ‘I wouldn't know how far it goes just by looking at the first bit we saw.’"
        "Beth described the first sight of the seam."
        :after #("spot-gap")
        :pattern "ask ?thing about the gap")

      (Beat "hook-talk" "hook-talk" miles.id
        "Miles says his ring is usually kept on a hook at home. ‘I know the feel of it when I pick it up. Today I thought I knew the feel through the pouch, too.’ He gives a quick, rather shy smile. ‘Next time I might look before I turn the whole thing upside down.’"
        "Miles described his usual hook and his mistake."
        :after #("ask-fall")
        :pattern "ask ?thing about the hook")

      (Beat "test-talk" "test-talk" ewan.id
        "‘I saw the end come through,’ Ewan says, holding up two fingers to show the small piece. ‘We didn't need to push the key ring through to find out there was a way out.’ He pauses. ‘I can't tell exactly when the ring went through, though. I only saw it after it fell.’"
        "Ewan separated the card test from what he saw of the fall."
        :after #("test-gap")
        :pattern "ask ?thing what the test showed")

      (Beat "tray-talk" "tray-talk" beth.id
        "Beth says she had the small tray with her and set it down when Miles wanted to empty his pouch. ‘I nearly let it tilt when the ring skipped away. You can still see the mark where the card landed.’ She taps the edge. ‘It's a useful place to work, even if it isn't a pocket.’"
        "Beth explained how the tray came to be there."
        :after #("slide-card")
        :pattern "ask ?thing about the tray")

      (Beat "ring-talk" "ring-talk" miles.id
        "‘It's my ring,’ Miles says. ‘The steel is small and light, and I use it to open locks.’ He rubs a thumb against his empty palm. ‘I don't want someone else to have to fish it out if I make another mistake. I'll move it myself when we've decided where it should go.’"
        "Miles described his ring and offered to handle it."
        :after #("ask-fall")
        :pattern "ask ?thing about the ring")

      (Beat "fold-talk" "fold-talk" ewan.id
        "Ewan shows you a fold in the air with both hands. ‘The card could lie across the bottom, like this. It would cover more than one little point.’ He glances at Miles. ‘That wouldn't mend the seam. It might make a place for the ring to rest while he carries the pouch upright.’"
        "Ewan explained his idea for a folded lining."
        :after #("draw-card")
        :pattern "ask ?thing about a fold")

      (Beat "light-talk" "light-talk" beth.id
        "Beth remembers the pale edge showing when Miles turned the pouch. ‘The light helped, but the card did more. It showed us that the opening went right through.’ She smiles at Ewan. ‘I was ready to call it a loose thread. I'm glad we looked before I started pulling at it.’"
        "Beth recalled how the test changed her first guess."
        :after #("test-gap")
        :pattern "ask ?thing about the light")
     )
    :rooms [road.id fern-road.id home.id]
    :closed [home.id]
    :cast {miles.id road.id beth.id road.id ewan.id road.id}
    :props {ring.id patch patch road.id tray road.id pouch tray card patch}
    :local {
      patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch of pavement near the curb.")
      tray (Entity "feature" "Beth's tray" #("tray")
                   "A small, plain tray resting on the pavement.")
      pouch (Entity "feature" "Miles's pouch" #("pouch")
                    "A small pouch with a bottom seam.")
      card (Entity "feature" "the small card" #("card")
                   "A little card with a fold at one end.")}
    :fixtures [ring.id patch tray pouch card]
    :open-holders {patch "on" tray "on" pouch "in"}
    :aliases {miles.id #("miles") beth.id #("beth") ewan.id #("ewan")
              ring.id #("key ring" "ring")}
    :answers {
      "where is miles key ring" ring-place
      "where is the card" card-place
      "where is the pouch" (fn [w] (at-item w pouch))
      "what is wrong with the pouch" gap-state
      "what are they planning" plan-state
      "what did ewan see in the test" test-state
      "what happened to the key ring" fall-state}
    :village v))

(setv common
  #("ask miles about the fall"
    "where is miles key ring?"
    "where is the card?"
    "slide the card with beth"
    "where is miles key ring?"
    "where is the card?"
    "show the seam to miles"
    "test the gap with ewan"
    "where is miles key ring?"
    "where is the card?"
    "draw the card out with beth"
    "where is miles key ring?"
    "where is the card?"
    "weigh the choices with miles"))

(setv pouch-route
  #("choose the pouch with miles"
    "where is miles key ring?"
    "fold the card with ewan"
    "where is the card?"
    "where is miles key ring?"
    "lift the ring with miles"
    "where is miles key ring?"
    "finish with the pouch beside miles"
    "where is miles key ring?"))

(setv tray-route
  #("choose the tray with miles"
    "where is miles key ring?"
    "set the ring on the tray with miles"
    "where is miles key ring?"
    "where is the card?"
    "prop the pouch open with ewan"
    "where is the card?"
    "where is miles key ring?"
    "finish with the open pouch beside beth"))

(setv walkthroughs
  {"pouch-end" (+ common pouch-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("ask ewan about the card"
        "ask beth about the gap"
        "ask miles about the hook"
        "ask ewan what the test showed"
        "ask beth about the tray"
        "ask miles about the ring"
        "ask ewan about a fold"
        "ask beth about the light")
      tray-route)})
