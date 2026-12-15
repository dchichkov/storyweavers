"A water mark at the public lodge trough."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) trough (village.fact "paddock-lodge-water-trough") marker (village.fact "paddock-lodge-water-trough-location-marker")
      lodge (village.fact "paddock-lodge") pio (village.fact "pio-kish") aki (village.fact "aki-kish")
      hana (village.fact "hana-kish") street (village.one lodge.id "street")
      stick "trough-level-stick" cup "trough-test-cup" card "trough-level-card" line "trough-second-mark")
(assert (= (get lodge.fields "access") "public"))
(assert (= (get trough.fields "access") "public"))
(assert (= (trough.one "building") lodge.id))
(assert (lodge.allowed? "manage" pio.id))
(assert (= (marker.one "owner") lodge.id))
(assert (marker.allowed? "shift" pio.id))
(assert (in pio.id (aki.targets "parent")))
(assert (in pio.id (hana.targets "parent")))
(setv entry-room street.id anchor-facts #("paddock-lodge-water-trough" "paddock-lodge-water-trough-location-marker" "paddock-lodge" "pio-kish" "aki-kish" "hana-kish" "long-paddock"))
(defn outcome [w]
 (cond (in "add-finished" w.story) "Pio added one cup of water. Aki marked the higher level after it settled; the card keeps both marks."
       (in "look-finished" w.story) "Aki marked the current level without adding water. The full cup is saved for Pio's later check."
       True "The group has not finished its chosen water check."))
(defn first-level [w] (if (in "first-mark" w.story) "Aki marked the water level on a separate stick before any water was added." "The starting water level has not yet been marked."))
(setv story-type
 (connected-story "A Line for the Water" street.id
  "At Paddock Lodge, Pio wants to show Aki and Hana how a water level can change. He has a full cup for a short test at the public Water Trough. Aki wants to see a change; Hana wants a clear mark of the level now. Pio says they can add the cup after a first mark or save it and record only the current level."
  "Mark the starting level, choose what to do with the cup, and record only the level the group actually checks."
  {"add-finished" #("water-added" "Aki marked the level after Pio added one cup.") "look-finished" #("water-saved" "Aki recorded the current level and Pio saved the cup.")}
  #((Beat "heard" "ask-water" pio.id
      "Pio shows a full cup. ‘I can add this to the trough after we mark the level, or keep it for a later check.’ Aki wants to see a change. Hana wants to be sure they can find the first level again. Pio invites the group into the public lodge and says the marker at the trough stays in place."
      "Pio offered one cup for a test or a later check." :pattern "ask ?thing about the water")
    (Beat "enter" "accept-invite" pio.id
      "Pio leads everyone to the public Water Trough. Its location marker belongs to the lodge; Pio can shift it, but this test uses a separate paper stick. Hana holds the blank card while Aki takes the stick. The full cup stays with Pio, and the public path remains clear."
      "The group reached the public trough with a separate stick and card." :after #("heard") :reveal #(#(pio.id trough.id) #(aki.id trough.id) #(hana.id trough.id) #(stick trough.id) #(cup pio.id) #(card hana.id)) :pattern "accept the invitation from ?thing")
    (Beat "first-mark" "mark-first" aki.id
      "Aki holds the stick at the side of the trough. Pio points to the water line, and Hana marks that height on a dry part of the stick. They lift it and check the mark together. ‘This is before we add anything,’ Aki says. Pio keeps the cup full while they decide what to do next."
      "Aki and Hana marked the starting level before adding water." :after #("enter") :pattern "mark the first level with ?thing")
    (Beat "ask-marker-detail" "ask-marker-detail" pio.id
      "Pio points to the Water Trough location marker. It belongs to the lodge, which he manages. He can shift it, but this test uses a separate stick and does not need the marker moved. Aki asks whether the marker is a water level. “No,” Pio says. “It marks the place, not the water.”"
      "The lodge marker identifies the place and stays where it is." :after #("first-mark") :pattern "ask ?thing about the marker")
    (Beat "ask-stick-detail" "ask-stick-detail" aki.id
      "Aki shows Hana which end of the separate stick goes down. They will put that end in the same place for each look. Pio asks them not to draw on the trough itself. Hana can put a mark on a dry part of the stick and copy it onto the card. The lodge marker remains separate."
      "The stick is separate from the trough and the lodge marker." :after #("first-mark") :pattern "ask ?thing about the stick")
    (Beat "ask-first-detail" "ask-first-detail" hana.id
      "Hana points to the line made before any water was added. It shows a level, not the total amount of water in the trough. Aki asks if they can tell how many cups were already there. “Not from this line alone,” Hana says. Pio agrees to label it “first level” rather than invent a number."
      "The first line shows a level, not the starting amount." :after #("first-mark") :pattern "ask ?thing about the first mark")
    (Beat "ask-cup-detail" "ask-cup-detail" pio.id
      "Pio brought one full cup for this test. If he adds it, the cup will be empty and the trough will have that water. If Aki saves it, Pio can use it for a later check. The cup is a small part of the water available at the lodge, not a claim that the whole place has only one cup."
      "The test uses one cup, not all the water at the lodge." :after #("first-mark") :pattern "ask ?thing about the cup")
    (Beat "ask-wait-detail" "ask-wait-detail" pio.id
      "Pio moves his hand near the water without adding anything. A little movement makes the line hard to read. He asks Aki to wait until the surface is still before marking. Hana will hold the card away from the water. The group can take a clear look before deciding whether to add the cup."
      "The group waits for still water before reading a level." :after #("first-mark") :pattern "ask ?thing about settling")
    (Beat "ask-same-detail" "ask-same-detail" aki.id
      "Aki points to the side of the trough where the stick began. If they add water, they will put the same end in the same place for the second look. Hana asks whether turning the stick over would change where the marks appear. Aki keeps the marked side facing them so both lines can be compared."
      "Aki will use the same end and place for a second look." :after #("first-mark") :pattern "ask ?thing about the same place")
    (Beat "ask-card-detail" "ask-card-detail" hana.id
      "Hana writes “first” beside the first level. She leaves room for a second line only if the group adds water and looks again. Aki asks if an empty space looks unfinished. “It shows what we have not done,” Hana says. Pio agrees not to fill it from a guess."
      "The card leaves the second result blank until it is checked." :after #("first-mark") :pattern "ask ?thing about the card")
    (Beat "ask-add-detail" "ask-add-detail" pio.id
      "Pio says he can pour the cup while Aki holds the stick clear. The group will then wait for the water to settle and mark again. Hana asks if removing the mark would undo the pour. Pio says no: the added water stays in the trough, and the empty cup tells them the action happened."
      "Adding the cup changes the water, not just the paper." :after #("first-mark") :pattern "ask ?thing about adding water")
    (Beat "ask-save-detail" "ask-save-detail" aki.id
      "Aki can leave the cup full and make a careful record of the current level. Hana asks whether that shows what a cup would do. Aki says no; it saves water and gives only one level. Pio can use the cup later, but that later action is not part of today’s result."
      "Saving the cup leaves the effect of adding it untested." :after #("first-mark") :pattern "ask ?thing about saving the cup")
    (Beat "ask-path-detail" "ask-path-detail" hana.id
      "Hana walks past the trough and checks that another visitor can use the public lodge. Pio puts the cup on the near side, away from the path. Aki stands where they can see the stick without blocking the entrance. The group will not move the lodge marker to make more room."
      "The group kept the public lodge path clear." :after #("first-mark") :pattern "ask ?thing about the lodge path")
    (Beat "ask-amount-detail" "ask-amount-detail" aki.id
      "Aki points to the first mark. If there is a second line, the two can show whether the water stood higher or lower on this stick. They do not by themselves say the total water in the trough. Pio asks Aki to state the one cup added only if he actually pours it."
      "The lines show levels, not the total starting amount." :after #("first-mark") :pattern "ask ?thing what the lines show")
    (Beat "ask-repeat-detail" "ask-repeat-detail" hana.id
      "Hana says a later look would need its own time and mark. The water may change after the group leaves, so today’s line should not be called a promise about tomorrow. Pio agrees to check again before using the note for a new task. Aki likes having the first result without pretending it lasts forever."
      "A later check needs its own time and mark." :after #("first-mark") :pattern "ask ?thing about a later look")
    (Beat "ask-spill-detail" "ask-spill-detail" pio.id
      "Pio shows Aki how he will hold the cup above the trough if the group chooses to pour. Hana keeps the paper card back from the water. Aki asks what to write if some water misses. “Say what happened,” Pio answers. “Do not call it a full cup added if it was not.”"
      "Pio will report the actual pour rather than assume its result." :after #("first-mark") :pattern "ask ?thing about the cup edge")
    (Beat "ask-choice-detail" "ask-choice-detail" aki.id
      "Aki wants to see a change; Hana likes the clear first line. Pio says both have been heard. Adding the cup will give a second look but use the water in that cup. Saving it leaves the first look and an unanswered question. Aki can choose which result matters today."
      "Aki understands the trade between a changed level and a saved cup." :after #("first-mark") :pattern "ask ?thing what they give up")
    (Beat "choice" "ask-choice" aki.id
      "Aki can ask Pio to add the cup and check a second level, or save the cup and record only the level now. Adding water will use the cup and change the level; saving it gives no second reading today. Hana asks that the card say which one they actually do. Pio waits for Aki's choice."
      "Aki can add the cup for a second look or save it and record the first." :after #("first-mark") :pattern "ask ?thing what to do with the cup")
    (Beat "add-choice" "choose-add" aki.id
      "Aki chooses to add the cup. Pio pours the water into the trough while Aki holds the stick clear. The cup is now empty; the water cannot be put back into it by taking the first mark away. Hana waits for the water to settle before drawing the second line."
      "Pio added one cup and the group waits for the water to settle." :after #("choice") :group "water" :pattern "choose to add the cup with ?thing")
    (Beat "add-check" "mark-second" aki.id
      "When the water is still, Aki puts the same end of the stick at the same place. Hana marks the new line. It is above the first one. Pio asks whether the group should say how much water was in the trough before they began. Aki says no: they know the change and the one cup added, not the starting amount."
      "The second level is above the first after one cup was added." :after #("add-choice") :reveal #(#(line stick)) :pattern "mark the second level with ?thing")
    (Beat "add-finished" "finish-add" pio.id
      "Pio keeps the empty cup and Hana keeps the card with both marks and ‘one cup added’. Aki points to the higher line and then the first line. They can see the change but do not claim a number for the water already there. The lodge marker stays in place."
      "The card records two levels and one cup added." :after #("add-check") :reveal #(#(cup pio.id) #(card hana.id)) :pattern "finish the water test with ?thing")
    (Beat "save-choice" "choose-save" aki.id
      "Aki chooses to save the full cup. Hana writes ‘current level only’ beside the first mark. Pio keeps the cup for his later check. They do not add water just to make a second line; that leaves the trough level unchanged by this test."
      "Aki chose the current level and Pio kept the full cup." :after #("choice") :group "water" :pattern "choose to save the cup with ?thing")
    (Beat "save-check" "check-first" hana.id
      "Hana puts the same end of the stick back at the same place and checks the water line. It meets the first mark. Pio asks whether that proves what a cup would do. ‘No,’ Hana says. ‘We did not add one.’ Aki writes the time of this look on the card."
      "The current level meets the first mark; no cup was added." :after #("save-choice") :pattern "check the first mark with ?thing")
    (Beat "look-finished" "finish-look" pio.id
      "Pio keeps the full cup for a later check. Hana keeps the card marked ‘current level only’. Aki knows where the level is now but has not seen it change. The group returns the separate stick and leaves the lodge marker where it was."
      "The current level is recorded and the cup remains full for later." :after #("save-check") :reveal #(#(cup pio.id) #(card hana.id) #(stick pio.id)) :pattern "finish the level look with ?thing"))
  :rooms [street.id lodge.id trough.id] :cast {pio.id street.id aki.id street.id hana.id street.id}
  :props {marker.id None stick None cup None card None line None}
  :local {stick (Entity "feature" "the level stick" #("stick") "A separate stick for marking the water level.") cup (Entity "item" "the test cup" #("cup") "A full cup Pio brought for the test.") card (Entity "item" "the level card" #("card") "A card for the levels the group checked.") line (Entity "feature" "the second level mark" #("second mark") "A mark above the first after water is added.")}
  :fixtures [marker.id stick cup card line] :open-holders {stick "on"} :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana") trough.id #("trough")}
  :answers {"what happened to the water" outcome "what was marked first" first-level "where is the test cup" (fn [w] (at-item w cup)) "where is the level card" (fn [w] (at-item w card))} :village village))
(defclass TroughStory [story-type]
 (defn description [self item]
  (if (and (= item cup) (in "add-choice" self.story))
    "Pio's test cup is empty after he poured it into the trough."
    (.description (super) item))))
(setv story-type TroughStory)
(setv walkthroughs {"add-finished" #("ask pio about the water" "accept the invitation from pio" "go to paddock lodge" "go to water trough" "mark the first level with aki" "ask aki what to do with the cup" "choose to add the cup with aki" "mark the second level with aki" "finish the water test with pio")
 "look-finished" #("ask pio about the water" "accept the invitation from pio" "go to paddock lodge" "go to water trough" "mark the first level with aki" "ask aki what to do with the cup" "choose to save the cup with aki" "check the first mark with hana" "finish the level look with pio")})
(setv optional-walkthroughs {"add-finished" #("ask pio about the water" "accept the invitation from pio" "go to paddock lodge" "go to water trough" "mark the first level with aki" "ask pio about the marker" "ask aki about the stick" "ask hana about the first mark" "ask pio about the cup" "ask pio about settling" "ask aki about the same place" "ask hana about the card" "ask pio about adding water" "ask aki about saving the cup" "ask hana about the lodge path" "ask aki what the lines show" "ask hana about a later look" "ask pio about the cup edge" "ask aki what they give up" "ask aki what to do with the cup" "choose to add the cup with aki" "mark the second level with aki" "finish the water test with pio")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
