"A Glimpse of Rimmer"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) fish (village.fact "hazelcross-rimmer") spoon (village.fact "hazelcross-rimmer-food-spoon") rosa (village.one fish.id "owner") home (village.one fish.id "home") lane (village.one home.id "street") inez (village.fact "inez-vega") tank "rimmer-view-tank" surface "rimmer-view-surface" weed "rimmer-view-weed" window "rimmer-view-window" drawing "rimmer-tail-drawing" note "rimmer-sighting-note")
(assert (= "fish" (get fish.fields "species")))
(assert (= rosa.id (spoon.one "owner")))
(assert (= fish.id (spoon.one "used-with")))
(assert (= home.id (get (village.initial-placement spoon.id) 0)))
(assert (in inez.id (rosa.targets "neighbor")))
(defn result-answer [w] (cond (in "finish-glimpse" w.story) "Inez made a drawing of the brief tail glimpse through Rosa's window; Rimmer later moved behind the weed." (in "finish-report" w.story) "Inez wrote Rosa's earlier report on a note; she did not claim to see Rimmer herself." True "Inez has not chosen how to record the sighting."))
(defn observation-answer [w] (cond (in "finish-glimpse" w.story) "Inez saw Rimmer's long tail briefly through the window, then lost sight of it behind the weed." (in "ask-report" w.story) "Rosa reported that Rimmer was near the tank surface when she checked; that was an earlier observation." True "Rosa has not yet described her earlier check."))
(defn access-answer [w] "Rimmer stays in Rosa's private home; Rosa offers a view through the window or a report, without inviting entry.")
(setv story-type
 (connected-story "A Glimpse of Rimmer" lane.id
 "On Clock Lane, Inez wants to learn about her neighbor Rosa's fish, Rimmer. Rosa has just seen the fish near the surface inside her home. She can offer a brief view through the window or describe what she saw; Inez wants to record who made each observation."
 "Compare a direct glimpse with Rosa's report, then choose how to record it."
 {"finish-glimpse" #("finish-glimpse" "Inez draws the tail she briefly sees through the window.") "finish-report" #("finish-report" "Inez records Rosa's earlier report without claiming a direct view.")}
 #((Beat "ask-rosa" "ask-rosa" rosa.id
    "Rosa meets her neighbor Inez at the door on Clock Lane. ‘Rimmer is my fish and stays in the tank inside,’ she says. ‘I saw the fish near the surface a moment ago. You can look through the window from outside if you like, or I can tell you what I saw. I cannot promise Rimmer will stay in the same place.’"
    "Rosa offered a window view or a report of her earlier tank check." :pattern "ask ?thing about rimmer" :reveal #(#(window lane.id)))
   (Beat "ask-inez" "ask-inez" inez.id
    "Inez says she would like to remember something about Rimmer, but does not want to claim a view she has not had. She can draw what she sees through the window or write what Rosa reports. Rosa agrees that either record should say who observed it and when. The tank stays in the private home."
    "Inez wants a record that distinguishes her own view from Rosa's report." :pattern "ask ?thing about the visit" :after #("ask-rosa") :reveal #(#(drawing lane.id) #(note lane.id)))
   (Beat "ask-report" "ask-report" rosa.id
    "Rosa says that when she checked inside a moment ago, Rimmer was near the tank surface and moved beside the weed. She did not time the movement. Inez asks whether the fish is still there. Rosa says she has not looked again, so that is not known. Inez writes ‘Rosa saw’ beside a space on the note, leaving the actual record unfinished."
    "Rosa reported an earlier surface sighting without claiming Rimmer is still there." :pattern "ask ?thing what she saw" :after #("ask-inez"))
   (Beat "check-window" "check-window" rosa.id
    "Rosa opens the curtain enough for a view from the public side of the window and asks Inez to remain outside. The tank is inside; the glass and a plant cover part of the view. Rosa has not invited anyone into her home or moved the fish. Inez can see part of the tank but cannot yet say where Rimmer is."
    "Rosa offered a partial window view while keeping the home private." :pattern "check the window with ?thing" :after #("ask-report"))
   (Beat "test-report" "test-report" inez.id
    "Inez practices the words she would write: ‘Rosa saw Rimmer near the surface earlier.’ Rosa says that matches her report. Inez adds that she has not seen the fish herself yet. The note can preserve Rosa's account, but it cannot establish Rimmer's current position. They leave the final note blank while comparing the other choice."
    "Inez repeated Rosa's earlier sighting without claiming a direct view." :pattern "test the report with ?thing" :after #("check-window"))
   (Beat "test-drawing" "test-drawing" inez.id
    "Inez holds a blank drawing card beside the window. She points to the area she can see and leaves the rest of the card blank. Rosa asks whether the card should show Rimmer now. Inez says not until she actually sees the fish. The card is ready for a glimpse, but a blank space is not evidence that the tank is empty."
    "Inez prepared to draw only what she actually sees through the window." :pattern "test the drawing card with ?thing" :after #("test-report"))
   (Beat "compare" "compare" rosa.id
    "Rosa compares the choices with Inez. The report can be written now and clearly named as Rosa's earlier check. Looking through the window may give Inez a direct glimpse, but the fish may move out of sight and the partial view cannot show the whole tank. Rosa accepts either choice and will keep her home closed to visitors."
    "Rosa compared Rosa’s earlier report with her name with a possible partial window view." :pattern "compare the two records with ?thing" :after #("test-drawing"))
   (Beat "agree-limit" "agree-limit" inez.id
    "Inez says she will label a drawing as a window glimpse, or label the note as Rosa's earlier observation. She will not say Rimmer is still at the surface merely because Rosa saw it there before. Rosa agrees to ask before opening the curtain any wider, and Inez will stay on the public side. The group can choose one record."
    "Inez agreed to identify the observer and the time of the sighting." :pattern "agree the record with ?thing" :after #("compare"))
   (Beat "choose-glimpse" "choose-glimpse" inez.id
    "You choose the window view. Rosa agrees to leave the curtain at the offered opening. Inez waits on the public side with the drawing card and watches only the visible part of the tank. Rosa asks her to draw what appears rather than fill in what she thinks must be behind the plant."
    "Inez chose to wait outside for a direct glimpse through the window." :pattern "choose the window view with ?thing" :after #("agree-limit") :group "plan")
   (Beat "finish-glimpse" "finish-glimpse" inez.id
    "Rimmer's long tail briefly appears in the visible part of the tank. Inez draws that tail and labels it ‘window glimpse’; the rest of the card remains blank. The tail moves behind the weed and out of her view. Rosa confirms that the fish is still in the tank, but Inez does not draw its unseen position. She keeps her drawing."
    "Inez drew a brief tail glimpse, then Rimmer moved behind the weed." :pattern "finish the window drawing with ?thing" :after #("choose-glimpse") :group "ending" :reveal #(#(fish.id weed) #(drawing inez.id)))
   (Beat "choose-report" "choose-report" inez.id
    "You choose Rosa's report. Inez stays at the door rather than waiting at the window. She writes ‘Rosa saw Rimmer near the surface earlier’ and leaves the drawing card blank. Rosa agrees that these are her words about the earlier check, not a claim that Inez saw the fish."
    "Inez chose to record Rosa's earlier observation without a direct view." :pattern "choose the report with ?thing" :after #("agree-limit") :group "plan" :reveal #(#(note inez.id)))
   (Beat "finish-report" "finish-report" rosa.id
    "Inez reads the note back and asks Rosa whether it correctly names her as the observer. Rosa confirms it. Inez keeps the note; the drawing card remains blank, and no one claims to know Rimmer's current position. Rosa closes the offered curtain and the fish remains inside the tank."
    "Inez kept a report naming Rosa and did not claim a direct sighting." :pattern "finish the report with ?thing" :after #("choose-report") :group "ending")
   (Beat "ask-neighbor" "ask-neighbor" inez.id
    "Inez says she and Rosa are neighbors, so Rosa has told her about Rimmer before. Today she wants to know which part comes from Rosa and which part she sees herself. Rosa appreciates that distinction: a familiar person's report can be useful without becoming Inez's own observation. They agree to put a name beside whichever record they keep."
    "Inez will distinguish her neighbor Rosa's report from her own view." :pattern "ask ?thing about helping rosa" :after #("ask-inez"))
   (Beat "ask-surface" "ask-surface" rosa.id
    "Rosa repeats what she saw: Rimmer was near the tank surface when she looked. Inez asks whether the fish moved there because it wanted something. Rosa cannot tell that from one look. She can describe the position and movement she saw, but the record should not add a guess about the fish's thoughts."
    "Rosa limited her report to Rimmer's observed position and movement." :pattern "ask ?thing about the surface" :after #("ask-report"))
   (Beat "ask-when" "ask-when" rosa.id
    "Inez asks how long ago the check happened. Rosa says it was just before she came to the door, but she did not use a clock. They write ‘earlier’ rather than inventing a number of minutes. Rosa points out that even a report from a moment ago does not establish where a moving fish is now."
    "Rosa described the sighting as earlier without inventing a clock time." :pattern "ask ?thing when she looked" :after #("ask-report"))
   (Beat "ask-curtain" "ask-curtain" rosa.id
    "Rosa holds the curtain at the opening she offered. Inez can see part of the tank from the public side, while the rest of the home remains private. Rosa says she may close the curtain again after the visit. Inez agrees not to move it or enter the house to get a wider view."
    "Rosa controlled the offered curtain opening and Inez remained outside." :pattern "ask ?thing about the curtain" :after #("check-window"))
   (Beat "ask-blind" "ask-blind" inez.id
    "Inez points to the plant that covers part of the view. She cannot see behind it from the window. Rosa asks if an empty-looking patch proves Rimmer is not in the tank. Inez says no: the fish could be outside the visible patch. She leaves that part of her drawing blank instead of drawing what she guesses is there."
    "Inez distinguished an unseen part of the tank from an empty tank." :pattern "ask ?thing about the hidden view" :after #("check-window"))
   (Beat "ask-report-words" "ask-report-words" inez.id
    "Inez reads ‘Rosa saw Rimmer near the surface earlier’ and points to Rosa's name. Rosa agrees that this reports her earlier check. Inez asks whether she should write ‘I saw’ instead. Rosa says that would change the source. Inez keeps the two versions distinct even though she trusts her neighbor."
    "Inez kept Rosa named as the observer in the proposed report." :pattern "ask ?thing about naming the observer" :after #("test-report"))
   (Beat "ask-draw" "ask-draw" inez.id
    "Inez points to the blank drawing card. If she sees a tail, she can draw a tail; if she sees nothing, she will leave it blank and say she did not see the fish from here. Rosa agrees not to place a picture in Inez's hand and call it an observation. The card is ready, but no glimpse has happened yet."
    "Inez will draw only a detail she actually sees." :pattern "ask ?thing about the blank drawing" :after #("test-drawing"))
   (Beat "ask-tail" "ask-tail" rosa.id
    "Rosa says Rimmer has a long tail and may pass the visible part of the tank. Inez asks whether that means the tail will appear during the visit. Rosa says no: the fish can swim where it chooses. A drawing after a brief view should show the tail Inez saw, not promise the fish will stay visible."
    "Rosa described Rimmer's long tail without promising a view." :pattern "ask ?thing about the tail" :after #("test-drawing"))
   (Beat "ask-spoon" "ask-spoon" rosa.id
    "You ask about Rimmer's food spoon. Rosa says it belongs to her and normally stays on its shelf inside. This visit is about seeing or describing the fish, not feeding it; she will not bring out a portion or move the spoon for the drawing. The visitor has no permission to take the spoon."
    "Rosa kept Rimmer's food spoon at home and did not feed during the visit." :pattern "ask ?thing about the food spoon" :after #("compare"))
   (Beat "ask-limit" "ask-limit" inez.id
    "Inez compares the evidence. Rosa's report can say what Rosa saw earlier, even if Inez never looks through the window. A direct drawing can show only the visible detail and moment Inez observes. Neither would prove where the fish is later. Rosa agrees that naming the observer helps another reader understand the record."
    "Inez explained the different limits of a report and a direct view." :pattern "ask ?thing about the two kinds of record" :after #("compare"))
   (Beat "ask-change" "ask-change" rosa.id
    "Rosa says she can close the curtain or ask Inez to stop looking at any time. Inez can also stop waiting if Rimmer does not appear. They agree to use Rosa's earlier report if a direct view does not happen, but to label it as a report. The visitor does not need to enter the home to make the choice."
    "Rosa and Inez can stop the window wait and retain the earlier report." :pattern "ask ?thing about stopping the view" :after #("agree-limit"))
   (Beat "ask-choice" "ask-choice" inez.id
    "Inez names the choices: wait outside for a possible window view and draw only what appears, or write Rosa's earlier account with her name. Rosa is comfortable with either and keeps the curtain under her control. Inez asks the visitor to choose which record she will make today."
    "Inez accepted either record with the observer clearly named." :pattern "ask ?thing which record to make" :after #("agree-limit"))
   (Beat "ask-home" "ask-home" rosa.id
    "You ask to go inside to see the tank. Rosa says her home is private and she has not invited the visitor in. She offers a partial window view from outside or her own account instead. Inez stays outside too. Neither choice requires moving Rimmer out of the tank."
    "Rosa kept her home private and offered a window view or report." :pattern "ask ?thing about entering" :after #("ask-rosa")))
 :rooms [lane.id home.id] :cast {rosa.id lane.id inez.id lane.id fish.id tank}
 :props {spoon.id None tank home.id surface tank weed tank window None drawing None note None}
 :local {tank (Entity "feature" "Rimmer's tank" #("tank") "Rimmer's tank remains inside Rosa's home.") surface (Entity "feature" "the tank surface" #("surface") "Rosa saw Rimmer near the surface during her earlier check.") weed (Entity "feature" "the tank weed" #("weed") "A plant in the tank can hide part of a view.") window (Entity "feature" "Rosa's window" #("window") "A partial view of the tank from the public side.") drawing (Entity "feature" "Inez's drawing card" #("drawing" "card") "A card for recording only a view Inez has herself.") note (Entity "feature" "Inez's sighting note" #("note") "A note that can name Rosa as the source of an earlier observation.")}
 :fixtures [spoon.id tank surface weed window drawing note] :closed [home.id] :open-holders {tank "in" surface "in" weed "in"} :aliases {rosa.id #("rosa") inez.id #("inez")}
 :answers {"how was rimmer recorded" result-answer "what was observed" observation-answer "who may enter rosa's home" access-answer} :village village))
(setv entry-room lane.id anchor-facts #("hazelcross-rimmer" "hazelcross-rimmer-food-spoon" "rosa-dale" "inez-vega" "hazelcross-31-clock-lane" "clock-lane")
 walkthroughs {"finish-glimpse" #("ask rosa about rimmer" "ask inez about the visit" "ask rosa what she saw" "check the window with rosa" "test the report with inez" "test the drawing card with inez" "compare the two records with rosa" "agree the record with inez" "choose the window view with inez" "finish the window drawing with inez") "finish-report" #("ask rosa about rimmer" "ask inez about the visit" "ask rosa what she saw" "check the window with rosa" "test the report with inez" "test the drawing card with inez" "compare the two records with rosa" "agree the record with inez" "choose the report with inez" "finish the report with rosa")})
(setv optional-walkthroughs {"finish-glimpse" #("ask rosa about rimmer" "ask rosa about entering" "ask inez about the visit" "ask inez about helping rosa" "ask rosa what she saw" "ask rosa about the surface" "ask rosa when she looked" "check the window with rosa" "ask rosa about the curtain" "ask inez about the hidden view" "test the report with inez" "ask inez about naming the observer" "test the drawing card with inez" "ask inez about the blank drawing" "ask rosa about the tail" "compare the two records with rosa" "ask rosa about the food spoon" "ask inez about the two kinds of record" "agree the record with inez" "ask rosa about stopping the view" "ask inez which record to make" "choose the window view with inez" "finish the window drawing with inez")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
