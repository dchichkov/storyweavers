"Ray's missing pattern and Tom's plain loop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cord (v.fact "maplefold-menswear-order-hook-loop")
      shop (v.fact "maplefold-menswear")
      hook (v.fact "maplefold-menswear-order-hook")
      road (v.fact "maple-drive")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      shelf "loop-show-high-shelf"
      tray "loop-show-tray"
      stand "loop-show-stand"
      card "loop-show-card")

(assert (and (= (cord.attribute "base") "cotton")
             (= (cord.attribute "face") "plain")
             (= (cord.attribute "back") "plain")))
(assert (and (= (cord.one "owner") shop.id)
             (= (cord.one "kept-at") hook.id)
             (cord.allowed? "shift" tom.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get ray.fields "pronouns") "he")))
(assert (in tom.id (ray.targets "parent")))
(assert (in "red-sill" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("maplefold-menswear-order-hook-loop"
                     "maplefold-menswear" "maplefold-menswear-order-hook"
                     "maple-drive" "tom-soto" "ray-soto"))

(defn loop-place [w]
  (at-item w cord.id))

(defn card-place [w]
  (at-item w card))

(defn show-things [w]
  (+ (card-place w) " " (loop-place w)))

(defn pattern-state [w]
  (cond
    (.get w.story "fold-rest")
      "Ray's folded card is on the stand, with the pattern inside the fold."
    (.get w.story "fold-card")
      "Ray has folded the card; he said the pattern is inside the fold."
    (.get w.story "turn-rest")
      "The card is on the tray with its plain side up."
    (.get w.story "turn-card")
      "Ray holds the turned card; he showed its plain side."
    (.get w.story "show-pattern")
      "Ray put the card on the tray with its pattern up."
    (.get w.story "lift-card")
      "Ray holds the card. He found the pattern on its other side."
    True
      "The card is on the tray with its plain side up. Ray's pattern isn't visible."))

(defn promise-state [w]
  (cond
    (.get w.story "turn-end")
      "Tom kept his promise to move the shop's loop himself and set it on the stand."
    (.get w.story "fold-end")
      "Tom kept his promise to move the shop's loop himself and set it on the tray."
    (.get w.story "fetch-loop")
      "Tom brought the loop from its shelf and has it himself."
    (.get w.story "promise")
      "Tom promised Ray that he would fetch and move the shop's loop himself."
    True
      "Tom hasn't yet told you about his promise to Ray."))

(setv story-type
  (connected-story
    "The Pattern That Turned Away" road.id
    "A card lands with a clap on a tray on Maple Drive. Ray looks closely at its plain gray side. ‘My pattern is gone!’ He had turned the card to show Tom, and now the little show he planned seems to have lost its best part. Tom stands beside him, trying not to laugh before he knows what happened."
    "Help Ray find the pattern and make a show with it and the shop's plain loop."
    {"turn-end" #("turn-show" "The plain card and the loop rest apart, ready for Ray's turn show.")
     "fold-end" #("fold-show" "The folded card and the loop rest apart, ready for Ray's fold show.")}
    #((Beat "ask-ray" "hear-ray" ray.id
       "Ray presses a finger to the plain card. ‘There were little blue squares. I turned it round so Tom could see, and then they weren't there.’ He looks under the tray, finds only the pavement, and pulls a face. ‘Please don't tell me the squares can walk. I want them in my show.’"
       "Ray described turning his card and losing sight of its pattern."
       :pattern "ask ?thing about the picture")
      (Beat "promise" "hear-promise" tom.id
       "Tom's quick smile returns. ‘Ray asked for the loop from the Order Hook. I promised I'd fetch it and move it myself.’ He points toward the shop. ‘It belongs to the shop, and I can shift it. You can help us plan the show while I look after the loop.’ Ray nods."
       "Tom remembered his promise to fetch and move the shop's loop."
       :after #("ask-ray") :pattern "ask ?thing about the promise")
      (Beat "fetch-loop" "fetch-loop" tom.id
       "Tom goes into Maplefold Menswear and returns with the small cotton loop from the high shelf at the Order Hook. He keeps it in his hand. ‘Gray, round at the edge, and ready to hang,’ he says. Ray asks whether it has a secret picture too. Tom lets him have a close look."
       "Tom moved the loop from its shelf and holds it."
       :after #("promise") :reveal #(#(cord.id tom.id))
       :pattern "invite ?thing to fetch the loop")
      (Beat "lift-card" "lift-card" ray.id
       "At your suggestion, Ray lifts his card from the tray. He turns it over in his hands, then gives a low laugh. ‘Here they are! I thought turning it would keep the squares facing us.’ The blue pattern is on the other side. His quick turn had brought the plain back into view instead."
       "Ray lifted the card and found the pattern on its other side."
       :after #("fetch-loop") :reveal #(#(card ray.id))
       :pattern "ask ?thing to lift the card")
      (Beat "show-pattern" "show-pattern" ray.id
       "Ray turns the side with the pattern up and lays the card on the tray. Blue squares stand in a row against the gray. ‘I didn't lose them,’ he says, ‘but I did make them disappear from where I was looking.’ Tom bends to see. A breeze moves the edge, but the card stays on the tray."
       "Ray placed the card pattern side up on the tray."
       :after #("lift-card") :reveal #(#(card tray))
       :pattern "ask ?thing to show the pattern")
      (Beat "compare-loop" "compare-loop" tom.id
       "Tom holds the loop up, then turns it over. Both sides are plain gray. ‘See? Turning this won't bring out blue squares.’ Ray squints at the cotton and shakes his head. ‘Then the card can do the surprise, and the loop can be the thing that stays the same.’ Tom likes that idea."
       "Tom and Ray compared the card with the pattern with the plain loop."
       :after #("show-pattern") :pattern "compare the loop with ?thing")
      (Beat "plan-show" "plan-show" ray.id
       "Ray points from the tray to the small stand. ‘We could turn the card so the plain side faces up, then ask people where the squares went. Or I could fold the squares inside and put the card on the stand.’ Tom offers to place the loop beside the other part of either show."
       "Ray offered a turn show or a fold show."
       :after #("compare-loop") :pattern "plan the show with ?thing")
      (Beat "choose-turn" "choose-turn" ray.id
       "‘The turn show,’ Ray says when you choose it. ‘People can see the plain side first and guess what is underneath.’ He points to the tray, where the pattern still faces up. Tom waits with the loop in his hand. Ray hasn't turned the card yet; he wants you to watch the change."
       "Ray chose the turn show; the card has not moved."
       :after #("plan-show") :group "show-choice"
       :pattern "choose the turn show with ?thing")
      (Beat "turn-card" "turn-card" ray.id
       "Ray lifts the card and turns it over. ‘Now the plain side is facing you,’ he says. ‘The squares are on the other side, not rubbed out.’ He holds it by an edge while Tom checks that the tray is clear. Ray wants the first part of the show to look as surprising as his mistake."
       "Ray lifted and turned the card."
       :after #("choose-turn") :reveal #(#(card ray.id))
       :pattern "turn the card with ?thing")
      (Beat "turn-rest" "rest-turn" ray.id
       "Ray lays the turned card on the tray, plain side up. He steps back and asks, ‘Where did the squares go?’ Tom points to the edge without touching it. ‘On the other side, I think.’ Ray grins. The pattern is hidden by the turn, and the card is resting on the tray."
       "Ray placed the turned card plain side up on the tray."
       :after #("turn-card") :reveal #(#(card tray))
       :pattern "settle the turned card with ?thing")
      (Beat "turn-end" "finish-turn" tom.id
       "Tom sets the cotton loop on the small stand, away from the card. ‘This one is plain whichever way I turn it,’ he says. Ray points to the card. ‘And this one isn't!’ He lets the question hang for a moment before telling Tom where the squares are. Both things remain where they were placed."
       "Tom placed the loop on the stand for the turn show."
       :after #("turn-rest") :reveal #(#(cord.id stand))
       :pattern "finish the turn show with ?thing")
      (Beat "choose-fold" "choose-fold" ray.id
       "‘The fold show,’ Ray says when you choose it. ‘I can hide the squares inside without turning the whole card over.’ He points to the stand and then to the card with the pattern on the tray. Tom waits with the loop in his hand. Ray hasn't folded or moved the card yet."
       "Ray chose the fold show; the card has not moved."
       :after #("plan-show") :group "show-choice"
       :pattern "choose the fold show with ?thing")
      (Beat "fold-card" "fold-card" ray.id
       "Ray lifts the card and folds it with the blue squares inside. He presses the crease with his thumb. ‘They're still there, but the fold covers them,’ he says. Tom peers at the plain outside and asks if the card has learned the same trick as the loop. ‘Not quite,’ Ray says. ‘Wait until I open it.’"
       "Ray lifted and folded the card with the pattern inside."
       :after #("choose-fold") :reveal #(#(card ray.id))
       :pattern "fold the card with ?thing")
      (Beat "fold-rest" "rest-fold" ray.id
       "Ray sets the folded card on the small stand. Its plain outside faces up, and the blue squares stay inside the fold. ‘I can open it here when someone guesses,’ he says. Tom gives the stand a careful look. Ray leaves the card closed; he wants the first question to have time to work."
       "Ray placed the folded card on the stand."
       :after #("fold-card") :reveal #(#(card stand))
       :pattern "settle the folded card with ?thing")
      (Beat "fold-end" "finish-fold" tom.id
       "Tom sets the cotton loop on the tray. ‘No fold hiding a picture in this one,’ he says. Ray points to the card on the stand. ‘Mine has a picture inside. You can ask me to open it at the show.’ Tom smiles and leaves the loop on the tray, apart from the folded card."
       "Tom placed the loop on the tray for the fold show."
       :after #("fold-rest") :reveal #(#(cord.id tray))
       :pattern "finish the fold show with ?thing")
      (Beat "ask-memory" "hear-memory" ray.id
       "Ray remembers the first turn. ‘I saw the squares before I turned the card. Afterward I saw the plain side, and I thought the pattern had gone.’ He taps his forehead. ‘Next time I can ask what side I'm looking at before I look under a tray.’ Tom says that's a good question for the show, too."
       "Ray described what he saw before and after his first turn."
       :after #("plan-show") :pattern "ask ?thing about the first turn")
      (Beat "ask-cotton" "hear-cotton" tom.id
       "Tom describes the loop in his bright voice: ‘It's small, gray cotton, with a seam. Both sides are plain.’ Ray says the card's blue squares make it easy to tell its sides apart. Tom agrees that turning the loop won't produce a pattern, though it can still give Ray something to compare with the card."
       "Tom described the loop and its plain sides."
       :after #("compare-loop") :pattern "ask ?thing about the cotton"))
    :rooms [road.id shop.id hook.id]
    :cast {tom.id road.id ray.id road.id}
    :props {cord.id shelf shelf hook.id tray road.id stand road.id card tray}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf")
                     "The keeper's high shelf at the Order Hook.")
            tray (Entity "feature" "the show tray" #("tray")
                    "A small tray beside the public path.")
            stand (Entity "feature" "the small stand" #("stand")
                     "A small stand with a flat top.")
            card (Entity "feature" "Ray's card" #("card" "picture card")
                    "Ray's card has blue squares on one side and a plain gray side.")}
    :fixtures [cord.id shelf tray stand card]
    :open-holders {tray "on" stand "on"}
    :aliases {tom.id #("tom") ray.id #("ray") cord.id #("loop")}
    :answers {"where is the loop" loop-place
              "where is the card" card-place
              "where are the show things" show-things
              "what happened to the pattern" pattern-state
              "what did tom promise" promise-state}
    :village v))

(setv q "where are the show things"
      common #("ask ray about the picture"
               q
               "ask tom about the promise"
               q
               "invite tom to fetch the loop"
               q
               "ask ray to lift the card"
               q
               "ask ray to show the pattern"
               q
               "compare the loop with tom"
               "plan the show with ray"
               q)
      turn-path #("choose the turn show with ray"
                  q
                  "turn the card with ray"
                  q
                  "settle the turned card with ray"
                  q
                  "finish the turn show with tom"
                  q)
      fold-path #("choose the fold show with ray"
                  q
                  "fold the card with ray"
                  q
                  "settle the folded card with ray"
                  q
                  "finish the fold show with tom"
                  q))

(setv walkthroughs
  {"turn-end" (+ common turn-path)
   "fold-end" (+ common fold-path)}
  optional-walkthroughs
  {"turn-end" (+ common #("ask ray about the first turn"
                          "ask tom about the cotton") turn-path)
   "fold-end" (+ common #("ask tom about the cotton"
                          "ask ray about the first turn") fold-path)})
