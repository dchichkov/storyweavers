"The Proof by the Door, a short wait for dough and a round of household chores."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      kit (village.fact "kit-hart")
      lou (village.one kit.id "parent")
      kit-home (village.one kit.id "home")
      kit-bag (village.fact "kit-hart-cloth-bag")
      whisk (village.fact "gorsewell-whisk")
      scoop (village.fact "gorsewell-whisk-feed-scoop")
      cloud (village.fact "gorsewell-cloud")
      brush (village.fact "gorsewell-cloud-brush")
      mat (village.fact "gorsewell-23-well-steps-doormat")
      scraper (village.fact "usha-patel-dough-card")
      keys (village.fact "usha-patel-key-ring")
      pencil (village.fact "usha-patel-pencil")
      usha-bag (village.fact "usha-patel-cloth-bag")
      usha (village.one whisk.id "owner")
      usha-home (village.one whisk.id "home")
      gorse (village.one kit-home.id "street")
      well (village.one usha-home.id "street")
      step "patel-step"
      window "proof-side-window"
      work-surface "patel-baking-board"
      hall-seat "cloud-hall-chair"
      run "whisk-covered-run"
      hall-hook "patel-feed-bag-hook"
      tub "patel-dough-tub"
      proof "patel-dough"
      band "patel-marked-band"
      rolls "patel-cooled-rolls")

