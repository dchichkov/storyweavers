"A changed mark on a tile, investigated at the public kiln porch."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) kiln (village.fact "pear-tree-kiln") porch (village.fact "pear-tree-kiln-dust-porch")
      table (village.fact "pear-tree-kiln-cooling-table") slip (village.fact "pear-tree-kiln-tile-shelf-stock-slip")
      hamid (village.fact "hamid-reed") jo (village.fact "jo-reed") nell (village.fact "nell-reed")
      street (village.one kiln.id "street") tray "tile-study-tray" tile "tile-study-tile" rubbing "tile-study-rubbing" card "tile-study-card" sample "tile-study-sample")
(assert (kiln.allowed? "manage" hamid.id))
(assert (= (get porch.fields "access") "public"))
(assert (= (get table.fields "access") "staff"))
(assert (= (slip.one "owner") kiln.id))
(assert (slip.allowed? "shift" hamid.id))
(assert (= (get slip.fields "count") 4))
(assert (in hamid.id (jo.targets "parent")))
(assert (in nell.id (jo.targets "parent")))
(setv entry-room street.id anchor-facts #("pear-tree-kiln" "pear-tree-kiln-dust-porch" "pear-tree-kiln-cooling-table" "pear-tree-kiln-tile-shelf-stock-slip" "hamid-reed" "jo-reed" "nell-reed"))
(defn result-answer [w]
 (cond (in "show-pair" w.story) "The old rubbing and the tile are together on the porch. Jo will let visitors compare the broken line with the pale patch."
       (in "send-card" w.story) "Nell has the card for the florist. It describes the old line and the pale patch without claiming when the mark changed."
       True "The group has not chosen how to share the tile's story."))
(defn evidence-answer [w]
 (if (in "compare-marks" w.story) "The rubbing shows a line across the corner. The tile now has a pale patch there, but the two clues do not say when the line changed." "The rubbing and the tile have not yet been compared."))
(defn sample-answer [w]
 (if (in "test-sample" w.story) "A damp cloth lifted loose dust from the spare sample. It did not remove the line beneath it." "The spare sample has not yet been tested."))
(setv story-type
 (connected-story "The Line Under Dust" street.id
  "Outside Pear Tree Kiln on Church Spinney, Jo holds an old paper rubbing of a small tile. The line on the paper crosses one corner; the tile Hamid has brought out seems to have a pale patch there instead. Nell wants to tell visitors at the florist what the mark means. Hamid invites you to help look at the evidence on the public Dust Porch."
  "Compare the clues, test a spare sample, and choose how to share what the group can actually tell."
  {"show-pair" #("porch-comparison" "Jo has a comparison for visitors to try on the porch.") "send-card" #("florist-card" "Nell has a careful account to take to the florist.")}
  #((Beat "heard-question" "ask-question" jo.id
      "Jo holds the rubbing by its clean edge. ‘I made this before the tile went back inside. The line was here, across this corner.’ Nell looks at the tile on Hamid's tray. ‘I can see a pale place, but I cannot see the line.’ Hamid says, ‘Let us look before we give the mark a name. The tile is cool, and I brought it out for you to examine.’"
      "Jo has an earlier rubbing, and Hamid has brought the cool tile outside." :pattern "ask ?thing about the line")
    (Beat "porch-invited" "accept-invitation" hamid.id
      "Hamid points to the Dust Porch. ‘There is room on the public counter. The cooling table is inside for staff; you need not go in there.’ He carries the tray to the porch and asks Jo to bring the paper. Nell follows, keeping her hands free for the note she hopes to take back. You can follow them from Church Spinney."
      "Hamid invited everyone to compare the items on the public porch." :after #("heard-question") :reveal #(#(hamid.id porch.id) #(jo.id porch.id) #(nell.id porch.id) #(tray porch.id) #(tile tray) #(rubbing tray)) :pattern "accept the invitation from ?thing")
    (Beat "see-rubbing" "inspect-rubbing" rubbing
      "Jo lays the rubbing beside the tray, with a clean corner held down by one finger. The line crosses the paper's corner and stops at the edge. There is also a tiny gap halfway along it. ‘I pressed lightly there,’ Jo says. ‘The paper slipped, and I started again.’ You can see the gap, but it does not by itself say whether the line on the tile was deep or shallow."
      "The old rubbing has a line with a small gap where Jo's paper slipped." :after #("porch-invited") :pattern "inspect ?thing")
    (Beat "see-tile" "inspect-tile" tile
      "Hamid turns the cool tile so the same corner faces the paper. The pale patch is wider than the line on the rubbing. A little loose dust comes away on his fingertip, but the patch stays. ‘That part is not just a loose coat of dust,’ he says. Jo asks if the line was wiped away. ‘Perhaps, but we need more than this view to say so.’"
      "The tile has a pale patch that remains after loose dust is brushed away." :after #("see-rubbing") :pattern "study the corner of ?thing")
    (Beat "compare-marks" "compare-clues" tray
      "You line up the tile and the rubbing by their straight edges. Jo points to the gap on paper, then to the pale patch in the same corner. Nell says, ‘So we know what each looks like, but not when the change happened.’ Hamid nods. ‘And the gap on the paper is where Jo paused, not proof of a gap in the tile.’ Jo draws a small arrow outside the rubbing so nobody mistakes it for part of the old line."
      "The two clues show different appearances but do not establish when the line changed." :after #("see-tile") :pattern "compare the clues on ?thing")
    (Beat "heard-sample" "ask-test" hamid.id
      "Hamid brings out a spare sample from his own work. He marks it with a short pencil line and dusts one end with a little dry clay. ‘We can try a damp cloth here without changing the tile you are studying,’ he says. Jo asks whether the sample is the same as the old tile. ‘It is a useful comparison, not a copy of its whole history.’"
      "Hamid offered a spare sample for a cleaning test, keeping the old tile unchanged." :after #("compare-marks") :reveal #(#(sample tray)) :pattern "ask ?thing for a safe test")
    (Beat "test-sample" "wipe-sample" sample
      "You wipe the dusty end once with the damp cloth Hamid offers. The loose dust comes away. The pencil line is still visible underneath, though a little water darkens the surface around it. Jo waits for that patch to dry, then looks again. ‘The line is still there,’ they say. Hamid agrees, but asks everyone not to treat this one test as proof of what happened to the old tile."
      "The sample's dust lifted while its line remained; the old tile's history is still uncertain." :after #("heard-sample") :pattern "wipe ?thing")
    (Beat "heard-count" "ask-count" hamid.id
      "Hamid explains that the kiln's tile shelf stock slip counts four items. ‘That tells me how many are recorded there, not which one received a mark or when.’ Jo asks whether the slip can identify the pale corner. Hamid shakes his head. ‘It is a count, not a diary.’ He keeps the slip on its staff shelf and offers to check a separate work note later. Nell writes ‘four on stock slip’ in the margin, then circles it as a count rather than a date."
      "The shelf slip records four items but cannot date the mark." :after #("test-sample") :pattern "ask ?thing about the stock slip")
    (Beat "heard-paper" "ask-paper" jo.id
      "Jo tells you how they made the rubbing. ‘I laid the paper flat and moved the side of my pencil across it. When it slipped, I held it down and began again.’ Nell asks whether the arrow was there then. ‘No, I just added that outside the corner so we can point without drawing on the old line.’ Jo folds the blank edge back to show that the arrow and the rubbing were made at different times."
      "Jo described the rubbing and distinguished their new arrow from the older line." :after #("compare-marks") :pattern "ask ?thing how the rubbing was made")
    (Beat "heard-care" "ask-care" hamid.id
      "Hamid checks that the tile has cooled before he touches its edge. ‘I can hold it here for the comparison. The staff cooling table is inside, and I brought this one out myself.’ Jo asks to turn it. Hamid puts it flat on the tray first and shows Jo where to hold the two straight edges. They turn it together without rubbing the pale corner."
      "Hamid brought the cool tile outside and showed Jo how to turn it without rubbing the mark." :after #("compare-marks") :pattern "ask ?thing how to handle the tile")
    (Beat "heard-nell" "ask-florist" nell.id
      "Nell says people at the florist often bring a color they want to match. ‘I could say this patch is pale, but I would not tell someone it was made by a particular wash without knowing.’ Jo asks if that makes the story dull. ‘It leaves a question for the next person,’ Nell says. ‘That can be more interesting than an answer we made up.’"
      "Nell wants to share an observation without pretending to know its cause." :after #("test-sample") :pattern "ask ?thing why the wording matters")
    (Beat "hear-plan" "ask-plan" nell.id
      "Nell folds a blank card. ‘At the florist I could tell people what we saw, but I cannot bring the old tile without asking.’ Jo would rather show both clues here, where people can make their own comparison. Hamid says either is possible: he will stay with the tile if it remains on the porch, or return it to the staff shelf while Nell takes a card."
      "Nell can carry a careful account, or Jo can show the two clues together." :after #("test-sample") :pattern "ask ?thing how to share the result")
    (Beat "check-view" "check-view" jo.id
      "Jo stands where a visitor would stand and finds that the rubbing's pale pencil arrow is hard to see. They move the paper into the light and point out the original line before the later arrow. You ask which part someone should look at first. ‘The corner, then the gap,’ Jo says. Nell tries that order and can tell the paper mark from the arrow."
      "Jo found an order that helps visitors distinguish the old line from the new arrow." :after #("hear-plan") :pattern "check the view with ?thing")
    (Beat "wording" "check-words" nell.id
      "Nell tries a sentence: ‘The line was washed away.’ Jo raises a hand. ‘We don't know that.’ Nell crosses out ‘was washed’ and writes ‘the rubbing shows a line; the tile now has a pale patch’. Hamid reads it back. ‘That leaves room for us to learn more.’ Nell adds that the spare sample's line stayed after a damp wipe, and labels that result as a separate test."
      "Nell's wording separates the observed clues from an unproved explanation." :after #("check-view") :reveal #(#(card tray)) :pattern "check the words with ?thing")
    (Beat "pair-ready" "prepare-pair" jo.id
      "You choose the porch comparison. Hamid sets the tray back from the counter's edge and remains beside it; Jo puts the rubbing where a visitor can see it without putting a hand over the tile. Nell leaves her card with Jo as a reminder of the cautious wording. ‘Can I ask people what they notice before I tell them?’ Jo asks. ‘That is the best part,’ says Hamid."
      "Jo prepared the two clues with Hamid supervising the tile." :after #("wording") :group "sharing" :reveal #(#(card tray) #(rubbing tray)) :pattern "prepare the comparison with ?thing")
    (Beat "show-pair" "show-comparison" tray
      "Nell plays the first visitor. She points to the line on the rubbing, then finds the pale corner on the tile. Jo asks what she can conclude. ‘They look different, but I cannot say when or why,’ Nell replies. Jo turns the card so the next visitor can read it after looking. Hamid stays with the tray, and the sample goes back with his tools."
      "Nell tried the comparison and stated its limit; Jo is ready for visitors." :after #("pair-ready") :reveal #(#(sample hamid.id)) :pattern "show the comparison on ?thing")
    (Beat "card-ready" "prepare-card" nell.id
      "You choose Nell's card. She copies the two observations on separate lines and draws a small outline of the corner. Jo checks that the arrow on the drawing points to the pale patch, not to a supposed cause. Hamid takes the old tile and rubbing back in his care. Nell holds the card up from a step away and makes the last two words larger."
      "Nell made a card showing the two observations without inventing a cause." :after #("wording") :group "sharing" :reveal #(#(tile hamid.id) #(rubbing jo.id) #(sample hamid.id)) :pattern "prepare the card with ?thing")
    (Beat "send-card" "read-card" card
      "Nell reads the card to Jo: ‘An earlier rubbing shows a line. The same corner of the tile has a pale patch now. We do not know when the line changed.’ Jo asks her to add that a separate sample kept its line after a damp wipe. She does. ‘At the florist people can ask me about it,’ she says, tucking the card into her hand. Hamid thanks her for leaving the question open."
      "Nell takes the card with the observations and the separate test clearly distinguished." :after #("card-ready") :reveal #(#(card nell.id)) :pattern "read ?thing"))
  :rooms [street.id porch.id] :cast {hamid.id street.id jo.id street.id nell.id street.id}
  :props {tray None tile None rubbing None card None sample None}
  :local {tray (Entity "feature" "the study tray" #("tray") "A tray Hamid brought out for the cool tile.") tile (Entity "item" "the old tile" #("tile") "A cool tile with a pale corner.") rubbing (Entity "item" "the old rubbing" #("rubbing" "paper") "Jo's paper record of the corner.") card (Entity "item" "the observation card" #("card") "A card for the observations.") sample (Entity "item" "the spare sample" #("sample") "A separate piece for a cleaning test.")}
  :fixtures [tray tile rubbing card sample] :open-holders {tray "on"} :aliases {hamid.id #("hamid") jo.id #("jo") nell.id #("nell")}
  :answers {"what happened to the line" evidence-answer "what did the sample show" sample-answer "how will the result be shared" result-answer "where is the tile" (fn [w] (at-item w tile)) "where is the card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"show-pair" #("ask jo about the line" "accept the invitation from hamid" "go to dust porch" "inspect rubbing" "study the corner of tile" "compare the clues on tray" "ask hamid for a safe test" "wipe sample" "ask nell how to share the result" "check the view with jo" "check the words with nell" "prepare the comparison with jo" "show the comparison on tray")
                    "send-card" #("ask jo about the line" "accept the invitation from hamid" "go to dust porch" "inspect rubbing" "study the corner of tile" "compare the clues on tray" "ask hamid for a safe test" "wipe sample" "ask nell how to share the result" "check the view with jo" "check the words with nell" "prepare the card with nell" "read card")})
(setv optional-walkthroughs {"show-pair" #("ask jo about the line" "accept the invitation from hamid" "go to dust porch" "inspect rubbing" "study the corner of tile" "compare the clues on tray" "ask jo how the rubbing was made" "ask hamid how to handle the tile" "ask hamid for a safe test" "wipe sample" "ask hamid about the stock slip" "ask nell why the wording matters" "ask nell how to share the result" "check the view with jo" "check the words with nell" "prepare the comparison with jo" "show the comparison on tray")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
