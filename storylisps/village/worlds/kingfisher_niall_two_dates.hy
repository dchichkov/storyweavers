"Niall separates two dates and prepares a public comparison."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) stamp (v.fact "niall-price-date-stamp") niall (v.one stamp.id "owner")
 home (v.one niall.id "home") way (v.one home.id "street")
 store (v.fact "kingfisher-museum-store") road (v.one store.id "street")
 table (v.fact "kingfisher-museum-store-sorting-table") marker (v.fact "kingfisher-museum-store-sorting-table-place-marker")
 drawer (v.fact "kingfisher-museum-store-loan-drawer") tab (v.fact "kingfisher-museum-store-loan-drawer-index-tab")
 rack (v.fact "kingfisher-museum-store-nameplate-rack") peg (v.fact "kingfisher-museum-store-nameplate-rack-rack-peg")
 inventory (v.fact "kingfisher-museum-store-kit-inventory-board")
 first "niall-copy-first" second "niall-copy-second" card "niall-date-card" tray "niall-date-tray" strip "niall-date-strip" stand "niall-date-stand")
(assert (= (stamp.one "owner") niall.id))
(assert (stamp.allowed? "shift" niall.id))
(assert (not (stamp.allowed? "take" "zora-fay")))
(assert (= (v.initial-placement stamp.id) #(home.id "hook")))
(assert (= (get store.fields "access") "staff"))
(assert (store.allowed? "manage" niall.id))
(assert (in road.id (way.targets "joins")))
(for [item [marker tab peg inventory]] (assert (= (item.one "owner") store.id))
 (assert (item.allowed? "shift" niall.id)) (assert (not (item.allowed? "take" "zora-fay"))))

(defn dates-answer [w]
 (if (in "compare-dates" w.story) "The first date is when the drawing was made; the second is when Niall copied and recorded it. They do not identify the same event." "Niall has not yet compared the two dates."))
(defn display-answer [w]
 (cond (in "standing-guide" w.story) "Niall's date card stands on a folded foot based on Fia's guide, with the two dates visible together."
       (in "side-by-side" w.story) "Niall lays the two copies side by side with a card naming the drawing date and the record date."
       (in "ask-first" w.story) "Niall shows the copies one at a time and asks visitors to guess what each date records."
       (in "file-for-later" w.story) "Niall keeps the copies with a separate explanation for a later visit; no display is left outside."
       True "Niall is still preparing the two-date comparison."))
(defn stamp-answer [w]
 (if (in "test-stamp" w.story) "Niall used his own date stamp on a separate record card, not on the old drawing or its copies." "Niall has not yet tested his stamp on the separate card."))
(setv story-type
 (connected-story "The Day It Was Copied" road.id
  (+ "Niall is outside the staff museum store at " (get store.fields "address") ". He has two copies of an old drawing: one carries the day it was made, the other the day he made the copy. A visitor saw the later date and thought the scene itself was new. Niall wants to make the difference visible without letting anyone handle the old drawing. His own date stamp is in his bag. ‘A date can be true,’ he says, ‘and still answer the wrong question.’")
  "Help Niall compare the dates and decide how a visitor should meet the two copies."
  {"side-by-side" #("two-dates-together" "A visitor points to the earlier date and then the later one. ‘The picture is older than the copy,’ they say. Niall leaves the card between them so the next person can make the same comparison.")
   "ask-first" #("a-question-before-the-card" "The visitor guesses both dates mark the drawing. Niall shows the second copy and asks what a record date might mean. The visitor changes the answer after looking, rather than being told before the question begins.")
   "file-for-later" #("an-explanation-kept-with-the-copies" "Niall puts the two copies and their explanation together for a later visit. No one has to guess which date goes with which event when he takes them out again.")}
  #((Beat "ask-niall" "ask-about-dates" niall.id
     "‘The visitor was right to read the date,’ Niall says. ‘The mistake was thinking it told them when the scene was drawn.’ He points to a pencil date at the edge of the first copy and a stamped date on the second. ‘One records the drawing; one records my copy. I want to show both without making either look like a correction of the other.’ You ask whether the original can stay inside. ‘It should,’ he says. ‘The copies are enough for this question.’"
     "Niall wants to distinguish a drawing date from a copy date while keeping the original inside." :pattern "ask ?thing about the dates")
    (Beat "ask-access" "ask-about-store" niall.id
     (+ "Niall points to " store.name ". ‘This is a staff store. Please stay on " road.name "; I'll bring the copies and the record out.’ He checks the inventory board on its hook, then returns with two copies on a separate tray. The board and the original drawing remain inside. ‘I'm responsible for these copies until they go back,’ he says. You help hold the tray on the clear side of the door without going into the workroom.")
     "Niall brings two copies outside and keeps the staff store and original drawing closed to visitors." :after #("ask-niall") :reveal #(#(first road.id) #(second road.id) #(tray road.id)) :pattern "ask ?thing about the store")
    (Beat "read-first" "read-first-copy" first
     "The first copy shows a small landing and a person standing by a rail. In one corner is a date written in pencil. Niall reads the note he brought with it: that date is recorded as the day the drawing was made. He does not say who the person is, because the note does not name them. You put the copy back on the tray with the date visible and leave the original safely inside."
     "The first copy carries the recorded drawing date; the person in the picture is not identified." :after #("ask-access") :pattern "read ?thing")
    (Beat "read-second" "inspect-second-copy" second
     "The second copy shows the same landing and the same person. A stamped date sits on a separate paper edge. Niall says he made that mark when he copied and recorded the drawing. You compare the rail in both images; the drawing itself has not gained a second day just because the copy was made later. Niall asks you to keep the two pieces on the tray so the edges do not become mixed."
     "The second copy's stamped date records the later copying, not a new drawing." :after #("read-first") :pattern "inspect ?thing")
    (Beat "compare-dates" "compare-the-dates" niall.id
     "You place the first date beside the second. Niall names the event for each: the drawing was made on the earlier day; the copy was recorded on the later day. ‘Could a visitor tell which is which without us?’ you ask. Niall turns both dates face up. ‘Not yet. The numbers alone don't say what happened.’ He suggests a separate card that names each event, leaving the copies themselves unchanged."
     "The two dates are true but refer to different events; an explanation is needed." :after #("read-second") :pattern "compare the dates with ?thing")
    (Beat "test-stamp" "test-date-stamp" stamp.id
     (+ "Niall's own " (stamp.attribute "hue" "spring-morning") " date stamp came from its hook at his home. It belongs to him; he holds it while you position a separate blank card. He makes one clear mark and checks it. ‘This would tell me when I made this record card,’ he says. ‘It would not tell me when the drawing was made.’ He puts the stamp back in his bag and leaves the two copies unmarked.")
     "Niall tests his own stamp on a separate card, not on the old drawing or its copies." :after #("compare-dates") :reveal #(#(card road.id)) :pattern "test ?thing")
    (Beat "check-table" "ask-about-sorting-table" niall.id
     (+ "Niall looks into the staff room at the " (marker.attribute "hue" "spring-morning") " place marker on Sorting Table. He explains that it identifies where a worker returns a group of items. It belongs to the store and stays on its shelf. He brings no marker outside; the separate tray is enough for the copies. You ask whether the two papers should touch. ‘They can sit close, but each needs its own label,’ he says.")
     "The staff sorting marker stays in place; each outside copy needs its own label." :after #("test-stamp") :pattern "ask ?thing about the sorting table")
    (Beat "check-drawer" "ask-about-loan-drawer" niall.id
     "Niall checks the loan drawer and its index tab inside the staff store. He explains that the tab points to records of items that have actually been lent. ‘These copies are for a short demonstration; the original has not been lent,’ he says. You suggest a separate note if someone later borrows a copy. Niall agrees, but leaves the existing tab alone and does not make a loan record for a loan that has not happened."
     "The loan index stays in the staff drawer; no loan is recorded for the demonstration." :after #("test-stamp") :pattern "ask ?thing about the loan drawer")
    (Beat "check-rack" "ask-about-nameplate-rack" niall.id
     "Niall points to the rack peg inside the staff room. It belongs to the store and has a place of its own. A nameplate hanging there has a name, but the drawing has no named person in its note. ‘I don't want a visitor to think the two belong together merely because they are nearby,’ he says. You keep the copies on their separate tray outside. The absence of a name remains part of the account."
     "The rack peg remains in place, and the unnamed person in the drawing is not given a guessed identity." :after #("test-stamp") :pattern "ask ?thing about the nameplate rack")
    (Beat "write-labels" "write-event-labels" niall.id
     "On separate strips, Niall writes DRAWING MADE and COPY RECORDED. He places one by each date and asks you to read them without his explanation. You point to the earlier drawing date, then the later copy date. Niall swaps the strips deliberately. You notice the events no longer match the dates and say so. He puts each strip back and adds an arrow from the words to the date it describes."
     "Two event labels connect the earlier drawing date and later copy date to the correct events." :after #("test-stamp") :reveal #(#(strip road.id)) :pattern "write the event labels with ?thing")
    (Beat "ask-visitor" "practice-a-question" niall.id
     "Niall shows you only the later date and asks what it might mean. You guess it marks the scene. He brings out the first copy and asks what changed between the images. The scene is the same; the later mark was added when the copy was made. ‘A guess is useful if I give someone a way to check it,’ Niall says. He keeps both copies ready rather than simply announcing the answer."
     "Niall practices a question that lets a visitor test a guess against both copies." :after #("write-labels") :pattern "practice a question with ?thing")
    (Beat "check-path" "check-the-path" niall.id
     "A person approaches the store door carrying a box. Niall lifts the tray and lets them through. You hold the separate explanation card at the side, not across the doorway. The person passes without touching the copies. ‘If I set this up outside, I need to be able to move it before anyone asks,’ Niall says. He points to a level place on the street side where a visitor can stop without covering the entrance."
     "The copies can be shown at the side of Leat Road while the staff doorway remains clear." :after #("write-labels") :pattern "check the path with ?thing")
    (Beat "discuss-display" "discuss-the-display" niall.id
     "Niall offers three ways to use the copies. ‘We can lay them side by side with both labels. We can show one, invite a guess, and then show the other. Or I can put the explanation away with them for another day.’ He asks you to choose only after checking the path, because the papers cannot stay in the doorway. The answer is not a contest: each method can make the two events clear."
     "Niall offers a side-by-side display, a question first, or filing the explanation for later." :after #("write-labels" "check-path") :pattern "discuss the display with ?thing")
    (Beat "side-by-side" "lay-copies-together" niall.id
     "Niall lays the copies side by side on the tray at the clear street-side place. The DRAWING MADE strip points to the first date; COPY RECORDED points to the second. You read the explanation from the approach without standing in the doorway. Niall checks that the visitor can see both dates at once, then keeps his stamp in his own bag. The original remains in the staff store."
     "Niall shows both copies and event labels together outside the store." :after #("discuss-display") :group "date-display" :reveal #(#(first tray) #(second tray) #(strip tray)) :pattern "lay the copies together with ?thing")
    (Beat "ask-first" "show-one-first" niall.id
     "Niall keeps the second copy under a separate card and shows the visitor the later stamped date. He asks what it might record. After the visitor guesses, he turns the first copy toward them and reveals the event labels. The visitor can compare the same scene and two different events before deciding. Niall waits for the answer rather than supplying it while the visitor is looking."
     "Niall shows the later date first and reveals the comparison after the visitor guesses." :after #("discuss-display" "ask-visitor") :group "date-display" :reveal #(#(first tray) #(second tray) #(card tray)) :pattern "show one copy first with ?thing")
    (Beat "file-for-later" "file-the-explanation" niall.id
     "Niall puts the event strips with their matching copies and adds a short explanation on a separate card. He carries the tray through the staff door and returns the copies to his sorting place. The original has not left the store, and his own stamp goes back in his bag. He can take out the complete comparison for a later visitor without leaving papers in the doorway now."
     "Niall files the two copies with an explanation for a later visit." :after #("discuss-display") :group "date-display" :reveal #(#(first table.id) #(second table.id) #(strip table.id) #(card table.id) #(tray store.id)) :pattern "file the explanation with ?thing"))
  :rooms [road.id way.id home.id store.id table.id drawer.id rack.id] :closed [home.id store.id table.id drawer.id rack.id]
  :cast {niall.id road.id} :props {stamp.id road.id marker.id None tab.id None peg.id None inventory.id None first None second None card None tray None strip None stand None}
  :local {first (Entity "item" "the drawing date copy" #("first copy") "The pencil date records when the drawing was made.") second (Entity "item" "the record date copy" #("second copy") "The stamped date records when Niall copied the drawing.") card (Entity "item" "the separate date card" #("date card") "A separate card can explain the two events.") tray (Entity "feature" "the copy tray" #("tray") "A tray keeps the copies together outside the staff door.") strip (Entity "item" "the event labels" #("labels") "Separate labels identify the drawing and record dates.") stand (Entity "feature" "the standing date card" #("standing card") "A folded card displays both event labels.")}
  :fixtures [stamp.id marker.id tab.id peg.id inventory.id first second card strip] :open-holders {tray "on"}
  :aliases {niall.id #("niall") stamp.id #("date stamp") marker.id #("sorting marker") tab.id #("loan tab") peg.id #("rack peg") inventory.id #("inventory board")}
  :answers {"what do the dates mean" dates-answer "how are the copies shown" display-answer "what did niall stamp" stamp-answer "where is niall's date stamp" (fn [w] (at-item w stamp.id)) "where is the first copy" (fn [w] (at-item w first))}
  :village v))
(defclass TwoDates [story-type]
 (setv import-views {#("kingfisher-fia-fold-guide" "fia-fold-guide") (ItemView "fia-fold-guide-here"
  (Entity "item" "Fia's fold guide" #("fold guide") "Fia drew the paper foot and gave you this separate guide."))}
  beats (+ story-type.beats #((Beat "standing-guide" "make-standing-date-card" niall.id
   "You show Niall Fia's fold guide. He reads her name and follows the arrows to fold a foot on a separate date card. The card stands beside the copies without his hand holding it. He writes DRAWING MADE and COPY RECORDED on its two sides and turns it so both labels can be seen from the approach. ‘Fia's guide gave this card a way to stand,’ he says. The original drawing remains inside and you keep the guide."
   "Niall used Fia's carried guide to make a standing date card beside the two copies."
   :after #("write-labels" "check-path") :carry #("fia-fold-guide-here") :reveal #(#(stand road.id)) :pattern "show the fold guide to ?thing")))))
(setv story-type TwoDates entry-room road.id anchor-facts #("niall-price-date-stamp" "niall-price" "kingfisher-museum-store" "kingfisher-museum-store-sorting-table-place-marker" "kingfisher-museum-store-loan-drawer-index-tab" "kingfisher-museum-store-nameplate-rack-rack-peg" "kingfisher-museum-store-kit-inventory-board"))
(setv walkthroughs {"side-by-side" #("Ask Niall Price about the dates." "Ask Niall Price about the store." "Read the drawing date copy." "Inspect the record date copy." "Compare the dates with Niall Price." "Test Niall's date stamp." "Write the event labels with Niall Price." "Check the path with Niall Price." "Discuss the display with Niall Price." "Lay the copies together with Niall Price.")
 "ask-first" #("Ask Niall Price about the dates." "Ask Niall Price about the store." "Read the drawing date copy." "Inspect the record date copy." "Compare the dates with Niall Price." "Test Niall's date stamp." "Write the event labels with Niall Price." "Check the path with Niall Price." "Discuss the display with Niall Price." "Practice a question with Niall Price." "Show one copy first with Niall Price.")
 "file-for-later" #("Ask Niall Price about the dates." "Ask Niall Price about the store." "Read the drawing date copy." "Inspect the record date copy." "Compare the dates with Niall Price." "Test Niall's date stamp." "Write the event labels with Niall Price." "Check the path with Niall Price." "Discuss the display with Niall Price." "File the explanation with Niall Price.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
