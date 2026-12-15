"Four Empty Boxes"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      pantry (village.fact "dovecote-pantry") table (village.fact "dovecote-pantry-checking-table")
      marker (village.fact "dovecote-pantry-checking-table-place-marker") anna (village.one pantry.id "stewards")
      cora (village.fact "cora-yu") em (village.fact "em-daw") arch (village.one pantry.id "street")
      row (village.fact "pear-tree-row") boxes "four-practice-boxes" stack "narrow-practice-stack"
      line "wide-practice-row" note "pantry-lesson-note")
(assert (= "staff" (get pantry.fields "access") (get table.fields "access")))
(assert (= pantry.id (table.one "building") (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) table.id))
(assert (pantry.allowed? "manage" anna.id))
(assert (marker.allowed? "shift" anna.id))
(assert (= anna.id (cora.one "parent")))
(assert (in em.id (anna.targets "neighbor")))
(assert (in row.id (arch.targets "joins")))
(defn lesson-answer [w]
  (cond (in "finish-stack" w.story) "The practice boxes form a narrow stack; lower lids need lifting to see." (in "finish-row" w.story) "The practice boxes form a wider row with all four lids visible." (in "choose-stack" w.story) "The group chose a narrow stack to show the width saving." (in "choose-row" w.story) "The group chose a visible row to show all four lids." True "The group has not chosen an arrangement."))
(defn table-answer [w]
  (cond (in "ask-marker" w.story) "The pantry marker stays on its shelf at the staff checking table." True "The pantry checking table is staff-only."))
(defn count-answer [w]
  (cond (in "ask-lids" w.story) "Four boxes can be present even when only the top lid is visible." True "The group has not compared the lids yet."))
(defn real-answer [w]
  (cond (in "ask-real" w.story) "The outside boxes show space and what people can see, not the weight of real donations." True "The group has not discussed real supplies."))

