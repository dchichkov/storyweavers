"Celia makes a real time for Bea's question."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) celia (village.fact "celia-cruz") bea (village.fact "bea-cruz")
      pavel (village.fact "pavel-cruz") pad (village.fact "celia-cruz-route-pad") home (village.one celia.id "home")
      street (village.one home.id "street") card "celia-time-card" map "celia-paper-map" cue "celia-turn-cue")
(assert (= (get celia.fields "role") "driver"))
(assert (in celia.id (bea.targets "parent")))
(assert (in pavel.id (bea.targets "parent")))
(assert (= (pad.one "owner") celia.id))
(assert (pad.allowed? "lend" celia.id))
(assert (not (pad.allowed? "take" bea.id)))
(setv entry-room street.id anchor-facts #("celia-cruz" "bea-cruz" "pavel-cruz" "celia-cruz-route-pad" "northmere-21-northmere-lane" "northmere-lane"))
(defn outcome [w]
 (cond (in "now-finished" w.story) "Celia and Bea tried the turn now. Celia left later, and Bea keeps the checked cue."
       (in "later-finished" w.story) "Celia gave Bea four as the time after her round and kept the route card for that lesson. Bea keeps the time card."
       True "Celia and Bea have not yet settled when to try the turn."))
(defn promise [w] (if (in "heard-bea" w.story) "Bea wants Celia to show her the turn, not merely say she will do it sometime." "Bea has not yet explained what she needs from Celia."))
(setv story-type
 (connected-story "A Time for the Turn" street.id
  "Celia is about to leave Northmere Lane for her round. Bea has been waiting for Celia to show her a turn on a paper route. Pavel can help with the bag. Celia has a few minutes now, or can give Bea a clear time after her round. The first choice makes Celia leave later; the second makes Bea wait but gives them a longer lesson."
  "Hear Bea's question, agree on a time, and either test the turn now or make a plan both can keep."
  {"now-finished" #("turn-now" "Celia and Bea tried the turn before the round.") "later-finished" #("turn-later" "Bea has a clear time for a longer lesson.")}
  #((Beat "heard" "ask-round" celia.id
      "Celia holds her route pad and bag. ‘I said I would show Bea this turn, and now I am almost ready to go.’ Pavel offers to carry the bag to the door while they decide. Celia says her route pad belongs to her and she will keep it; a separate paper map can be used for Bea's lesson."
      "Celia remembers her promise and keeps her own route pad." :pattern "ask ?thing about the round")
    (Beat "heard-bea" "ask-turn" bea.id
      "Bea points to two lines on the paper map. ‘You said we would try the turn. I don't want another “sometime”. I want to know when, and I want to point to it myself.’ Celia says she can leave a few minutes later and try one turn now, or return after the round for a longer lesson. Pavel asks them to agree on a real time if Bea waits."
      "Bea wants a real time and a chance to point to the turn herself." :after #("heard") :pattern "ask ?thing about the turn")
    (Beat "ask-pad-detail" "ask-pad-detail" celia.id
      "Celia says the route pad is hers and she uses it on her round. She can lend it, but today she needs to keep it with her. The separate paper map lets Bea practice without taking her work notes. Bea agrees to ask before using the pad another day."
      "Celia keeps her own route pad for the round." :after #("heard-bea") :pattern "ask ?thing about the route pad")
    (Beat "ask-promise-detail" "ask-promise-detail" bea.id
      "Bea remembers Celia saying they would look at the turn together. She did not hear a time and did not know whether to ask again. Celia says she should have named one. Bea wants either a real try now or a time she can write down, not a new “sometime.”"
      "Bea wants the promise tied to a real try or time." :after #("heard-bea") :pattern "ask ?thing about the promise")
    (Beat "ask-map-detail" "ask-map-detail" celia.id
      "Celia points to two branches on the separate paper map. The map is for practice; it does not say what Bea will see on every real walk. Bea can read the names and choose a branch herself. Celia will keep her work pad separate so Bea does not need to handle it."
      "The separate map is for practicing a turn." :after #("heard-bea") :pattern "ask ?thing about the paper map")
    (Beat "ask-work-detail" "ask-work-detail" celia.id
      "Celia can leave a few minutes later if she tries one turn now, but must keep the lesson short. A longer lesson fits after the round. Pavel asks if he can help with the bag so she does not have to rush the explanation. Celia accepts the offer for the short plan."
      "A short lesson now makes Celia leave later." :after #("heard-bea") :pattern "ask ?thing about leaving")
    (Beat "ask-long-detail" "ask-long-detail" bea.id
      "Bea wants time to try the turn more than once. A later lesson could give her that, but she would have to wait. She asks Celia to say what happens if the round runs late. Celia agrees to tell her when she returns, not pretend the time still holds if it does not."
      "A longer later lesson needs a clear time and a plan for delay." :after #("heard-bea") :pattern "ask ?thing about the longer lesson")
    (Beat "ask-bag-detail" "ask-bag-detail" pavel.id
      "Pavel offers to carry Celia’s bag to the door while she practices with Bea. He will give it back when she is ready, not leave with it. Celia agrees. Bea says this saves a hand but does not give them time for the whole route; they still need to choose one turn or wait."
      "Pavel can hold Celia’s bag for a short lesson." :after #("heard-bea") :pattern "ask ?thing about the bag")
    (Beat "ask-cue-detail" "ask-cue-detail" bea.id
      "Bea suggests a small paper cue beside the branch she finds. Celia says the cue can show where to look, but Bea should still read the street name. Bea asks to place it herself. Pavel leaves a clean scrap for the cue and does not mark an answer before she tries."
      "Bea can place a cue after finding the turn." :after #("heard-bea") :pattern "ask ?thing about a cue")
    (Beat "ask-mistake-detail" "ask-mistake-detail" celia.id
      "Celia says a wrong first point can show where the map needs a closer look. She will ask Bea to read the name instead of moving Bea’s hand to the answer. Bea likes having a chance to correct herself. The cue should go down only after they both check the branch."
      "Celia will let Bea correct a first point herself." :after #("heard-bea") :pattern "ask ?thing about a wrong branch")
    (Beat "ask-time-detail" "ask-time-detail" celia.id
      "Celia expects to return at four after her round. She can write that on a card for Bea. Pavel asks if four is certain. Celia says it is her plan, and if she is late she will tell Bea when she returns rather than act as if the time did not matter. Bea accepts that as a promise Celia can state honestly."
      "Celia plans to return at four and tell Bea if late." :after #("heard-bea") :pattern "ask ?thing about four")
    (Beat "ask-wait-detail" "ask-wait-detail" bea.id
      "Bea says waiting is easier when she knows what she is waiting for. She wants “turn lesson at four,” not only a number. Pavel offers to write the words she chooses. Bea can keep the card and ask if the time passes without Celia arriving."
      "Bea wants the time card to name the turn lesson." :after #("heard-bea") :pattern "ask ?thing what waiting feels like")
    (Beat "ask-late-detail" "ask-late-detail" pavel.id
      "Pavel asks Celia what Bea should hear if the round takes longer. Celia will tell Bea when she returns and agree on a new time if needed. Pavel can stay with Bea, but cannot promise where Celia will be at every minute. Bea asks that the late plan go on the card."
      "The later plan includes telling Bea if Celia is late." :after #("heard-bea") :pattern "ask ?thing about being late")
    (Beat "ask-path-detail" "ask-path-detail" pavel.id
      "Pavel moves the bag away from the public path on Northmere Lane. Bea can see the paper map without standing in the way of a neighbor. Celia can still reach the door when she is ready to leave. The group can talk here without entering a private room."
      "The paper lesson leaves the public path clear." :after #("heard-bea") :pattern "ask ?thing about the street")
    (Beat "ask-one-detail" "ask-one-detail" bea.id
      "Bea says one real turn now would help, even if they cannot cover the whole route. She wants to know where the checked part ends. Celia can write “one turn” on the cue and leave the rest for later. Bea likes a small finished promise more than a claim that the whole map is done."
      "One checked turn does not mean the whole route is checked." :after #("heard-bea") :pattern "ask ?thing about one turn")
    (Beat "ask-choice-detail" "ask-choice-detail" bea.id
      "Bea names the two costs: now means a short lesson and a later start for Celia; later means Bea waits but may have more time. Celia says she is willing to leave later if Bea chooses the short test. Pavel waits for Bea to choose rather than taking the bag away early."
      "Bea understands the time cost of either plan." :after #("heard-bea") :pattern "ask ?thing what she gives up")
    (Beat "ask-record-detail" "ask-record-detail" pavel.id
      "Pavel offers two blank cards. A cue can mark the tested branch if they work now. A time card can name four and the late plan if they wait. He will not write that the turn was tested in the later plan. Bea asks to keep whichever card matches what they actually do."
      "The card will record the actual test or the agreed time." :after #("heard-bea") :pattern "ask ?thing what to write")
    (Beat "ask-return-detail" "ask-return-detail" pavel.id
      "Pavel says he will hand Celia her bag directly when the short lesson ends. Celia agrees; the bag is not a gift or a reason for Pavel to leave on her round. If they choose later, she keeps it and leaves now. Bea likes that the handoff has a clear end."
      "Pavel will return Celia’s bag before she leaves." :after #("heard-bea") :pattern "ask ?thing about the bag return")
    (Beat "now-choice" "choose-now" bea.id
      "Bea chooses to try one turn now. Pavel takes Celia's bag as he offered, with Celia's agreement. Celia sets the paper map on the table and says she will leave a few minutes later. There is time for one turn, not the whole route, before she goes."
      "Bea chose one turn now and Celia accepted a later start." :after #("heard-bea") :group "time" :reveal #(#(map street.id) #(cue street.id)) :pattern "choose the turn now with ?thing")
    (Beat "now-test" "try-turn" bea.id
      "Celia asks Bea to point from the first line to the turn. Bea points to the wrong branch and stops. Celia does not move her hand; she asks Bea to read the street name. Bea finds the right branch and puts a small paper cue beside it. ‘I found it,’ she says. Celia agrees and checks that the cue does not cover the name."
      "Bea found the right branch after checking the name herself." :after #("now-choice") :pattern "try the turn with ?thing")
    (Beat "now-check" "check-cue" pavel.id
      "Pavel holds the bag while Bea points to the turn once more. Celia asks her to begin at the start, not at the cue. Bea traces the first line, reads the name, and reaches the same branch. Pavel says the cue can remind her where to look, but does not replace reading the name."
      "Bea repeated the turn from the start while Pavel held the bag." :after #("now-test") :pattern "check the cue with ?thing")
    (Beat "now-finished" "finish-now" celia.id
      "Celia gives Bea the separate paper cue and takes her bag back from Pavel. She leaves later than planned, but has kept her promise to try one turn. Bea can show Pavel what she checked; the rest of the route remains for another time. Celia keeps her own route pad."
      "Celia and Bea tried one turn now; Celia leaves later." :after #("now-check") :reveal #(#(cue bea.id) #(map bea.id)) :pattern "finish the turn now with ?thing")
    (Beat "later-choice" "choose-later" bea.id
      "Bea chooses the longer lesson after Celia's round. Celia says she expects to return at four and asks Pavel to write four on a separate card. Bea will wait, but the plan is no longer an open ‘sometime’. Celia keeps the route pad and the paper map for the lesson."
      "Bea chose a later lesson and Celia named a time." :after #("heard-bea") :group "time" :reveal #(#(card street.id) #(map celia.id)) :pattern "choose the later lesson with ?thing")
    (Beat "later-check" "check-time" pavel.id
      "Pavel reads the time card back. Bea asks what to do if Celia's round takes longer. Celia says she will tell Bea when she returns instead of letting the time pass without a word. Pavel adds ‘tell Bea if late’ to the card. Bea takes it and points to the time."
      "The time card includes a promise to tell Bea if the round runs late." :after #("later-choice") :pattern "check the time with ?thing")
    (Beat "later-finished" "finish-later" celia.id
      "Celia leaves for the round with the paper map and her own route pad. Bea keeps the time card; she has not practiced the turn yet, but knows when to expect the lesson and what Celia will do if delayed. Pavel agrees to wait with her. The longer lesson remains a real future task, not a completed one."
      "Bea has a time and a late notice plan; they have not tried the turn yet." :after #("later-check") :reveal #(#(card bea.id) #(map celia.id)) :pattern "finish the later plan with ?thing"))
  :rooms [street.id] :cast {celia.id street.id bea.id street.id pavel.id street.id}
  :props {pad.id celia.id card None map None cue None}
  :local {card (Entity "item" "the lesson time card" #("card") "A card for the agreed lesson time.") map (Entity "item" "the paper route map" #("map") "A separate map with two branches.") cue (Entity "item" "the turn cue" #("cue") "A small paper mark for the checked turn.")}
  :fixtures [pad.id card map cue] :aliases {celia.id #("celia") bea.id #("bea") pavel.id #("pavel")}
  :answers {"when will bea try the turn" outcome "what did bea ask for" promise "where is the time card" (fn [w] (at-item w card)) "where is the turn cue" (fn [w] (at-item w cue))} :village village))
(setv walkthroughs {"now-finished" #("ask celia about the round" "ask bea about the turn" "choose the turn now with bea" "try the turn with bea" "check the cue with pavel" "finish the turn now with celia")
 "later-finished" #("ask celia about the round" "ask bea about the turn" "choose the later lesson with bea" "check the time with pavel" "finish the later plan with celia")})
(setv optional-walkthroughs {"later-finished" #("ask celia about the round" "ask bea about the turn" "ask celia about the route pad" "ask bea about the promise" "ask celia about the paper map" "ask celia about leaving" "ask bea about the longer lesson" "ask pavel about the bag" "ask bea about a cue" "ask celia about a wrong branch" "ask celia about four" "ask bea what waiting feels like" "ask pavel about being late" "ask pavel about the street" "ask bea about one turn" "ask bea what she gives up" "ask pavel what to write" "ask pavel about the bag return" "choose the later lesson with bea" "check the time with pavel" "finish the later plan with celia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
