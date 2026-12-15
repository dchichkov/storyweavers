"Ada arranges two practice boxes inside a staff room and reports what she checked."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) room (v.fact "wren-weigh-house-scales-room") house (v.one room.id "building") street (v.one room.id "street") road (v.fact "miller-row") ada (v.one house.id "stewards") jules (v.fact "jules-penn") nora (v.fact "nora-vale") table "scales-places-table" paper "scales-places-paper" side "scales-places-side" back "scales-places-back" work "scales-places-work" rest "scales-places-rest" lower "scales-places-lower-box" upper "scales-places-upper-box" outside-side "scales-places-side-mark" outside-stack "scales-places-stack-mark" report "scales-places-report" note "scales-places-note")
(assert (= (get room.fields "access") "staff"))
(assert (= (get house.fields "access") "staff"))
(assert (house.allowed? "manage" ada.id))
(assert (in jules.id (ada.targets "neighbor")))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("wren-weigh-house-scales-room" "wren-weigh-house" "ada-firth" "jules-penn" "nora-vale" "alder-close" "miller-row"))
(defn access-answer [w] "The Scales Room and Weigh House are for staff. Ada manages the house and goes inside herself; the visitor stays on Alder Close.")
(defn report-answer [w] (cond (in "carry-stack" w.story) "Ada reported moving the upper box to the rest place, then taking the lower box to her work place." (in "lift-upper" w.story) "Ada reported moving the upper box to the rest place; the lower box is still on its floor place." (in "try-lower" w.story) "Ada reported that the lower box cannot be pulled while the upper box rests on it; neither box moved." (in "carry-side" w.story) "Ada reported carrying the lower box directly to her work place; the other box stayed on its separate floor place." (in "checked-stack" w.story) "Ada reported that the upper box is on the lower box and that she can reach it; Jules has heard that report." (in "checked-side" w.story) "Ada reported that the two boxes are side by side and that she can reach each one; Jules has heard that report." (in "stack" w.story) "Ada has put the upper box on the lower box, but has not yet reported a reach check." (in "side" w.story) "Ada has put the boxes side by side, but has not yet reported a reach check." (in "check-start" w.story) "Ada checked that both empty practice boxes began together on the first room floor place and reported this outside." True "Ada has not yet checked and reported the starting places of the boxes."))
(defn choice [w] (cond (in "stack" w.story) "Ada chose to put one box on the other and has made that arrangement inside." (in "side" w.story) "Ada chose to keep the boxes beside each other and has made that arrangement inside." (in "choose-stack" w.story) "Ada chose to try one box above the other; she has not yet moved the box." (in "choose-side" w.story) "Ada chose to try the boxes beside each other; she has not yet moved them." True "Ada has not yet chosen an arrangement for the practice boxes."))
(defn record-answer [w] (cond (in "record-stack" w.story) "Jules marked the checked stacked arrangement on the street paper after Ada reported it." (in "record-side" w.story) "Jules marked the checked side-by-side arrangement on the street paper after Ada reported it." (in "prepare" w.story) "The street paper is blank; no checked arrangement has yet been marked." True "The street paper has not yet been set out."))
(defn purpose [w] (cond
 (and (in "lend-rack-box" w.story) (not (in "return-rack-box" w.story)))
 "Ada lent the upper box to Jules for the Dry Rack. The lower box remains at her work place."
 (in "carry-stack" w.story) "Ada first moved the upper box aside, then took the lower box to her work place; the upper box remains at the rest place." (in "lift-upper" w.story) "The upper box is at the rest place; Ada has not yet taken the lower box to her work place." (in "try-lower" w.story) "The upper box still rests on the lower box; Ada must move it before taking the lower box." (in "carry-side" w.story) "Ada took the lower box directly to her work place; the other box remains on its separate floor place." (in "end-stack" w.story) "The boxes are stacked inside, leaving one floor place open; the street mark records Ada's check." (in "end-side" w.story) "The boxes are beside each other inside, so each has its own floor place; the street mark records Ada's check." (in "record-stack" w.story) "The checked stack is recorded on the street paper; one floor place is open." (in "checked-stack" w.story) "Ada checked the stack; the group has not yet made the street record." (in "record-side" w.story) "The checked side places are recorded on the street paper; each box uses a floor place." (in "checked-side" w.story) "Ada checked the side places; the group has not yet made the street record." True "The group has not finished a checked arrangement and street record."))
