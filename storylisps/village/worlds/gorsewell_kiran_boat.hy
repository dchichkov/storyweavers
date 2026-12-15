"Kiran and Meera compare directions from opposite sides."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) kiran (village.fact "kiran-patel") boat (village.fact "kiran-patel-toy-boat") meera (village.fact "meera-patel") dev (village.fact "dev-patel") home (village.one kiran.id "home") street (village.one home.id "street") table "boat-view-table" strip "boat-direction-strip" cue "boat-view-cue")
(assert (= (boat.one "owner") kiran.id))
(assert (boat.allowed? "lend" kiran.id))
(assert (not (boat.allowed? "take" meera.id)))
(assert (in kiran.id (meera.targets "sibling")))
(assert (in kiran.id (dev.targets "child")))
(assert (= (get boat.fields "use") "float"))
(setv entry-room street.id anchor-facts #("kiran-patel-toy-boat" "kiran-patel" "meera-patel" "dev-patel" "gorsewell-23-well-steps" "well-steps"))
(defn result [w] (cond (in "name-end" w.story) "Kiran and Meera named the end by the door instead of using an left or right without a place. The boat stayed in place." (in "same-end" w.story) "Kiran and Meera stood on the same side and used left and right from that shared place. The boat stayed in place." True "Kiran and Meera have not settled how to describe the boat's ends."))
(defn views [w] (if (in "compare" w.story) "From opposite sides, Kiran saw the door end on the left while Meera saw that same end on the right. The boat did not move." "The two views have not yet been compared."))
(setv story-type
 (connected-story "The Same End of the Boat" street.id
  "Kiran has brought their wooden toy boat to a table on Well Steps. Meera stands on the other side and says its door end is on the right. Kiran says that same end is on the left. Dev suggests checking whether the boat moved or their places differ. They can keep opposite places and name the end by the door, or stand together and use left and right from one shared side."
  "Compare both views without moving the boat, then agree how to give a clear direction."
  {"name-end" #("door-end" "They named the end by the door.") "same-end" #("shared-side" "They used left and right from one side.")}
  #((Beat "heard" "ask-boat" kiran.id
      "Kiran places their own toy boat on a small table. ‘I said the door end is on my left, but Meera says it is on her right.’ Meera points to the same end. Dev asks Kiran to leave the boat still while each person shows where they stand. Kiran agrees; the boat remains theirs and nobody needs to take it."
      "Kiran and Meera disagree about left and right for the same end." :reveal #(#(table street.id) #(boat.id table)) :pattern "ask ?thing about the boat")
    (Beat "check-kiran" "check-kiran" kiran.id
      "Kiran stands on one side of the table and points to the boat end nearer the door. From here that end is on the left. Dev asks Kiran to keep pointing while Meera looks from the other side. The boat stays in the same place."
      "Kiran sees the door end on the left from their side." :after #("heard") :pattern "check the first view with ?thing")
    (Beat "compare" "compare-view" meera.id
      "Meera stands opposite Kiran and points to the end Kiran is still pointing to. From her side it is on the right. ‘We were both pointing to this end,’ she says. Kiran sees that the toy did not turn. Dev asks them to describe their own positions before calling either answer wrong."
      "The same end is left for Kiran and right for Meera." :after #("check-kiran") :pattern "compare the other view with ?thing")
    (Beat "heard-choice" "ask-choice" dev.id
      "Dev offers two ways to make the next direction clear. The pair can stay opposite and name the end by the nearby door, or stand on one side together and use left and right from that shared place. The first needs a useful fixed reference; the second needs both people to move to the same side. Kiran chooses what to try."
      "The pair can name a fixed reference or share one viewing side." :after #("compare") :pattern "ask ?thing about the two directions")
    (Beat "detail-owner" "detail-owner" kiran.id
      "Kiran says the wooden toy boat is theirs and was brought from home. They can lend it, but Meera does not need to take it to point at an end. Kiran agrees to leave it on the small table while they compare, then take it back when the game is done."
      "The group discussed owner." :after #("heard-choice") :pattern "ask ?thing about owning the boat")
    (Beat "detail-door" "detail-door" dev.id
      "Dev points to a nearby door visible from both sides of the table. It gives them a shared reference for this particular setup. If the table moved elsewhere, they would need another reference or a new shared standing place. No one needs to enter the home behind the door."
      "The group discussed door." :after #("heard-choice") :pattern "ask ?thing about the door")
    (Beat "detail-left" "detail-left" kiran.id
      "Kiran points to the end near the door and says it is on their left from their side. Dev asks them to keep pointing while Meera looks. Kiran agrees not to turn the boat. That way the group can see whether they are talking about the end or the place from which each person looks."
      "The group discussed left." :after #("heard-choice") :pattern "ask ?thing about the first left")
    (Beat "detail-right" "detail-right" meera.id
      "Meera points to the very end Kiran names, but sees it on her right from the opposite side. She asks Kiran whether they moved the toy. Kiran says no and points to the table marks. Meera sees they have been describing the same end from different sides."
      "The group discussed right." :after #("heard-choice") :pattern "ask ?thing about the other right")
    (Beat "detail-opposite" "detail-opposite" dev.id
      "Dev stands where he can see both Kiran and Meera. Their faces point toward each other across the table, so the direction to the door end is left for one and right for the other. He asks each to name their standing place with the direction before saying the other person is wrong."
      "The group discussed opposite." :after #("heard-choice") :pattern "ask ?thing about opposite sides")
    (Beat "detail-move" "detail-move" kiran.id
      "Kiran asks whether turning the boat would make the two directions agree. Dev says turning it changes which end lies near the door, but people still face opposite ways. They leave the toy still for this test so they can compare the views without changing both the object and the place."
      "The group discussed move." :after #("heard-choice") :pattern "ask ?thing about moving the boat")
    (Beat "detail-strip" "detail-strip" meera.id
      "Meera suggests a separate paper strip saying “end by the door.” The words let her and Kiran point to the same end from opposite sides. Kiran asks that no paper be stuck onto the toy. Meera agrees to put the strip beside the table, not on the boat."
      "The group discussed strip." :after #("heard-choice") :pattern "ask ?thing about the door strip")
    (Beat "detail-shared" "detail-shared" kiran.id
      "Kiran says Meera could walk around and stand beside them. Then left and right would be said from the same place. Meera is willing, though she would rather not have to move every time they describe the toy. A paper cue can mark the side they agreed to use."
      "The group discussed shared." :after #("heard-choice") :pattern "ask ?thing about a shared side")
    (Beat "detail-cue" "detail-cue" dev.id
      "Dev offers a small paper cue for the standing place. It is not a mark on Kiran’s boat. If both use that side, they can say “left from this place” and check the same end. A person who stands opposite must not assume those words describe their own left."
      "The group discussed cue." :after #("heard-choice") :pattern "ask ?thing about the side cue")
    (Beat "detail-both" "detail-both" meera.id
      "Meera says her first answer was right from her side. Kiran says theirs was right from the other side. Dev agrees because both pointed to the same end and named their own view. The missing part of the directions was where each person stood."
      "The group discussed both." :after #("heard-choice") :pattern "ask ?thing whether both were right")
    (Beat "detail-water" "detail-water" kiran.id
      "Kiran says the toy boat can float, but this is a game about describing its ends on the table. They do not need to put it in water or move it for the view test. Meera asks first before touching the toy; Kiran says pointing is enough today."
      "The group discussed water." :after #("heard-choice") :pattern "ask ?thing about using water")
    (Beat "detail-path" "detail-path" dev.id
      "Dev checks that the small table leaves room for people to pass on Well Steps. He asks Meera to walk around the safe clear side if they choose a shared view. The group can stop and make room for another person. Kiran will take the toy off the table afterward."
      "The group discussed path." :after #("heard-choice") :pattern "ask ?thing about the path")
    (Beat "detail-cost" "detail-cost" meera.id
      "Meera says “end by the door” works from both sides here, but depends on a door both people can identify. A left-right direction from one side needs both people to know or use that standing place. Kiran says neither changes the boat; each needs a clear reference."
      "The group discussed cost." :after #("heard-choice") :pattern "ask ?thing what each direction needs")
    (Beat "detail-future" "detail-future" kiran.id
      "Kiran imagines taking the boat to a table without the same door. Meera says the old door strip would no longer be enough. They could name a different fixed feature or stand on one side again. Dev asks them not to treat this one table as every possible view."
      "The group discussed future." :after #("heard-choice") :pattern "ask ?thing about another table")
    (Beat "detail-choice" "detail-choice" dev.id
      "Dev says Kiran can choose the method for today’s toy. The door reference lets them stay opposite; the shared side makes left and right agree for them. Meera says she can use either if the place is named. Kiran asks to try the method before they finish."
      "The group discussed choice." :after #("heard-choice") :pattern "ask ?thing which method helps")
    (Beat "name-choice" "choose-name" kiran.id
      "Kiran chooses to stay on their side. Meera stays opposite. Kiran places a separate paper strip beside the table and writes ‘end by the door’ on it. The strip is not stuck to the boat. Meera points to the correct end from her side; both can use the same words without sharing left and right."
      "Kiran chose the door as a shared reference." :after #("heard-choice") :group "direction" :reveal #(#(strip table)) :pattern "choose the door end with ?thing")
    (Beat "name-check" "check-name" meera.id
      "Dev asks Meera to point to the end named on the strip. She points to the door end; Kiran confirms it from the other side. Meera says the words would need changing if the table moved to a place without that door. The boat itself has not been turned or marked."
      "Both found the end by the door from opposite sides." :after #("name-choice") :pattern "check the door end with ?thing")
    (Beat "name-end" "finish-name" kiran.id
      "Kiran picks up their boat and keeps the separate direction strip. Meera likes being able to stay opposite while using a reference both can see. The words name this table and door; they do not claim that left and right are the same from both sides. Dev puts the table clear of the path."
      "The door-end direction worked from both sides." :after #("name-check") :reveal #(#(boat.id kiran.id) #(strip kiran.id)) :pattern "finish the door direction with ?thing")
    (Beat "same-choice" "choose-side" kiran.id
      "Kiran chooses a shared side. Meera walks around the table to stand beside them. The boat has not moved. Both now point to the door end on their left from this shared place. Dev sets a small paper cue at their feet so they can name where the left-right direction applies."
      "Kiran and Meera chose one shared side for left and right." :after #("heard-choice") :group "direction" :reveal #(#(cue street.id)) :pattern "choose the shared side with ?thing")
    (Beat "same-check" "check-side" meera.id
      "Meera points left from beside Kiran, and both identify the door end. Dev asks what would happen if she returned to the opposite side. ‘That end would be on my right again,’ she says. Their cue marks the shared standing place; it does not change the boat."
      "The left direction works from the shared standing place." :after #("same-choice") :pattern "check the shared side with ?thing")
    (Beat "same-end" "finish-side" kiran.id
      "Kiran picks up their toy boat, and Meera takes the separate standing cue. They have to stand together for this left-right instruction, but now know why their first answers were different. The boat was never turned. Dev puts the table clear of the path."
      "The pair used a shared side and kept the boat unchanged." :after #("same-check") :reveal #(#(boat.id kiran.id) #(cue meera.id)) :pattern "finish the shared side with ?thing"))
  :rooms [street.id] :cast {kiran.id street.id meera.id street.id dev.id street.id}
  :props {boat.id kiran.id table None strip None cue None}
  :local {table (Entity "feature" "the boat view table" #("table") "A small table near a door with room to stand on both sides.") strip (Entity "item" "the door end strip" #("direction strip" "strip") "A separate strip naming the boat end by the door.") cue (Entity "item" "the shared side cue" #("side cue" "cue") "A paper cue marking the shared viewing side.")}
  :fixtures [boat.id table strip cue] :aliases {kiran.id #("kiran") meera.id #("meera") dev.id #("dev")}
  :answers {"why did the directions differ" views "how did they agree on a direction" result "where is kiran's boat" (fn [w] (at-item w boat.id)) "where is the direction strip" (fn [w] (at-item w strip)) "where is the side cue" (fn [w] (at-item w cue))} :village village))
(defclass BoatViews [story-type]
 (defn description [self item]
  (if (= item boat.id)
   (cond (in "name-choice" self.story) "Kiran's boat stayed still; a separate strip names the end by the door." (in "same-choice" self.story) "Kiran's boat stayed still; Kiran and Meera used one shared side to name left and right." True "Kiran's wooden toy boat is still on the table, with one end nearer the door.")
   (.description (super) item))))
(setv story-type BoatViews)
(setv walkthroughs {"name-end" #("ask kiran about the boat" "check the first view with kiran" "compare the other view with meera" "ask dev about the two directions" "choose the door end with kiran" "check the door end with meera" "finish the door direction with kiran") "same-end" #("ask kiran about the boat" "check the first view with kiran" "compare the other view with meera" "ask dev about the two directions" "choose the shared side with kiran" "check the shared side with meera" "finish the shared side with kiran")})
(setv optional-walkthroughs {"same-end" #("ask kiran about the boat" "check the first view with kiran" "compare the other view with meera" "ask dev about the two directions" "ask kiran about owning the boat" "ask dev about the door" "ask kiran about the first left" "ask meera about the other right" "ask dev about opposite sides" "ask kiran about moving the boat" "ask meera about the door strip" "ask kiran about a shared side" "ask dev about the side cue" "ask meera whether both were right" "ask kiran about using water" "ask dev about the path" "ask meera what each direction needs" "ask kiran about another table" "ask dev which method helps" "choose the shared side with kiran" "check the shared side with meera" "finish the shared side with kiran")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
