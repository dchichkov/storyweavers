(import storylisps.village.edition [entries village-journey])
(import storylisps.village.edition-audit [navigate checked-turn])
(import storylisps.village.worlds.index [StoryEntry])
(import storylisps.village.worlds.alderbank-kit-remembers :as m)
(setv (get entries "alderbank-kit-remembers") (StoryEntry m.story-type.title m.entry-room "kit-vale"))
(for [goal ["finish-speak" "finish-write"]]
 (setv g (village-journey "street")) (navigate g "alderbank-kit-remembers" (set))
 (for [cmd (get m.walkthroughs goal)]
  (cond (= cmd "ask nora about the safekeeping") (do
    (print "BEFORE" (g.turn "Where is kits notebook?")) (print "LOOK" (g.turn "look")) (print "COVER" (g.turn "look at paper cover"))
    (setv old (g.world) p (.copy old.positions) st (.copy old.story) reply (g.turn "return kits notebook with nora")) (assert (= p (. (g.world) positions))) (assert (= st (. (g.world) story))) (print "BLOCKED" reply)
    (print "TAKE BEFORE" (g.turn "take kit notebook")) (checked-turn g cmd) (print "EXPLAINED" (g.turn "Where is kits notebook?")))
   (= cmd "return kits notebook with nora") (do
    (print "BEFORE RETURN" (g.turn "Where is kits notebook?")) (print "POS BEFORE" (lfor x [m.book.id m.cover m.kit.id m.nora.id] #(x (.get (. (g.world) positions) x))))
    (checked-turn g cmd) (print "AFTER RETURN" (g.turn "Where is kits notebook?")) (print "POS AFTER" (lfor x [m.book.id m.cover m.kit.id m.nora.id] #(x (.get (. (g.world) positions) x))))
    (setv old (g.world) p (.copy old.positions) st (.copy old.story) reply (g.turn "return kits notebook with nora")) (assert (= p (. (g.world) positions))) (assert (= st (. (g.world) story))) (print "REPEAT" reply) (print "TAKE AFTER" (g.turn "take kit notebook")) (print "LATE COVER" (checked-turn g "ask nora about the paper cover")))
   (in cmd ["finish the spoken apology with mei" "finish the written apology with nora"]) (do
    (print "LATE KIT" (checked-turn g "ask kit about blaming mei")) (print "APOLOGY" (g.turn "What happened to the apology?")) (print "CARD" (g.turn "look at apology card")) (print "VISIBLE CARD" (g.turn "look at visible card")) (print "LOOK END" (g.turn "look")) (checked-turn g cmd))
   True (checked-turn g cmd)))
 (print "POSITIONS" (lfor x [m.book.id m.cover m.card m.table] #(x (.get (. (g.world) positions) x)))) (print "END" (. (g.world) ending)))
