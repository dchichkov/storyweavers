(import storylisps.village.edition [entries village-journey])
(import storylisps.village.edition-audit [navigate checked-turn])
(import storylisps.village.worlds.index [StoryEntry])
(import storylisps.village.worlds.maplefold-towel-peg-two-waits :as m)
(setv (get entries "maplefold-towel-peg-two-waits") (StoryEntry m.story-type.title m.entry-room "maple-first-aid-room-towel-peg"))
(for [goal ["finish-ron" "finish-erin"]]
 (setv g (village-journey "street")) (navigate g "maplefold-towel-peg-two-waits" (set))
 (for [cmd (get m.walkthroughs goal)]
  (cond (in cmd ["choose rons peg and erins tray with erin" "choose erins peg and rons bag with erin"]) (do
   (print "BEFORE" (g.turn "Where are the two towels?")) (print "LOOK" (g.turn "look")) (print "PEG" (g.turn "look at personal peg")) (print "TRAY" (g.turn "look at towel tray"))
   (setv old (g.world) p (.copy old.positions) st (.copy old.story) reply (g.turn "hang rons towel with ron")) (assert (= p (. (g.world) positions))) (assert (= st (. (g.world) story))) (print "BLOCKED" reply)
   (checked-turn g cmd) (print "AFTER CHOICE" (g.turn "Where are the two towels?")) (print "PLAN BEFORE" (g.turn "What does the towel plan say?")))
   (in cmd ["hang rons towel with ron" "put rons towel in his bag with ron"]) (do (checked-turn g cmd) (print "AFTER MOVE" (g.turn "Where are the two towels?")) (print "PLAN AFTER" (g.turn "What does the towel plan say?")))
   (in cmd ["finish the peg and tray plan with ron" "finish the peg and bag plan with erin"]) (do
    (print "LATE NAME" (checked-turn g "ask erin about the name")) (print "ERIN TOWEL" (g.turn "look at erin towel")) (print "PLAN CARD" (g.turn "look at plan card")) (print "LOOK END" (g.turn "look")) (checked-turn g cmd))
   True (checked-turn g cmd)))
 (print "POSITIONS" (lfor x [m.e-towel m.r-towel m.hook m.tray m.bag m.card m.marker.id] #(x (.get (. (g.world) positions) x)))) (print "END" (. (g.world) ending)))