(setv story-type
 (connected-story "Four Empty Boxes" arch.id
 "Anna holds the pantry door with her foot and sets four empty boxes on the board outside. ‘Can you leave Em something to try before I go back in?’ she asks. Cora holds one box over another and looks at the lid about to disappear. Em is coming along Stone Arch."
 "Test the two arrangements and choose one lesson for the next worker."
 {"finish-stack" #("finish-stack" "A narrow stack saves width but hides lower lids.") "finish-row" #("finish-row" "A wider row shows all four lids at once.")}
 #(
  (Beat "ask-anna" "ask-anna" anna.id
   "Anna comes out of the staff pantry to Stone Arch with four empty practice boxes. ‘Cora and I are making a way to show where a box goes while I check it,’ she says. ‘The Checking Table is inside for staff. We can try the paper boxes on this board outside without using the table or taking any pantry supplies.’ Em has offered to read the result. Anna asks the group to test both arrangements before deciding what to show."
   "Anna brought four empty practice boxes outside; the pantry table remains staff-only." :pattern "ask ?thing about the boxes")
  (Beat "ask-cora" "ask-cora" cora.id
   "Cora slides the bottom box out and puts it at the far end of the board. The other three come down one at a time. ‘Now I can read the lids,’ she says. Anna puts her hand in the space where she usually sets down a bag. The last box is in the way. Cora looks back at the pile. ‘Which job do we want Em to try?’"
   "Cora compared a narrow pile with a wider row of four visible boxes." :pattern "ask ?thing about the two arrangements" :after #("ask-anna"))
  (Beat "ask-em" "ask-em" em.id
   "Em looks at Cora's row. ‘If the aim is to see each lid, tell me that before I stack them,’ they say. Anna agrees that a person may make a neat pile for one task and accidentally hide something needed for another. Em offers to try the instruction without being told which arrangement Cora prefers. The group will make a clear way to explain the task before asking Em to arrange the boxes."
   "Em wants to know whether the task is to save width or see every lid." :pattern "ask ?thing about the task" :after #("ask-cora"))
  (Beat "test-board" "test-board" anna.id
   "Anna brings the four empty boxes to the public board beside the pantry entrance. She keeps the staff door clear. Cora stacks the boxes, then sets them in a row. The pile leaves a wide strip of board unused; the row lets Em see all four lids at once. Anna asks Cora to return them to the middle before choosing. Nothing about this test changes the Checking Table inside the pantry or its place marker."
   "The practice board showed the width cost of a row and the hidden lids in a stack." :pattern "test the board with ?thing" :after #("ask-em"))
  (Beat "choose-stack" "choose-stack" anna.id
   "The group chooses a narrow stack lesson. Anna asks Cora to place the four empty boxes in one pile while Em watches how much board remains free. ‘We are saving width, not checking every lid at once,’ Anna says. This early choice makes the stack the example for the next worker; the group will not claim its hidden lids are all visible. Cora keeps the top box light enough to lift without moving the pantry marker."
   "The group chose a stack that saves width but hides the lower lids." :pattern "choose the narrow stack with ?thing" :after #("ask-em") :group "layout" :reveal #(#(boxes stack)))
  (Beat "choose-row" "choose-row" anna.id
   "The group chooses a visible row lesson. Anna asks Cora to place the four empty boxes side by side while Em checks that each lid can be seen. ‘We are using more width so we can see the lids,’ Anna says. This early choice makes the row the example for the next worker; the group will not claim it uses the same narrow space as a stack. Cora keeps the row on the public board and away from the staff door."
   "The group chose a row that shows all lids but uses more width." :pattern "choose the visible row with ?thing" :after #("ask-em") :group "layout" :reveal #(#(boxes line)))
  (Beat "try-stack" "try-stack" cora.id
   "Cora stacks the boxes and leaves the other side of the board clear. Em can reach the top lid but cannot see the lower ones until Cora lifts each box in turn. Anna asks Em what the stack proves. ‘That all four can fit in a narrow space. It doesn't show me four lids at once,’ Em replies. Cora puts the top box back only after Em has seen the lower one. The lesson keeps the limit with the result."
   "Em checked that the stack saves width but requires boxes to be lifted to see lower lids." :pattern "try the stack with ?thing" :after #("choose-stack"))
  (Beat "try-row" "try-row" cora.id
   "Cora lays the boxes side by side and points to each lid. Em can see all four without lifting one, but the row reaches the far mark on the practice board. Anna asks what the row proves. ‘That I can see each lid here. It doesn't leave the narrow space the pile did,’ Em says. Cora keeps the entrance side of the board clear and counts the four boxes once more."
   "Em saw all four lids in a row and noticed the extra width it used." :pattern "try the row with ?thing" :after #("choose-row"))
  (Beat "finish-stack" "finish-stack" anna.id
   "Anna writes SAVE WIDTH. LIFT TO SEE LOWER LIDS and sets the note beside the stack. Em puts a hand on the clear part of the board. ‘I'll show them what that space is for.’ Anna leaves Em with the boxes and goes back inside to the checking table."
   "The practice stack remains with a note that lower lids need to be lifted to see." :pattern "finish the stack lesson with ?thing" :after #("try-stack") :group "ending" :reveal #(#(note arch.id) #(anna.id table.id)))
  (Beat "finish-row" "finish-row" anna.id
   "Anna writes FOUR LIDS VISIBLE. USES MORE WIDTH and sets the note beside the row. Em runs a finger along the boxes and makes room for someone to stand beside them. Anna leaves Em to show the next worker and goes back inside to the checking table."
   "The practice row remains with a note that it uses more width." :pattern "finish the row lesson with ?thing" :after #("try-row") :group "ending" :reveal #(#(note arch.id) #(anna.id table.id)))
  (Beat "ask-marker" "ask-marker" anna.id
   "You ask whether the marker from the Checking Table can be brought out as a game piece. Anna says it belongs to the pantry and stays by the staff table. She may shift it when she works, but she returns it to its shelf. ‘The board and boxes outside are our practice pieces. The marker inside says where the real checking place is,’ she explains. The player stays on the public path and does not enter the pantry."
   "Anna kept the pantry marker on its shelf at the staff checking table." :pattern "ask ?thing about the table marker" :after #("ask-anna"))
  (Beat "ask-lids" "ask-lids" cora.id
   "Cora closes all four empty lids and asks you to count them from above. In the row you can point to each one. In the stack you see only the top. Em says a hidden lid is not missing, but a person cannot check its mark from that view. Cora repeats the distinction: ‘Four boxes can be there even when only one lid is visible.’ They separate the boxes again before the choice."
   "Cora distinguished a hidden lid from a missing box." :pattern "ask ?thing about the lids" :after #("ask-cora"))
  (Beat "ask-width" "ask-width" em.id
   "Em puts a finger at each end of the row on the board. Anna asks whether that distance is a width or a count. ‘It is the space across the board. The count is still four,’ Em says. Cora brings the boxes closer but leaves their edges visible. The row becomes shorter, though it remains wider than the single stack. They do not give either width a number because they have not measured it."
   "Em distinguished the width of the arrangement from the count of four boxes." :pattern "ask ?thing about the width" :after #("ask-em"))
  (Beat "ask-real" "ask-real" anna.id
   "You ask whether a lesson with empty paper boxes tells Anna the weight of real donations. ‘No. I can use it to talk about space and what a person can see. Real supplies have their own labels and weight,’ she says. Cora places the practice boxes apart from the staff door. Anna will check actual donations inside using her usual routine inside; the outside game does not replace that work."
   "Anna limited the outside lesson to space and what people can see, not real donation weights." :pattern "ask ?thing about real supplies" :after #("test-board"))
  (Beat "ask-fall" "ask-fall" cora.id
   "Cora makes a two-box pile and taps the board lightly. One box slides. She straightens it and asks Em to hold the board steady before adding another. Anna says they can stop at two if the pile does not stay upright; nobody needs a taller stack to prove they were right. The empty boxes return to the middle before the group chooses. The test asks whether the arrangement can be handled, not whether someone can catch a falling donation."
   "Cora practiced a small stack and agreed to stop if it would not stay upright." :pattern "ask ?thing about a stack falling" :after #("test-board"))
  (Beat "ask-next" "ask-next" em.id
   "Em asks what the next worker should do if their table is narrower than the practice board. Anna says they should check their own space rather than copy the example by eye. Cora offers to write the task beside the boxes: save width or see every lid. Em can ask the worker which task matters first. The outside board is a teaching example, not a measurement of the indoor table."
   "Em will ask the next worker which task matters and check their actual space." :pattern "ask ?thing about the next worker" :after #("test-board"))
  (Beat "ask-return" "ask-return" anna.id
   "You ask when the empty boxes go back inside. Anna says she can keep the chosen example outside until the next worker has seen it, then gather all four herself. Cora offers to count them before Anna takes them in. Anna agrees, but the practice board will not block the entrance while they wait. The pantry marker stays inside throughout; the paper boxes are a separate scene set."
   "Anna will gather the four practice boxes after the next worker sees them." :pattern "ask ?thing about returning the boxes" :after #("test-board"))
  (Beat "ask-check" "ask-check" cora.id
   "Cora asks Em to read two practice notes: SAVE SPACE and SEE EVERY LID. Em points to the pile for the first and the row for the second. Anna asks whether either note means the other arrangement is wrong. Em says no; the notes name different jobs. Cora decides the final note should include both the chosen benefit and the cost so a future reader can make a fair choice."
   "Cora practiced matching each arrangement with its benefit and its cost." :pattern "ask ?thing to check the notes" :after #("test-board")))
 :rooms [arch.id row.id pantry.id table.id]
 :cast {anna.id arch.id cora.id arch.id em.id arch.id}
 :props {marker.id None boxes arch.id stack arch.id line arch.id note None}
 :local {boxes (Entity "feature" "the four empty boxes" #("boxes") "Four paper practice boxes sit by the pantry door.") stack (Entity "feature" "the narrow stack" #("stack") "A place for the four boxes in a pile.") line (Entity "feature" "the wide row" #("row") "A place for the four boxes side by side.")
         note (Entity "feature" "the lesson note" #("lesson note" "note") "Anna has the paper for the lesson note.")}
 :fixtures [marker.id boxes stack line] :closed [pantry.id table.id] :open-holders {stack "on" line "on"}
 :aliases {anna.id #("anna") cora.id #("cora") em.id #("em")}
 :answers {"lesson" lesson-answer "table" table-answer "count" count-answer "real" real-answer}
 :village village))
(defclass PantryBoxes [story-type]
  (setv import-views {#("dovecote-billy-frame" "frame-width-sketch")
    (ItemView "borrowed-width-sketch" (Entity "item" "Tim's width sketch" #("width sketch" "sketch")
      "Tim marked four centimeters across the inside of his small practice frame; height was not checked."))}
    beats (+ story-type.beats #((Beat "used-width-sketch" "use-width-sketch" cora.id
      "Cora follows Tim's arrows. Then she puts a finger at each end of her row. ‘Here's where I'd start. Here's where I'd stop.’ She stacks the boxes and moves a finger in. Em points at the number on the sketch. ‘Four across here too?’ ‘Four across Tim's frame,’ Cora says. ‘We can see the row takes more of this board. We'd need a ruler to say how much.’ She gives you the sketch back."
      "Cora used Tim's sketch to name the compared edges without using its number for the pantry." :after #("ask-em") :carry #("borrowed-width-sketch") :pattern "show the width sketch to ?thing")))
    answers (| story-type.answers {"how did the width sketch help"
      (fn [w] (if (in "used-width-sketch" w.story) "Cora used Tim's sketch to name the compared edges without using its number for the pantry." "The width sketch has not been used for the box lesson."))}))
  (defn description [self item]
    (cond
      (and (= item note) (= self.ending "finish-stack")) "SAVE WIDTH. LIFT TO SEE LOWER LIDS."
      (and (= item note) (= self.ending "finish-row")) "FOUR LIDS VISIBLE. USES MORE WIDTH."
      True (.description (super) item)))
  (defn beat-blocker [self beat]
    (or (.beat-blocker (super) beat)
      (when (and (in beat.id #("choose-stack" "choose-row"))
                 (not (or (in "test-board" self.story) (in "used-width-sketch" self.story))))
        "Test the board or show Cora the width sketch first.")))
  (defn toward-beat [self id]
    (if (and (in id #("choose-stack" "choose-row")) (in "ask-em" self.story)
             (not (or (in "test-board" self.story) (in "used-width-sketch" self.story))))
      (self.toward-beat (if (self.carried? "borrowed-width-sketch") "used-width-sketch" "test-board"))
      (.toward-beat (super) id))))
(setv story-type PantryBoxes)
(setv entry-room arch.id anchor-facts #("dovecote-pantry-checking-table-place-marker" "dovecote-pantry-checking-table" "dovecote-pantry" "anna-yu" "cora-yu" "em-daw" "stone-arch")
 walkthroughs {"finish-stack" #("ask anna about the boxes" "ask cora about the two arrangements" "ask em about the task" "test the board with anna" "choose the narrow stack with anna" "try the stack with cora" "finish the stack lesson with anna") "finish-row" #("ask anna about the boxes" "ask cora about the two arrangements" "ask em about the task" "test the board with anna" "choose the visible row with anna" "try the row with cora" "finish the row lesson with anna")})
(setv optional-walkthroughs {"finish-row" #("ask anna about the boxes" "ask anna about the table marker" "ask cora about the two arrangements" "ask cora about the lids" "ask em about the task" "ask em about the width" "test the board with anna" "ask anna about real supplies" "ask cora about a stack falling" "ask em about the next worker" "ask anna about returning the boxes" "ask cora to check the notes" "choose the visible row with anna" "try the row with cora" "finish the row lesson with anna")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