(setv story-type (connected-story "A Room Ada Can Enter" street.id
 "Ada manages the staff-only Wren Weigh House. She wants to prepare two empty practice boxes in its Scales Room, where the visitor cannot go. Jules wants each box easy to reach; Nora would like one floor place left open. Ada can check and move the actual boxes herself, then report what she saw outside. A street drawing will record her checked arrangement, not give the visitor access to the room."
 "Hear Ada's actual indoor check, choose an arrangement, and record only what she checks and reports."
 {"end-side" #("two-floor-places" "Ada can carry the lower box directly; the other stays at its floor place.") "end-stack" #("one-floor-place" "Ada must lift the upper box aside before carrying the lower one.")}
 #((Beat "ask-ada" "ask-ada" ada.id
 "Ada meets you, Jules, and Nora on Alder Close. ‘There are two empty practice boxes in the Scales Room. I want to arrange them so I can find and reach them when I need them,’ she says. ‘The room is for staff, so I will go in and report back. You can help me decide what to try without coming inside.’"
 "Ada offered to check the staff room and report on the street." :pattern "ask ?thing about the scales room")
 (Beat "ask-jules" "ask-jules" jules.id
 "Jules asks that Ada be able to reach either practice box without lifting the other one first. ‘Side by side sounds easy to understand,’ he says, ‘but we don't know yet how much floor it uses.’ Ada agrees to check the real boxes. Nora listens; neither visitor claims to see into the room from the street."
 "Jules wants the boxes easy to reach and knows the room has not yet been checked." :after #("ask-ada") :pattern "ask ?thing about reaching the boxes")
 (Beat "ask-nora" "ask-nora" nora.id
 "Nora says she would like one clear floor place for Ada to stand while working. A stack might leave more floor open, but it could put a box too high to reach comfortably. ‘Please don't mark that it works until Ada has actually tried,’ she says. Ada agrees that a drawing outside is a record of a check, not the check itself."
 "Nora wants a clear floor place and an actual reach check." :after #("ask-jules") :pattern "ask ?thing about the floor place")
 (Beat "prepare" "prepare" ada.id
 "Ada puts a blank sheet on a small table on the public street. She points to two empty marks on the paper: one can represent boxes beside each other, the other one above the other. Nothing has been marked as checked. Ada keeps the Weigh House key herself and reminds the group that the staff room is not open to visitors."
 "Ada set out blank street paper and kept the staff-room key." :after #("ask-nora") :reveal #(#(table street.id) #(paper table) #(note table)) :pattern "prepare the street paper with ?thing")
 (Beat "check-start" "check-start" ada.id
 "Ada goes into the staff Scales Room alone and looks at the two empty practice boxes. She returns to the street and says they are together on the first floor place. ‘I have not tried either new arrangement yet,’ she adds. Jules repeats her report so Nora can hear it. The visitor has heard Ada's account; the visitor has not seen inside."
 "Ada checked and reported the one starting floor place." :after #("prepare") :reveal #(#(side room.id) #(back room.id) #(work room.id) #(rest room.id) #(lower side) #(upper side) #(report table)) :pattern "check the starting places with ?thing")
 (Beat "compare" "compare" nora.id
 "Nora points to the blank street paper. ‘Beside each other might make both easy to reach. One above the other might leave a floor place open.’ Jules asks whether she knows which is better inside. ‘Not yet,’ she says. Ada can choose one arrangement and check its reach. Jules agrees to mark only the result Ada actually reports."
 "Nora and Jules compared the possible arrangements without claiming a result." :after #("check-start") :pattern "compare the room plans with ?thing")
 (Beat "choose-side" "choose-side" ada.id
 "Ada chooses to try the boxes beside each other. Jules likes being able to reach either separately; Nora will have to accept that both floor places are in use. The boxes have not moved yet. ‘I will put them in place and come out before we mark anything,’ Ada says."
 "Ada chose the side-by-side plan; the boxes have not yet been moved." :after #("compare") :group "plan" :pattern "choose the side places with ?thing")
 (Beat "side" "side" ada.id
 "Ada enters the staff Scales Room alone. She moves the upper practice box to the place beside the lower one, then returns to the street. ‘Both boxes are now on their own floor places,’ she tells Jules and Nora. ‘I have not yet checked that I can reach each without trouble.’ The street paper is still blank."
 "Ada placed the boxes side by side and returned without a reach report." :after #("choose-side") :reveal #(#(upper back)) :pattern "place the boxes beside each other with ?thing")
 (Beat "checked-side" "checked-side" ada.id
 "Ada goes in again and reaches each empty box from its own floor place. She returns and tells the group she could reach both without lifting either one. Nora asks whether that leaves the second floor place open. ‘No,’ Ada says, ‘both places hold a box.’ Jules hears the actual check and agrees they can record this particular arrangement."
 "Ada checked and reported reach to both side-by-side boxes." :after #("side") :pattern "check reach beside the boxes with ?thing")
 (Beat "record-side" "record-side" jules.id
 "After hearing Ada's report, Jules draws two boxes beside each other on the street paper and marks them checked. He leaves the stacked position blank. Nora reads the mark and says it shows why both floor places are occupied. Ada confirms that the drawing records what she just checked, not permission for anyone else to enter."
 "Jules marked the side-by-side arrangement after Ada's report." :after #("checked-side") :reveal #(#(outside-side paper)) :pattern "mark the side report with ?thing")
 (Beat "carry-side" "carry-side" ada.id
 "Ada says she now needs the lower box at her work place. She goes into the room and carries it there directly; the other box remains on its separate floor place. Returning outside, she tells Jules exactly what she moved. ‘The boxes were beside each other when I checked them,’ she says. ‘The paper records that earlier arrangement, not where the lower box is now.’"
 "Ada carried the lower box directly to the work place." :after #("record-side") :reveal #(#(lower work)) :pattern "carry the lower box from the side with ?thing")
 (Beat "end-side" "end-side" jules.id
 "Jules adds a separate note of Ada's later move beside the drawing. The lower box is at the work place, and the other remains on its own floor place. Ada could take the lower box directly because nothing was on it; the earlier drawing remains useful as a record rather than pretending to show the present room."
 "The lower box reached the work place directly." :after #("carry-side") :reveal #(#(note outside-side)) :pattern "finish the side report with ?thing")
 (Beat "choose-stack" "choose-stack" ada.id
 "Ada chooses to try one box above the other. Nora likes the chance to leave a floor place open; Jules will need Ada to check that she can still reach the upper box. The boxes have not moved yet. ‘I will put them in place and come out before we mark anything,’ Ada says."
 "Ada chose to try a stack; the boxes have not yet been moved." :after #("compare") :group "plan" :pattern "choose the stacked places with ?thing")
 (Beat "stack" "stack" ada.id
 "Ada enters the staff Scales Room alone. She lifts the upper empty practice box onto the lower one, then returns to the street. ‘The second floor place remains open,’ she tells Jules and Nora. ‘I have not yet checked that I can reach the upper box comfortably.’ The street paper is still blank."
 "Ada stacked the boxes and returned without a reach report." :after #("choose-stack") :reveal #(#(upper lower)) :pattern "stack the practice boxes with ?thing")
 (Beat "checked-stack" "checked-stack" ada.id
 "Ada goes in again and reaches the upper empty box while the lower one stays on the floor. She returns and tells the group she can reach it from a comfortable standing place. Jules asks whether the boxes are still separately reachable without touching the stack. ‘No,’ Ada says, ‘one is above the other.’ Nora hears the actual check and agrees they can record this particular arrangement."
 "Ada checked and reported reach to the stacked boxes." :after #("stack") :pattern "check reach to the upper box with ?thing")
 (Beat "record-stack" "record-stack" jules.id
 "After hearing Ada's report, Jules draws one box above the other on the street paper and marks them checked. He leaves the side-by-side position blank. Nora reads the mark and says it shows why one floor place is open. Ada confirms that the drawing records what she just checked, not permission for anyone else to enter."
 "Jules marked the stacked arrangement after Ada's report." :after #("checked-stack") :reveal #(#(outside-stack paper)) :pattern "mark the stack report with ?thing")
 (Beat "try-lower" "try-lower" ada.id
 "Ada goes to take the lower box for her next job. Inside she sees the upper box resting on it. She leaves both in place and returns. ‘I cannot pull the lower one out while the other is on it,’ she tells Jules. ‘I must move the upper one first.’ The checked drawing is still a true record of the stack they tried."
 "Ada refused to pull the lower box while the upper rested on it; neither moved." :after #("record-stack") :pattern "try the lower box under the stack with ?thing")
 (Beat "lift-upper" "lift-upper" ada.id
 "Ada goes back inside and moves the upper box from the lower box to a separate rest place. The lower box remains where it was. She returns and reports both positions to Jules and Nora. ‘Now the lower one is free, but I haven't taken it to my work place yet,’ she says. The street drawing still records the earlier checked stack."
 "Ada moved the upper box to a rest place, freeing the lower one." :after #("try-lower") :reveal #(#(upper rest)) :pattern "move the upper box aside with ?thing")
 (Beat "carry-stack" "carry-stack" ada.id
 "Ada returns to the staff room, carries the freed lower box to her work place, and comes back outside. The upper box stays on the rest place. Jules hears that the lower box has now moved. ‘It took a separate move to free it,’ Ada says. Nora points out that the earlier stack and the new arrangement are different moments."
 "Ada carried the freed lower box to her work place." :after #("lift-upper") :reveal #(#(lower work)) :pattern "carry the freed lower box with ?thing")
 (Beat "end-stack" "end-stack" jules.id
 "Jules adds a separate note of Ada's later moves beside the drawing. The lower box is at the work place, while the upper box is at the rest place. The checked stack left a floor place open, but Ada had to move the upper box before she could use the lower one. The drawing records that earlier check."
 "The lower box reached the work place after the upper was moved." :after #("carry-stack") :reveal #(#(note outside-stack)) :pattern "finish the stack report with ?thing")
 (Beat "detail-access" "detail-access" ada.id "Ada says the Weigh House and Scales Room are staff places. She can go inside as the manager, but has not invited the visitor in. A drawing on the street does not change access." "Ada explained the staff boundary." :after #("ask-ada") :pattern "ask ?thing about entering the room")
 (Beat "detail-first" "detail-first" jules.id "Jules says Ada reported both boxes together on one starting floor place after looking inside. He heard her report outside; he did not see the boxes himself." "Jules separated Ada's observation from his own." :after #("check-start") :pattern "ask ?thing about the first report")
 (Beat "detail-mark" "detail-mark" nora.id "Nora says a mark on the street paper records what Ada reports after a check. Drawing a plan first cannot make an arrangement safe or show that a box is reachable." "Nora explained the limit of the drawing." :after #("prepare") :pattern "ask ?thing about the street paper")
 (Beat "detail-boxes" "detail-boxes" ada.id "Ada says the two boxes are empty practice objects. She will move them herself inside the staff room. A plan for these boxes says nothing about the weight or contents of another box." "Ada explained the practice boxes." :after #("check-start") :pattern "ask ?thing about the practice boxes")
 (Beat "detail-choice" "detail-choice" jules.id "Jules says the side plan uses two floor places and the stack uses one. He wants Ada to test reach before anyone calls either arrangement workable." "Jules compared the two plans." :after #("compare") :pattern "ask ?thing what the choice changes")
 (Beat "detail-report" "detail-report" ada.id "Ada says she will come back and tell the group what she actually did and checked. If she changes the boxes again, the old mark will be a record of an earlier arrangement, not a live view of the room." "Ada explained how she will report the indoor work." :after #("prepare") :pattern "ask ?thing how she will report")
 (Beat "detail-room" "detail-room" nora.id "Nora says the question is where to leave the empty boxes, not how to weigh them. The actual room can hold the practice objects; the street is where this group can discuss the checked result." "Nora explained the two spaces." :after #("ask-nora") :pattern "ask ?thing why the two spaces matter")
 ) :rooms [street.id road.id house.id room.id] :closed [house.id room.id] :cast {ada.id street.id jules.id street.id nora.id street.id} :props {table None paper None side None back None work None rest None lower None upper None outside-side None outside-stack None report None note None}
 :local {table (Entity "feature" "the street table" #("table") "A small table on the public street.") paper (Entity "feature" "the street paper" #("paper") "The paper starts blank and can record Ada's checked report.") side (Entity "feature" "the first room floor place" #("first floor place") "A floor place inside the staff Scales Room.") back (Entity "feature" "the second room floor place" #("second floor place") "Another floor place inside the staff Scales Room.") work (Entity "feature" "the room work place" #("work place") "Ada uses this place for her next job.") rest (Entity "feature" "the room rest place" #("rest place") "A separate place for the upper box while Ada works.") lower (Entity "feature" "the lower practice box" #("lower box") "One empty practice box in the staff room.") upper (Entity "feature" "the upper practice box" #("upper box") "One empty practice box in the staff room.") outside-side (Entity "feature" "the checked side drawing" #("side drawing") "Jules marked the boxes beside each other after Ada's check.") outside-stack (Entity "feature" "the checked stack drawing" #("stack drawing") "Jules marked one box above the other after Ada's check.") report (Entity "feature" "Ada's starting report" #("starting report") "Ada reported that both boxes began together on one floor place.") note (Entity "feature" "the checked plan note" #("note") "A note of the checked room arrangement.")}
 :fixtures [table paper side back work rest lower upper outside-side outside-stack report note] :open-holders {table "on" paper "on" side "on" back "on" work "on" rest "on" lower "on"} :aliases {ada.id #("ada") jules.id #("jules") nora.id #("nora") room.id #("scales room") house.id #("weigh house")}
 :answers {"who may enter the scales room" access-answer "what did ada report" report-answer "what did ada choose" choice "what does the street paper show" record-answer "what is the room plan" purpose "where is the upper practice box" report-answer "what happened to the lower box" purpose} :village v))
(defclass ScalesRoomTwoPlaces [story-type]
 (defn description [self item] (cond (= item paper) (record-answer self) (= item note) (purpose self) True (.description (super) item)))
 (defn play-beat [self beat] (cond (= beat.id "detail-boxes") (.play-beat (super) (beat._replace :reply (+ "Ada says the two boxes are empty practice objects she controls inside the staff room. " (report-answer self)))) (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (purpose self)))) (= beat.id "detail-report") (.play-beat (super) (beat._replace :reply (+ (report-answer self) " " (record-answer self)))) True (.play-beat (super) beat))))
(setv loan-detail "Ada's empty practice box has a broad, flat side.")
(defn upper-position [w]
 (if (and (in "lend-rack-box" w.story) (not (in "return-rack-box" w.story)))
  "Ada lent the upper box to Jules for the Dry Rack. The lower box remains at her work place."
  (report-answer w)))
(defclass ScalesWithLoan [ScalesRoomTwoPlaces]
 (setv entities (| ScalesRoomTwoPlaces.entities
        {upper (Entity "item" "Ada's upper practice box" #("upper box" "practice box" "upper practice box") loan-detail)})
       fixtures (- ScalesRoomTwoPlaces.fixtures #{upper})
       answers (| ScalesRoomTwoPlaces.answers
         {"where is the upper practice box" upper-position
          "what is the room plan" (fn [w] (if (in "lend-rack-box" w.story) (upper-position w) (purpose w)))})
       linked-epilogues #{"return-rack-box"}
       beats (+ ScalesRoomTwoPlaces.beats #(
         (Beat "lend-rack-box" "lend-rack-box" ada.id
          "Ada brings the upper box out from its rest. Jules needs a low support at the Dry Rack for a wet cloth, and she agrees to lend him this empty box. ‘Bring it back once he's done,’ she says. The lower box stays at her work place."
          "Ada lent the upper box after moving it off the stack."
          :after #("carry-stack") :pattern "ask ?thing to lend the upper box to jules" :reveal #(#(upper "pack")))
         (Beat "return-rack-box" "return-rack-box" ada.id
          "Ada takes her upper box from you and puts it back at its rest inside the Scales Room. The lower box is still at her work place, separate from it. Jules's drawing still shows their earlier stack."
          "Ada returned the same upper box to its separate rest."
          :after #("end-stack" "lend-rack-box") :carry #(upper)
          :pattern "return the practice box to ?thing" :reveal #(#(upper rest))))))
 (defn take [self item]
  (when (and (= item upper) (or (not (in "lend-rack-box" self.story)) (in "return-rack-box" self.story)))
    (raise (RuleError "Ada decides who may borrow the practice box.")))
  (.take (super) item))
 (defn play-beat [self beat]
  (.play-beat (super) (if (and (= beat.id "end-stack") (in "lend-rack-box" self.story))
    (beat._replace :reply "Jules leaves the stack drawing and adds a note of the later moves. Ada freed the lower box for her work place. You have the upper box for Jules's Dry Rack." )
    beat))))
(setv story-type ScalesWithLoan)
(setv walkthroughs {"end-side" #("ask ada about the scales room" "ask jules about reaching the boxes" "ask nora about the floor place" "prepare the street paper with ada" "check the starting places with ada" "compare the room plans with nora" "choose the side places with ada" "place the boxes beside each other with ada" "check reach beside the boxes with ada" "mark the side report with jules" "carry the lower box from the side with ada" "finish the side report with jules") "end-stack" #("ask ada about the scales room" "ask jules about reaching the boxes" "ask nora about the floor place" "prepare the street paper with ada" "check the starting places with ada" "compare the room plans with nora" "choose the stacked places with ada" "stack the practice boxes with ada" "check reach to the upper box with ada" "mark the stack report with jules" "try the lower box under the stack with ada" "move the upper box aside with ada" "carry the freed lower box with ada" "finish the stack report with jules")})
(setv stack-steps (get walkthroughs "end-stack")
      optional-walkthroughs {"end-stack" (+ (cut stack-steps None -1)
        #("ask ada to lend the upper box to jules" (get stack-steps -1)))})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
