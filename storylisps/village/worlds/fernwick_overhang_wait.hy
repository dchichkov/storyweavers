"A quiet wait uses a tested view or a nearby spoken message."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) overhang (v.fact "school-brae-kiosk-overhang") kiosk (v.one overhang.id "building") road (v.one kiosk.id "street") marker (v.fact "school-brae-kiosk-overhang-location-marker") ava (v.one kiosk.id "stewards") beth (v.fact "beth-knox") ewan (v.fact "ewan-knox") deep "overhang-wait-deep" edge "overhang-wait-edge" hatch "overhang-wait-hatch" screen "overhang-wait-screen" packet "overhang-wait-packet" seal "overhang-wait-seal" taps "overhang-wait-taps-note" voice "overhang-wait-voice-note" view-note "overhang-wait-view-note" voice-note "overhang-wait-near-note" watch-note "overhang-wait-watch-note" sample "overhang-wait-sample")
(assert (= "public" (get kiosk.fields "access")))
(assert (= "public" (get overhang.fields "access")))
(assert (kiosk.allowed? "manage" ava.id))
(assert (= kiosk.id (marker.one "owner")))
(assert (= overhang.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" ava.id))
(assert (not (marker.allowed? "take" ewan.id)))
(assert (in beth.id (ava.targets "neighbor")))
(assert (in beth.id (ewan.targets "parent")))
(defn view-answer [w] (cond (and (= (.get w.positions ewan.id) deep) (= (.get w.positions packet) deep)) "Ewan is under the deeper cover; Ava has come beside him with the closed packet, though the hatch work place is still out of view." (= (.get w.positions ewan.id) deep) "From the deeper covered place Ewan cannot see the hatch work place or the packet behind its screen." (= (.get w.positions ewan.id) edge) "From the checked covered edge Ewan can see the hatch work place and the packet." True "The group has not yet checked either place under the overhang."))
(defn sound-answer [w] (cond (in "finish-watch" w.story) "From the covered edge, Ewan heard Ava confirm that the packet was ready." (in "finish-voice" w.story) "Ava came close and said the packet was ready; Ewan heard her." (in "near-test" w.story) "Ewan heard Ava's nearby practice words clearly; from the deeper place he had heard only one of two soft hatch taps." (in "test-taps" w.story) "From the deeper covered place Ewan heard only one of Ava's two soft taps." True "Ewan has not yet tested a sound from the covered place."))
(defn packet-answer [w] (cond (in "finish-voice" w.story) "Ava closed the packet and brought it beside Ewan under the deeper cover; he heard her say it was ready." (in "finish-watch" w.story) "Ava closed the packet at the hatch; Ewan saw it from the covered edge and asked her to confirm." (in "seal-voice" w.story) "Ava closed the packet at the hatch; Ewan is still at the deeper place and has not yet received her message." (in "seal-watch" w.story) "Ava closed the packet where Ewan can see it from the covered edge; his question and her confirmation remain." True "Ava has not yet closed the packet for this wait."))
(setv base (connected-story "A Wait Under Cover" road.id
 "Ewan and Beth wait under the public School Brae Kiosk overhang while Ava closes a small packet at the hatch. From deeper under cover, a screen blocks Ewan's view of the work and rain makes a soft tap uncertain. The group checks a nearby spoken message and a different covered viewing place before choosing how Ewan will know the packet is ready."
 "Test what Ewan can see and hear from cover, then carry out a nearby spoken message or a watched confirmation."
 {"finish-voice" #("finish-voice" "Ava brings the packet close and tells Ewan it is ready.") "finish-watch" #("finish-watch" "Ewan watches from the covered edge and asks Ava to confirm the packet is ready.")}
 #(
 (Beat "ask-ava" "ask-ava" ava.id
 "Ava manages the public School Brae Kiosk at 50 Cress Lane. She is closing a small paper packet at the hatch while her neighbor Beth and Beth's child Ewan wait under the overhang. ‘It is a short wait,’ Ava says. ‘I can tell you when it is ready.’ Ewan asks whether he will be able to tell from where he is standing. They agree to test the actual view and sound first."
 "Ava is closing a packet and offers to tell Ewan when it is ready." :pattern "ask ?thing about the wait")
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says he wants to stay under cover with Beth while rain falls. He does not need the packet handed to him, but wants to know when Ava has finished closing it. ‘If I miss a sound, I may think you are still working,’ he says. Beth asks him to report only what he actually sees or hears, and Ava agrees to try a signal without starting the real message yet."
 "Ewan wants a reliable message without leaving cover." :after #("ask-ava") :pattern "ask ?thing about waiting")
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth says the kiosk and overhang are public. She and Ewan can wait together away from the serving path. A temporary screen at the hatch blocks the deep view, and rain can make a soft sound hard to hear. Beth suggests comparing a spoken word from nearby with a view from the covered edge rather than treating either as automatically reliable."
 "Beth proposes checking a nearby word and the covered edge." :after #("ask-ewan") :pattern "ask ?thing about the cover")
 (Beat "visit-overhang" "visit-overhang" ava.id
 "Ava leads Beth and Ewan into the public kiosk overhang. Its location marker belongs to the kiosk and stays there; Ava may shift or lend it, but Ewan may not take it. Beth and Ewan stand together at the deeper covered place. Ava goes to the hatch work place with the still-open packet. A separate screen stands between that work place and the deeper view."
 "Beth and Ewan wait at the deeper covered place while Ava works behind the screen." :after #("ask-beth") :pattern "visit the overhang with ?thing" :reveal #(#(ava.id hatch) #(beth.id deep) #(ewan.id deep) #(deep overhang.id) #(edge overhang.id) #(hatch overhang.id) #(screen overhang.id) #(packet hatch)))
 (Beat "check-deep" "check-deep" ewan.id
 "Ewan looks from the deeper covered place beside Beth. The temporary screen blocks his view of Ava's hatch work place and the packet. He can see the public path and the inside of the overhang, but cannot tell from this position whether the packet has been closed. Beth asks him not to infer a result from an object he cannot see."
 "The deep covered view does not show Ava's hatch work or packet." :after #("visit-overhang") :pattern "check the deep view with ?thing")
 (Beat "test-taps" "test-taps" beth.id
 "Ava makes two soft practice taps at the hatch while Ewan and Beth remain at the deeper place. Rain drips from the overhang. Ewan reports hearing one tap, not two. Beth writes ONE OF TWO on a separate note. Ava says those were practice taps, not a signal that the packet is ready, and agrees they should not depend on Ewan hearing both from here."
 "Ewan heard only one of two practice taps from the deeper place." :after #("check-deep") :pattern "test the hatch taps with ?thing" :reveal #(#(taps deep)))
 (Beat "near-test" "near-test" beth.id
 "Ava steps from the hatch work place to the deeper covered place, leaving the packet at the hatch. She says the practice words ‘I am here’ once. Ewan repeats them correctly. Beth asks whether the packet is ready; Ava says no, this was only a sound check. The three remain together for a moment so Ewan can inspect where the clear voice came from."
 "Ewan heard Ava's nearby practice words; the packet is not yet ready." :after #("test-taps") :pattern "test a nearby word with ?thing" :reveal #(#(ava.id deep) #(voice deep)))
 (Beat "back-to-hatch" "back-to-hatch" ewan.id
 "Ava returns to the hatch work place to continue the packet. Ewan and Beth stay at the deeper covered place. The practice words did not announce completion, and the packet remains out of Ewan's view behind the screen. Ewan says he knows what he heard when Ava stood beside him, not what every voice will sound like from the hatch."
 "Ava is back at the hatch; the nearby words were only a test." :after #("near-test") :pattern "send ava back with ?thing" :reveal #(#(ava.id hatch)))
 (Beat "try-edge" "try-edge" ewan.id
 "Ewan and Beth move together to the checked edge of the overhang, still under its cover and away from the public path. From here Ewan can see around the separate screen to Ava's hatch work place and the open packet. He says the packet is not closed yet. Ava confirms that this is a view test, not the finished message."
 "From the covered edge Ewan can see the open packet at the hatch." :after #("back-to-hatch") :pattern "check the covered edge with ?thing" :reveal #(#(ewan.id edge) #(beth.id edge) #(view-note edge)))
 (Beat "check-cover" "check-cover" beth.id
 "Beth checks that the edge place is still under the overhang and leaves space for a visitor to pass. Ewan stays beside her. A separate dry test scrap at the edge remains dry during this short look. Ava says the check concerns this place and this wait; a change in rain or crowd could require another look. The packet remains open at the hatch."
 "The checked edge remains under cover for this short wait." :after #("try-edge") :pattern "check the edge cover with ?thing" :reveal #(#(sample edge)))
 (Beat "return-deep" "return-deep" ewan.id
 "Ewan and Beth return together to the deeper covered place. The screen again blocks the hatch work from their view. Ewan can compare the two places now: deeper cover did not show the packet, while the checked edge did. Ava is still at the hatch and has not yet closed the actual packet."
 "Ewan and Beth are back at the deeper place; the packet is still open." :after #("check-cover") :pattern "return to the deep place with ?thing" :reveal #(#(ewan.id deep) #(beth.id deep)))
 (Beat "discuss" "discuss" beth.id
 "Beth compares the plans with Ewan and Ava. They can stay at the deeper place while Ava closes the packet, then Ava can bring it close and say it is ready. Or Beth and Ewan can wait at the checked covered edge, see the packet being closed, and ask Ava to confirm. The first depends on Ava coming near; the second uses the tested view and a question. Both remain under cover."
 "Ewan may choose a nearby spoken message or a watched confirmation from the covered edge." :after #("return-deep") :pattern "discuss the waiting plans with ?thing")
 (Beat "choose-voice" "choose-voice" ewan.id
 "Ewan chooses to stay with Beth at the deeper place and hear Ava's message nearby. Ava remains at the hatch; the packet is still open. Beth says she will not treat another faint tap as the completed message. Ava will first close the actual packet, then come beside Ewan with it and speak."
 "Ewan chose the nearby spoken message; the packet remains open." :after #("discuss") :group "choice" :pattern "choose the nearby message with ?thing")
 (Beat "seal-voice" "seal-voice" beth.id
 "At the hatch, Ava closes the actual packet and checks its folded edge. The packet remains behind the screen at the hatch. Ewan and Beth are still at the deeper place and cannot see it from there. Ava has not yet come to them or said the packet is ready; the nearby message remains."
 "Ava closed the packet, but Ewan has not yet received the nearby message." :after #("choose-voice") :pattern "wait while ava closes the packet with ?thing" :reveal #(#(seal packet)))
 (Beat "finish-voice" "finish-voice" beth.id
 "Ava carries the closed packet from the hatch to the deeper place and stands beside Ewan and Beth. ‘The packet is ready,’ she says. Ewan repeats the words and sees the closed packet beside her. Beth notes NEAR WORD AFTER CLOSING. Ava keeps the packet; Ewan has learned that the waiting step is complete without relying on the uncertain taps."
 "Ava brought the closed packet near and Ewan heard her message." :after #("seal-voice") :group "ending" :pattern "hear the nearby message with ?thing" :reveal #(#(ava.id deep) #(packet deep) #(voice-note deep)))
 (Beat "choose-watch" "choose-watch" ewan.id
 "Ewan chooses the covered edge. He and Beth move there together, where they can see Ava's hatch work place without leaving cover. Ava keeps the actual packet open for now. Ewan says he will watch the closing, then ask rather than assume that the visible fold is the whole job."
 "Ewan chose the covered edge; the actual packet is not yet closed." :after #("discuss") :group "choice" :pattern "choose the covered view with ?thing" :reveal #(#(ewan.id edge) #(beth.id edge)))
 (Beat "seal-watch" "seal-watch" ava.id
 "Ava closes the actual packet at the hatch while Ewan watches from the covered edge. He sees the folded edge and points it out to Beth. Ava leaves the packet on the hatch work place. Ewan has seen the closing, but has not yet asked Ava whether she considers the job complete."
 "Ewan saw the packet closed; his confirmation question remains." :after #("choose-watch") :pattern "close the watched packet with ?thing" :reveal #(#(seal packet)))
 (Beat "finish-watch" "finish-watch" ewan.id
 "Ewan asks Ava whether the closed packet is ready. She confirms it is, and he repeats her answer to Beth from the covered edge. The packet remains at Ava's hatch work place; Ava has not brought it over. Beth notes SAW FOLD, ASKED AVA. Ewan has used both the checked view and Ava's answer rather than assuming a visible fold settled every detail."
 "Ewan saw the packet closed and Ava confirmed it was ready." :after #("seal-watch") :group "ending" :pattern "ask about the watched packet with ?thing" :reveal #(#(watch-note edge)))
 (Beat "ask-marker" "ask-marker" ewan.id
 "Ewan names the overhang location marker as owned by the kiosk. Ava may shift or lend it, but he may not take it. The marker stays at its own place; the temporary screen, packet and separate notes are not the marker. Ewan can check a view or hear an message without moving the kiosk's object."
 "The kiosk marker remains at the overhang." :after #("visit-overhang") :pattern "ask ?thing about the marker")
 (Beat "ask-taps" "ask-taps" beth.id
 "Beth recalls the first sound check: Ava made two soft taps at the hatch and Ewan reported hearing one from the deeper place. The taps were practice, not a packet-ready message. A nearby spoken message or a watched confirmation uses different evidence; neither changes what Ewan heard in that first check."
 "The two practice taps were not a packet-ready signal." :after #("test-taps") :pattern "ask ?thing about the tap test")
 (Beat "ask-views" "ask-views" ewan.id
 "Ewan recalls the two covered views. At the deeper place the separate screen blocked the hatch work; at the checked edge he could see the open packet. He says those observations concern the positions used in this wait, not a claim that every place beneath an overhang has the same view."
 "The deep and edge positions gave different views during the check." :after #("try-edge") :pattern "ask ?thing about the views")
 ) :rooms [road.id kiosk.id overhang.id] :cast {ava.id road.id beth.id road.id ewan.id road.id} :props {marker.id overhang.id deep None edge None hatch None screen None packet None seal None taps None voice None view-note None voice-note None watch-note None sample None}
 :local {deep (Entity "feature" "deep covered place" #("deep place") "The deeper covered place where the screen blocks the hatch view.") edge (Entity "feature" "covered edge place" #("edge place") "A checked place under the overhang with a view around the screen.") hatch (Entity "feature" "hatch work place" #("work place") "Ava's separate work place for the packet.") screen (Entity "feature" "temporary hatch screen" #("hatch screen") "The separate screen between the deep place and hatch work.") packet (Entity "feature" "Ava's paper packet" #("paper packet" "packet") "Ava's small paper packet for this wait.") seal (Entity "item" "closed packet fold" #("packet fold") "The folded edge of Ava's closed packet.") taps (Entity "item" "tap check note" #("tap note") "Ava made two taps; Ewan heard one from the deeper place.") voice (Entity "item" "near word check note" #("voice check") "Ewan heard Ava's practice words when she stood nearby.") view-note (Entity "item" "edge view note" #("view note") "Ewan saw the hatch work and open packet from the covered edge.") voice-note (Entity "item" "near message note" #("message note") "Ava came near after closing and said the packet was ready.") watch-note (Entity "item" "watched confirmation note" #("watch note") "Ewan saw the fold and asked Ava to confirm the packet was ready.") sample (Entity "item" "edge cover test scrap" #("test scrap") "A separate scrap stayed dry at the checked edge during the short look.")}
 :fixtures [marker.id deep edge hatch screen packet seal taps voice view-note voice-note watch-note sample] :open-holders {deep "on" edge "on" hatch "on" packet "on"} :aliases {ava.id #("ava") beth.id #("beth") ewan.id #("ewan") marker.id #("overhang marker")} :answers {"view" view-answer "sound" sound-answer "packet" packet-answer "where is ewan" (fn [w] (at-item w ewan.id)) "where is ava" (fn [w] (at-item w ava.id))} :village v))
(defclass OverhangWait [base]
 (defn here? [self id]
  (if (and (= (.get self.positions ewan.id) deep)
           (or (= id hatch)
               (and (= id ava.id) (= (.get self.positions ava.id) hatch))
               (and (in id #(packet seal)) (= (.get self.positions packet) hatch))))
    False (.here? (super) id))))
(setv story-type OverhangWait entry-room road.id anchor-facts #("school-brae-kiosk-overhang" "school-brae-kiosk-overhang-location-marker" "school-brae-kiosk" "cress-lane" "ava-watt" "beth-knox" "ewan-knox"))
(setv common #("ask ava about the wait" "ask ewan about waiting" "ask beth about the cover" "visit the overhang with ava" "go to school brae kiosk" "go to overhang" "check the deep view with ewan" "test the hatch taps with beth" "test a nearby word with beth" "send ava back with ewan" "check the covered edge with ewan" "check the edge cover with beth" "return to the deep place with ewan" "discuss the waiting plans with beth"))
(setv walkthroughs {"finish-voice" (+ common #("choose the nearby message with ewan" "wait while ava closes the packet with beth" "hear the nearby message with beth")) "finish-watch" (+ common #("choose the covered view with ewan" "close the watched packet with ava" "ask about the watched packet with ewan"))})
(setv optional-walkthroughs {"finish-voice" (+ common #("ask ewan about the marker" "ask beth about the tap test" "ask ewan about the views" "choose the nearby message with ewan" "wait while ava closes the packet with beth" "hear the nearby message with beth"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
