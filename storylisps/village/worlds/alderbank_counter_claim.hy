"Jules checks who may collect a wheel."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) counter (village.fact "brook-cycle-shed-parts-counter") shed (village.fact "brook-cycle-shed") token (village.fact "brook-cycle-shed-parts-counter-claim-token") street (village.one shed.id "street") jules (village.fact "jules-penn") kit (village.fact "kit-vale") ida (village.fact "ida-vale") wheel "counter-checked-wheel" ticket "counter-paper-ticket" note "counter-wait-note")
(assert (= (counter.one "building") shed.id))
(assert (= (get counter.fields "access") "staff"))
(assert (= (token.one "owner") shed.id))
(assert (= (token.one "kept-at") counter.id))
(assert (token.allowed? "shift" jules.id))
(assert (token.allowed? "lend" jules.id))
(assert (in jules.id (shed.targets "workers")))
(assert (in kit.id (ida.targets "grandchild")))
(setv entry-room street.id anchor-facts #("brook-cycle-shed-parts-counter-claim-token" "brook-cycle-shed-parts-counter" "brook-cycle-shed" "brook-turn" "jules-penn" "kit-vale" "ida-vale"))
(defn outcome [w] (cond (in "release-end" w.story) "Jules checked the matching marks and gave Kit the wheel; the token went back to the Parts Counter." (in "wait-end" w.story) "Jules kept the wheel at the Parts Counter until Kit can bring the paper ticket; Ida has a wait note." True "Jules has not decided whether to release the wheel."))
(defn evidence [w] (if (in "checked-marks" w.story) "The mark on Kit's ticket matches the mark Jules checked on the claim token. It identifies this handoff, not every wheel." "The ticket and token marks have not both been checked."))
(setv story-type
 (connected-story "The Mark on the Token" street.id
  "Jules is outside the staff-only Brook Cycle Shed on Brook Turn. Kit has come with Ida to collect a wheel, but Kit's paper ticket is in Ida's bag. Jules knows a wheel is ready; he also needs to be sure it goes to the person who left it. The shed's claim token stays under his care. Kit can find the ticket and compare its mark, or ask Jules to hold the wheel while they come back with it."
  "Decide whether to check the claim now or leave the wheel with Jules for a later collection."
  {"release-end" #("wheel-collected" "Kit collected the checked wheel.") "wait-end" #("wheel-waits" "The wheel stayed with Jules for a later claim.")}
  #((Beat "heard" "ask-wheel" jules.id
      "Jules says a wheel is ready at the Parts Counter, inside the staff shed. ‘Kit says it is the wheel they left. I don't want to hand it to the wrong person just because the wheel looks familiar.’ He can bring the token out to compare a mark, or keep the wheel safe until the paper ticket is shown. No visitor needs to enter the staff room."
      "Jules needs to check the claim before giving out the wheel." :pattern "ask ?thing about the wheel")
    (Beat "heard-kit" "ask-ticket" kit.id
      "Kit remembers a mark on the paper ticket but does not want Jules to rely on memory. Ida says the ticket may be in her bag, under the other papers, but she needs to leave soon. They can take time to look now, or leave the wheel with Jules and return when the ticket is ready. Kit asks Jules not to let another person collect it in the meantime."
      "Kit can search for the ticket now or return later." :after #("heard") :pattern "ask ?thing about the ticket")
    (Beat "detail-token" "detail-token" jules.id
      "Jules explains that the claim token belongs to the cycle shed and is kept at the Parts Counter. He can shift or lend it, and can bring it outside to check a mark, but it is not a gift for a customer. He will put it back after the comparison. The wheel and the token do different jobs."
      "The group discussed token." :after #("heard-kit") :pattern "ask ?thing about the token")
    (Beat "detail-counter" "detail-counter" jules.id
      "Jules points toward the staff shed. The Parts Counter is inside and is for staff, so Kit and Ida wait with you on Brook Turn. Jules can go inside to bring out the token and, after a proper check, the wheel. No one needs to enter the work area or take a token from it."
      "The group discussed counter." :after #("heard-kit") :pattern "ask ?thing about the counter")
    (Beat "detail-ticket" "detail-ticket" ida.id
      "Ida has several folded papers in her own bag. She thinks the ticket may be between them, but has not checked. She can look while Kit waits, or take the bag home and return with the ticket another time. Jules asks her not to hand him a paper until Kit has seen which one it is."
      "The group discussed ticket." :after #("heard-kit") :pattern "ask ?thing where the ticket might be")
    (Beat "detail-memory" "detail-memory" kit.id
      "Kit remembers a ring and a line, but is not certain which way the line ran. Jules says remembering part of a mark is not the same as showing the ticket. Kit agrees that a check against the actual paper is fair. They would rather wait than have a different wheel given out by mistake."
      "The group discussed memory." :after #("heard-kit") :pattern "ask ?thing what the mark looked like")
    (Beat "detail-wheel" "detail-wheel" kit.id
      "Kit describes the wheel and says it looks like the one they left. Jules explains that another wheel can look much the same from outside. The matching claim marks are the way he agreed to identify this handoff. Kit asks to see the wheel as well once the claim has been checked."
      "The group discussed wheel." :after #("heard-kit") :pattern "ask ?thing about the wheel itself")
    (Beat "detail-trust" "detail-trust" ida.id
      "Ida asks whether the check means Jules does not believe Kit. Jules says he uses the same rule for every claim because he cannot always tell wheels apart by looking. Kit says that protects their wheel too. Ida agrees that a short check is better than asking someone to recover a wheel given to another person."
      "The group discussed trust." :after #("heard-kit") :pattern "ask ?thing why jules checks")
    (Beat "detail-time" "detail-time" ida.id
      "Ida needs to leave soon. She can spend a little time looking through her bag now, or take the papers with her and return later. A search may let Kit take the wheel today, but it costs time here. Waiting saves that search now and leaves the wheel unavailable until they return."
      "The group discussed time." :after #("heard-kit") :pattern "ask ?thing about her time")
    (Beat "detail-bag" "detail-bag" ida.id
      "Ida says she will open and search her own bag. Kit may ask her to look, but neither Jules nor the visitor should go through it without permission. If she finds the ticket she will hand it to Kit, who can unfold it for the check. The other papers stay with Ida."
      "The group discussed bag." :after #("heard-kit") :pattern "ask ?thing about the bag")
    (Beat "detail-marks" "detail-marks" jules.id
      "Jules says the paper and token each have a small mark for this claim. They need to look at both, not describe one from memory and assume the other is the same. A match supports this particular handoff; it does not mean all similar wheels belong to Kit."
      "The group discussed marks." :after #("heard-kit") :pattern "ask ?thing how the marks work")
    (Beat "detail-different-mark" "detail-different-mark" kit.id
      "Kit asks what happens if the paper and token do not match. Jules says he would keep the wheel and look into the claim rather than forcing a match. Ida likes knowing that a check can leave the answer open. A different mark would not by itself tell them who should collect the wheel."
      "The group discussed different-mark." :after #("heard-kit") :pattern "ask ?thing what if the marks differ")
    (Beat "detail-carry" "detail-carry" ida.id
      "Ida can carry the wheel if Kit wants help after the claim is checked. Kit says they would like that, because they have other things to hold. Jules will hand it over only after the match. Ida agrees that offering to carry it is not the same as having collected it already."
      "The group discussed carry." :after #("heard-kit") :pattern "ask ?thing about carrying")
    (Beat "detail-wait" "detail-wait" jules.id
      "Jules can keep the wheel at the Parts Counter until the ticket is brought. He will leave the claim token there too, so he can compare it later. Kit asks whether the wait means the wheel is lost. Jules says no; it means he is keeping it until the claim can be checked."
      "The group discussed wait." :after #("heard-kit") :pattern "ask ?thing about keeping the wheel")
    (Beat "detail-paper" "detail-paper" kit.id
      "Kit says the folded paper is theirs to show, not something for a stranger to take from Ida’s bag. After a match, Kit can hand it to Jules to close the claim. If they choose to wait, the paper remains wherever Ida finds it and no claim is marked complete today."
      "The group discussed paper." :after #("heard-kit") :pattern "ask ?thing about the paper")
    (Beat "detail-note" "detail-note" ida.id
      "Ida wants a note that names the wheel, says where it is, and asks them to bring the ticket. Kit asks that it say the marks have not been checked yet. Jules agrees. The note will record a future task; it will not replace the paper ticket or serve as proof of a match."
      "The group discussed note." :after #("heard-kit") :pattern "ask ?thing what a wait note needs")
    (Beat "detail-decision" "detail-decision" kit.id
      "Kit would like the wheel today, but does not want Ida to be late. Searching gives them a chance to compare marks now; leaving saves the search and means coming back. Ida says she can make time for a short look if Kit chooses it. Jules will accept either plan and keep the wheel until the check."
      "The group discussed decision." :after #("heard-kit") :pattern "ask ?thing which plan they prefer")
    (Beat "detail-return" "detail-return" jules.id
      "Jules says the token will go back to the Parts Counter after any comparison. Even if the marks match and the wheel leaves, the token still belongs to the shed. Kit can keep the paper until the handoff is complete, then give it to Jules so he can close the claim."
      "The group discussed return." :after #("heard-kit") :pattern "ask ?thing about returning the token")
    (Beat "search-choice" "choose-search" kit.id
      "Kit chooses to look now. Ida opens her own bag and finds the folded ticket between two papers. She gives it directly to Kit. Jules brings the shed's claim token outside from the Parts Counter and holds it for comparison; he has permission to shift and lend it, but it belongs to the shed. The wheel stays inside until they check."
      "Ida found the ticket and Jules brought the token for comparison." :after #("heard-kit") :group "method" :reveal #(#(ticket kit.id) #(token.id jules.id)) :pattern "choose to search with ?thing")
    (Beat "checked-marks" "compare-marks" kit.id
      "Kit opens the ticket and points to a small ring with a line through it. Jules turns the token over: it has the same mark. Ida asks whether a familiar wheel alone would have been enough. ‘No,’ says Jules. ‘The marks match this claim.’ Kit reads the mark back, and Jules returns the token to its place inside the Parts Counter."
      "The ticket and claim token carry the same mark." :after #("search-choice") :reveal #(#(token.id counter.id)) :pattern "compare the marks with ?thing")
    (Beat "bring-wheel" "bring-wheel" jules.id
      "Jules brings the checked wheel outside. Kit checks that it is the one they left and thanks him for asking to see the ticket. Ida offers to carry it if Kit wants help; Kit accepts. The paper ticket stays with Kit until the handoff is complete. Jules does not give away the shed's token."
      "Jules brought out the wheel after checking the claim." :after #("checked-marks") :reveal #(#(wheel street.id)) :pattern "ask ?thing to bring the wheel")
    (Beat "release-end" "finish-release" kit.id
      "Kit hands the paper ticket to Jules, who marks the claim complete. Ida takes the wheel with Kit's agreement, and they leave together. Jules keeps the ticket for the finished claim and the token at the Parts Counter. Kit got the wheel today, after the time spent finding and checking the ticket."
      "Ida carried the wheel for Kit; Jules closed the claim." :after #("bring-wheel") :reveal #(#(wheel ida.id) #(ticket jules.id)) :pattern "finish the collection with ?thing")
    (Beat "wait-choice" "choose-wait" kit.id
      "Kit chooses not to search the bag here. Jules agrees to keep the wheel at the Parts Counter until Kit returns with the ticket. ‘I won't give it to someone else on a guess,’ he says. Ida asks for a note saying what remains to be done, so they do not mistake the wheel for something already collected."
      "Kit chose to leave the wheel with Jules for a later claim." :after #("heard-kit") :group "method" :reveal #(#(note street.id) #(wheel counter.id)) :pattern "choose to return later with ?thing")
    (Beat "wait-check" "check-note" ida.id
      "Ida reads the note: ‘Wheel stays at the Parts Counter; bring the paper ticket to Jules.’ Kit asks her to add that the marks have not been checked. Jules agrees. He will keep the token at the counter too. They have kept the handoff from being rushed, but Kit cannot take the wheel today."
      "The note says the wheel waits and the marks remain unchecked." :after #("wait-choice") :pattern "check the wait note with ?thing")
    (Beat "wait-end" "finish-wait" jules.id
      "Jules returns to his work with the wheel and token at the Parts Counter. Ida keeps the wait note and Kit goes home without the wheel. Kit is disappointed, but knows the wheel will not be given away on an unchecked claim. They can return with the ticket; the collection has not happened yet."
      "The wheel waits safely and Ida holds the note." :after #("wait-check") :reveal #(#(note ida.id) #(token.id counter.id)) :pattern "finish the waiting plan with ?thing"))
  :rooms [street.id shed.id counter.id] :cast {jules.id street.id kit.id street.id ida.id street.id}
  :props {token.id counter.id wheel counter.id ticket None note None}
  :local {wheel (Entity "item" "the checked wheel" #("wheel") "A wheel held for a claim at the Parts Counter.") ticket (Entity "item" "Kit's paper claim ticket" #("ticket") "A folded paper ticket with a ring and a line through it.") note (Entity "item" "the wait note" #("wait note" "note") "A note saying the wheel waits for Kit's paper ticket.")}
  :fixtures [token.id wheel ticket note] :aliases {jules.id #("jules") kit.id #("kit") ida.id #("ida")}
  :answers {"what happened to the wheel" outcome "what did the marks show" evidence "where is the claim token" (fn [w] (at-item w token.id)) "where is the wheel" (fn [w] (at-item w wheel)) "where is the wait note" (fn [w] (at-item w note))} :village village))
(setv walkthroughs {"release-end" #("ask jules about the wheel" "ask kit about the ticket" "choose to search with kit" "compare the marks with kit" "ask jules to bring the wheel" "finish the collection with kit") "wait-end" #("ask jules about the wheel" "ask kit about the ticket" "choose to return later with kit" "check the wait note with ida" "finish the waiting plan with jules")})
(setv optional-walkthroughs {"release-end" #("ask jules about the wheel" "ask kit about the ticket" "ask jules about the token" "ask jules about the counter" "ask ida where the ticket might be" "ask kit what the mark looked like" "ask kit about the wheel itself" "ask ida why jules checks" "ask ida about her time" "ask ida about the bag" "ask jules how the marks work" "ask kit what if the marks differ" "ask ida about carrying" "ask jules about keeping the wheel" "ask kit about the paper" "ask ida what a wait note needs" "ask kit which plan they prefer" "ask jules about returning the token" "choose to search with kit" "compare the marks with kit" "ask jules to bring the wheel" "finish the collection with kit")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