(assert (= usha.id (cloud.one "owner") (scoop.one "owner") (brush.one "owner")))
(assert (= usha-home.id (usha.one "home") (cloud.one "home")))
(assert (= whisk.id (scoop.one "used-with")))
(assert (= cloud.id (brush.one "used-with")))
(assert (= "bold" (cloud.attribute "mood" "baseline")))
(assert (= "rattle" (whisk.attribute "cue" "baseline")))
(assert (= "scrape" (get scraper.fields "use")))
(assert (= usha-home.id (mat.one "owner")))
(assert (= (village.initial-placement mat.id) #(usha-home.id "floor")))
(assert (not (mat.allowed? "shift" kit.id)))
(assert (in well.id (gorse.targets "joins")))
(for [[owner thing home slot] [[kit kit-bag kit-home "hook"] [usha scoop usha-home "shelf"]
                               [usha brush usha-home "hook"] [usha scraper usha-home "hook"]
                               [usha keys usha-home "hook"] [usha pencil usha-home "desk"]
                               [usha usha-bag usha-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn proof-answer [world]
  (cond
    (= (.get world.positions proof) work-surface)
      "The dough rose past the first pencil line while Kit waited. Usha turned it out for shaping."
    (= (.get world.positions rolls) lou.id)
      "Kit brought Lou the earlier rolls. The new dough is still resting with one pencil line."
    (is (.get world.positions proof) None) "Kit hasn't seen the new dough yet."
    True "Usha is letting the new dough rise."))

(setv ProofByDoor
  (connected-story
    "The Proof by the Door" kit-home.id
    "You are Kit Hart. Lou asked you to fetch a few rolls from Usha at 23 Well Steps with your cloth bag. Usha also said you could see if her new dough was rising. You thought that meant it would move while you looked at it. You want to get there before it starts."
    "Ask Usha how to tell whether the dough has risen. Decide whether to stay for the second mark or bring the earlier rolls back to Lou."
    {"see-second-mark" #("the-line-moved-up" "You put one finger either side of the pencil marks. They are still close together, but the two of you waited long enough to see the difference.")
     "bring-rolls-back" #("bread-before-the-next-batch" "At home, Lou tips one roll into each hand. You hold yours close enough to see where the crust split, and tell them about the pencil line.")}
    #((Beat "took-kit-bag" "gather-roll-bag" kit-bag.id
         "You take your own cloth bag off its hook and shake the crumbs from the corners into Lou's hand. It will hold the rolls without crushing them if you keep the bottom flat. Lou asks you to come back by Gorse Way when you're ready."
         "Kit brought his own cloth bag for the rolls."
         :reveal #(#(kit-bag.id "pack")) :pattern "get ?thing ready for the rolls")
      (Beat "met-at-step" "meet-at-door" usha.id
         "Usha wipes one shoe and then the other on the mat at 23 Well Steps. She turns her key ring to unlock the outer door and shuts the inner door behind her. Cloud puts its face close to the glass. “It likes an open door more than it likes being told to wait,” she says. “We can use the step and keep that door shut.”"
         "Usha opened the outer door and kept Cloud on the inside. Kit waited on the front step."
         :after #("took-kit-bag") :reveal #(#(keys.id usha.id) #(cloud.id hall-seat))
         :pattern "ask ?thing where to wait")
      (Beat "marked-dough-start" "mark-dough" usha.id
         "Usha holds a see-through tub up at the side window. She uses the dough card to loosen the last bit from the bowl and drops it into the tub with the rest. A scrap of paper wraps round the side. She makes a pencil mark at the top of the dough. “If we wait, we'll have two points to look at. Keep the first one.” The tub goes back onto the level sill inside."
         "Usha marked where the dough started. The covered tub and its paper band are at the side window."
         :after #("met-at-step")
         :reveal #(#(proof tub) #(tub window) #(band tub) #(pencil.id window) #(scraper.id usha-home.id))
         :pattern "ask ?thing how to show the dough changed")
      (Beat "heard-two-jobs" "ask-chores" usha.id
         "Whisk scratches in the run. Usha takes her own cloth bag of feed off the hook so she can fill the scoop when she goes round. Cloud has turned sideways against the inner door, where it would slip out after her. “If you wait here, the dough will have time. I can brush Cloud inside first and then feed Whisk. Or I can fetch the cooled rolls for you now, feed Whisk on the way back, and finish the dough myself.”"
         "Usha can make room for a proofing lesson or get Kit on his way, with a different order for the animals."
         :after #("marked-dough-start")
         :reveal #(#(usha-bag.id usha.id) #(whisk.id run)) :pattern "ask ?thing what needs doing while you wait")

      (Beat "chose-to-watch" "wait-for-dough" step
         "You leave your bag beside your feet and sit clear of the mat. Usha takes Cloud's brush down. When the cat rubs against her knee, she gives it a few slow strokes and settles it on the hall chair. She comes back past the window with Whisk's scoop. The dough seems to be in the same place until you line your eyes up with the mark."
         "Kit waited by the step. Usha brushed Cloud safely inside and went around to feed Whisk."
         :after #("heard-two-jobs") :group "waiting-time"
         :reveal #(#(brush.id hall-seat) #(cloud.id hall-seat) #(usha-bag.id hall-hook)) :pattern "wait for the next mark at ?thing")
      (Beat "see-second-mark" "draw-second-mark" usha.id
         "When Usha has put the scoop away, she brings you back to the window. The dough sits visibly above the first line. She brings the tub to the door, leaving Cloud behind the glass. You make the second pencil mark while she holds the band still. Then she sets the band on the sill and turns the dough out onto her board with the dough card. “Now it's ready for the next job,” she says."
         "Kit marked the rise. Usha moved the dough to the board and kept the two pencil marks together."
         :after #("chose-to-watch")
         :reveal #(#(proof work-surface) #(band window) #(scoop.id usha-home.id)
                   #(brush.id usha-home.id) #(scraper.id work-surface))
         :pattern "mark the risen dough with ?thing")

      (Beat "took-earlier-rolls" "take-ready-rolls" usha.id
         "You ask Usha for the cooled rolls. She puts them in your cloth bag and pinches the sides out so they don't knock against each other. She lifts the feed scoop and heads round the back before her own cloth bag swings into the door. Cloud stays behind the glass with the brush still on its hook. At the back you hear Whisk come to the sound of grain."
         "Usha put the earlier rolls in Kit's bag and fed Whisk first. The dough stays at its first pencil mark."
         :after #("heard-two-jobs") :group "waiting-time" :carry #(kit-bag.id)
         :reveal #(#(rolls kit-bag.id) #(scoop.id usha-home.id) #(usha-bag.id hall-hook) #(cloud.id window))
         :pattern "ask ?thing for the rolls that are ready")
      (Beat "bring-rolls-back" "share-rolls" lou.id
         "Back at 21 Gorse Way, Lou takes the cooled rolls out of the bag. You tell them the new dough didn't have to be in the rolls you brought. “So you saw the beginning and brought me the other end,” they say. They leave the bag open on the hook for next time."
         "Lou received the earlier rolls. Kit left his cloth bag at home."
         :after #("took-earlier-rolls") :carry #(kit-bag.id)
         :reveal #(#(rolls lou.id) #(kit-bag.id kit-home.id)) :pattern "share the cooled rolls with ?thing"))
    :rooms [kit-home.id gorse.id well.id usha-home.id]
    :cast {lou.id kit-home.id usha.id well.id}
    :props {kit-bag.id None whisk.id usha-home.id scoop.id None cloud.id usha-home.id brush.id None mat.id None
            scraper.id None keys.id None pencil.id None usha-bag.id None step well.id window usha-home.id
            work-surface usha-home.id hall-seat usha-home.id run usha-home.id hall-hook usha-home.id
            proof None tub None band None rolls None}
    :local {step (Entity "feature" "Usha's front step" #("step") "There is space along one side away from the doormat.")
            window (Entity "feature" "the inside window sill" #("window sill") "A steady surface for the tub behind the glass.")
            work-surface (Entity "feature" "Usha's baking board" #("board") "The clean board in her kitchen.")
            hall-seat (Entity "feature" "the hall chair" #("chair") "Cloud can rub against a leg from behind the glass.")
            run (Entity "feature" "the covered hen run" #("run") "Whisk can scratch for grain under cover.")
            hall-hook (Entity "feature" "the feed bag hook" #("hook") "A hook on the way back from the run.")
            tub (Entity "feature" "the clear tub" #("tub") "A straight-sided tub that shows the height of the dough.")
            proof (Entity "item" "the new dough" #("dough") "The dough Usha put in a clear tub to check its rise.")
            band (Entity "item" "the paper proof band" #("band") "The pencil marks can be compared after a wait.")
            rolls (Entity "item" "the cooled rolls" #("rolls") "The rolls Usha took out before today’s dough began to rise.")}
    :aliases {usha.id #("usha") lou.id #("lou") kit-bag.id #("your cloth bag")}
    :fixtures [kit-bag.id scoop.id brush.id mat.id scraper.id keys.id pencil.id usha-bag.id proof band rolls]
    :closed [usha-home.id]
    :open-holders {window "on" work-surface "on" hall-seat "on" run "in" hall-hook "on" kit-bag.id "in" tub "in"}
    :answers {"what did you see about the new dough" proof-answer
              "where is the proof band" (fn [world]
                (if (= (.get world.positions band) tub)
                  "The paper proof band is around the clear tub."
                  (at-item world band)))
              "where is the dough card" (fn [world] (at-item world scraper.id))
              "where are the cooled rolls" (fn [world] (at-item world rolls True))
              "where is cloud" (fn [world] (at-item world cloud.id))
              "where is whisk" (fn [world] (at-item world whisk.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ProofByDoor
    {"see-second-mark" [["What did you see about the new dough?" "rose past the first pencil line"]
                        ["Where is the proof band?" "on the inside window sill"]
                        ["Where is the dough card?" "on Usha's baking board"]
                        ["Where is Cloud?" "on the hall chair"]
                        ["Where is Whisk?" "in the covered hen run"]]
     "bring-rolls-back" [["What did you see about the new dough?" "still resting with one pencil line"]
                         ["Where is the proof band?" "around the clear tub"]
                         ["Where is the dough card?" "at 23 Well Steps"]
                         ["Where are the cooled rolls?" "Lou Hart has"]
                         ["Where is Cloud?" "on the inside window sill"]
                         ["Where is Whisk?" "in the covered hen run"]]}))
