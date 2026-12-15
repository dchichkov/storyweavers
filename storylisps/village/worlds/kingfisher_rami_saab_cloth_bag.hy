"Fia gives a paper fish a place to land."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "rami-saab-cloth-bag")
      rami (v.fact "rami-saab")
      fia (v.fact "fia-saab")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      patch "fish-game-patch"
      curb "fish-game-curb"
      fish "fish-game-fish"
      tray "fish-game-tray"
      strip "fish-game-strip"
      card "fish-game-card")

(assert (and (= (bag.one "owner") rami.id)
             (bag.allowed? "shift" rami.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "store") "hook")))
(assert (and (= (get rami.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")))
(assert (and (in rami.id (fia.targets "sibling"))
             (in fia.id (beni.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("rami-saab-cloth-bag" "rami-saab" "fia-saab"
                     "beni-saab" "kingfisher-21-kingfisher-way"
                     "kingfisher-way"))

(defn bag-place [w] (at-item w bag.id))
(defn fish-place [w] (at-item w fish))
(defn tray-place [w] (at-item w tray))
(defn strip-place [w] (at-item w strip))
(defn card-place [w] (at-item w card))

(defn fia-wish [w]
  (cond
    (in "floor-fish" w.story)
      "Fia wanted to send her fish into the bag without someone throwing it for her. She has done that."
    (in "tray-fish" w.story)
      "Fia wanted her fish to land beside the bag on the tray without someone throwing it for her. She has done that."
    (in "choose-floor" w.story)
      "Fia wants to send her fish into the bag on the paving. She wants to make the throw herself."
    (in "choose-tray" w.story)
      "Fia wants to send her fish onto the tray beside the bag. She wants to make the throw herself."
    (in "wish" w.story)
      "Fia wants a target for a game she can play by herself. She is interested in Rami's bag, but it is his to offer."
    True
      "Fia made the paper fish jump out of Rami's bag. You haven't yet asked what she wants to do next."))

(defn rami-agreement [w]
  (cond
    (in "permission" w.story)
      "Rami agreed to use his bag as part of the game. He will move it himself; he hasn't given it away."
    (in "bag-talk" w.story)
      "Rami said the bag is his and he brought it out for shopping. He hasn't agreed to use it for the game yet."
    True
      "Rami hasn't been asked about using his bag for a game."))

(defn trial-state [w]
  (cond
    (in "floor-fish" w.story)
      "Fia's first throw went to the curb. Later she sent the fish into the bag on the paving."
    (in "tray-fish" w.story)
      "Fia's first throw went to the curb. Later she sent the fish onto the tray beside the bag."
    (in "recover-fish" w.story)
      "Fia's first throw went to the curb rather than the patch. She brought the fish back herself."
    (in "first-throw" w.story)
      "Fia's first throw went to the curb rather than the patch. It is still at the curb."
    True
      "Fia hasn't tried a throw at the patch yet."))

(defn tray-state [w]
  (cond
    (in "brace-tray" w.story)
      "Beni tipped the tray earlier. The folded card now rests under its edge on the patch."
    (in "tip-tray" w.story)
      "Beni tipped the tray, and the bag slid onto the patch. The tray has not been braced yet."
    (in "prepare-tray" w.story)
      "The tray is on the paving patch. No one has braced its edge."
    True
      "The small tray is by Beni on Kingfisher Way."))

(setv story-type
  (connected-story
    "Fia and the Fish That Flew"
    street.id
    "A paper fish jumps out of Rami's cloth bag and lands on the paving. Fia has been holding its tail just inside the opening; now she lets go and laughs. ‘Your shopping has a fin!’ Rami looks into the empty bag, then at his sister. Beni stops beside a small tray. The fish lies near their boots on Kingfisher Way."
    "Help Fia try her own game and find a landing place for her fish."
    {"floor-end" #("fish-in-bag" "The fish rests inside Rami's bag on the paving.")
     "tray-end" #("fish-on-tray" "The fish rests on the tray beside Rami's bag.")}

    #(
      (Beat "spot-fish" "spot-fish" fia.id
        "Fia bends over the paper fish, trying not to laugh again. ‘I only wanted him to see it jump,’ she says. Rami gives the bag a little shake and finds nothing else inside. ‘Next time tell me if my bread can swim.’ Fia points out the fish's folded tail. She made it spring when she pulled, but now she wants to see it move across the paving."
        "Fia showed how she made the fish jump."
        :pattern "spot the fish with ?thing")

      (Beat "bag-talk" "bag-talk" rami.id
        "Rami holds the tan bag by its firm handles. Its gray trim catches the light as he turns it. ‘It's my shopping bag,’ he says softly. ‘I brought it out with me, and it's empty at the moment.’ He smiles at Fia. ‘A fish was not on my list.’ He hasn't offered the bag for a game yet, and he keeps it in his hand."
        "Rami explained what he brought the bag for."
        :after #("spot-fish")
        :pattern "hear the bag story from ?thing")

      (Beat "first-throw" "first-throw" fia.id
        "Fia crouches and flicks the fish toward a clear patch of paving. ‘I can do it myself,’ she says. The paper slides farther than she meant it to, turns once and stops at the low curb. She blinks. ‘I thought a bigger push would make it stop there.’ Beni starts forward, but Fia holds up a hand. She wants to fetch it herself too."
        "Fia's first throw reached the curb instead of the patch."
        :after #("bag-talk")
        :reveal #(#(fish curb))
        :pattern "invite a fish throw from ?thing")

      (Beat "recover-fish" "recover-fish" fia.id
        "Fia walks to the curb, picks up the fish by its folded tail and brings it back to the patch. A corner has bent, so she smooths it against her knee. ‘It went where my finger sent it, not where I was looking,’ she says. Rami gives her room. She lays the fish down and tries a small flick against her own thumb."
        "Fia recovered the fish and returned it to the patch."
        :after #("first-throw")
        :reveal #(#(fish patch))
        :pattern "invite a fish rescue from ?thing")

      (Beat "wish" "wish" fia.id
        "‘I want a game I can play when nobody has time to throw with me,’ Fia says. She points at the bag in Rami's hand. ‘That could be part of a landing place. But it's yours, Rami.’ He looks at the fish and then at his bag. Beni suggests that a target could be on the paving or raised a little on the tray."
        "Fia explained the game she wants to play."
        :after #("recover-fish")
        :pattern "hear the game idea from ?thing")

      (Beat "permission" "permission" rami.id
        "Rami opens the handles wide and looks inside once more. ‘All right. You can use it for this game, and I'll move it where we agree. I need it for shopping afterward.’ Fia nods. She doesn't take the bag from him. ‘I want to make the fish move myself,’ she adds. Rami holds the empty bag ready while you consider the two landing places."
        "Rami agreed to use and move his own bag."
        :after #("wish")
        :pattern "ask ?thing to offer the bag")

      (Beat "beni-advice" "beni-advice" beni.id
        "Beni runs a finger along the tray's rim. ‘A thing can look level and still move when weight comes onto one edge,’ he says. ‘At the boat workshop I like to see what a support actually does.’ He gives Fia a quick smile. ‘A guess is a place to start, not the same as a test.’ He leaves her fish where she put it."
        "Beni described what he looks for in a support."
        :after #("spot-fish")
        :pattern "hear a support idea from ?thing")

      (Beat "prepare-tray" "prepare-tray" beni.id
        "At Beni's suggestion, you lift the small tray from beside him and set it on the patch, leaving room for the fish. It makes a dry clack against the paving. Fia holds one finger over her fish without touching it. ‘There are two places to aim now,’ she says. Rami keeps his bag in his hand; putting the tray down has not put the bag anywhere."
        "The visitor set the tray on the paving patch."
        :after #("permission")
        :reveal #(#(tray patch))
        :pattern "set the tray with ?thing")

      (Beat "choose-floor" "choose-floor" fia.id
        "Fia points to the paving beside the tray. ‘The bag can go there with its mouth open. I'll try to send the fish right inside it.’ Rami agrees to set his bag down in that spot. Fia is already measuring the distance with her eyes, but neither the bag nor the fish moves while they make the plan."
        "Fia chose the bag on the paving as her target."
        :after #("prepare-tray")
        :group "landing-choice"
        :pattern "choose the open bag with ?thing")

      (Beat "floor-bag" "floor-bag" rami.id
        "Rami lowers his bag onto the paving patch beside the tray. He opens its mouth toward Fia and leaves the handles clear. The light cloth settles with a soft rustle. ‘That is yours to aim at, not yours to keep,’ he says, with a smile. Fia crouches behind her fish. The bag is on the paving now, not in Rami's hand."
        "Rami placed his bag on the paving."
        :after #("choose-floor")
        :reveal #(#(bag.id patch))
        :pattern "settle the bag on the patch with ?thing")

      (Beat "floor-line" "floor-line" beni.id
        "You lay a narrow paper strip along the curb as a line Fia can see from her place at the patch. Beni stands back to give her a clear view. ‘The line can help you find the same direction again,’ he says. Fia squints along it toward the open bag. She adjusts her own crouch; nobody touches the fish for her."
        "The visitor placed a paper line at the curb."
        :after #("floor-bag")
        :reveal #(#(strip curb))
        :pattern "lay the paper line with ?thing")

      (Beat "floor-fish" "floor-fish" fia.id
        "Fia places a finger behind the fish's tail. This time her push is small. The fish slides over the patch, brushes a handle and slips into the open bag. For a moment she says nothing. Then she lifts both hands. ‘I did that one!’ Rami leans down to see, but leaves the fish inside and the bag on the paving."
        "Fia sent the fish into the bag herself."
        :after #("floor-line")
        :reveal #(#(fish bag.id))
        :pattern "invite the bag throw from ?thing")

      (Beat "floor-end" "floor-end" rami.id
        "Rami looks at the paper tail showing inside his bag. ‘A fish after all,’ he says. Fia laughs and asks him not to move it just yet; she wants to remember the little push. He leaves the bag on the patch for her to see. Beni points out the paper line, and Fia crouches beside it to look along the same direction again."
        "The fish remains in Rami's bag on the paving."
        :after #("floor-fish")
        :pattern "leave the fish in the bag with ?thing")

      (Beat "choose-tray" "choose-tray" fia.id
        "Fia taps the edge of the tray. ‘Put the bag on this, please, Rami. I'll try to land the fish beside it, not inside.’ She wants a narrow space to aim for and a raised edge to stop the paper. Rami agrees to try the tray. He still holds the bag, and Fia's fish remains on the patch."
        "Fia chose the space beside the bag on the tray."
        :after #("prepare-tray")
        :group "landing-choice"
        :pattern "choose the tray landing with ?thing")

      (Beat "tray-bag" "tray-bag" rami.id
        "Rami sets his bag on one side of the tray and gathers its handles together. There is an open space beside it, just wide enough for Fia's paper fish. She bends low to see the space from the patch. ‘That's a small landing,’ she says, pleased. Beni watches the edge of the tray as Rami takes his hand away."
        "Rami placed his bag on one side of the tray."
        :after #("choose-tray")
        :reveal #(#(bag.id tray))
        :pattern "rest the bag on the tray with ?thing")

      (Beat "tip-tray" "tip-tray" beni.id
        "‘It looks level enough,’ Beni says, and gives the near edge a little push to show Fia. The tray tips. Rami's light bag slides off and settles on the patch. Beni catches the tray before it turns over. ‘Oh. I was wrong about that edge.’ Fia watches the bag rather than throwing. Rami reaches for it, then waits while you look at the tray."
        "Beni tipped the tray and the bag slid onto the patch."
        :after #("tray-bag")
        :reveal #(#(bag.id patch))
        :pattern "test the tray edge with ?thing")

      (Beat "brace-tray" "brace-tray" beni.id
        "Beni offers you a folded card from his pocket. You slide it under the tray's low edge and press the rim. This time the tray stays still under your hand. ‘A small support for a small landing,’ Beni says. Fia checks that she can still see the open space. Rami's bag remains on the patch until he chooses to lift it again."
        "The visitor placed Beni's folded card under the tray edge."
        :after #("tip-tray")
        :reveal #(#(card patch))
        :pattern "brace the tray edge with ?thing")

      (Beat "restore-bag" "restore-bag" rami.id
        "Rami picks up his bag from the patch and sets it back on the tray. He lets go slowly. The tray stays in place, and the bag stays on it. Fia looks from the folded card under the rim to the space beside the bag. ‘Now I can aim there,’ she says. Rami steps back without moving her fish."
        "Rami returned his bag to the braced tray."
        :after #("brace-tray")
        :reveal #(#(bag.id tray))
        :pattern "return the bag to the tray with ?thing")

      (Beat "tray-fish" "tray-fish" fia.id
        "Fia puts her finger behind the folded tail and makes a short, light push. The fish slides up onto the tray, turns against the rim and comes to rest beside the bag. ‘It didn't go in!’ she says. ‘Good. I didn't want it in.’ Beni laughs at his earlier guess and watches the tray stay still. Fia keeps her hands to herself."
        "Fia sent the fish onto the tray beside the bag."
        :after #("restore-bag")
        :reveal #(#(fish tray))
        :pattern "invite the tray throw from ?thing")

      (Beat "tray-end" "tray-end" rami.id
        "Rami looks at the fish beside his bag. ‘There's room for both,’ he says. Fia bends to see the folded tail against the tray's rim. She asks him to leave the bag there for a moment so she can look at her landing. He agrees. The card remains under the edge, and the fish and bag remain on the tray."
        "The fish and Rami's bag remain together on the tray."
        :after #("tray-fish")
        :pattern "leave the fish on the tray with ?thing")

      (Beat "fish-story" "fish-story" fia.id
        "Fia shows you how the fish's tail is folded, using her fingers in the air. ‘The tail gives me something to push. The nose is just a point, so it can turn.’ She says she made the fish from a scrap of paper and chose the folds herself. ‘It doesn't need eyes,’ she adds. ‘I know which way it's going. Well, sometimes.’"
        "Fia described the folds she gave her fish."
        :after #("spot-fish")
        :pattern "hear the fish story from ?thing")
    )

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rami.id street.id fia.id street.id beni.id street.id}
    :props {bag.id rami.id
            patch street.id curb street.id fish patch
            tray street.id strip street.id card beni.id}
    :local {
      patch (Entity "feature" "the paving patch" #("patch")
        "A clear patch of paving beside the public way.")
      curb (Entity "feature" "the low curb" #("curb")
        "A low curb runs beside the paving.")
      fish (Entity "feature" "the paper fish" #("fish")
        "A small paper fish with a pointed nose and a folded tail.")
      tray (Entity "feature" "the small tray" #("tray")
        "A small tray with a raised rim.")
      strip (Entity "feature" "the paper strip" #("strip")
        "A narrow strip of pale paper.")
      card (Entity "feature" "the folded card" #("card")
        "A small card folded into a firm edge.")}
    :fixtures [bag.id patch curb fish tray strip card]
    :open-holders {patch "on" curb "on" tray "on" bag.id "in"}
    :aliases {rami.id #("rami") fia.id #("fia") beni.id #("beni")
              bag.id #("bag" "cloth bag")}
    :answers {"where is ramis bag" bag-place
              "where is the paper fish" fish-place
              "where is the small tray" tray-place
              "where is the paper strip" strip-place
              "where is the folded card" card-place
              "what does fia want" fia-wish
              "what did rami agree" rami-agreement
              "what did fia try" trial-state
              "what happened to the tray" tray-state}
    :village v))

(setv positions #("where is ramis bag" "where is the paper fish"
                  "where is the small tray" "where is the paper strip"
                  "where is the folded card")
      common (+ #("spot the fish with fia")
                positions
                #("hear the bag story from rami"
                  "what did fia try"
                  "invite a fish throw from fia")
                positions
                #("what did fia try"
                  "invite a fish rescue from fia")
                positions
                #("what did fia try"
                  "hear the game idea from fia"
                  "what does fia want"
                  "ask rami to offer the bag"
                  "what did rami agree"
                  "set the tray with beni")
                positions)
      floor-route (+ #("choose the open bag with fia"
                       "what does fia want"
                       "settle the bag on the patch with rami")
                     positions
                     #("lay the paper line with beni")
                     positions
                     #("invite the bag throw from fia")
                     positions
                     #("what did fia try"
                       "leave the fish in the bag with rami"))
      tray-route (+ #("choose the tray landing with fia"
                      "what does fia want"
                      "rest the bag on the tray with rami")
                    positions
                    #("what happened to the tray"
                      "test the tray edge with beni")
                    positions
                    #("what happened to the tray"
                      "brace the tray edge with beni")
                    positions
                    #("what happened to the tray"
                      "return the bag to the tray with rami")
                    positions
                    #("invite the tray throw from fia")
                    positions
                    #("what did fia try"
                      "leave the fish on the tray with rami")))

(setv walkthroughs
  {"floor-end" (+ common floor-route)
   "tray-end" (+ common tray-route)}
  optional-walkthroughs
  {"floor-end" (+ common
                  #("hear a support idea from beni"
                    "hear the fish story from fia")
                  floor-route)
   "tray-end" (+ common
                 #("hear the fish story from fia"
                   "hear a support idea from beni")
                 tray-route)})
