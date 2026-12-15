"A Number Needs an Edge"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      ruler (village.fact "billy-dean-pocket-ruler") billy (village.one ruler.id "owner") home (village.one ruler.id "kept-at")
      tim (village.fact "tim-dean") anna (village.fact "anna-yu") pantry (village.fact "dovecote-pantry")
      arch (village.one pantry.id "street") row (village.fact "pear-tree-row")
      frame "billy-practice-frame" width-guide "billy-width-guide" height-guide "billy-height-guide")
(assert (= "measure" (get ruler.fields "use")))
(assert (= (village.initial-placement ruler.id) #(home.id "hook")))
(assert (ruler.allowed? "lend" billy.id))
(assert (not (ruler.allowed? "take" tim.id)))
(assert (= billy.id (tim.one "parent")))
(assert (= "staff" (get pantry.fields "access")))
(assert (pantry.allowed? "manage" anna.id))
(assert (in row.id (arch.targets "joins")))
(defn guide-answer [w]
  (cond (.get w.positions width-guide) (w.description width-guide)
        (.get w.positions height-guide) (w.description height-guide)
        (in "choose-width" w.story) "The group chose a four-centimeter width. Height remains unchecked."
        (in "choose-height" w.story) "The group chose a six-centimeter height. Width remains unchecked."
        True "No measure has been chosen."))
(defn ruler-answer [w]
  (cond (in "ask-ruler" w.story) "Billy offered his ruler for one measurement and asked for it back." True "Billy has his own pocket ruler."))
(defn frame-answer [w]
  (cond (in "ask-door" w.story) "The small practice frame is not the staff pantry door." True "The group has not compared the frame with the pantry door."))
(defn zero-answer [w]
  (cond (in "ask-zero" w.story) "Tim aligned the printed zero with the inside edge." True "Tim has not practiced the zero mark."))

(setv story-type
 (connected-story "A Number Needs an Edge" arch.id
 "On Stone Arch, Billy and Tim have a small practice frame and Billy's pocket ruler. Anna can help read a guide, but the nearby pantry door is staff-only and is not the practice frame. The group has time to measure one inside edge carefully and leave the other clearly unchecked."
 "Choose and label one measure of the practice opening."
 {"finish-width" #("finish-width" "A four-centimeter width guide remains; height is not checked.") "finish-height" #("finish-height" "A six-centimeter height guide remains; width is not checked.")}
 #(
  (Beat "ask-billy" "ask-billy" billy.id
   "Billy has his own pocket ruler and a small practice frame on Stone Arch. ‘Tim wants a way to tell whether a flat card can pass through an opening without bending,’ he says. ‘We can measure the width of the opening or its height before the neighbor arrives. The frame is ours to practice with; the pantry door over there is not the thing we're measuring.’ Tim asks to make the mark on a separate paper guide once Billy agrees which measurement is useful."
   "Billy offers to measure the width or height of a local practice frame." :pattern "ask ?thing about the frame")
  (Beat "ask-tim" "ask-tim" tim.id
   "Tim holds a card beside the frame. ‘If I turn the card, its long side and short side trade places. I don't know whether I need the width or the height first,’ he says. Billy suggests trying both positions with the card still flat and choosing one measurement to check carefully. Tim asks that any guide say which edge was measured so a reader cannot mistake a width for a height."
   "Tim wants the chosen measurement labeled so it cannot be confused with the other edge." :pattern "ask ?thing about the card" :after #("ask-billy"))
  (Beat "test-card" "test-card" billy.id
   "Billy holds the unmarked card beside the practice frame while Tim turns it through a quarter turn. In one position the short edge lies across the opening; in the other, the long edge does. The card is not pushed through and nothing bends. ‘A number alone won't say which way the card faced,’ Billy says. He asks Tim to point to the edge they would compare before he uses the ruler."
   "The two card positions put different edges across the practice opening." :pattern "test the card with ?thing" :after #("ask-tim"))
  (Beat "ask-anna" "ask-anna" anna.id
   "Anna comes from the staff pantry to the public path when Billy calls. ‘I can use a clear guide to show someone what you measured,’ she says. ‘But don't call this the pantry door. It is your small practice frame.’ She offers to read the guide after they make it. Tim wants to measure the width across the frame; Billy says a height check could help with a tall card instead. They agree there is time to make and check one guide today."
   "Anna will read one labeled guide; the practice frame is not the pantry door." :pattern "ask ?thing about the guide" :after #("test-card"))
  (Beat "ask-card-size" "ask-card-size" tim.id
   "Tim sets the little card beside the practice frame and points to the edge he wants to compare. Billy asks him to leave the card flat on the table. Tim turns it once and sees that the edge he is naming has changed. ‘I should say which way it faces before I read a number,’ he says. Anna agrees that a guide must name the opening as well as the card edge. No one pushes the card into the frame during this check."
   "Tim checked which card edge faces the opening without bending it." :pattern "ask ?thing which card edge to compare" :after #("ask-anna"))
  (Beat "ask-limits" "ask-limits" anna.id
   "Anna asks what a future reader may say after using the guide. Tim suggests, ‘This edge is no wider than the checked opening.’ Billy asks whether that proves the whole card passes. Tim looks at the other blank and says no. Anna repeats the smaller claim and leaves room on the paper for a later check. The group is making one useful guide, not a promise about the full card."
   "Anna practiced saying what one checked edge can and cannot show." :pattern "ask ?thing what one guide proves" :after #("ask-anna"))
  (Beat "choose-width" "choose-width" billy.id
   "Tim chooses the width across the opening. Billy lends his ruler to you for this one measurement and holds the frame steady. You place zero at the inside of one side and read four centimeters at the inside of the other. Billy asks you to return the ruler to his hand before drawing. The early choice commits today's guide to the width; the height will stay not checked, even though it is visible."
   "Billy lent the ruler for the four-centimeter width; height remains not checked." :pattern "choose the width with ?thing" :after #("ask-anna") :group "measurement")
  (Beat "choose-height" "choose-height" billy.id
   "Tim chooses the height of the opening. Billy lends his ruler to you for this one measurement and holds the frame steady. You place zero at the lower inside edge and read six centimeters at the upper inside edge. Billy asks you to return the ruler to his hand before drawing. The early choice commits today's guide to height; the width will stay not checked, even though it is visible."
   "Billy lent the ruler for the six-centimeter height; width remains not checked." :pattern "choose the height with ?thing" :after #("ask-anna") :group "measurement")
  (Beat "try-width" "try-width" tim.id
   "Tim draws a line on the paper labeled WIDTH, then makes a mark at four centimeters with Billy's ruler while Billy holds it for him. Anna reads it without being told. ‘Four across the inside of this practice frame,’ she says. Tim asks her to say what remains unknown. ‘The height,’ she replies. The paper can guide a width comparison, but it cannot establish that a whole card fits in both directions."
   "Tim made a four-centimeter width guide and Anna identified height as unknown." :pattern "try the width guide with ?thing" :after #("choose-width") :reveal #(#(width-guide arch.id)))
  (Beat "try-height" "try-height" tim.id
   "Tim draws a line on the paper labeled HEIGHT, then makes a mark at six centimeters with Billy's ruler while Billy holds it for him. Anna reads it without being told. ‘Six from the lower inside edge to the upper inside edge of this practice frame,’ she says. Tim asks what remains unknown. ‘The width,’ she replies. The paper can guide a height comparison, but it cannot establish that a whole card fits in both directions."
   "Tim made a six-centimeter height guide and Anna identified width as unknown." :pattern "try the height guide with ?thing" :after #("choose-height") :reveal #(#(height-guide arch.id)))
  (Beat "finish-width" "finish-width" billy.id
   "Billy checks that Tim's guide says WIDTH and names the practice frame, then keeps his ruler. Anna uses the paper to compare one card edge across the opening. She does not claim the other measure fits. Tim puts the guide in the small practice frame box for the next learner. The group has one useful checked measure and a clear blank where a height would need its own measurement."
   "The four-centimeter width guide stays with the practice frame; height remains unchecked." :pattern "finish the width guide with ?thing" :after #("try-width") :group "ending" :reveal #(#(width-guide frame)))
  (Beat "finish-height" "finish-height" billy.id
   "Billy checks that Tim's guide says HEIGHT and names the practice frame, then keeps his ruler. Anna uses the paper to compare one card edge against the height of the opening. She does not claim the width fits. Tim puts the guide in the small practice frame box for the next learner. The group has one useful checked measure and a clear blank where a width would need its own measurement."
   "The six-centimeter height guide stays with the practice frame; width remains unchecked." :pattern "finish the height guide with ?thing" :after #("try-height") :group "ending" :reveal #(#(height-guide frame)))
  (Beat "ask-ruler" "ask-ruler" billy.id
   "You ask to take the ruler while Tim thinks. Billy says he owns it and normally keeps it on a hook at home. He will lend it for the selected measurement and wants it back before anyone draws. He opens it to show the zero end, then keeps it in his own hand. Tim says the paper guide can be shared later without lending Billy's ruler a second time. Both agree that the tool and the guide have different owners."
   "Billy offered a one-measurement loan and retained control of his ruler." :pattern "ask ?thing about lending the ruler" :after #("ask-billy"))
  (Beat "ask-zero" "ask-zero" tim.id
   "Tim puts a finger at the inside edge of the practice frame and asks whether the outside edge of the ruler is always zero. Billy shows him the printed zero just inside the end of the ruler. They line that mark up with the frame, not the end of Billy's hand. Tim repeats the action on a blank scrap. He has practiced starting a measurement without yet measuring either width or height."
   "Tim practiced lining up the printed zero with an inside edge." :pattern "ask ?thing about the zero mark" :after #("ask-tim"))
  (Beat "ask-inside" "ask-inside" billy.id
   "Billy points to the thickness of one frame side. ‘If the card must pass through, measure between the inside edges, not across the outside of the wood,’ he says. You point to the two inside edges for the width, then the lower and upper inside edges for the height. Tim confirms which pair each word names. The group can use the same idea for either choice without saying that an outside measure is an opening."
   "Billy distinguished the inside opening from the frame’s outside size." :pattern "ask ?thing about the inside edges" :after #("test-card"))
  (Beat "ask-rotate" "ask-rotate" tim.id
   "Tim turns the card a quarter turn and pauses before the opening. The side that was across the width is now upright. ‘I can measure the card edge that faces the opening, but turning it does not change the frame,’ he says. Anna asks him to keep the card flat rather than force it through to see what happens. Tim agrees. The demonstration compares positions without bending the card or the frame."
   "Tim showed that turning the card changes the edge presented, not the opening." :pattern "ask ?thing to turn the card" :after #("test-card"))
  (Beat "ask-door" "ask-door" anna.id
   "You ask whether this result will describe the service door of the pantry. Anna says no. That door belongs to the pantry and leads to a staff area; today's frame is a local practice piece outside. ‘A guide can teach how to compare an inside edge. It cannot supply a measurement we did not take,’ she says. Billy agrees to put PRACTICE FRAME on the paper. The group leaves the staff door untouched."
   "Anna kept the local practice frame distinct from the staff pantry door." :pattern "ask ?thing about the pantry door" :after #("ask-anna"))
  (Beat "ask-unknown" "ask-unknown" tim.id
   "Tim leaves a blank beneath the two words WIDTH and HEIGHT. You ask if a blank means the opening is too small. ‘No. It means we haven't measured that part,’ he says. Billy asks him to write NOT CHECKED rather than a question mark that might be mistaken for a bad result. Tim practices saying the sentence aloud. Whichever guide they choose will carry a useful limit as well as a number."
   "Tim will label the not checked measure not checked rather than guess its size." :pattern "ask ?thing about the blank" :after #("ask-anna"))
  (Beat "ask-repeat" "ask-repeat" billy.id
   "Billy repeats a measurement on a scrap line to show how he checks his reading. He lines up zero, reads the far end, then lifts the ruler and does it again from the same two edges. Tim asks whether seeing the same number twice proves the frame is square. ‘We know about this line,’ Billy says. He holds the ruler across the other edge. ‘This one needs a check of its own.’"
   "Billy showed that repeating one line does not establish the other measure." :pattern "ask ?thing to show a check" :after #("ask-anna"))
  (Beat "ask-reader" "ask-reader" anna.id
   "Anna practices reading a guide that says only forty. She asks whether the number is a width, a height, or the size of the card. Tim adds WIDTH OF OPENING and PRACTICE FRAME to the spare example. Now she can say what the number refers to without guessing. Billy says the chosen guide will also show which edge of the frame was used, so a future reader can repeat the check."
   "Anna asked for a label naming both the measured measure and the practice frame." :pattern "ask ?thing to practice reading a guide" :after #("ask-anna")))
 :rooms [arch.id row.id]
 :cast {billy.id arch.id tim.id arch.id anna.id arch.id}
 :props {ruler.id billy.id frame arch.id width-guide None height-guide None}
 :local {frame (Entity "feature" "the practice frame" #("frame") "A small practice frame with space to keep a paper guide.")
         width-guide (Entity "feature" "the width guide" #("guide") "The guide reads WIDTH 4 centimeters. Height was not checked.")
         height-guide (Entity "feature" "the height guide" #("guide") "The guide reads HEIGHT 6 centimeters. Width was not checked.")}
 :fixtures [ruler.id] :open-holders {frame "in"}
 :aliases {billy.id #("billy") tim.id #("tim") anna.id #("anna")}
 :answers {"guide" guide-answer "ruler" ruler-answer "frame" frame-answer "zero" zero-answer}
 :village village))
(defclass PracticeFrame [story-type]
  (setv entities (| story-type.entities {"frame-width-sketch"
    (Entity "item" "Tim's width sketch" #("width sketch" "sketch") "Tim marked four centimeters across the inside of his small practice frame; height was not checked.")})
    beats (+ story-type.beats #((Beat "made-width-sketch" "make-width-sketch" tim.id
      "Tim copies the checked width onto a separate slip. He labels it PRACTICE FRAME, WIDTH FOUR, HEIGHT NOT CHECKED, and draws arrows to the two inside edges. ‘The slip can travel without moving my guide from the frame,’ he says. Anna reads it back and confirms that it describes this small frame, not the pantry door. Tim hands you the copy and asks you to keep those limits with it."
      "Tim gave you a portable copy of the checked practice-frame width and its limit." :after #("try-width") :reveal #(#("frame-width-sketch" "pack")) :pattern "ask ?thing for a width sketch")))
    answers (| story-type.answers {"what is on the width sketch" (fn [w] (if (in "made-width-sketch" w.story) "Tim's sketch says the small practice frame is four centimeters wide; its height was not checked." "Tim has not made a width sketch."))})))
(setv story-type PracticeFrame)
(setv entry-room arch.id anchor-facts #("billy-dean-pocket-ruler" "billy-dean" "tim-dean" "dovecote-27-stone-arch" "dovecote-pantry" "anna-yu" "stone-arch")
 walkthroughs {"finish-width" #("ask billy about the frame" "ask tim about the card" "test the card with billy" "ask anna about the guide" "choose the width with billy" "try the width guide with tim" "finish the width guide with billy") "finish-height" #("ask billy about the frame" "ask tim about the card" "test the card with billy" "ask anna about the guide" "choose the height with billy" "try the height guide with tim" "finish the height guide with billy")})
(setv optional-walkthroughs {"finish-width" #("ask billy about the frame" "ask billy about lending the ruler" "ask tim about the card" "ask tim about the zero mark" "test the card with billy" "ask billy about the inside edges" "ask tim to turn the card" "ask anna about the guide" "ask anna about the pantry door" "ask tim about the blank" "ask billy to show a check" "ask anna to practice reading a guide" "ask tim which card edge to compare" "ask anna what one guide proves" "choose the width with billy" "try the width guide with tim" "ask tim for a width sketch" "finish the width guide with billy")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
