(import storylisps.village.edition [entries village-journey])
(import storylisps.village.edition-audit [navigate checked-turn])
(import storylisps.village.worlds.index [StoryEntry])
(import storylisps.village.worlds.alderbank-sack-note-choice :as m)
(setv (get entries "alderbank-sack-note-choice") (StoryEntry m.story-type.title m.entry-room "wren-weigh-house-sack-step"))
(for [goal ["finish-loan" "finish-spare"]]
 (setv g (village-journey "street")) (navigate g "alderbank-sack-note-choice" (set))
 (for [cmd (get m.walkthroughs goal)]
  (cond (= cmd "check salims sack with salim") (do
    (print "BEFORE" (g.turn "Where is salims note?")) (print "LOOK" (g.turn "look")) (print "SACK" (g.turn "look at salim sack")) (print "SPARE" (g.turn "look at house sack"))
    (setv old (g.world) p (.copy old.positions) st (.copy old.story) reply (g.turn "fold salims sack with ada")) (assert (= p (. (g.world) positions))) (assert (= st (. (g.world) story))) (print "BLOCKED" reply) (print "TAKE BEFORE" (g.turn "take salim sack"))
    (checked-turn g cmd) (print "AFTER" (g.turn "Where is salims note?")) (print "SACK AFTER" (g.turn "look at salim sack")))
   (= cmd "return salims sack with ada") (do
    (print "BEFORE RETURN" (g.turn "What happened to the loan?")) (print "BEFORE POS" (lfor x [m.note m.sack m.spare m.board] #(x (.get (. (g.world) positions) x))))
    (checked-turn g cmd) (print "AFTER RETURN" (g.turn "What happened to the loan?")) (print "AFTER POS" (lfor x [m.note m.sack m.spare m.board] #(x (.get (. (g.world) positions) x))))
    (setv old (g.world) p (.copy old.positions) st (.copy old.story) reply (g.turn "fold salims sack with ada")) (assert (= p (. (g.world) positions))) (assert (= st (. (g.world) story))) (print "REPEAT" reply) (print "TAKE AFTER" (g.turn "take salim sack")))
   (in cmd ["finish the borrowed sack lesson with morgan" "finish the house sack lesson with morgan"]) (do
    (print "LATE NOTE" (checked-turn g "ask salim where the note is")) (print "VISIBLE SACK" (g.turn "look at visible sack")) (print "FOLD" (g.turn "Which sack was folded?")) (print "LOAN" (g.turn "What happened to the loan?")) (print "LOOK END" (g.turn "look")) (checked-turn g cmd))
   True (checked-turn g cmd)))
 (print "POSITIONS" (lfor x [m.sack m.note m.spare m.tray m.waiting m.board m.mat.id] #(x (.get (. (g.world) positions) x)))) (checked-turn g "go to alder close") (print "STREET NOTE" (g.turn "Where is salims note?")) (checked-turn g "go to sack step") (print "REVISIT NOTE" (g.turn "Where is salims note?")) (print "REVISIT LOAN" (g.turn "What happened to the loan?")) (print "END" (. (g.world) ending)))
