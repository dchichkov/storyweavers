"The Part Jay Shows"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shelf (v.fact "nettle-washhouse-loose-sock-shelf") house (v.one shelf.id "building") road (v.one house.id "street") mika (v.one house.id "stewards") jay (v.fact "jay-north") ren (v.fact "ren-tan") slip (v.fact "nettle-washhouse-loose-sock-shelf-stock-slip") tray "sock-partial-tray" found "sock-partial-found" own "sock-partial-jay-sock" card "sock-partial-card")
(assert (= "public" (get house.fields "access"))) (assert (= "public" (get shelf.fields "access"))) (assert (house.allowed? "manage" mika.id)) (assert (= mika.id (jay.one "parent"))) (assert (in ren.id (mika.targets "neighbor"))) (assert (= house.id (slip.one "owner"))) (assert (= 8 (get slip.fields "count")))
(defn evidence [w] (cond (in "check-found" w.story) "Both actual socks have a red line and a small blue stitch. Mika recognizes the sewn marks; Ren gave up his different claim." (in "check-jay" w.story) "Jay's actual sock has a blue stitch. The inside of the found sock has not yet been checked." (in "show-part" w.story) "Jay showed a red line like the line on the found sock, but the partial match does not establish ownership." (in "look-found" w.story) "The found sock has a red line, which both Jay and Ren remembered; their claims are not settled." True "The remembered lines have not yet been checked against the found sock."))
(defn location-answer [w] (cond (in "offer-jay" w.story) "Jay holds the separate found sock and their own sock; the shelf slip remains in place." (in "choose-hold" w.story) "The found sock remains on its tray with the partial-check card; Jay holds their own folded sock." (in "prepare" w.story) "The found sock is on a separate tray by the shelf; Jay holds their own sock." True "The found sock has not yet been set out for this check."))
(defn privacy [w] (if (in "choose-full" w.story) "Jay chose to unfold their own sock for this comparison." "Jay has not agreed to show the rest of their folded sock."))
(setv base (connected-story "The Part Jay Shows" road.id
 "Jay and Ren both remember a red line on a missing sock. A separate sock found beside the Loose Sock Shelf has that line. Jay chooses how much of their own sock to show, and Mika records only what the group can establish."
 "Compare the actual marks with permission, then settle the claim or hold the separate sock for a later check."
 {"finish-match" #("finish-match" "Jay accepts the found sock after a full comparison and Ren gives up his claim.") "finish-hold" #("finish-hold" "The found sock stays on its tray with a partial-check record.")}
 #(
 (Beat "ask-mika" "ask-mika" mika.id
  "At the Nettle Washhouse, Mika has found a separate loose sock beside the Loose Sock Shelf. Jay and Ren each remember a red line on a missing sock. Mika says a remembered line is a reason to look, not a settled claim. The found sock has not yet been added to the shelf's stock count."
  "At the Nettle Washhouse, Mika has found a separate loose sock beside the Loose Sock Shelf." :pattern "ask ?thing about the loose sock")
 (Beat "ask-jay" "ask-jay" jay.id
  "Jay says they remember a red line and brought a separate sock from home that might be its other sock. Jay is not sure they remember every mark. They can show part of their own sock to compare, but ask that the rest remain folded until they decide otherwise. Mika agrees to let Jay control that choice."
  "Jay says they remember a red line and brought a separate sock from home that might be its other sock." :pattern "ask ?thing about jays missing sock" :after #("ask-mika"))
 (Beat "ask-ren" "ask-ren" ren.id
  "Ren also remembers a red line on a missing sock, but has not brought its other sock. He does not want Jay's sock opened without permission and admits that a red line alone may occur on more than one sock. He agrees to check the actual found sock with Mika and Jay before anyone takes it."
  "Ren also remembers a red line on a missing sock, but has not brought its other sock." :pattern "ask ?thing about rens missing sock" :after #("ask-jay"))
 (Beat "visit" "visit" mika.id
  "Mika invites the group to the public Loose Sock Shelf inside the public washhouse. The found sock is a separate item beside the shelf, not one of the eight recorded on the stock slip. Mika will keep the slip in place and use a separate tray for this check. Jay keeps their own folded sock."
  "Mika invites the group to the public Loose Sock Shelf inside the public washhouse." :pattern "visit the loose sock shelf with ?thing" :after #("ask-ren") :reveal #(#(mika.id shelf.id) #(jay.id shelf.id) #(ren.id shelf.id)))
 (Beat "prepare" "prepare" mika.id
  "Mika places the separate found sock on a clean tray beside the shelf. Jay keeps their own folded sock in hand. Ren can see the found sock without taking it. A blank check card is nearby. The washhouse stock slip still records eight shelf items; this separate found sock is not being added to that count."
  "Mika places the separate found sock on a clean tray beside the shelf." :pattern "set out the found sock with ?thing" :after #("visit") :reveal #(#(tray shelf.id) #(found tray) #(own jay.id) #(card tray)))
 (Beat "remember" "remember" ren.id
  "Ren repeats that he remembers a red line, and Jay says the same. Neither person can identify the found sock from that memory alone. Mika asks them to inspect the actual visible line first. Jay's folded sock stays in their hand, and no one has been given the found one."
  "Ren repeats that he remembers a red line, and Jay says the same." :pattern "compare the remembered lines with ?thing" :after #("prepare"))
 (Beat "look-found" "look-found" mika.id
  "Mika points to the red line on the actual found sock. Both Jay and Ren recognize that it fits what they remembered, but Ren says the line is not clear enough to settle the question. Mika leaves the found sock on the tray and asks whether Jay wants to show a matching part of their own sock."
  "Mika points to the red line on the actual found sock." :pattern "check the found red line with ?thing" :after #("remember"))
 (Beat "show-part" "show-part" jay.id
  "Jay chooses to unfold only the end of their own sock and shows its red line beside the found sock. The lines are similar. The rest of Jay's sock remains folded in their hand. Ren agrees that the visible lines match but says he cannot identify an owner from that alone. Jay has not yet agreed to a full comparison."
  "Jay chooses to unfold only the end of their own sock and shows its red line beside the found sock." :pattern "show the sock line with ?thing" :after #("look-found"))
 (Beat "record-part" "record-part" mika.id
  "Mika writes on the separate check card: both visible lines are red; this partial match does not establish whose found sock it is. Jay reads the card and confirms that the rest of their own sock is still folded. Ren agrees the note records what was actually compared, not the ownership of the found sock."
  "Mika writes on the separate check card: both visible lines are red; this partial match does not establish whose found sock it is." :pattern "record the partial check with ?thing" :after #("show-part"))
 (Beat "discuss" "discuss" jay.id
  "Jay can unfold the rest of their own sock to compare a small sewn mark they think may be there, or keep it folded and ask Mika to hold the found sock for a later check. Ren agrees to either plan. The partial red line is useful information, but nobody should treat it as a finished match."
  "Jay can unfold the rest of their own sock to compare a small sewn mark they think may be there, or keep it folded and ask Mika to hold the found sock for a later check." :pattern "discuss the next sock check with ?thing" :after #("record-part"))
 (Beat "ask-jay-choice" "ask-jay-choice" jay.id
  "Jay says they can show the rest of their sock if they choose. They think Mika sewed a small blue stitch inside the pair, but are not certain until they look. If they prefer to keep it folded, Mika can keep the found sock with the partial-check card and Ren can return with his other sock later."
  "Jay says they can show the rest of their sock if they choose." :pattern "ask ?thing about the full check" :after #("discuss"))
 (Beat "choose-full" "choose-full" jay.id
  "Jay chooses to unfold their own sock fully for this check. They still hold it; Mika and Ren may look but not take it. The found sock remains on the tray. Ren says he will compare the visible details rather than insist that a remembered red line proves the sock is his."
  "Jay chooses to unfold their own sock fully for this check." :pattern "choose the full comparison with ?thing" :after #("ask-jay-choice") :group "choice")
 (Beat "check-jay" "check-jay" mika.id
  "With Jay's permission Mika looks at the inside of Jay's actual sock. There is a small blue stitch near the red line. Mika remembers sewing that mark for Jay and says the check confirms it is on this actual sock. Jay keeps holding it. The found sock has not yet been checked inside."
  "With Jay's permission Mika looks at the inside of Jay's actual sock." :pattern "check jays name mark with ?thing" :after #("choose-full"))
 (Beat "check-found" "check-found" mika.id
  "Mika turns the separate found sock so its inside can be seen. It also has the small blue stitch near the red line. Jay compares the actual marks side by side and Mika recognizes the same work they sewed for Jay. Ren says his missing sock has a different sewn mark and withdraws his claim. The two actual socks remain separate."
  "Mika turns the separate found sock so its inside can be seen." :pattern "check the found name mark with ?thing" :after #("check-jay"))
 (Beat "offer-jay" "offer-jay" jay.id
  "Mika offers the checked found sock to Jay. Jay accepts it and holds it with their own sock. Ren agrees that his different sewn mark was not found on this one. Mika changes the separate check card to say the blue stitches were compared and the found sock went to Jay. The shelf slip still describes its original eight items."
  "Mika offers the checked found sock to Jay." :pattern "accept the checked sock with ?thing" :after #("check-found") :reveal #(#(found jay.id)))
 (Beat "finish-match" "finish-match" mika.id
  "Jay holds the two actual socks, including the separate found one. The check card records the red lines, the matching blue stitches and Jay accepting it. Ren has given up his claim after looking at the actual sewn mark. The found sock was never counted among the eight on the shelf slip, which stays in its place."
  "Jay holds the two actual socks, including the separate found one." :pattern "finish the checked sock with ?thing" :after #("offer-jay") :group "ending")
 (Beat "choose-hold" "choose-hold" jay.id
  "Jay chooses to keep the rest of their sock folded and asks Mika to hold the found sock for a later check. Ren agrees to bring his other sock another time, without promising a date. Mika leaves the found sock on the tray beside the partial-check card. No one claims the red line alone identifies its owner."
  "Jay chooses to keep the rest of their sock folded and asks Mika to hold the found sock for a later check." :pattern "choose the partial check with ?thing" :after #("ask-jay-choice") :group "choice")
 (Beat "check-hold" "check-hold" ren.id
  "Ren reads the card beside the actual found sock: both shown lines were red, but the partial comparison did not establish ownership. Jay still holds their folded sock. Mika agrees not to add the separate found sock to the eight-item shelf count while it is being held for this check."
  "Ren reads the card beside the actual found sock: both shown lines were red, but the partial comparison did not establish ownership." :pattern "check the held sock with ?thing" :after #("choose-hold"))
 (Beat "finish-hold" "finish-hold" mika.id
  "The separate found sock remains on the tray with the partial-check card. Jay keeps their own sock folded, and Ren may return with his other sock later. The ownership question remains open; no later meeting is claimed. The stock slip remains at the shelf and its eight-item count does not include this separate sock."
  "The separate found sock remains on the tray with the partial-check card." :pattern "finish the held sock check with ?thing" :after #("check-hold") :group "ending")
 (Beat "ask-slip" "ask-slip" mika.id
  "Mika says the washhouse stock slip records eight loose socks on the shelf. The found sock is a separate item beside it and is not included in that count. The slip belongs to the washhouse and stays at the shelf. Mika has not lent it to the visitor, and this check does not change its count."
  "Mika says the washhouse stock slip records eight loose socks on the shelf." :pattern "ask ?thing about the stock slip" :after #("prepare"))
 (Beat "ask-line" "ask-line" ren.id
  "Ren says a red line is something both he and Jay remembered and something the found sock actually has. Jay showed a similar line on their own sock. That partial match is not yet a name or an ownership decision. The rest of Jay's sock remains folded unless Jay chooses to show it."
  "Ren says a red line is something both he and Jay remembered and something the found sock actually has." :pattern "ask ?thing about the red line" :after #("record-part"))
 ) :rooms [road.id house.id shelf.id] :cast {mika.id road.id jay.id road.id ren.id road.id} :props {slip.id shelf.id tray None found None own None card None}
 :local {tray (Entity "feature" "the separate sock tray" #("sock tray" "tray") "A clean tray beside the stock shelf.") found (Entity "feature" "the separate found sock" #("found sock") "The sock found beside the shelf, separate from the stock count.") own (Entity "feature" "Jay's own sock" #("jays sock" "own sock") "Jay's own folded sock.") card (Entity "feature" "the sock check card" #("check card") "A separate card for what the group actually checked.")}
 :fixtures [slip.id tray found own card] :open-holders {tray "on"} :aliases {mika.id #("mika") jay.id #("jay") ren.id #("ren") slip.id #("stock slip")} :answers {"what was actually matched" evidence "where is the found sock" location-answer "what did jay agree to show" privacy "where is the stock slip" (fn [w] (at-item w slip.id))} :village v))
(defclass SockPartial [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "check-jay") (not (in "choose-full" self.story))) "Jay has not agreed to show the rest of their sock.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-line") (or (in "choose-full" self.story) (in "choose-hold" self.story))) (.play-beat (super) (beat._replace :reply (evidence self)))
  (and (= beat.id "ask-jay-choice") (or (in "choose-full" self.story) (in "choose-hold" self.story))) (.play-beat (super) (beat._replace :reply (privacy self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item found) (if (in "check-found" self.story) "The found sock has a red line and a small blue stitch near it, now visible on the inside." "The found sock has a visible red line; its inside has not yet been checked.") (= item card) (cond (in "offer-jay" self.story) "The check card records the red lines, matching blue stitches, and Jay accepting it." (in "record-part" self.story) "The check card says both visible lines are red; the partial match does not establish ownership." True "The separate check card is blank.") True (.description (super) item))))
(setv story-type SockPartial entry-room road.id anchor-facts #("nettle-washhouse-loose-sock-shelf" "nettle-washhouse-loose-sock-shelf-stock-slip" "nettle-washhouse" "nettle-end" "mika-north" "jay-north" "ren-tan")
 walkthroughs {"finish-match" #("ask mika about the loose sock" "ask jay about jays missing sock" "ask ren about rens missing sock" "visit the loose sock shelf with mika" "go to nettle washhouse" "go to loose sock shelf" "set out the found sock with mika" "compare the remembered lines with ren" "check the found red line with mika" "show the sock line with jay" "record the partial check with mika" "discuss the next sock check with jay" "ask jay about the full check" "choose the full comparison with jay" "check jays name mark with mika" "check the found name mark with mika" "accept the checked sock with jay" "finish the checked sock with mika") "finish-hold" #("ask mika about the loose sock" "ask jay about jays missing sock" "ask ren about rens missing sock" "visit the loose sock shelf with mika" "go to nettle washhouse" "go to loose sock shelf" "set out the found sock with mika" "compare the remembered lines with ren" "check the found red line with mika" "show the sock line with jay" "record the partial check with mika" "discuss the next sock check with jay" "ask jay about the full check" "choose the partial check with jay" "check the held sock with ren" "finish the held sock check with mika")})
(setv optional-walkthroughs {"finish-hold" #("ask mika about the loose sock" "ask jay about jays missing sock" "ask ren about rens missing sock" "visit the loose sock shelf with mika" "go to nettle washhouse" "go to loose sock shelf" "set out the found sock with mika" "ask mika about the stock slip" "compare the remembered lines with ren" "check the found red line with mika" "show the sock line with jay" "record the partial check with mika" "ask ren about the red line" "discuss the next sock check with jay" "ask jay about the full check" "choose the partial check with jay" "check the held sock with ren" "finish the held sock check with mika")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
