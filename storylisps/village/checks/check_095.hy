"The Rope on the Step, a skipping game that can change when the people playing it change."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      kit (village.fact "kit-hart")
      lou (village.one kit.id "parent")
      home (village.one kit.id "home")
      gorse (village.one home.id "street")
      white (village.fact "whitepath")
      ott (village.fact "ott-piper")
      eva (village.one ott.id "parent")
      pompom (village.fact "gorsewell-pompom")
      basket (village.fact "gorsewell-pompom-hay-basket")
      mat (village.fact "gorsewell-21-gorse-way-doormat")
      ruler (village.fact "lou-hart-pocket-ruler")
      lou-bag (village.fact "lou-hart-satchel")
      tin (village.fact "lou-hart-pocket-tin")
      lou-gloves (village.fact "lou-hart-gloves")
      rope (village.fact "kit-hart-jump-rope")
      kit-gloves (village.fact "kit-hart-gloves")
      kit-bag (village.fact "kit-hart-satchel")
      hutch "hart-rabbit-hutch"
      tunnel "hart-rabbit-tunnel"
      hay "hart-fresh-hay"
      landing "gorse-step-flat-side"
      square "whitepath-flat-space"
      counts "rope-count-buttons")

(assert (= lou.id (pompom.one "owner") (basket.one "owner")))
(assert (= home.id (lou.one "home") (pompom.one "home")))
(assert (= pompom.id (basket.one "used-with")))
(assert (= "shy" (pompom.attribute "mood" "baseline")))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (mat.allowed? "shift" kit.id)))
(assert (in white.id (gorse.targets "joins")))
(assert (= white.id (.one (village.one ott.id "home") "street")))
(for [[thing owner slot] [[basket lou "shelf"] [ruler lou "hook"] [lou-bag lou "hook"] [tin lou "shelf"]
                         [lou-gloves lou "hook"] [rope kit "hook"] [kit-gloves kit "hook"] [kit-bag kit "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn game-answer [world]
  (cond
    (in "count-moving-rope" world.story)
      "Kit cleared the turning rope three times on Whitepath. Ott counted each landing."
    (in "count-still-rope" world.story)
      "Kit and Ott crossed the still rope three ways by the front step. Each got to invent a crossing."
    True "Kit hasn't finished a round."))

(setv RopeOnStep
  (connected-story
    "The Rope on the Step" home.id
    "You are Kit Hart, seven. You can skip three times in a row if you get the first turn right. Ott is coming round and said he wants to jump with you. Lou carried hay in after work and Pompom went into the tunnel when the front step began to thump. The jump rope is still on its hook."
    "Try the space and change the game so Ott can take part without sending Pompom back into the tunnel."
    {"count-moving-rope" #("turn-the-rope-on-whitepath" "Ott waits till both feet hit the ground before he says three. You didn't know a person could make one number so loud.")
     "count-still-rope" #("three-crossings-at-home" "Ott puts both feet together for his last crossing. Pompom has its head down in the hay when you bend to coil the rope.")}
    #((Beat "kit-packed-gear" "gather-skip-gear" rope.id
         "You take the rope down and try a handle with your Kit-sized gloves on. You can still get your thumb round it. The gloves go into your satchel with the rope over its strap. There is room for one small thing to count with, if Lou will lend you something."
         "Kit packed his rope, gloves and satchel."
         :reveal #(#(rope.id "pack") #(kit-bag.id "pack") #(kit-gloves.id kit-bag.id))
         :pattern "get ready with ?thing")
      (Beat "saw-pompom-hide" "check-hay-with-lou" lou.id
         "Lou puts their gloves beside the work satchel and lifts Pompom's hay basket. “My bag was full, so I carried this in my other hand. The thump at the door sent Pompom away from it.” They refill the hay and set the basket back near the hutch. Pompom is still just inside the tunnel."
         "Lou restocked the hay while Pompom stayed in the tunnel. Lou's gloves and work satchel are handy at the hall."
         :after #("kit-packed-gear")
         :reveal #(#(basket.id hutch) #(pompom.id tunnel) #(lou-gloves.id landing) #(lou-bag.id landing))
         :pattern "check the feeding corner with ?thing")
      (Beat "noticed-mat-lip" "test-space" mat.id
         "You fit one end of the rope along the tall edge of the mat. Lou measures the little drop by the step with their pocket ruler. “It's just enough to catch a short jump,” they say. “Leave the mat alone. The flat bit to the side is fine if you lay the rope down. For the full swing I'd go to Whitepath with Eva and Ott.”"
         "Lou found a flat place for a still rope. A swinging rope needs the wider patch on Whitepath."
         :after #("saw-pompom-hide") :carry #(rope.id)
         :reveal #(#(ruler.id lou-bag.id)) :pattern "check the room beside ?thing")
      (Beat "borrowed-counts" "pack-counts" lou.id
         "Lou takes three big coat buttons from their pocket tin. “Move one after each go. Let somebody else say when the move is done.” You put the buttons in your coat pocket. Lou leaves their tin at the house. They want to finish putting things away and check the hay before going anywhere else."
         "Lou lent Kit three buttons and stayed to finish putting the pet care and work gear away."
         :after #("noticed-mat-lip") :reveal #(#(counts "pack")) :pattern "ask ?thing for the counting buttons")
      (Beat "heard-ott" "ask-about-counting" ott.id
         "Ott waits with Eva by the side of the step. “I can jump if the rope doesn't get me,” he says. He tries holding one end and almost drops it when you move yours. “I could count for you first.” Eva says she can take you both to the flat patch on Whitepath or wait by the step while you make up a quieter game."
         "Ott can count live turns or join a game where the rope stays on the ground."
         :after #("borrowed-counts") :pattern "ask ?thing if he wants to turn the rope")
      (Beat "kept-turning" "choose-live-rope" eva.id
         "You ask Eva to go round the corner with you both. Lou holds up the half-empty hay basket before closing the door softly. Eva points to the level patch away from the footway at Whitepath. Ott takes the three buttons out of your pocket. “When you stop, I say how many.”"
         "Eva and Ott went to Whitepath. Ott has the three buttons and will count Kit's jumps."
         :after #("heard-ott") :group "kind-of-game" :carry #(counts rope.id)
         :reveal #(#(eva.id white.id) #(ott.id white.id) #(counts ott.id) #(basket.id home.id)
                   #(lou-gloves.id home.id) #(lou-bag.id home.id))
         :pattern "ask ?thing to come to whitepath")
      (Beat "count-moving-rope" "skip-three" square
         "You start the rope low and wait for it to come under your toes. Ott moves a button onto Eva's open hand each time your feet touch down. After the third jump you stop before he can lose count. The rope goes back over the strap on your satchel while Ott shows Eva all three buttons."
         "Kit did three turning-rope jumps. Ott counted them and moved all three buttons to Eva."
         :after #("kept-turning") :carry #(rope.id)
         :reveal #(#(rope.id kit-bag.id) #(counts eva.id)) :pattern "skip for ott at ?thing")
      (Beat "kept-rope-still" "choose-still-rope" eva.id
         "You flatten one loop of the rope on the quiet side of the step and leave the doormat where it is. Eva makes sure people can still get to the house. “You can step across, hop across, or jump with two feet,” you tell Ott. “You get to show me one way I haven't done.”"
         "Kit laid out the rope beside the step for a game both children can play without swinging it."
         :after #("heard-ott") :group "kind-of-game" :carry #(rope.id)
         :reveal #(#(rope.id landing)) :pattern "ask ?thing to watch a still rope game")
      (Beat "count-still-rope" "cross-three" landing
         "Ott steps across first. You hop, then Ott makes the last jump with both feet and waits for you to copy. Each time he drops a button into Lou's tin. From the quiet doorway you can see Pompom come to the hay. When you've finished you pick the rope up so the edge of the step is clear again."
         "Both children crossed. The three buttons went back in the tin and Pompom came out for hay."
         :after #("kept-rope-still") :carry #(counts)
         :reveal #(#(rope.id "pack") #(counts tin.id) #(pompom.id hay) #(basket.id home.id)
                   #(lou-gloves.id home.id) #(lou-bag.id home.id))
         :pattern "try three crossings at ?thing"))
    :rooms [home.id gorse.id white.id]
    :cast {lou.id home.id ott.id gorse.id eva.id gorse.id}
    :props {pompom.id tunnel basket.id None mat.id None ruler.id None lou-bag.id None tin.id None lou-gloves.id None
            rope.id None kit-gloves.id None kit-bag.id None hutch home.id tunnel hutch hay hutch
            landing gorse.id square white.id counts None}
    :local {hutch (Entity "feature" "Pompom's hutch" #("hutch") "A quiet place inside where Lou keeps hay ready.")
            tunnel (Entity "feature" "Pompom's tunnel" #("tunnel") "Pompom can sit out of sight inside it.")
            hay (Entity "feature" "the fresh hay" #("hay") "Near the opening, so Pompom can come and eat when it chooses.")
            landing (Entity "feature" "the flat side of the step" #("step") "A clear stretch of path beside the front mat.")
            square (Entity "feature" "the flat Whitepath patch" #("patch") "Level ground set back from the footway.")
            counts (Entity "item" "the three counting buttons" #("buttons") "One spare coat button for each completed move.")}
    :aliases {lou.id #("lou") ott.id #("ott") eva.id #("eva") mat.id #("doormat")}
    :fixtures [basket.id ruler.id lou-bag.id tin.id lou-gloves.id rope.id kit-gloves.id kit-bag.id mat.id]
    :open-holders {hutch "in" tunnel "in" landing "on" lou-bag.id "in" kit-bag.id "in" tin.id "in"}
    :answers {"how did the skipping game go" game-answer
              "where is the rope" (fn [world] (at-item world rope.id))
              "where are the buttons" (fn [world] (at-item world counts True))
              "where is ott" (fn [world] (at-item world ott.id))
              "where is pompom" (fn [world]
                (if (= (.get world.positions pompom.id) hay)
                  "Pompom is by the fresh hay."
                  (at-item world pompom.id)))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check RopeOnStep
    {"count-moving-rope" [["How did the skipping game go?" "cleared the turning rope three times"]
                          ["Where is the rope?" "in Kit's satchel"]
                          ["Where are the buttons?" "Eva Piper has"]
                          ["Where is Ott?" "at Whitepath"]
                          ["Where is Pompom?" "in Pompom's tunnel"]]
     "count-still-rope" [["How did the skipping game go?" "crossed the still rope three ways"]
                         ["Where is the rope?" "You're carrying"]
                         ["Where are the buttons?" "in Lou's pocket tin"]
                         ["Where is Ott?" "at Gorse Way"]
                         ["Where is Pompom?" "by the fresh hay"]]}))
