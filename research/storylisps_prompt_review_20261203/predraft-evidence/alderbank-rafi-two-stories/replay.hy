(import storylisps.village.edition [entries village-journey])
(import storylisps.village.edition-audit [navigate checked-turn])
(import storylisps.village.worlds.index [StoryEntry])
(import storylisps.village.worlds.alderbank-rafi-two-stories :as m)
(setv (get entries "alderbank-rafi-two-stories") (StoryEntry m.story-type.title m.entry-room "rafi-penn"))
(for [goal ["finish-drop" "finish-umbrella"]]
 (setv g (village-journey "street")) (navigate g "alderbank-rafi-two-stories" (set))
 (for [cmd (get m.walkthroughs goal)]
  (cond (= cmd "try the drop first with jules") (do
    (print "BEFORE" (g.turn "What order are the pictures in?")) (print "OWNER BEFORE" (g.turn "Who owns the pictures?")) (print "LOOK" (g.turn "look")) (print "FIRST" (g.turn "look at first place")) (print "CARD" (g.turn "look at story card"))
    (setv old (g.world) p (.copy old.positions) st (.copy old.story) reply (g.turn "tell the drop first story with rafi")) (assert (= p (. (g.world) positions))) (assert (= st (. (g.world) story))) (print "BLOCKED" reply)
    (checked-turn g cmd) (print "AFTER" (g.turn "What order are the pictures in?")) (print "OWNER AFTER" (g.turn "Who owns the pictures?")))
   (in cmd ["finish the drop first story with jules" "finish the umbrella first story with jules"]) (do
    (print "LATE FIRST" (checked-turn g "ask jules about the first trial")) (print "LATE OWNER" (checked-turn g "ask rafi who owns the pictures")) (print "ORDER" (g.turn "What order are the pictures in?")) (print "TELLING" (g.turn "What story did rafi tell?")) (print "CARD END" (g.turn "look at story card")) (print "FIRST END" (g.turn "look at first place")) (print "NEXT END" (g.turn "look at next place")) (checked-turn g cmd))
   True (checked-turn g cmd)))
 (print "POSITIONS" (lfor x [m.drop m.umbrella m.first m.next m.card] #(x (.get (. (g.world) positions) x)))) (print "END" (. (g.world) ending)))
