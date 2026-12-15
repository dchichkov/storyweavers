"Anna and Cora use a real shuttle to find where a narrow band can turn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) anna (v.fact "anna-yu") cora (v.fact "cora-yu") em (v.fact "em-daw") shuttle (v.fact "anna-yu-thread-shuttle") home (v.one anna.id "home") road (v.one home.id "street") table "shuttle-turn-table" band "shuttle-turn-band" left "shuttle-turn-left-edge" right "shuttle-turn-right-edge" middle "shuttle-turn-middle" loose "shuttle-turn-loose-thread" card "shuttle-turn-card" clip "shuttle-turn-clip" rest "shuttle-turn-rest" note-a "shuttle-turn-note-a" note-b "shuttle-turn-note-b")
(assert (= anna.id (shuttle.one "owner")))
(assert (= #(home.id "hook") (v.initial-placement shuttle.id)))
(assert (shuttle.allowed? "shift" anna.id))
(assert (shuttle.allowed? "lend" anna.id))
(assert (not (shuttle.allowed? "take" cora.id)))
(assert (= anna.id (cora.one "parent")))
(assert (= "family" (get home.fields "access")))
(defn shuttle-answer [w]
 (cond (= (.get w.positions shuttle.id) home.id) "Anna's shuttle is at home." (= (.get w.positions shuttle.id) anna.id) "Anna has her own shuttle." (= (.get w.positions shuttle.id) rest) "Anna has set her shuttle on the separate rest beside the band." True "The shuttle has not yet been brought to the work table."))
(defn observation-answer [w]
 (cond (in "check-open" w.story) "The loose thread can move when Anna opens the loop, and the band remains on the table." (in "check-held" w.story) "The card held the loose thread aside during one shuttle pass; the loose thread is still attached." (in "lift-thread" w.story) "Anna has lifted the loose thread into view; it is still attached to the band." (in "see-catch" w.story) "The shuttle stopped at the loose thread at the edge of the band; the thread has not been cut." (in "start-pass" w.story) "Anna began the shuttle pass; the cause of the stop has not yet been checked." True "Anna has not yet tried this pass."))
(defn plan-answer [w]
 (cond (in "finish-open" w.story) "Anna opened the loose loop, passed the shuttle and left the thread loose at the edge for later work. Her shuttle rests beside the band." (in "finish-hold" w.story) "Anna used the card to hold the loose thread aside for one pass. The card stays at the edge, and her shuttle rests beside the band." (in "do-open" w.story) "Anna opened the loose loop and made the pass; the final rest and note remain." (in "do-hold" w.story) "The card holds the loose thread aside and Anna made the pass; the final rest and note remain." (in "choose-open" w.story) "Anna chose to open the loop; the thread has not yet been moved for that finish." (in "choose-hold" w.story) "Anna chose the card to hold the thread aside; the card has not yet been placed for that finish." True "Anna has not yet chosen what to do with the loose thread."))
(setv story-type (connected-story "A Turn at the Band Edge" road.id
 "Anna brings her own shuttle and a short band outside on Pear Tree Row. She and Cora want to continue one pass without pulling on a loose thread. Em watches the work. Anna can hold the thread aside for this pass or open the loop and leave it for later attention."
 "Follow the stopped pass, inspect the edge, and help Anna choose what to do with the loose thread."
 {"finish-hold" #("finish-hold" "The card holds the loose thread aside for this pass.") "finish-open" #("finish-open" "The opened loop remains loose at the band edge.")}
 #(
 (Beat "ask-anna" "ask-anna" anna.id
 "Anna works with thread and lives with her child Cora at 25 Pear Tree Row. Today she has brought a short band to a work table outside. ‘I want to make one more pass before I put it away,’ she tells you. ‘Cora can watch my hands and tell me when to stop. I will handle my shuttle myself.’ She points out the left and right edges and leaves the center clear."
 "Anna brought a short band outside and will handle her shuttle herself." :pattern "ask ?thing about the band")
 (Beat "ask-cora" "ask-cora" cora.id
 "Cora says she can tell Anna when the shuttle reaches the far edge. ‘But I can't see everything under your hand,’ she adds. Anna agrees to move slowly and stop when Cora asks. She places the band flat so that all three of you can see its two edges. Em, their neighbor, offers to watch from the other side of the table."
 "Cora will call the stop and Em will watch from the other side." :after #("ask-anna") :pattern "ask ?thing about watching")
 (Beat "ask-em" "ask-em" em.id
 "Em moves around the table and looks back toward Anna. ‘From here I can see the edge near me, not the whole path under your hand,’ Em says. Anna asks Em to name only what is actually visible. Cora likes that rule: ‘If I miss something, we can stop and look together instead of guessing.’ Anna agrees, and keeps the shuttle in her hand."
 "Em agrees to report only the part of the edge they can see." :after #("ask-cora") :pattern "ask ?thing about the edge")
 (Beat "set-work" "set-work" anna.id
 "Anna sets the small band at the work table and lays her green wooden shuttle beside it on a separate rest. She brought the shuttle from its hook at home herself and has not offered it as a loan. Cora sets a blank card and a small clip beside the band. The card is separate from the thread, and nothing has yet been placed against the edge of the band."
 "The band, card, clip and Anna's shuttle are set out separately." :after #("ask-em") :pattern "set the band out with ?thing" :reveal #(#(table road.id) #(band table) #(left band) #(middle band) #(right band) #(loose right) #(card table) #(clip table) #(rest table) #(shuttle.id rest)))
 (Beat "start-pass" "start-pass" anna.id
 "Anna takes her shuttle from the rest and begins a slow pass across the short band. Cora watches the shuttle approach the far edge. ‘Stop there, please,’ she says. Anna stops without pulling. Em can see a little loose thread near the edge, but cannot yet tell exactly where it lies against the shuttle. Anna leaves both in place for a closer look."
 "Anna stopped the shuttle at the far edge before pulling." :after #("set-work") :pattern "start the shuttle pass with ?thing" :reveal #(#(shuttle.id right)))
 (Beat "see-catch" "see-catch" em.id
 "Em points to the actual loose thread beside the shuttle. ‘It seems to be lying across the place where you want the shuttle to turn,’ they say. Anna looks without pulling it. Cora sees the same thread from her side, but asks whether it is joined to the band or simply lying on top. Anna says they can lift it gently to see; nobody needs to cut it to answer that question."
 "The loose thread is at the place where the shuttle stopped." :after #("start-pass") :pattern "inspect the stopped edge with ?thing")
 (Beat "rest-shuttle" "rest-shuttle" anna.id
 "Anna carefully draws the shuttle back and puts it on its own rest. The loose thread stays at the edge of the band; neither Cora nor Em takes Anna's tool. ‘Now my hand is out of the way,’ Anna says. Cora checks that she can see the thread and the edge at the same time. They have not moved the thread or chosen a finish."
 "The shuttle is on its rest and the thread remains at the edge." :after #("see-catch") :pattern "rest the shuttle with ?thing" :reveal #(#(shuttle.id rest)))
 (Beat "lift-thread" "lift-thread" anna.id
 "Anna lifts the small loose thread with a fingertip. The end rises, but another part remains attached at the edge of the band. Cora sees the little loop open and close as Anna lets it settle again. ‘It belongs to this band,’ Cora says. Anna agrees: pulling it away as if it were a scrap would change the work. The thread remains at the edge for their next decision."
 "Anna lifted the thread and found it is attached to the band." :after #("rest-shuttle") :pattern "lift the loose thread with ?thing")
 (Beat "ask-options" "ask-options" anna.id
 "Anna proposes two ways to make the next pass without cutting the attached thread. She can lay the card against the edge to hold the thread aside just for the pass, leaving the loop in place. Or she can open the loose loop and lay its end out along the edge, leaving that part for later work. ‘Let's check the movements before I choose,’ she says. Em asks to see the thread after each trial."
 "Anna offers a card at the edge or an opened loop left for later." :after #("lift-thread") :pattern "ask ?thing about the two ways")
 (Beat "try-card" "try-card" cora.id
 "Cora offers the separate card to Anna. Anna slides one edge of it beside the actual thread, and Cora holds the card steady without pulling the band. The thread moves to the side of the intended shuttle path. The card remains there for everyone to inspect; Anna has not yet made another shuttle pass. Em checks that the same thread is still attached."
 "The card is beside the thread for an inspection before the trial pass." :after #("ask-options") :pattern "place the card beside the thread with ?thing" :reveal #(#(card right) #(loose card)))
 (Beat "check-held" "check-held" em.id
 "Em points out the clear space beside the card, then follows the loose thread back to the edge of the band. ‘The card holds this part aside; it has not made the thread disappear,’ they say. Anna moves the shuttle through the space once and stops at the other side. Cora can see the shuttle's new position and the thread still beside the card. This is one trial on this band."
 "The card held the thread aside during one actual pass." :after #("try-card") :pattern "try the clear space with ?thing" :reveal #(#(shuttle.id left)))
 (Beat "clear-card" "clear-card" anna.id
 "Anna returns her shuttle to its rest. Cora lifts the card away and returns it to the table; the loose thread settles back at the edge. No one pulls the thread off the band. ‘That makes the next comparison fair,’ Cora says. Anna agrees that the card trial showed one pass, not a permanent repair."
 "The card is back on the table and the thread is back at the edge." :after #("check-held") :pattern "clear the card trial with ?thing" :reveal #(#(shuttle.id rest) #(card table) #(loose right)))
 (Beat "open-loop" "open-loop" anna.id
 "Anna gently opens the loose loop and lays its end along the band edge, away from the shuttle's path. It remains attached to the band. Cora places the small clip near the end without closing it, so the group can see which part they are watching. Anna leaves the thread and clip in this position for inspection before trying the next pass."
 "The loose loop is open along the edge; the clip sits nearby." :after #("clear-card") :pattern "open the loose loop with ?thing" :reveal #(#(loose middle) #(clip right)))
 (Beat "check-open" "check-open" em.id
 "Em follows the opened thread from the band to its end. Anna takes her shuttle from the rest and makes one slow pass without catching that end. The shuttle reaches the other side, and the opened thread remains laid along the band. ‘This works for the pass too,’ Cora says, ‘but now the end needs attention later.’ Anna agrees and does not call it a finished edge."
 "Anna made one pass with the loop open and its end still attached." :after #("open-loop") :pattern "try the open edge with ?thing" :reveal #(#(shuttle.id left)))
 (Beat "restore" "restore" anna.id
 "Anna puts the shuttle back on its rest and returns the loose thread to the edge in its earlier loop. Cora moves the clip back to the table. The card also remains on the table. Em can see both materials and the band separately while Anna decides what she wants to leave ready for herself. Neither trial changed who owns the shuttle."
 "Both trials are cleared and Anna can choose her finish." :after #("check-open") :pattern "clear the open trial with ?thing" :reveal #(#(shuttle.id rest) #(loose right) #(clip table)))
 (Beat "discuss" "discuss" anna.id
 "Cora recalls that both passes reached the far side. ‘The card keeps the loop together for this pass,’ she says, ‘and opening it leaves an end you have to come back to.’ Anna agrees. Em asks which state would be easy for Anna to find when she returns to the band. Anna says the choice is hers because it is her work and her shuttle, and she can use either result without lending the tool."
 "Anna will choose the state in which her work is left." :after #("restore") :pattern "compare the two passes with ?thing")
 (Beat "choose-hold" "choose-hold" anna.id
 "Anna chooses to keep the loop together and use the card for this pass. Cora offers the card, and Anna accepts it for the band. ‘Please hold the table steady while I place it,’ she says. Em agrees to check the position before Anna moves her shuttle. The card is still on the table and the thread is still at the band edge until Anna acts."
 "Anna chose the card; it is not yet at the edge." :after #("discuss") :group "choice" :pattern "choose the card with ?thing")
 (Beat "do-hold" "do-hold" anna.id
 "Anna places the card beside the attached loose thread and moves the thread onto the card. Em sees a clear path and tells her. Anna makes the shuttle pass once, slowly, and leaves the shuttle at the far edge. The card remains at the near edge with the thread on it. Cora can inspect both the shuttle and the actual thread before anything is put away."
 "The card holds the thread and the shuttle has made the chosen pass." :after #("choose-hold") :pattern "make the card pass with ?thing" :reveal #(#(card right) #(loose card) #(shuttle.id left)))
 (Beat "finish-hold" "finish-hold" anna.id
 "Anna places her shuttle on its separate rest. The card stays at the edge of the band with the same loose thread on it. Cora puts a note beside the band: CARD HOLDS THREAD FOR ONE PASS. Anna reads it and asks her to add that the thread still needs her attention; the card has not repaired it. Em agrees the note describes the actual state they can see."
 "The card and thread remain together at the band; Anna's shuttle is at rest." :after #("do-hold") :pattern "finish the card plan with ?thing" :reveal #(#(shuttle.id rest) #(note-a table)))
 (Beat "choose-open" "choose-open" anna.id
 "Anna chooses to open the loop and leave its end where she can find it later. Cora offers to place the small clip beside the end as a marker, without catching or pulling the thread. Anna agrees to that use. The loop is still at the edge and the clip is still on the table until they make the chosen arrangement."
 "Anna chose the open loop; its end has not yet been laid out." :after #("discuss") :group "choice" :pattern "choose the open loop with ?thing")
 (Beat "do-open" "do-open" anna.id
 "Anna opens the loose loop and lays its end along the band. Cora places the clip next to the end, not on the thread. Em confirms that the thread stays attached. Anna moves the shuttle across once and leaves it at the far edge. The actual opened thread and the nearby marker remain visible for inspection."
 "The opened thread lies along the band beside the clip after the pass." :after #("choose-open") :pattern "make the open loop pass with ?thing" :reveal #(#(loose middle) #(clip right) #(shuttle.id left)))
 (Beat "finish-open" "finish-open" anna.id
 "Anna returns her shuttle to the separate rest. The opened thread stays along the band, with the clip next to its end. Cora writes OPEN END: ANNA WILL RETURN TO IT on a note beside the band. Anna reads it and agrees that the end is not a finished edge. The unused card remains on the table, separate from the band and thread."
 "The opened end and clip remain on the band; Anna's shuttle is at rest." :after #("do-open") :pattern "finish the open loop plan with ?thing" :reveal #(#(shuttle.id rest) #(note-b table)))
 (Beat "ask-ownership" "ask-ownership" anna.id
 "Anna says the small green wooden shuttle is hers and normally stays on a hook at her family home. She brought it outside herself for this work. Although she can lend it when she chooses, she has not offered it for the trials; Cora and Em can help by watching and handling their separate card and clip. Anna thanks them for asking rather than taking it."
 "Anna owns the shuttle and has kept it for her own work." :after #("set-work") :pattern "ask ?thing about the shuttle owner")
 (Beat "ask-first" "ask-first" cora.id
 "Cora remembers asking Anna to stop during the first pass. At that point neither she nor Em had checked how the loose thread was attached. Anna later lifted the thread and saw that it joined the edge of the band. ‘Stopping gave us time to look,’ Cora says. That first stop remains part of what happened whichever plan Anna chooses later."
 "Cora describes the first stop and the later check separately." :after #("lift-thread") :pattern "ask ?thing about the first stop")
 (Beat "ask-care" "ask-care" em.id
 "Em points to the thread and says the group has been careful to keep it attached to Anna's band. The card can hold it aside for a pass; opening the loop can leave its end ready for Anna to find. Em does not claim that either movement finished the edge. Anna says she will decide any later work herself."
 "Em distinguishes making the pass from finishing the edge." :after #("discuss") :pattern "ask ?thing about the loose thread")
 )
 :rooms [road.id home.id] :cast {anna.id road.id cora.id road.id em.id road.id}
 :props {shuttle.id home.id table None band None left None right None middle None loose None card None clip None rest None note-a None note-b None}
 :local {table (Entity "feature" "outside work table" #("work table" "table") "The table on Pear Tree Row where Anna sets the band.") band (Entity "feature" "short woven band" #("band") "Anna's short band has two edges and a middle.") left (Entity "feature" "far band edge" #("far edge") "The far edge of the short band.") right (Entity "feature" "near band edge" #("near edge") "The near edge of the short band.") middle (Entity "feature" "middle of the band" #("band middle") "The middle of the short band.") loose (Entity "item" "loose band thread" #("loose thread" "thread") "A little loose thread at the band edge.") card (Entity "item" "Cora's work card" #("card" "work card") "A separate card Cora offers for holding the thread aside.") clip (Entity "item" "small work clip" #("clip") "A small clip Cora can place near the loose end.") rest (Entity "feature" "shuttle rest" #("rest" "shuttle rest") "A separate rest on the table for Anna's shuttle.") note-a (Entity "item" "card plan note" #("plan note" "note") "CARD HOLDS THREAD FOR ONE PASS; THE THREAD STILL NEEDS ANNA'S ATTENTION.") note-b (Entity "item" "open loop plan note" #("plan note" "note") "OPEN END: ANNA WILL RETURN TO IT.")}
 :fixtures [shuttle.id table band left right middle loose card clip rest note-a note-b] :open-holders {table "on" band "on" left "on" right "on" middle "on" card "on" rest "on"} :aliases {anna.id #("anna") cora.id #("cora") em.id #("em") shuttle.id #("shuttle")} :answers {"shuttle" shuttle-answer "observation" observation-answer "plan" plan-answer "where is the shuttle" (fn [w] (at-item w shuttle.id))} :village v))
(setv base story-type)
(defclass AnnaShuttle [base]
 (defn before-travel [self target]
  (when (= target home.id) (raise (RuleError "This is Anna and Cora’s family home; today they are working outside.")))
  (.before-travel (super) target)))
(setv story-type AnnaShuttle entry-room road.id anchor-facts #("anna-yu-thread-shuttle" "anna-yu" "cora-yu" "em-daw" "dovecote-25-pear-tree-row" "pear-tree-row"))
(setv common #("ask anna about the band" "ask cora about watching" "ask em about the edge" "set the band out with anna" "start the shuttle pass with anna" "inspect the stopped edge with em" "rest the shuttle with anna" "lift the loose thread with anna" "ask anna about the two ways" "place the card beside the thread with cora" "try the clear space with em" "clear the card trial with anna" "open the loose loop with anna" "try the open edge with em" "clear the open trial with anna" "compare the two passes with anna"))
(setv walkthroughs {"finish-hold" (+ common #("choose the card with anna" "make the card pass with anna" "finish the card plan with anna")) "finish-open" (+ common #("choose the open loop with anna" "make the open loop pass with anna" "finish the open loop plan with anna"))})
(setv optional-walkthroughs {"finish-hold" (+ common #("ask anna about the shuttle owner" "ask cora about the first stop" "ask em about the loose thread" "choose the card with anna" "make the card pass with anna" "finish the card plan with anna"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
