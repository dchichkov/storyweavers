"Ava arranges a fair pickup while the kiosk stays open."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) ava (v.fact "ava-watt") joan (v.fact "joan-fox") beth (v.fact "beth-knox")
 kiosk (v.fact "school-brae-kiosk") lane (v.one kiosk.id "street")
 hatch (v.fact "school-brae-kiosk-hatch-counter") token (v.fact "school-brae-kiosk-hatch-counter-claim-token")
 tin (v.fact "school-brae-kiosk-tin-box") tin-marker (v.fact "school-brae-kiosk-tin-box-location-marker")
 overhang (v.fact "school-brae-kiosk-overhang") over-marker (v.fact "school-brae-kiosk-overhang-location-marker")
 holder (v.fact "school-brae-kiosk-kit-price-holder") strap (v.fact "ava-watt-parcel-strap") home (v.one ava.id "home")
 parcel "ava-pickup-parcel" note "ava-pickup-note" chair "ava-pickup-chair" board "ava-pickup-board" cue "ava-pickup-cue")
(assert (= (kiosk.one "stewards") ava.id)) (assert (kiosk.allowed? "manage" ava.id))
(assert (= (get kiosk.fields "access") "public"))
(assert (in joan.id (ava.targets "neighbor"))) (assert (in beth.id (ava.targets "neighbor")))
(assert (= (strap.one "owner") ava.id)) (assert (strap.allowed? "shift" ava.id))
(assert (not (strap.allowed? "take" beth.id))) (assert (= (v.initial-placement strap.id) #(home.id "hook")))
(for [item [token tin-marker over-marker holder]] (assert (= (item.one "owner") kiosk.id))
 (assert (item.allowed? "shift" ava.id)) (assert (not (item.allowed? "take" joan.id))))

(defn plan-answer [w]
 (cond (in "named-handoff" w.story) "Ava gives Joan's parcel to Beth only after Joan agrees; Beth returns the claim token to Ava."
       (in "seat-and-call" w.story) "Joan waits at the side seat, and Ava calls her when the hatch is free."
       (in "later-pickup" w.story) "Ava keeps the parcel at the kiosk for Joan's agreed later pickup."
       True "Ava has not yet chosen the pickup arrangement."))
(defn choice-answer [w]
 (cond (in "choose-wait" w.story) "Joan chose to stay nearby and be called when the hatch is ready."
       (in "choose-delegate" w.story) "Joan chose to ask Beth whether she can collect the parcel for her."
       True "Joan has not yet chosen whether to wait or ask Beth for help."))
(defn token-answer [w]
 (if (in "test-claim" w.story) "The kiosk claim token identifies a pickup; Ava keeps it at the hatch until the named pickup is complete." "Ava has not yet tested the claim token."))
(setv story-type
 (connected-story "A Turn Ava Can See" lane.id
  (+ "Joan is waiting at " (get kiosk.fields "address") " for a small parcel. She would like to sit, but she does not want Ava to miss her turn while Ava serves the hatch. Beth is nearby and offers to collect it for her. ‘That could help,’ Joan says, ‘but I want to know when it changes hands.’ Ava keeps the kiosk's claim token at the counter and asks Joan to choose whether to wait or ask Beth to help.")
  "Help Ava and Joan choose a clear pickup, keeping the public hatch and waiting path open."
  {"named-handoff" #("a-named-pickup" "Beth says Joan's name and presents the agreed note. Ava hands her the parcel and takes back the claim token. Beth carries it to Joan, who checks the name before thanking them both.")
   "seat-and-call" #("a-seat-with-a-call" "Joan hears Ava call her name from the side seat and comes to the hatch when there is room. Ava checks the token with her before handing over the parcel; no one had to stand in the doorway to keep a turn.")
   "later-pickup" #("a-time-to-come-back" "Joan keeps the note with the agreed time. Ava puts the parcel back in its marked place and leaves the hatch clear for the next visitor. Both know the parcel has not yet been collected.")}
  #((Beat "ask-ava" "ask-about-pickup" ava.id
     "‘The parcel is ready, but I cannot watch the whole path while I serve someone,’ Ava says. Joan asks whether sitting down means she will lose her place. ‘No,’ Ava answers. ‘I need a way to know where to call you, or a named person you've asked to collect it.’ Beth offers to help, then waits for Joan to decide. Ava says the public hatch must stay clear whichever plan they choose."
     "Ava offers a visible waiting place or a named helper while keeping the hatch open." :pattern "ask ?thing about the pickup")
    (Beat "ask-joan" "ask-about-waiting" joan.id
     "‘I can walk to the hatch when it's my turn,’ Joan says. ‘I just don't want to stand there while Ava serves someone else.’ Beth says she can carry the parcel if Joan wants, but does not reach for the claim token. Joan thanks her and asks what each arrangement would require. Ava explains that a helper needs Joan's clear agreement and a direct handoff; waiting needs a place Ava can see."
     "Joan can reach the hatch when called or explicitly ask Beth to collect." :after #("ask-ava") :pattern "ask ?thing about waiting")
    (Beat "check-hatch" "check-hatch-route" token.id
     (+ "The " (token.attribute "hue" "spring-morning") " claim token belongs to the kiosk and rests at Hatch Counter. Ava may shift it; Joan cannot take it to keep. You approach as if collecting an order while Beth stands to the side. The counter is reachable. When Beth stands in the doorway, you must stop. She moves aside and Ava keeps the token on its shelf until the pickup is agreed.")
     "The claim token stays at the hatch and the public route must remain clear." :after #("ask-joan") :pattern "check the hatch route by ?thing")
    (Beat "choose-wait" "choose-to-wait" joan.id
     "Joan chooses to stay nearby and be called. ‘I would like to collect it myself if I can sit until you are ready,’ she tells Ava. Beth says she will stay nearby but will not take the parcel on Joan's behalf. Ava agrees to choose a place she can see from the hatch. The named-helper plan is set aside for this pickup."
     "Joan chooses to wait for Ava's call and collect the parcel herself." :after #("check-hatch") :group "first-choice" :pattern "choose to wait with ?thing")
    (Beat "choose-delegate" "ask-beth-to-collect" joan.id
     "Joan asks Beth to collect the parcel and bring it directly to her. Beth says yes and asks Ava what she needs to hear at the hatch. ‘Joan's name and your own, and the note Joan has agreed to,’ Ava says. Joan repeats that Beth may collect this parcel, not another parcel without asking again. Ava sets aside the waiting-at-the-hatch plan for this pickup."
     "Joan explicitly asks Beth to collect this parcel only; Beth accepts." :after #("check-hatch") :group "first-choice" :pattern "ask beth to collect with ?thing")
    (Beat "check-overhang" "check-overhang" over-marker.id
     (+ "The " (over-marker.attribute "hue" "spring-morning") " overhang marker identifies a place beside the kiosk. It stays on its shelf. Ava sets a separate chair at the side where she can see it from the hatch. Joan sits and raises a hand; Ava sees her without leaving the counter. A person can pass between the chair and the door without turning sideways. Joan asks Ava to call her name, not just point, when the parcel is ready.")
     "A side seat is visible from the hatch and leaves room for people to pass." :after #("choose-wait") :reveal #(#(chair overhang.id)) :pattern "check the overhang by ?thing")
    (Beat "test-call" "practice-the-call" ava.id
     "Ava serves Beth as a practice customer while Joan sits at the side. When Beth steps away, Ava calls ‘Joan, the hatch is free.’ Joan answers and approaches. Ava waits until Joan reaches her before moving the parcel. They reverse the practice: if Joan cannot hear, she can raise a hand and Ava will repeat the call. Nobody has to leave an object unattended to hold the place."
     "Ava and Joan practice a named call and answer before the handoff." :after #("check-overhang") :pattern "practice the call with ?thing")
    (Beat "check-tin" "check-waiting-place" tin-marker.id
     "At Tin Box, the kiosk's location marker remains on its shelf. Ava asks you to stand there as if waiting with a bag. Joan can still reach the hatch from the side seat when you step forward in turn. Beth notices that a chair in the middle would block both of you, so Ava leaves it by the overhang instead. The named waiting place is visible without taking over the route."
     "The tin-box area remains available while Joan's chair stays at the side." :after #("check-hatch") :pattern "check the waiting place by ?thing")
    (Beat "check-price" "ask-about-price-holder" ava.id
     (+ "The " (holder.attribute "hue" "spring-morning") " price holder hangs on the kiosk hook. It belongs to the kiosk and its card needs to stay readable. Beth suggests putting Joan's name there. Ava shakes her head: ‘That would cover prices and tell everyone about a personal pickup.’ Joan prefers a separate note she can give to Beth. Ava leaves the price holder untouched and offers a blank scrap for the agreed name.")
     "The kiosk price holder remains for prices; a separate note can name the agreed pickup." :after #("check-hatch") :pattern "ask ?thing about the price holder")
    (Beat "write-authorization" "write-a-pickup-note" joan.id
     "Joan writes her name and Beth's on a separate note, then asks Ava to read it back. Ava reads only the two names and the purpose: Beth may collect this parcel for Joan today. Beth agrees to bring it directly to Joan. The note does not go on the public price holder. Joan hands it to Beth for the specific pickup and keeps the right to change her mind before the parcel leaves."
     "Joan gives Beth a separate, limited note naming the pickup." :after #("choose-delegate") :reveal #(#(note beth.id)) :pattern "write a pickup note with ?thing")
    (Beat "test-claim" "test-the-claim" ava.id
     "Beth practices approaching the hatch with Joan's note. Ava asks Beth to name both herself and Joan, then points to the kiosk's claim token. ‘I keep this at the hatch until I have made the handoff,’ she says. Joan checks that the parcel has her name on its separate label. Ava does not hand it over yet. The practice ends with the token back at its shelf and the parcel still with Ava."
     "A named note and claim check come before a handoff; the kiosk token remains with Ava." :after #("write-authorization") :reveal #(#(parcel hatch.id)) :pattern "test the claim with ?thing")
    (Beat "check-strap" "ask-about-strap" ava.id
     (+ "Ava's " (strap.attribute "hue" "spring-morning") " parcel strap came from its hook at her home and belongs to her. Beth asks if it must go with the parcel. Ava says the parcel is small enough to carry without it and keeps the strap in her bag. ‘The strap isn't the proof of who should receive this,’ Joan says. Ava agrees: the names and the direct handoff matter, not borrowing her personal equipment.")
     "Ava keeps her own strap; the agreed names, not a borrowed tool, identify the pickup." :after #("check-hatch") :pattern "ask ?thing about the strap")
    (Beat "check-time" "agree-on-later-time" joan.id
     "Joan asks whether she can return after another errand if the wait is longer than expected. Ava checks her closing time and offers a specific later time while the kiosk will still be open. Joan repeats it and writes it on her own card. Beth says she will not collect the parcel in the meantime unless Joan asks. Ava puts the parcel in its marked waiting place, rather than treating a future pickup as completed."
     "Joan and Ava agree a later pickup time while the parcel remains at the kiosk." :after #("choose-wait") :reveal #(#(note joan.id) #(parcel hatch.id)) :pattern "agree on a later time with ?thing")
    (Beat "discuss-result" "discuss-the-pickup" ava.id
     "Ava checks the plan with Joan. If Joan chose to wait, the seat-and-call practice lets her collect now, or the two can agree a later pickup. If Joan asked Beth, the named note and claim check lead to a direct handoff. Joan says she likes knowing where the parcel is at every stage. Ava adds, ‘And the next person can still reach the hatch while we work it out.’"
     "The first choice determines a self-collected pickup, a later pickup, or an agreed helper handoff." :after #("check-hatch") :pattern "discuss the pickup with ?thing")
    (Beat "named-handoff" "hand-parcel-to-beth" ava.id
     "Beth gives Ava the separate note and says both names. Ava checks the parcel label with Joan, then hands the parcel to Beth. Beth carries it to Joan, who confirms it is hers. Ava returns the claim token to its shelf at Hatch Counter. The parcel changed hands only under Joan's specific agreement; the price holder and Ava's personal strap remain in their places."
     "Ava hands the parcel to Beth under Joan's specific agreement, and Beth brings it to Joan." :after #("discuss-result" "test-claim") :group "pickup-result" :reveal #(#(parcel joan.id) #(token.id hatch.id) #(note beth.id)) :pattern "hand the parcel to beth with ?thing")
    (Beat "seat-and-call" "call-joan-for-parcel" ava.id
     "Ava finishes with the customer at the hatch and calls Joan by name. Joan answers from the side chair and approaches when the route is clear. Ava checks the token and parcel label with her, then gives her the parcel. Joan carries it back to the side before looking inside her bag. The chair never blocked the door, and Beth did not need to take the parcel."
     "Joan waits at the side, answers Ava's call, and collects the parcel herself." :after #("discuss-result" "test-call") :group "pickup-result" :reveal #(#(parcel joan.id) #(token.id hatch.id) #(joan.id hatch.id)) :pattern "call joan for the parcel with ?thing")
    (Beat "later-pickup" "hold-for-later" ava.id
     "Joan takes the separate card with the agreed time and goes to her errand. Ava keeps the parcel at the marked hatch place and leaves the claim token on its shelf. Beth knows she has not been asked to collect it. Ava keeps the public route open for another visitor and will check the label with Joan when she returns. The note records a future pickup, not a handoff that has already happened."
     "Ava keeps the parcel for Joan's agreed later pickup; no helper handoff has occurred." :after #("discuss-result" "check-time") :group "pickup-result" :reveal #(#(parcel hatch.id) #(note joan.id) #(token.id hatch.id)) :pattern "hold the parcel for later with ?thing"))
  :rooms [lane.id home.id kiosk.id hatch.id tin.id overhang.id] :closed [home.id] :cast {ava.id hatch.id joan.id lane.id beth.id lane.id}
  :props {token.id None tin-marker.id None over-marker.id None holder.id None strap.id None parcel None note None chair None board None cue None}
  :local {parcel (Entity "item" "Joan's parcel" #("parcel") "A small parcel for Joan, kept at the kiosk until a named handoff.") note (Entity "item" "the pickup note" #("pickup note") "A separate note names the agreed helper or later time.") chair (Entity "feature" "the side chair" #("chair") "A seat visible from the hatch and clear of the route.") board (Entity "feature" "the waiting board" #("board") "A place for a general waiting instruction, not a personal name.") cue (Entity "feature" "the pickup cue" #("cue") "A named call and answer before the parcel moves.")}
  :fixtures [token.id tin-marker.id over-marker.id holder.id strap.id parcel note]
  :aliases {ava.id #("ava") joan.id #("joan") beth.id #("beth") token.id #("claim token") tin-marker.id #("tin marker") over-marker.id #("overhang marker") holder.id #("price holder") strap.id #("parcel strap")}
  :answers {"what is the pickup plan" plan-answer "what did joan choose first" choice-answer "how does the claim token work" token-answer "where is joan's parcel" (fn [w] (at-item w parcel)) "where is the claim token" (fn [w] (at-item w token.id))}
  :village v))
(setv entry-room lane.id anchor-facts #("ava-watt" "ava-watt-parcel-strap" "joan-fox" "beth-knox" "school-brae-kiosk" "school-brae-kiosk-hatch-counter-claim-token" "school-brae-kiosk-tin-box-location-marker" "school-brae-kiosk-overhang-location-marker" "school-brae-kiosk-kit-price-holder"))
(setv walkthroughs {"named-handoff" #("Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about the pickup." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask Joan Fox about waiting." "Go to School Brae Kiosk." "Go to Hatch Counter." "Check the hatch route by Hatch Counter claim token." "Discuss the pickup with Ava Watt." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask beth to collect with Joan Fox." "Write a pickup note with Joan Fox." "Go to School Brae Kiosk." "Go to Hatch Counter." "Test the claim with Ava Watt." "Hand the parcel to beth with Ava Watt.")
 "seat-and-call" #("Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about the pickup." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask Joan Fox about waiting." "Go to School Brae Kiosk." "Go to Hatch Counter." "Check the hatch route by Hatch Counter claim token." "Discuss the pickup with Ava Watt." "Go to School Brae Kiosk." "Go to Cress Lane." "Choose to wait with Joan Fox." "Go to School Brae Kiosk." "Go to Overhang." "Check the overhang by Overhang location marker." "Go to School Brae Kiosk." "Go to Hatch Counter." "Practice the call with Ava Watt." "Call joan for the parcel with Ava Watt.")
 "later-pickup" #("Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about the pickup." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask Joan Fox about waiting." "Go to School Brae Kiosk." "Go to Hatch Counter." "Check the hatch route by Hatch Counter claim token." "Discuss the pickup with Ava Watt." "Go to School Brae Kiosk." "Go to Cress Lane." "Choose to wait with Joan Fox." "Agree on a later time with Joan Fox." "Go to School Brae Kiosk." "Go to Hatch Counter." "Hold the parcel for later with Ava Watt.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
