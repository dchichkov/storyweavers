"Two Ways to Sort Four Pieces"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) tray (village.fact "primrose-potting-house-sand-tray") house (village.one tray.id "building") abel (village.one house.id "stewards") scoop (village.fact "primrose-potting-house-sand-tray-sorting-scoop") street (village.one house.id "street") blythe (village.fact "blythe-pope") rr "sand-rough-round" rs "sand-rough-square" sr "sand-smooth-round" ss "sand-smooth-square" round-bin "sand-round-place" square-bin "sand-square-place" rough-bin "sand-rough-place" smooth-bin "sand-smooth-place" note "sand-sort-note")
(assert (= "staff" (get house.fields "access") (get tray.fields "access")))
(assert (= tray.id (get (village.initial-placement scoop.id) 0)))
(assert (house.allowed? "manage" abel.id))
(assert (scoop.allowed? "shift" abel.id))
(assert (in blythe.id (abel.targets "neighbor")))
(defn result-answer [w] (cond (in "finish-shape" w.story) "Blythe grouped the two round pieces and the two square pieces; Abel kept the shape note." (in "finish-touch" w.story) "Blythe grouped the two rough pieces and the two smooth pieces; Abel kept the touch note." True "Abel and Blythe have not chosen a sort."))
(defn property-answer [w] (if (in "check-pieces" w.story) "The four samples each have a shape and a surface: one rough and one smooth piece of each shape." "The four samples have not all been checked."))
(defn access-answer [w] "The Potting House Sand Tray is for staff; Abel keeps its scoop inside and offers separate pieces outside.")
(setv story-type
 (connected-story "Two Ways to Sort Four Pieces" street.id
 "Outside Primrose Potting House, Abel has brought four separate practice pieces for his neighbor Blythe. They differ in shape and surface. Blythe can sort them by round or square shape, or by rough or smooth touch; Abel wants to check both features before making labels."
 "Feel the four pieces and choose one way to sort them."
 {"finish-shape" #("finish-shape" "The four pieces are grouped by shape.") "finish-touch" #("finish-touch" "The four pieces are grouped by surface.")}
 #((Beat "ask-abel" "ask-abel" abel.id
    "Abel brings four loose practice pieces outside the staff Potting House. ‘The Sand Tray and its sorting scoop stay inside for staff,’ he says. ‘These pieces are separate samples I have offered for a lesson.’ His neighbor Blythe asks to feel their edges and faces before anyone names a group. Abel sets the samples on a low table beside the path."
    "Abel offered four practice pieces outside while retaining the staff Sand Tray and scoop." :pattern "ask ?thing about the pieces" :reveal #(#(rr street.id) #(rs street.id) #(sr street.id) #(ss street.id)))
   (Beat "ask-blythe" "ask-blythe" blythe.id
    "Blythe feels a round edge and then a corner. ‘I can use shape,’ she says. She touches one rough face and one smooth face. ‘Or I can use the surface.’ Abel says each piece has both features, so the group must choose which question the two piles answer. The staff Sand Tray has room for one two-group display, so Abel will take their chosen groups inside afterward. Blythe asks him to check all four with her first."
    "Blythe proposed sorting the same pieces by shape or surface." :pattern "ask ?thing about feeling the pieces" :after #("ask-abel"))
   (Beat "check-round" "check-round" blythe.id
    "Blythe traces the edge of two pieces and finds both round. One face feels rough; the other is smooth. Abel puts them side by side and asks whether round tells him which face is rough. Blythe says no: the two share a shape but differ in surface. They return the samples to the open table."
    "The two round pieces have different surfaces." :pattern "check the round pieces with ?thing" :after #("ask-blythe"))
   (Beat "check-square" "check-square" blythe.id
    "Blythe feels the corners of the other two pieces. Both are square; one face is rough and the other smooth. Abel asks whether a corner alone decides the surface group. She says no and checks the faces separately. The four pieces can now be described by two features without assuming one from the other."
    "The two square pieces also have different surfaces." :pattern "check the square pieces with ?thing" :after #("check-round"))
   (Beat "check-pieces" "check-pieces" abel.id
    "Abel names the four samples as Blythe checks: rough round, smooth round, rough square, smooth square. She matches each description to a piece by feeling its edge and face. ‘Each shape has one of each surface,’ she says. Abel agrees. They have checked these four samples, not every piece the shop might own."
    "Abel and Blythe checked one rough and one smooth piece of each shape." :pattern "check all four with ?thing" :after #("check-square"))
   (Beat "try-shape" "try-shape" blythe.id
    "Blythe sets the rough round and smooth round pieces together, then sets the two square pieces together. Abel asks why the rough and smooth round pieces share a group. ‘Because I chose edges for this sort,’ she says. They return the pieces to the table before trying the other question."
    "Blythe tried two groups by round or square shape." :pattern "try sorting by shape with ?thing" :after #("check-pieces"))
   (Beat "try-touch" "try-touch" blythe.id
    "Blythe sets the rough round and rough square pieces together, then groups the two smooth pieces. Abel asks why the round and square rough pieces share a group. ‘Because this time I chose the faces,’ she says. They return the pieces to the table. Both trials used the same four samples."
    "Blythe tried two groups by rough or smooth surface." :pattern "try sorting by touch with ?thing" :after #("try-shape"))
   (Beat "compare" "compare" abel.id
    "Abel says the shape sort answers ‘which edges are alike,’ while the touch sort answers ‘which faces are alike.’ Each makes two groups of two, but the partners differ. Blythe wants the labels to name the chosen feature so a later learner does not mistake a rough piece for a round one."
    "Abel compared two equally sized sorts with different pieces together." :pattern "compare the two sorts with ?thing" :after #("try-touch"))
   (Beat "agree-label" "agree-label" blythe.id
    "Blythe asks Abel to write the group names only after the visitor chooses. If they choose shape, the names are round and square. If they choose touch, the names are rough and smooth. Abel agrees to keep a note of the chosen question and not label either sort as the only correct one."
    "Blythe and Abel agreed to label the feature used for the chosen sort." :pattern "agree the group labels with ?thing" :after #("compare") :reveal #(#(note abel.id)))
   (Beat "choose-shape" "choose-shape" blythe.id
    "You choose shape. Blythe puts both round pieces at the round place and both square pieces at the square place. Abel writes ‘edge shape’ on the note. The round pair includes one rough and one smooth face; they belong together here because their edges are round."
    "Blythe grouped the pieces by shape and Abel recorded the question." :pattern "choose shape with ?thing" :after #("agree-label") :group "sort" :reveal #(#(rr round-bin) #(sr round-bin) #(rs square-bin) #(ss square-bin)))
   (Beat "finish-shape" "finish-shape" abel.id
    "Abel checks the two round edges and the two square edges with Blythe. Each place has two pieces, and the note says this is an edge-shape sort. Abel carries the two labeled groups into the staff Sand Tray for his next lesson and keeps the note. The staff scoop remains inside."
    "The four pieces remain in round and square groups with a shape note." :pattern "finish the shape sort with ?thing" :after #("choose-shape") :group "ending" :reveal #(#(round-bin tray.id) #(square-bin tray.id)))
   (Beat "choose-touch" "choose-touch" blythe.id
    "You choose touch. Blythe puts both rough pieces at the rough place and both smooth pieces at the smooth place. Abel writes ‘face surface’ on the note. The rough pair includes one round and one square edge; they belong together here because their faces feel rough."
    "Blythe grouped the pieces by surface and Abel recorded the question." :pattern "choose touch with ?thing" :after #("agree-label") :group "sort" :reveal #(#(rr rough-bin) #(rs rough-bin) #(sr smooth-bin) #(ss smooth-bin)))
   (Beat "finish-touch" "finish-touch" abel.id
    "Abel checks the two rough faces and the two smooth faces with Blythe. Each place has two pieces, and the note says this is a face-surface sort. Abel carries the two labeled groups into the staff Sand Tray for his next lesson and keeps the note. The staff scoop remains inside."
    "The four pieces remain in rough and smooth groups with a surface note." :pattern "finish the touch sort with ?thing" :after #("choose-touch") :group "ending" :reveal #(#(rough-bin tray.id) #(smooth-bin tray.id)))
   (Beat "ask-neighbor" "ask-neighbor" blythe.id
    "Blythe says Abel is her neighbor and asked what kind of lesson would be useful to try. She likes finding a piece by touch, but does not assume that rough means round. Abel agrees to let her check before he labels the groups. They can offer a learner either question, provided the note says which one was chosen."
    "Blythe asked her neighbor Abel to check the samples before labeling them." :pattern "ask ?thing about the lesson" :after #("ask-blythe"))
   (Beat "ask-round" "ask-round" blythe.id
    "Blythe traces the first round edge again and then feels its rough face. She finds the other round edge and its smooth face. Abel asks if she can tell the surface by edge alone. Blythe says no; she touches each face before naming it. The first two samples answer the shape question alike but the surface question differently."
    "Blythe checked both faces after finding two round edges." :pattern "ask ?thing about the round pair" :after #("check-round"))
   (Beat "ask-square" "ask-square" blythe.id
    "Blythe finds a corner on each square piece. She feels one rough face and one smooth face. Abel asks her to keep the pieces apart until all four have been named. The square edges match each other, while the faces differ. That makes the same piece available to different groups depending on the question."
    "Blythe checked both surfaces after finding two square edges." :pattern "ask ?thing about the square pair" :after #("check-square"))
   (Beat "ask-count" "ask-count" abel.id
    "Abel points to each sample once as Blythe names it: rough round, smooth round, rough square, smooth square. There are four pieces, not eight; a shape and a surface are two ways to describe one piece. Blythe puts each down after naming it so no piece is counted twice."
    "Abel and Blythe counted four pieces described in two ways." :pattern "ask ?thing about the four pieces" :after #("check-pieces"))
   (Beat "ask-shape-pair" "ask-shape-pair" blythe.id
    "Blythe points to the round pair from the shape trial. One face is rough and one smooth, but both edges are round. She says that is not a mistake: the chosen question was about edge shape. Abel agrees to put that question on the note if the group chooses this sort."
    "Blythe explained why different surfaces can share the round group." :pattern "ask ?thing about the round group" :after #("try-shape"))
   (Beat "ask-touch-pair" "ask-touch-pair" blythe.id
    "Blythe points to the rough pair from the touch trial. One has a round edge and the other a square edge, but both faces are rough. She says that is not a mistake when the question is about surface. Abel agrees to name the face on the note if the group chooses this sort."
    "Blythe explained why different edges can share the rough group." :pattern "ask ?thing about the rough group" :after #("try-touch"))
   (Beat "ask-tray" "ask-tray" abel.id
    "Abel describes the staff Sand Tray inside the Potting House. He can take the two chosen groups in for the next lesson, but it has room for one two-group display at a time. Blythe and the visitor can compare the offered pieces outside while he retains the staff scoop. After the choice he will carry the labeled groups inside himself."
    "Abel will carry one chosen two-group display to the staff Sand Tray." :pattern "ask ?thing about the sand tray" :after #("compare"))
   (Beat "ask-labels" "ask-labels" blythe.id
    "Blythe asks Abel to say the sorting question aloud with the labels. ‘Round and square edges’ names shape; ‘rough and smooth faces’ names touch. Each choice makes two pairs, so the count alone will not tell a learner why the pieces belong together. Abel agrees that the note must say which question they used."
    "Blythe linked each pair of group names to its sorting question." :pattern "ask ?thing about the labels" :after #("agree-label"))
   (Beat "ask-choice" "ask-choice" abel.id
    "Abel offers the visitor the choice: leave a round-and-square display or a rough-and-smooth display for the next staff lesson. Blythe can make either and will check each piece by touch. Abel keeps responsibility for carrying the groups into the Sand Tray; the visitor does not need access to the staff house."
    "Abel accepted either sort and will carry the result to the staff tray." :pattern "ask ?thing which sort to use" :after #("agree-label"))
   (Beat "ask-scoop" "ask-scoop" abel.id
    "You ask to borrow the Sand Tray sorting scoop. Abel says the tray is inside the staff Potting House and the scoop belongs to it. He can move or lend the scoop, but today he has offered only the separate practice pieces outside. Blythe can sort those without entering the house or taking its tool."
    "Abel retained the staff Sand Tray scoop and offered separate samples." :pattern "ask ?thing about the sorting scoop" :after #("ask-abel")))
 :rooms [street.id house.id tray.id] :cast {abel.id street.id blythe.id street.id}
 :props {scoop.id None rr None rs None sr None ss None round-bin street.id square-bin street.id rough-bin street.id smooth-bin street.id note None}
 :local {rr (Entity "feature" "the rough round piece" #("rough round") "A round piece with a rough face.") rs (Entity "feature" "the rough square piece" #("rough square") "A square piece with a rough face.") sr (Entity "feature" "the smooth round piece" #("smooth round") "A round piece with a smooth face.") ss (Entity "feature" "the smooth square piece" #("smooth square") "A square piece with a smooth face.") round-bin (Entity "feature" "the round place" #("round place") "A place for round samples when sorting by shape.") square-bin (Entity "feature" "the square place" #("square place") "A place for square samples when sorting by shape.") rough-bin (Entity "feature" "the rough place" #("rough place") "A place for rough samples when sorting by touch.") smooth-bin (Entity "feature" "the smooth place" #("smooth place") "A place for smooth samples when sorting by touch.") note (Entity "feature" "the sorting note" #("note") "A note naming the chosen sorting question.")}
 :fixtures [scoop.id rr rs sr ss round-bin square-bin rough-bin smooth-bin note] :closed [house.id tray.id] :open-holders {round-bin "on" square-bin "on" rough-bin "on" smooth-bin "on"} :aliases {abel.id #("abel") blythe.id #("blythe")}
 :answers {"how are the pieces grouped" result-answer "what properties were checked" property-answer "who can use the sand tray" access-answer} :village village))
(setv entry-room street.id anchor-facts #("primrose-potting-house-sand-tray" "primrose-potting-house-sand-tray-sorting-scoop" "primrose-potting-house" "abel-nunn" "blythe-pope" "low-meadow")
 walkthroughs {"finish-shape" #("ask abel about the pieces" "ask blythe about feeling the pieces" "check the round pieces with blythe" "check the square pieces with blythe" "check all four with abel" "try sorting by shape with blythe" "try sorting by touch with blythe" "compare the two sorts with abel" "agree the group labels with blythe" "choose shape with blythe" "finish the shape sort with abel") "finish-touch" #("ask abel about the pieces" "ask blythe about feeling the pieces" "check the round pieces with blythe" "check the square pieces with blythe" "check all four with abel" "try sorting by shape with blythe" "try sorting by touch with blythe" "compare the two sorts with abel" "agree the group labels with blythe" "choose touch with blythe" "finish the touch sort with abel")})
(setv optional-walkthroughs {"finish-shape" #("ask abel about the pieces" "ask abel about the sorting scoop" "ask blythe about feeling the pieces" "ask blythe about the lesson" "check the round pieces with blythe" "ask blythe about the round pair" "check the square pieces with blythe" "ask blythe about the square pair" "check all four with abel" "ask abel about the four pieces" "try sorting by shape with blythe" "ask blythe about the round group" "try sorting by touch with blythe" "ask blythe about the rough group" "compare the two sorts with abel" "ask abel about the sand tray" "agree the group labels with blythe" "ask blythe about the labels" "ask abel which sort to use" "choose shape with blythe" "finish the shape sort with abel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
