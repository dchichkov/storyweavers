"A small, finite supply of water at the garden hut."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) hut (village.fact "haw-garden-hut") tray-place (village.fact "haw-garden-hut-drip-tray")
      scoop (village.fact "haw-garden-hut-drip-tray-sorting-scoop") jemal (village.fact "jemal-kade")
      lou (village.fact "lou-hart") kit (village.fact "kit-hart") street (village.one hut.id "street")
      table "water-work-table" can "water-small-can" pot "water-young-pot" bed "water-seed-bed" card "water-plan-card")
(assert (= (get hut.fields "access") "public"))
(assert (= (get tray-place.fields "access") "public"))
(assert (hut.allowed? "manage" jemal.id))
(assert (= (scoop.one "owner") hut.id))
(assert (scoop.allowed? "lend" jemal.id))
(assert (not (scoop.allowed? "take" kit.id)))
(assert (in lou.id (kit.targets "parent")))
(setv entry-room street.id anchor-facts #("haw-garden-hut" "haw-garden-hut-drip-tray" "haw-garden-hut-drip-tray-sorting-scoop" "jemal-kade" "lou-hart" "kit-hart"))
(defn outcome [w]
 (cond (in "pot-finished" w.story) "The small can was poured into the young pot. The seed bed remains dry; Jemal will water it when the next supply arrives."
       (in "bed-finished" w.story) "The small can was poured along the seed bed. The young pot remains unwatered; Lou will bring it water when the next supply arrives."
       True "The remaining can has not yet been committed to either planting."))
(defn evidence [w]
 (cond (in "pot-tested" w.story) "Before watering, the pot's surface was dry but the soil below held together. The seed bed was dry along its shallow row."
       (in "bed-tested" w.story) "The seed row is dry; the group has not yet checked below the pot's surface."
       True "The group has not yet compared the two plantings."))
(setv story-type
 (connected-story "The Last Small Can" street.id
  "At Haw Garden Hut, Jemal has one small can of water left for two plantings. A young pot stands near the door; a newly sown row waits in a shallow bed. Lou expects to bring more water later, but cannot promise exactly when. Kit wants to water both now. Jemal invites you to look with them before the can is emptied."
  "Compare the soil and the amount of water, then make and carry out a plan with the people responsible."
  {"pot-finished" #("watered-pot" "The pot has its drink, and the dry row has a named follow-up.") "bed-finished" #("watered-bed" "The row has its drink, and the pot has a named follow-up.")}
  #((Beat "heard-need" "ask-need" jemal.id
      "Jemal holds the can level. ‘There is one small can left from this morning. The pot has been out in the sun. I sowed the row today and have not watered it yet.’ Kit asks why they cannot fill the can again. Lou says the next water is due later, but their errand may take longer than expected. Jemal invites everyone to bring the can to the public drip tray and compare what each planting needs."
      "Jemal offered one can and invited the group to inspect both plantings at the hut." :pattern "ask ?thing about the water")
    (Beat "invited" "accept-invitation" jemal.id
      "Jemal carries the can and pot into the hut. Kit carries a small card to mark the plan; Lou follows with the seed bed's shallow tray. ‘The drip tray is open to visitors,’ Jemal says. ‘We'll work there, with room for others at the door.’ He places the can on a low work surface and sets the two plantings where each can be reached without lifting the can over the other."
      "The group brought the plantings and remaining can to the public drip tray." :after #("heard-need") :reveal #(#(jemal.id tray-place.id) #(lou.id tray-place.id) #(kit.id tray-place.id) #(table tray-place.id) #(can table) #(pot table) #(bed table) #(card kit.id)) :pattern "accept the invitation from ?thing")
    (Beat "heard-kit" "ask-kit" kit.id
      "Kit points from the pot to the row. ‘Half for each. Then neither is left out.’ Lou asks him what he thinks half a can will reach. ‘Maybe all of the row, if I pour slowly.’ Jemal asks if Kit would like to test the reach with an empty cup before using the real water. Kit nods. ‘If the cup is empty, I can start again.’"
      "Kit wants to share the water and agrees to test the reach before pouring." :after #("invited") :pattern "ask ?thing what he wants to do")
    (Beat "bed-tested" "check-row" bed
      "Jemal points along the shallow seed row without disturbing it. The surface looks dry from one end to the other. Kit moves an empty cup above the row, tipping it as if he were pouring. He reaches the far end, then sees that the cup would need to cover a long narrow strip. Lou says a quick pour at one end could leave the other end dry. No water has been used."
      "The newly sown row is dry and needs an even pour along its length." :after #("heard-kit") :pattern "check the row in ?thing")
    (Beat "loan-asked" "ask-scoop" jemal.id
      "Jemal shows you the hut's sorting scoop at the drip tray. It belongs to the hut; only he can lend or shift it. ‘We can use it to lift a little soil from the edge of the pot, away from the stem,’ he says. Kit asks before touching it. Jemal lends it for this check and keeps the scoop in his own hand, then promises to put it back on its shelf."
      "Jemal authorized a brief check with the hut's scoop; it remains in his care." :after #("bed-tested") :pattern "ask ?thing to use the scoop")
    (Beat "pot-tested" "check-pot" pot
      "Jemal lifts a little soil from the edge of the pot with the scoop. The top is dry and crumbly; just below, a small piece holds together when he presses it. He puts the soil back and returns the scoop to its place. ‘It is not soaked, but it is not dry all the way through,’ Lou says. Kit feels the loose top and the held piece separately. The can remains full."
      "The pot is dry on top but still damp enough below to hold together." :after #("loan-asked") :pattern "check below the surface of ?thing")
    (Beat "measure" "measure-can" can
      "Lou pours the can into a clean marked cup and back again, taking care not to spill. The supply reaches the second mark. Jemal marks two matching lines on the plan card: one full can, or two half-cans. Kit traces the length of the row. ‘The marks tell us the amount, not how far it will soak,’ he says. ‘Exactly,’ Lou replies."
      "The can holds two marked half-cups; no water was spent in the measure." :after #("pot-tested") :reveal #(#(card table)) :pattern "measure the water in ?thing")
    (Beat "hear-priorities" "ask-lou" lou.id
      "Lou wants the pot to keep growing, because it is intended for a neighbor who cannot visit the hut today. Jemal wants the whole seed row to have an even start; a little at one end would make it hard to tell later which seeds were watered. Kit says he still dislikes leaving anything dry. Lou agrees. ‘We can choose where this water goes and also name who comes back for the other.’"
      "Lou values the pot for a neighbor; Jemal wants an even start for the row." :after #("measure") :pattern "ask ?thing what matters today")
    (Beat "try-split" "test-split" kit.id
      "With the cup still empty, Kit practices stopping at the halfway mark and moving along the row. He reaches only halfway before the imaginary cup is empty. He then traces a small circle over the pot. Jemal points out that this is a rehearsal, not a measurement of how real water will soak. Kit agrees it gives them a reason to choose one complete job instead of assuming two half jobs will be enough."
      "The dry rehearsal showed the difficulty of dividing a small supply evenly." :after #("hear-priorities") :pattern "test the split with ?thing")
    (Beat "ask-scoop-care" "ask-cleaning" jemal.id
      "Kit notices the scoop is back on its shelf. Jemal explains why he used it only at the edge of the pot: the young stem has room to stand undisturbed, and the small sample could go back where it came from. ‘May I clean it?’ Kit asks. Jemal thanks him and says he will do that as the person responsible for the hut's tool. The scoop is not a cup for dividing the water."
      "Jemal retains and cleans the hut's scoop after lending it for the soil check." :after #("pot-tested") :pattern "ask ?thing about the scoop")
    (Beat "ask-neighbor" "ask-neighbor" lou.id
      "Lou says the neighbor chose the plant but could not come to collect it today. ‘I promised to keep it here until they could. I did not promise that we would use the last water on it regardless of everything else.’ Kit asks if the neighbor would mind waiting. Lou says they will tell them which choice was made, so the neighbor can decide when to collect it with the same information."
      "Lou promised to care for the neighbor's plant and to explain the choice." :after #("hear-priorities") :pattern "ask ?thing about the neighbor")
    (Beat "ask-row" "ask-row" jemal.id
      "Jemal shows Kit where the seed row begins and ends. He planted it shallow enough that a hard pour could move the seeds, so a slow line along the row would be better than a splash at one spot. ‘Would you know which seeds had moved?’ Kit asks. ‘Not without digging them up,’ Jemal says. ‘That would disturb them again. We can be careful before we pour.’"
      "Jemal wants a slow pour that does not disturb the shallow seeds." :after #("hear-priorities") :pattern "ask ?thing about the seeds")
    (Beat "ask-delay" "ask-delay" lou.id
      "Lou describes the later errand. They expect another supply, but the person bringing it has other stops and gave no exact time. Kit asks if writing ‘later’ on the card means they can forget until evening. Lou shakes their head. ‘It means we check when I return. If there is still no water, we say so and make another plan.’ Jemal agrees to keep the card where the waiting planting can be seen."
      "Lou will check on the next supply and make another plan if it has not arrived." :after #("hear-priorities") :pattern "ask ?thing about the next water")
    (Beat "check-door" "check-door" table
      "You step back from the table and look toward the hut door. The seed tray is close to the edge where someone carrying a bag might brush it. Jemal moves it farther in, without tipping it, and leaves the door clear. Kit practices the route from can to row with empty hands. He can reach from the clear side instead of leaning across the pot."
      "The work surface is arranged with the door clear and both plantings safe from a passing bag." :after #("try-split") :pattern "check the space around ?thing")
    (Beat "plan" "ask-plan" jemal.id
      "Jemal lays out two plans. The pot could receive the can now; he will return to water the row when Lou brings more. Or the whole row could be watered now; Lou will bring water to the pot. Neither plan guarantees when the next water arrives. Kit asks both adults to say the follow-up aloud so it does not disappear when the can is empty."
      "The group can water either planting and assign a named follow-up for the other." :after #("try-split") :pattern "ask ?thing for the two plans")
    (Beat "pot-plan" "choose-pot" lou.id
      "You choose the young pot. Lou takes responsibility for telling the neighbor what was done. Jemal writes on the card that he will water the seed row when the next supply arrives. Kit asks if they can still water the row today. ‘If the water comes today,’ Jemal says. ‘The card will say when, rather than pretending we know now.’"
      "Lou will tell the neighbor; Jemal will water the row when water arrives." :after #("plan") :group "water" :pattern "choose the pot with ?thing")
    (Beat "pot-finished" "water-pot" pot
      "Kit pours the full can slowly around the pot's edge while Lou steadies it. The dark circle spreads and the can becomes empty. They cannot take the water back for the row. Jemal writes ‘pot watered; row waiting’ on the card and puts it by the dry seed bed. Kit asks him to add his name beside the promised follow-up. Jemal does."
      "The full can went to the pot; the dry row has Jemal's named follow-up." :after #("pot-plan") :reveal #(#(can table) #(card bed)) :pattern "water ?thing")
    (Beat "bed-plan" "choose-row" jemal.id
      "You choose the seed row. Jemal offers to guide the pour from end to end. Lou writes on the card that they will bring the next water to the pot and tell the neighbor that the pot is still waiting. Kit points to the damp soil they found below the surface. ‘That is why we looked before choosing,’ Lou says, ‘though it does not tell us how long it will last.’"
      "Jemal will guide the row's pour; Lou will bring the next water to the pot." :after #("plan") :group "water" :pattern "choose the row with ?thing")
    (Beat "bed-finished" "water-row" bed
      "Kit pours while Jemal guides the spout along the row. The dark line reaches the far end just as the can empties. The water has gone into the bed and cannot be saved for the pot. Lou writes ‘row watered; pot waiting’ on the card, signs their name, and puts it beside the pot. Kit checks that the full length is marked before they put the empty can down."
      "The full can went along the row; the pot has Lou's named follow-up." :after #("bed-plan") :reveal #(#(can table) #(card pot)) :pattern "pour along ?thing"))
  :rooms [street.id hut.id tray-place.id] :cast {jemal.id street.id lou.id street.id kit.id street.id}
  :props {table None can None pot None bed None card None}
  :local {table (Entity "feature" "the low work table" #("table") "A low surface with room for both plantings.") can (Entity "item" "the small can" #("can") "One can of water, filled to the second mark.") pot (Entity "item" "the young pot" #("pot") "A young plant in a pot with a dry surface.") bed (Entity "item" "the seed bed" #("bed" "row") "A shallow tray with a newly sown row.") card (Entity "item" "the water plan card" #("card") "A card for a named follow-up.")}
  :fixtures [table can pot bed card] :open-holders {table "on" pot "in" bed "in"} :aliases {jemal.id #("jemal") lou.id #("lou") kit.id #("kit")}
  :answers {"where did the water go" outcome "what did the soil show" evidence "where is the plan card" (fn [w] (at-item w card)) "where is the can" (fn [w] (at-item w can))} :village village))
(setv walkthroughs {"pot-finished" #("ask jemal about the water" "accept the invitation from jemal" "go to haw garden hut" "go to drip tray" "ask kit what he wants to do" "check the row in bed" "ask jemal to use the scoop" "check below the surface of pot" "measure the water in can" "ask lou what matters today" "test the split with kit" "ask jemal for the two plans" "choose the pot with lou" "water pot")
 "bed-finished" #("ask jemal about the water" "accept the invitation from jemal" "go to haw garden hut" "go to drip tray" "ask kit what he wants to do" "check the row in bed" "ask jemal to use the scoop" "check below the surface of pot" "measure the water in can" "ask lou what matters today" "test the split with kit" "ask jemal for the two plans" "choose the row with jemal" "pour along bed")})
(setv optional-walkthroughs {"bed-finished" #("ask jemal about the water" "accept the invitation from jemal" "go to haw garden hut" "go to drip tray" "ask kit what he wants to do" "check the row in bed" "ask jemal to use the scoop" "check below the surface of pot" "ask jemal about the scoop" "measure the water in can" "ask lou what matters today" "ask lou about the neighbor" "ask jemal about the seeds" "ask lou about the next water" "test the split with kit" "check the space around table" "ask jemal for the two plans" "choose the row with jemal" "pour along bed")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
