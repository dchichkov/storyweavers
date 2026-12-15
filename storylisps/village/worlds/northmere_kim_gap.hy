"Kim checks a gap for a paper card holder."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) kim (village.fact "kim-ross") caliper (village.fact "kim-ross-caliper")
      aled (village.fact "aled-pond") gita (village.fact "gita-sen") home (village.one kim.id "home")
      street (village.one home.id "street") table "kim-gap-table" holder "kim-gap-holder" card "kim-gap-card"
      strip "kim-gap-strip" mark "kim-gap-mark" guide-mark "kim-spacer-mark" slot "kim-gap-slot")
(assert (= (get kim.fields "role") "turner"))
(assert (= (caliper.one "owner") kim.id))
(assert (caliper.allowed? "lend" kim.id))
(assert (caliper.allowed? "shift" kim.id))
(assert (in aled.id (kim.targets "neighbor")))
(assert (in gita.id (kim.targets "neighbor")))
(setv entry-room street.id anchor-facts #("kim-ross" "kim-ross-caliper" "aled-pond" "gita-sen" "northmere-29-northmere-lane" "northmere-lane"))
(defn outcome [w]
 (cond (in "close-finished" w.story) "Kim set the holder with a close gap for one card. The test card stands, but a folded card needs another check."
       (in "wide-finished" w.story) "Kim set a wider gap for a folded card. A single card needs the paper strip beside it to stay upright."
       True "The holder has not yet been set for either card."))
(defn gap-answer [w]
 (cond (in "used-mina-spacer" w.story) "Aled used Mina's small spacer at the gap and marked its width on the check card. It is a guide for this opening, not a number."
       (in "test-gap" w.story) "Kim used the paper strip to check the gap and Aled marked its edge on the check card."
       True "The starting gap has not yet been checked."))
(setv story-type
 (connected-story "The Gap for a Card" street.id
  "Kim has a small holder with two pieces and a gap between them. Aled wants one card to stand; Gita wants to try a folded card as well. Kim says the gap can be set close or wide, but one setting may not hold both in the same way. They will check the starting gap before choosing."
  "Check the gap, try the two cards, and set the holder for the use the group chooses."
  {"close-finished" #("close-gap" "A single card stands in the close gap.") "wide-finished" #("wide-gap" "A folded card fits the wider gap.")}
  #((Beat "heard" "ask-holder" kim.id
      "Kim points to the two pieces of the holder. ‘The card goes between these. Before we move either piece, let's check the gap we have.’ Aled holds one card; Gita has a folded card. Kim says the caliper is theirs and stays in their hand today. A paper strip can check the starting gap without taking it."
      "Kim wants to check the starting gap before moving the holder." :pattern "ask ?thing about the holder")
    (Beat "test-gap" "test-gap" aled.id
      "Aled slides a paper strip into the opening. It passes without forcing either side. Kim holds the pieces still while Aled marks the strip's edge on the check card. ‘That shows the gap we tried, not a number for every holder,’ Kim says. Gita keeps her folded card clear until the group has a starting mark."
      "Aled checked the starting gap with a paper strip and marked the card." :after #("heard") :reveal #(#(mark card)) :pattern "test the gap with ?thing")
    (Beat "ask-caliper-detail" "ask-caliper-detail" kim.id
      "Kim says the caliper is theirs and stays in their hand. They can lend it, but the group does not need it for today’s first gap check. Aled can use the paper strip, and a separate piece that fits can also give the group something to compare. Neither check needs a number to be useful."
      "Kim keeps their own caliper during this test." :after #("test-gap") :pattern "ask ?thing about the caliper")
    (Beat "ask-strip-detail" "ask-strip-detail" aled.id
      "Aled slides the strip into the gap without forcing it. He can mark where its edge meets the holder and use that mark to compare a later setting. Kim says the strip shows this opening, not a promise that every point along it is the same. Aled leaves the strip on the table."
      "The strip checks this part of the opening without a number." :after #("test-gap") :pattern "ask ?thing about the paper strip")
    (Beat "ask-flat-detail" "ask-flat-detail" aled.id
      "Aled wants a single card to stand where people can read it. He does not want the pieces pressed so hard that he cannot remove the card. Kim says a close gap can still leave room to lift it. Aled will try both placing and removing the card before calling the setting good."
      "Aled wants a single card held without being trapped." :after #("test-gap") :pattern "ask ?thing about the flat card")
    (Beat "ask-folded-detail" "ask-folded-detail" gita.id
      "Gita holds her folded card at the edge and shows the extra thickness of the fold. She wants to put it in and take it out without catching the paper. Aled sees why the same close gap might not work. Gita agrees not to force it while the group is still choosing."
      "Gita wants the folded card to fit without catching." :after #("test-gap") :pattern "ask ?thing about the folded card")
    (Beat "ask-wide-detail" "ask-wide-detail" kim.id
      "Kim opens the two pieces a little on a spare model. A single sheet leans in the wide space, while a folded sheet fits without being pressed. Aled puts a strip beside the single sheet and it stands. The strip is an extra piece the group must keep track of, not part of the holder."
      "A wider gap can use a separate strip to support one card." :after #("test-gap") :pattern "ask ?thing about a wide gap")
    (Beat "ask-close-detail" "ask-close-detail" kim.id
      "Kim shows a close setting on the spare model. One card can stand, but a folded card needs a fresh check before anyone pushes it in. Gita asks whether close means the pieces should squeeze the paper. “No,” Kim says. “It should be held and still come out.”"
      "The close setting should hold a single card without squeezing it." :after #("test-gap") :pattern "ask ?thing about a close gap")
    (Beat "ask-mark-detail" "ask-mark-detail" aled.id
      "Aled points to the mark made for the starting gap. Kim says it lets them see that the chosen setting changed; it does not say which final card is better. Gita asks to keep the mark visible while Kim moves the piece. Aled leaves the card where both can see it."
      "The starting mark records a comparison point, not a final choice." :after #("test-gap") :pattern "ask ?thing about the first mark")
    (Beat "ask-choice-detail" "ask-choice-detail" gita.id
      "Gita wants to try her folded card; Aled wants the single card to stand. Kim says the group can choose which use comes first, then change the holder later with a new check. Gita agrees not to call Aled’s card wrong if it needs a strip at the wide setting."
      "Aled and Gita can choose a first use without promising one setting fits all." :after #("test-gap") :pattern "ask ?thing who chooses")
    (Beat "ask-table-detail" "ask-table-detail" kim.id
      "Kim clears a place outside on Northmere Lane. The public path stays open, and the two pieces cannot fall from the near edge. Aled moves his bag under the table. Gita can reach her card without leaning over Kim’s tool. No one needs to enter Kim’s home for the check."
      "The outside table leaves the public path clear." :after #("test-gap") :pattern "ask ?thing about the table")
    (Beat "ask-return-detail" "ask-return-detail" aled.id
      "Aled asks whether the group may change the gap later. Kim says yes, after checking which card will use it and where the pieces begin. Gita will not assume that the close setting accepts her fold. The current card can record today’s choice without becoming a rule for every day."
      "A later setting will need its own card check." :after #("test-gap") :pattern "ask ?thing about a later change")
    (Beat "ask-force-detail" "ask-force-detail" gita.id
      "Gita shows where a folded edge could catch if pushed into a gap that is too small. Kim asks her to stop when she feels it catch. They can make the opening wider or leave that card for later. Aled agrees that a mark is less useful if the test tears the paper."
      "The group will stop rather than force a card into the gap." :after #("test-gap") :pattern "ask ?thing about forcing paper")
    (Beat "ask-spacer-detail" "ask-spacer-detail" kim.id
      "Kim says a small piece with two flat sides can show whether an opening is wide enough for that piece, if it fits without force. It does not tell them a number or prove the whole edge is even. Aled can use a paper strip here if no piece like that is available."
      "A fitting piece can check a local gap without a number." :after #("test-gap") :pattern "ask ?thing about another piece")
    (Beat "try-cards" "try-cards" gita.id
      "Gita tries the folded card in a loose space beside the holder; Aled tries one flat card. The folded card needs more room, while the flat card tips if the space is too wide. Kim asks them not to force either one into the holder. They agree that the final setting must be checked with the card meant to use it."
      "The folded card needs more room; the flat card needs support in a wide gap." :after #("heard") :pattern "try the two cards with ?thing")
    (Beat "choice" "ask-choice" kim.id
      "Kim can set a close gap for Aled's single card, or a wider one for Gita's folded card. The close gap will need another check before using the folded card. The wide gap leaves a single card loose unless a paper strip supports it. The group chooses which use comes first."
      "The group can set the holder close or wide, each with a limit." :after #("try-cards") :pattern "ask ?thing which gap to set")
    (Beat "close-choice" "choose-close" aled.id
      "Aled chooses the close gap for the single card. Kim moves one piece while Aled holds the card above the opening. Gita keeps the folded card aside rather than forcing it into the narrow setting. The first gap mark stays on the check card so they can compare what changed."
      "Kim set a close gap for Aled's single card." :after #("choice") :group "setting" :reveal #(#(slot holder)) :pattern "choose the close gap with ?thing")
    (Beat "close-test" "test-close" aled.id
      "Aled places the single card between the pieces. It stands without being squeezed. Kim asks him to lift and replace it; he can. Gita does not try to force her folded card into the same gap. She says they will need to check before changing the holder for her card later."
      "The single card stands and can be removed from the close gap." :after #("close-choice") :pattern "test the close gap with ?thing")
    (Beat "close-finished" "finish-close" kim.id
      "Kim leaves the holder at the close setting. Aled's card stands; Gita keeps her folded card for a later check. The paper strip is free, and the first gap mark remains on the card. Kim says the group has done one test today, not promised that the same gap holds every card."
      "The close gap holds one card; the folded card remains untested there." :after #("close-test") :reveal #(#(card holder) #(strip table)) :pattern "finish the close gap with ?thing")
    (Beat "wide-choice" "choose-wide" gita.id
      "Gita chooses the wider gap for her folded card. Kim moves one piece and Gita checks that the card enters without forcing the fold. Aled puts the single card beside the holder. The wider space accepts the folded card but may leave the single card loose."
      "Kim set a wide gap for Gita's folded card." :after #("choice") :group "setting" :reveal #(#(slot table)) :pattern "choose the wide gap with ?thing")
    (Beat "wide-test" "test-wide" gita.id
      "Gita places the folded card in the gap and lifts it out again without catching the fold. Aled puts his single card there; it leans. He places the separate paper strip beside it and the card stands. Kim says the strip belongs with the wide setting if the single card is used, not as a claim that both cards fit alike."
      "The folded card fits; the single card needs the separate strip in the wide gap." :after #("wide-choice") :pattern "test the wide gap with ?thing")
    (Beat "wide-finished" "finish-wide" kim.id
      "Kim leaves the holder at the wide setting with Gita's folded card. Aled keeps the paper strip beside the holder for his single card. The folded card fits without force, while the single card needs that extra support. The starting gap mark stays on the card so the group can see that the setting was changed."
      "The wide gap holds the folded card; the strip is saved for a single card." :after #("wide-test") :reveal #(#(card holder) #(strip aled.id)) :pattern "finish the wide gap with ?thing"))
  :rooms [street.id] :cast {kim.id street.id aled.id street.id gita.id street.id}
  :props {table street.id holder table card table strip table mark None guide-mark None slot None}
  :local {table (Entity "feature" "the gap table" #("table") "A clear table outside Kim's home.") holder (Entity "feature" "the card holder" #("holder") "Two pieces with a gap for a card.") card (Entity "item" "the gap check card" #("card") "A card for the starting gap mark.") strip (Entity "item" "the paper strip" #("strip") "A strip for checking or supporting a card.") guide-mark (Entity "feature" "the spacer gap mark" #("spacer mark") "A mark of the gap checked with Mina’s spacer.") mark (Entity "feature" "the starting gap mark" #("mark") "A mark of one checked edge.") slot (Entity "feature" "the chosen gap" #("gap") "The chosen setting of the holder.")}
  :fixtures [table holder card strip mark guide-mark slot] :open-holders {table "on" holder "in" card "on"} :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita")}
  :answers {"how is the holder set" outcome "how was the starting gap checked" gap-answer "where is the check card" (fn [w] (at-item w card)) "where is the paper strip" (fn [w] (at-item w strip))} :village village))
(defclass KimGap [story-type]
 (setv import-views {#("maplefold-mina-spacer" "mina-small-spacer") (ItemView "borrowed-mina-spacer" (Entity "item" "Mina's small spacer" #("spacer") "A small piece of wood with two flat faces, made by Mina to check a gap."))}
       beats (+ story-type.beats #((Beat "used-mina-spacer" "use-mina-spacer" aled.id
         "You offer Mina's small spacer to Aled. Kim holds the two pieces still while Aled slides the spacer between the edges without forcing it. Its two flat faces fit, so the gap is wide enough for the piece. He marks its edge on the check card and hands the spacer back to you. ‘It shows this gap against the piece,’ Kim says, ‘not a number or a rule for every holder.’"
         "Aled checked the starting gap with Mina's spacer and marked the card." :after #("heard") :carry #("borrowed-mina-spacer") :reveal #(#(guide-mark card) #(card aled.id)) :pattern "show the spacer to ?thing")))
       answers (| story-type.answers {"how did mina's spacer help" (fn [w] (if (in "used-mina-spacer" w.story) "Aled used Mina's spacer at the gap and marked its edge on the card." "Aled has not used Mina's spacer."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "choice") (not (or (in "test-gap" self.story) (in "used-mina-spacer" self.story))))
        "Test the gap with Aled or show him Mina's spacer first.")))
 (defn toward-beat [self id]
  (if (and (= id "choice") (in "heard" self.story) (not (or (in "test-gap" self.story) (in "used-mina-spacer" self.story))))
    (self.toward-beat (if (self.carried? "borrowed-mina-spacer") "used-mina-spacer" "test-gap"))
    (.toward-beat (super) id))))
(setv story-type KimGap)
(setv walkthroughs {"close-finished" #("ask kim about the holder" "test the gap with aled" "try the two cards with gita" "ask kim which gap to set" "choose the close gap with aled" "test the close gap with aled" "finish the close gap with kim")
 "wide-finished" #("ask kim about the holder" "test the gap with aled" "try the two cards with gita" "ask kim which gap to set" "choose the wide gap with gita" "test the wide gap with gita" "finish the wide gap with kim")})
(setv optional-walkthroughs {"close-finished" #("ask kim about the holder" "test the gap with aled" "ask kim about the caliper" "ask aled about the paper strip" "ask aled about the flat card" "ask gita about the folded card" "ask kim about a wide gap" "ask kim about a close gap" "ask aled about the first mark" "ask gita who chooses" "ask kim about the table" "ask aled about a later change" "ask gita about forcing paper" "ask kim about another piece" "try the two cards with gita" "ask kim which gap to set" "choose the close gap with aled" "test the close gap with aled" "finish the close gap with kim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
