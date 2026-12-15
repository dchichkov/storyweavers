"Two accounts place the same cup at different times."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) mina (village.fact "mina-soto") tom (village.fact "tom-soto") ron (village.fact "ron-ford") cup (village.fact "mina-soto-measuring-cup") home (village.one mina.id "home") street (village.one home.id "street") table "witness-street-table" tray "witness-cup-tray" bench "witness-cup-bench" first "witness-earlier-card" later "witness-later-card" report "witness-cup-report" early-place "witness-first-place" late-place "witness-second-place")
(assert (= (get mina.fields "role") "cook"))
(assert (= (cup.one "owner") mina.id))
(assert (cup.allowed? "lend" mina.id))
(assert (not (cup.allowed? "take" ron.id)))
(assert (in tom.id (mina.targets "housemate")))
(assert (in ron.id (tom.targets "neighbor")))
(setv entry-room street.id anchor-facts #("mina-soto" "mina-soto-measuring-cup" "tom-soto" "ron-ford" "maplefold-21-maple-drive" "maple-drive"))
(defn result [w] (cond (in "history-end" w.story) "Mina kept a report of both seen moves in time order and the cup's checked present place." (in "place-end" w.story) "Mina kept a short report of the cup's checked present place; the two move cards remain separate." True "Mina has not yet chosen what to record about the cup."))
(defn evidence [w] (cond (and (in "heard-ron" w.story) (in "heard-tom" w.story)) "Ron saw Mina move the cup from tray to bench before the break. Tom saw Mina return it from bench to tray after the break. They described different moments." (in "heard-ron" w.story) "Ron saw the earlier move from tray to bench; Tom's later account has not yet been heard." (in "heard-tom" w.story) "Tom saw the later move from bench to tray; Ron's earlier account has not yet been heard." True "Neither witness has yet described a move."))
(setv story-type
 (connected-story "Where Was the Cup" street.id
  "Mina's measuring cup is on a small table on Maple Drive. Ron says he saw it moved from the tray to the bench before a break. Tom says he saw it moved from the bench to the tray after the break. Mina wonders whether those accounts disagree. She asks you to hear both people and check the cup now before writing either a short location note or a longer history."
  "Hear both people who saw it in either order, check the cup, and choose what Mina will record."
  {"history-end" #("two-moves" "Mina kept both moves in order.") "place-end" #("present-place" "Mina kept a short note of the current place.")}
  #((Beat "heard" "ask-cup" mina.id
      "Mina says the measuring cup belongs to her. She can lend it, but neither witness needs to take it for this check. ‘Ron and Tom gave me different places,’ she says. ‘Please ask when each person looked before we say one of them is wrong.’ She points to the tray and bench on the small table."
      "Mina asked the group to check when each witness looked." :reveal #(#(table street.id) #(tray table) #(bench table) #(cup.id tray)) :pattern "ask ?thing about the cup")
    (Beat "heard-ron" "ask-ron" ron.id
      "Ron says, ‘Before the break, I saw Mina move her cup from the tray to the bench.’ He writes that one observation on a separate card. He did not stay to see what happened after the break. Mina asks him not to turn an earlier observation into a claim about where the cup must be now."
      "Ron saw the cup move from tray to bench before the break." :after #("heard") :reveal #(#(first table)) :pattern "ask ?thing what he saw")
    (Beat "heard-tom" "ask-tom" tom.id
      "Tom says, ‘After the break, I saw Mina move her cup from the bench back to the tray.’ He writes that later observation on a separate card. He did not see the first move. Ron says the two accounts can both be true if they describe different times; Mina asks to check the actual cup now as well."
      "Tom saw the cup move from bench to tray after the break." :after #("heard") :reveal #(#(later table)) :pattern "ask ?thing about the later move")
    (Beat "sort" "sort-cards" mina.id
      "Mina places Ron's ‘before the break’ card first and Tom's ‘after the break’ card second. The first ends at the bench; the second starts there and ends at the tray. Ron says he was not saying Tom was wrong; he had stopped watching earlier. Mina says the cards explain two observations, not everything that may have happened between them."
      "The two cards describe different moments in an order that fits both accounts." :after #("heard-ron" "heard-tom") :reveal #(#(first early-place) #(later late-place)) :pattern "sort the witness cards with ?thing")
    (Beat "checked-now" "check-now" mina.id
      "Mina looks at her measuring cup now. It is on the tray. Tom says that agrees with the end of his observed move, but they still needed to look rather than assume it had not moved again. Ron agrees. Mina keeps her cup; a written report can now distinguish the observed moves from the current check."
      "The current check found Mina's cup on the tray." :after #("sort") :pattern "check the cup now with ?thing")
    (Beat "detail-cup" "detail-cup" mina.id
      "Mina says the measuring cup belongs to her and she brought it to the table. She may lend it, but neither Ron nor Tom needs to take it for the check. She wants to know where it is now and why the two people named different places. They can point without moving her cup."
      "The group discussed cup." :after #("checked-now") :pattern "ask ?thing about her cup")
    (Beat "detail-first" "detail-first" ron.id
      "Ron says he saw Mina move the cup from the tray to the bench before the break. He left before the later part. He can say what he saw, but not where the cup went after he stopped looking. Mina asks him to put that time on his separate card."
      "The group discussed first." :after #("checked-now") :pattern "ask ?thing about before the break")
    (Beat "detail-later" "detail-later" tom.id
      "Tom says he saw Mina move the cup from the bench to the tray after the break. He did not see the earlier move and does not claim it did not happen. Ron can read his own card beside Tom’s. The two reports describe what each person saw, not the whole day."
      "The group discussed later." :after #("checked-now") :pattern "ask ?thing about after the break")
    (Beat "detail-both" "detail-both" mina.id
      "Mina points to the times. A cup can be on the bench at one moment and on the tray later if it moved. Ron’s earlier observation and Tom’s later observation can both be true. They still need to check the current place rather than assume no further move occurred."
      "The group discussed both." :after #("checked-now") :pattern "ask ?thing whether both can be right")
    (Beat "detail-gap" "detail-gap" ron.id
      "Ron does not know everything that happened between his observation and Tom’s. Tom agrees he did not watch the entire break. Their cards can name the two moves each saw without filling the time between with a story. Mina says an honest gap is better than an invented one."
      "The group discussed gap." :after #("checked-now") :pattern "ask ?thing about the time between")
    (Beat "detail-tray" "detail-tray" tom.id
      "Tom points to the tray where he saw Mina return the cup after the break. He asks the group to look again before writing its current place. A later person might have moved it since then. Mina agrees and keeps the difference between “Tom saw” and “we checked now.”"
      "The group discussed tray." :after #("checked-now") :pattern "ask ?thing about the tray")
    (Beat "detail-bench" "detail-bench" ron.id
      "Ron points to the small bench where he saw the cup before the break. He is not claiming it stayed there afterward. Mina says his card should keep the word “before” beside the move. Tom can then explain the later move without treating Ron’s account as not true."
      "The group discussed bench." :after #("checked-now") :pattern "ask ?thing about the bench")
    (Beat "detail-order" "detail-order" mina.id
      "Mina puts “before the break” ahead of “after the break.” She checks that the first move ends at the bench and the second begins there. This makes the two accounts fit, but does not prove there were no other movements in the gap. She asks both people to check their own lines."
      "The group discussed order." :after #("checked-now") :pattern "ask ?thing how to order the cards")
    (Beat "detail-history" "detail-history" mina.id
      "Mina can write both observed moves and the current check on a longer report. That lets a later reader see why Ron and Tom named different places. It takes more time to write and read than a short location note. Each person should check the line with their name."
      "The group discussed history." :after #("checked-now") :pattern "ask ?thing about the full history")
    (Beat "detail-short" "detail-short" mina.id
      "Mina can write only where the cup is when the group checks it now. That note is quick to use but does not tell the earlier moves. She can keep the separate cards if someone later needs them. Ron asks her not to call the short note the whole history."
      "The group discussed short." :after #("checked-now") :pattern "ask ?thing about the short note")
    (Beat "detail-knowledge" "detail-knowledge" tom.id
      "Tom can confirm the later move because he saw it. He cannot confirm the earlier move from his own view. Ron can speak for the earlier one. Mina says letting each person check their own line is clearer than asking either one to stand for both."
      "The group discussed what Tom knows." :after #("checked-now") :pattern "ask ?thing about what he knows")
    (Beat "detail-ownership" "detail-ownership" mina.id
      "Mina keeps her measuring cup after the check. Neither card gives someone else permission to take it. The cup can remain on the tray while she writes. Ron offers to point to it for the current check, and Mina agrees without lending it away."
      "The group discussed ownership." :after #("checked-now") :pattern "ask ?thing about the cup after the check")
    (Beat "detail-choice" "detail-choice" ron.id
      "Ron says the long report preserves both observations and takes longer to read. The short note gives a current place quickly, while the history remains on separate cards. Mina can choose which report she needs, as long as neither claims more than the people saw."
      "The group discussed choice." :after #("checked-now") :pattern "ask ?thing what each report leaves out")
    (Beat "history-choice" "choose-history" mina.id
      "Mina chooses a longer history. She writes the earlier move to the bench, the later move back to the tray, and the present check on a separate report. Ron reads his line and Tom reads his. The report takes more time, but a later reader can see why the two accounts named different places."
      "Mina recorded both timed observations and the present check." :after #("checked-now") :group "report" :reveal #(#(report table)) :pattern "choose the full history with ?thing")
    (Beat "history-check" "check-history" ron.id
      "Ron checks that his line says before the break and does not claim he saw the later return. Tom checks that his line says after the break and does not claim he saw the first move. Mina adds ‘cup on tray when checked now.’ They have not filled the gap between the two observations with guesses."
      "Each witness checked only the account they could support." :after #("history-choice") :pattern "check the full history with ?thing")
    (Beat "history-end" "finish-history" mina.id
      "Mina keeps the longer report with the two witness cards. Ron and Tom are glad their different observations were sorted by time instead of treated as one person being wrong. The cup is on the tray at the current check. The report takes longer to read but preserves both moves."
      "The longer report preserves two observations and the current check." :after #("history-check") :reveal #(#(report mina.id) #(first mina.id) #(later mina.id)) :pattern "finish the full history with ?thing")
    (Beat "place-choice" "choose-place" mina.id
      "Mina chooses a short location note: ‘Cup on the tray when checked now.’ She keeps the two witness cards separately in case someone asks how it got there. The short note is quick to read but does not tell the story of the two moves. Ron and Tom agree it should not be mistaken for a complete history."
      "Mina chose a short note of the checked current place." :after #("checked-now") :group "report" :reveal #(#(report table)) :pattern "choose the short location note with ?thing")
    (Beat "place-check" "check-place" ron.id
      "Ron reads the short note and points to the cup on the tray. Tom asks whether the note says who moved it earlier. ‘No,’ Mina says, and shows him the separate witness cards. They add no guessed movement to the short note; it records the present check only."
      "The short note matches the current check, not the whole history." :after #("place-choice") :pattern "check the short location note with ?thing")
    (Beat "place-end" "finish-place" mina.id
      "Mina keeps the short note where she can find it and leaves the witness cards separate. The cup was on the tray at their check. Anyone needing the earlier story must ask for the two cards; the brief note is useful but deliberately limited. Mina keeps her own cup."
      "The short note records the current place, with witness cards separate." :after #("place-check") :reveal #(#(report mina.id)) :pattern "finish the short location note with ?thing"))
  :rooms [street.id] :cast {mina.id street.id tom.id street.id ron.id street.id}
  :props {cup.id tray table None tray None bench None first None later None report None early-place table late-place table}
  :local {early-place (Entity "feature" "the first place on the table" #("first place") "The place for the earlier card in the sorted order.") late-place (Entity "feature" "the second place on the table" #("second place") "The place for the later card in the sorted order.") table (Entity "feature" "the small cup table" #("table") "A small table with a tray and a bench beside it.") tray (Entity "feature" "the cup tray" #("tray") "The tray where the cup was found at the current check.") bench (Entity "feature" "the small cup bench" #("bench") "A small bench beside the table where the cup was seen earlier.") first (Entity "item" "Ron's earlier witness card" #("earlier card") "Ron saw the move from tray to bench before the break.") later (Entity "item" "Tom's later witness card" #("later card") "Tom saw the move from bench to tray after the break.") report (Entity "item" "Mina's cup report" #("cup report" "report" "note") "A separate report about the cup and the group's checks.")}
  :fixtures [cup.id table tray bench first later report early-place late-place] :open-holders {table "on" early-place "on" late-place "on"} :aliases {mina.id #("mina") tom.id #("tom") ron.id #("ron")}
  :answers {"what did the people who saw it see" evidence "what did mina record" result "where is the measuring cup" (fn [w] (at-item w cup.id)) "where is the earlier card" (fn [w] (at-item w first)) "where is the later card" (fn [w] (at-item w later))} :village village))
(defclass WitnessReport [story-type]
 (defn description [self item]
  (if (= item report)
   (cond (in "history-choice" self.story) "The report names the two seen moves in time order and the cup's checked present place." (in "place-choice" self.story) "The report says only that the cup was on the tray when checked now." True (.description (super) item))
   (.description (super) item))))
(setv story-type WitnessReport)
(setv walkthroughs {"history-end" #("ask mina about the cup" "ask ron what he saw" "ask tom about the later move" "sort the witness cards with mina" "check the cup now with mina" "choose the full history with mina" "check the full history with ron" "finish the full history with mina") "place-end" #("ask mina about the cup" "ask tom about the later move" "ask ron what he saw" "sort the witness cards with mina" "check the cup now with mina" "choose the short location note with mina" "check the short location note with ron" "finish the short location note with mina")})
(setv optional-walkthroughs {"history-end" #("ask mina about the cup" "ask tom about the later move" "ask ron what he saw" "sort the witness cards with mina" "check the cup now with mina" "ask mina about her cup" "ask ron about before the break" "ask tom about after the break" "ask mina whether both can be right" "ask ron about the time between" "ask tom about the tray" "ask ron about the bench" "ask mina how to order the cards" "ask mina about the full history" "ask mina about the short note" "ask tom about what he knows" "ask mina about the cup after the check" "ask ron what each report leaves out" "choose the full history with mina" "check the full history with ron" "finish the full history with mina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
