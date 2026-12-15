"A small dog changes the plans for a ball on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "birchfield-pip-lead")
      iona (v.fact "iona-bell")
      pip (v.fact "birchfield-pip")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      crate "pip-crate-wooden-crate"
      ball "pip-crate-ball"
      patch "pip-crate-open-patch"
      verge "pip-crate-grass-verge")

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") iona.id)))
(assert (and (= (lead.one "used-with") pip.id)
             (lead.allowed? "shift" iona.id)))
(assert (and (= (get iona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")
             (= (get pip.fields "pronouns") "it")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("birchfield-pip-lead" "iona-bell" "birchfield-pip"
                     "lee-bell" "birchfield-21-birch-walk" "birch-walk"))

(defn ball-place [w] (at-item w ball))
(defn crate-place [w] (at-item w crate))
(defn lead-place [w] (at-item w lead.id))

(defn pip-place [w]
  (cond
    (= (.get w.positions pip.id) patch)
      "Pip is on the open patch beside the ball."
    (= (.get w.positions pip.id) street.id)
      "Pip is on Birch Walk, where the crate no longer hides it."
    (= (.get w.positions pip.id) crate)
      "Pip is behind the wooden crate, out of sight from this side."
    True (at-item w pip.id)))

(defn next-plan [w]
  (cond
    (in "crate-choice" w.story)
      "Lee chose to move the crate. The ball was not moved by that choice."
    (in "patch-choice" w.story)
      "Lee chose the open patch. The ball was not moved by that choice."
    (in "compare-ways" w.story)
      "Lee is thinking about the open patch and the grass verge."
    True "Lee has not yet settled on a way to prepare another try."))

(defn call-result [w]
  (if (in "first-call" w.story)
    "Iona called from the near side. Pip did not come out on that call."
    "Iona has not yet tried calling Pip from the near side."))

(setv story-type
  (connected-story
    "Pip Behind the Wooden Crate"
    street.id
    "Pip has made an unexpected stop on Birch Walk. Instead of following Lee's ball, the little dog went behind a wooden crate and sat out of sight. Iona holds Pip's tan lead on the near side. Lee's ball has stopped on the paving, and Lee is looking at the crate. ‘That wasn't my plan,’ they say."
    "Help Iona and Lee prepare a different next try without pulling Pip out."
    {"patch-end" #("ball-on-patch" "Pip has come out to the patch, where the ball rests.")
     "verge-end" #("crate-on-verge" "The crate and ball rest on the verge; Pip is visible where it stayed.")}
    #(
      (Beat "notice-choice" "notice-choice" lee.id
        "Lee points at the space behind the crate. ‘I rolled the ball this way. Pip went the other way round and sat down.’ They give a small laugh, then stop. From here the crate hides the dog, though the lead runs past its corner to Iona's hand. The ball is close enough for you to reach without going behind the crate."
        "Lee saw Pip choose the far side of the crate."
        :pattern "follow the roll with ?thing")

      (Beat "first-call" "first-call" iona.id
        "Iona bends a little and calls, ‘Pip, here.’ The lead stays slack, but Pip doesn't appear. Iona waits, then straightens. ‘I thought it would come round to the ball. I can't see its face from this side, so I don't know what it is looking at.’ She keeps the lead in her hand and doesn't pull on it."
        "Iona's first call did not bring Pip out."
        :after #("notice-choice") :pattern "try the first call with ?thing")

      (Beat "offer-help" "offer-help" lee.id
        "Lee crouches near the ball, then looks at Iona. ‘I was going to roll it again. But if I roll from here, it may go right past the crate.’ They ask you to lift their ball instead, so it won't roll while they think. Iona nods. ‘I'll stay here with the lead. We have time to look first.’"
        "Lee asked the visitor to lift the ball."
        :after #("first-call") :pattern "offer a hand to ?thing")

      (Beat "lift-ball" "lift-ball" ball
        "You lift the ball from the paving. It is cool and a little dusty, with a pale stripe around it. Lee watches your hand rather than calling Pip again. ‘Good,’ they say. ‘Now it can't roll away while we decide where to start.’ The ball stays in your hand; neither the crate nor Pip has moved."
        "The visitor lifted Lee's ball."
        :after #("offer-help") :reveal #(#(ball "pack"))
        :pattern "lift ?thing clear")

      (Beat "show-ball" "show-ball" iona.id
        "You show Iona the ball in your hand. She looks from it to the corner of the crate. ‘Pip may not even have seen where it stopped. And I can't see Pip from here.’ She points to the open paving without letting go of the lead. Lee follows her finger. ‘We could start somewhere else,’ they say."
        "Iona noticed that the crate blocks her view."
        :after #("lift-ball") :carry #(ball)
        :pattern "show the ball to ?thing")

      (Beat "compare-ways" "compare-ways" lee.id
        "Lee studies the open patch, then the grass verge. ‘We could leave the crate and set the ball on that patch. Iona could call Pip round to it. Or we could shift the crate onto the verge, so we can see Pip where it is.’ Iona says she can hold the lead for either plan. Lee asks which one you want to help with."
        "Lee offered two different ways to prepare."
        :after #("show-ball") :pattern "weigh the two ways with ?thing")

      (Beat "patch-choice" "patch-choice" lee.id
        "‘Let's use the patch,’ Lee says when you point to it. ‘I want Pip to have an easy way to come round, if it wants to.’ Iona looks at the space between the crate and the patch and agrees to call from her side. You still hold the ball. Lee leaves the crate where it is."
        "Lee chose the open patch without moving the ball."
        :after #("compare-ways") :group "next-try"
        :pattern "choose the open patch with ?thing")

      (Beat "set-patch" "set-patch" ball
        "You carry the ball a short way and set it on the open patch. It rocks once and settles. Lee kneels at the edge of the paving, leaving the way around the crate clear. ‘There,’ they say. ‘I won't roll it yet.’ Iona can see the ball from her place, though the crate still hides Pip."
        "The visitor set the ball on the patch."
        :after #("patch-choice") :carry #(ball)
        :reveal #(#(ball patch)) :pattern "settle ?thing on the patch")

      (Beat "call-patch" "call-patch" iona.id
        "Iona calls Pip again, softly. For a moment nothing happens. Then Pip comes around the end of the crate, nose low, and stops by the ball. Iona lets the lead follow without pulling it tight. Lee's hands stay on their knees. ‘It came out!’ they say, bright enough that Iona smiles, though the ball has not been rolled."
        "Pip came around to the patch after Iona called."
        :after #("set-patch") :reveal #(#(pip.id patch))
        :pattern "make the patch call with ?thing")

      (Beat "patch-space" "patch-space" lee.id
        "Lee shifts their knees back from the patch. Pip sniffs the ball and then looks at Iona. ‘I wanted to roll it straight away,’ Lee admits, ‘but it might want a moment first.’ Iona watches Pip too. The ball stays still between them, and the open side of the patch gives the little dog room to turn."
        "Lee gave Pip room beside the ball."
        :after #("call-patch") :pattern "give the patch space with ?thing")

      (Beat "patch-end" "patch-end" iona.id
        "Iona keeps the lead in her hand while Pip stands by the ball. Lee holds out an empty palm rather than reaching for it. ‘Next time I'll see where Pip is before I roll,’ they say. Iona's smile comes quickly. ‘And I'll make sure I can see it.’ The ball remains on the patch for their next try."
        "Pip and the ball remain together on the patch."
        :after #("patch-space") :pattern "finish the patch try with ?thing")

      (Beat "crate-choice" "crate-choice" lee.id
        "‘Let's move the crate,’ Lee says when you point to the verge. ‘Then we can see Pip without asking it to come out first.’ Iona agrees and watches the lead at the corner. Lee shows you which side of the crate is empty. You still hold the ball, and the crate has not moved yet."
        "Lee chose to move the crate without moving it yet."
        :after #("compare-ways") :group "next-try"
        :pattern "choose the grass verge with ?thing")

      (Beat "shift-crate" "shift-crate" crate
        "With Lee beside you, you push the empty crate onto the grass verge. Its bottom gives a short scrape against the paving. Pip sits where the crate was, now visible, and blinks at the open space. Iona keeps the lead clear of the moving corner. ‘Oh,’ Lee says. ‘It was right there.’ Pip hasn't had to walk out."
        "The crate moved to the verge, revealing Pip."
        :after #("crate-choice") :reveal #(#(crate verge) #(pip.id street.id))
        :pattern "shift ?thing to the verge")

      (Beat "hand-ball" "hand-ball" lee.id
        "You hand the ball to Lee. They close both hands around it and look at Pip, now visible beside Iona. ‘I thought it had gone farther away,’ they say. ‘I was ready to throw again without seeing it.’ Iona gives Pip a little space on the lead. Lee doesn't throw; they wait with the ball in their hands."
        "The visitor handed the ball to Lee."
        :after #("shift-crate") :carry #(ball)
        :reveal #(#(ball lee.id)) :pattern "hand the ball to ?thing")

      (Beat "set-verge" "set-verge" lee.id
        "Lee bends and places the ball on the grass verge, beside the crate. ‘It can see this spot now, and so can we,’ they say. Pip stays by Iona and watches Lee's hand come away. The ball doesn't roll on the grass. Lee rises slowly, pleased to have a place ready without sending it past the dog."
        "Lee placed the ball beside the crate on the verge."
        :after #("hand-ball") :reveal #(#(ball verge))
        :pattern "prepare the verge with ?thing")

      (Beat "verge-end" "verge-end" iona.id
        "Iona looks at Pip, then at the ball on the grass. ‘We can begin from there when it's ready,’ she says. Lee gives the crate a careful glance. ‘And I won't have to guess where Pip went.’ Pip stays beside Iona for the moment. The crate and ball remain on the verge, clear of the paving."
        "The crate and ball remain on the verge."
        :after #("set-verge") :pattern "finish the verge try with ?thing")

      (Beat "lee-witness" "lee-witness" lee.id
        "Lee draws the route of the first roll in the air with one finger. ‘The ball went this way, and Pip went round the other end. I thought it would turn back for the ball.’ They lower their hand. ‘I saw it go behind the crate, but I couldn't see its face once it was there.’"
        "Lee described what they saw before Pip went behind the crate."
        :after #("notice-choice") :pattern "ask ?thing about the first roll")

      (Beat "lead-detail" "lead-detail" iona.id
        "Iona shows you the end of the lead in her hand. Its tan nylon is light, with a plain surface and a firm grip. ‘It's mine, and I brought it for Pip's walk,’ she says. ‘I'll handle it while we sort this out.’ She keeps her hand low and gives the strap enough room to follow Pip."
        "Iona explained that she handles Pip's lead."
        :pattern "ask ?thing about the strap")

      (Beat "crate-detail" "crate-detail" crate
        "You trace the air along the wooden crate's near edge. Its broad side is high enough to hide a small dog sitting close behind it. The bottom is flat, and there is nothing inside. Lee says they brought it outside and can help you shift it if that becomes the plan. You leave it where it is for now."
        "The crate has a broad side and an empty inside."
        :pattern "trace the edge of ?thing")

      (Beat "patch-detail" "patch-detail" patch
        "You study the open patch. It is a short distance from the crate, with enough clear paving beside it for Lee to kneel without filling the way around. A pale line in the paving marks one edge. Lee follows your glance. ‘That gives us somewhere to start,’ they say, ‘even if Pip takes its time.’"
        "The patch has a clear side beside it."
        :pattern "study the edge of ?thing")

      (Beat "lee-wait" "lee-wait" lee.id
        "‘What if Pip just waits?’ you ask. Lee presses their lips together, then opens their hands. ‘Then we wait too, I think. I wanted to see it chase the ball, but I don't want to make it.’ Iona hears them and nods. Lee looks at the ball's pale stripe and raises and lowers their shoulders a little."
        "Lee is willing to wait if Pip does not chase."
        :after #("lift-ball") :pattern "wonder about waiting with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {iona.id street.id lee.id street.id pip.id crate}
    :props {lead.id iona.id ball street.id crate street.id
            patch street.id verge street.id}
    :local {
      ball (Entity "item" "the striped ball" #("ball" "striped ball")
              "A small ball with a pale stripe. Lee brought it for Pip.")
      crate (Entity "feature" "the wooden crate" #("crate" "wooden crate")
               "An empty wooden crate with a broad side.")
      patch (Entity "feature" "the open patch" #("patch" "open patch")
               "A clear patch of paving beside the crate's starting place.")
      verge (Entity "feature" "the grass verge" #("verge" "grass verge")
               "A strip of grass beside the paving.")}
    :fixtures [lead.id crate patch verge]
    :open-holders {patch "on" verge "on"}
    :aliases {iona.id #("iona") lee.id #("lee") pip.id #("pip")
              lead.id #("lead")}
    :answers {"where is the ball" ball-place
              "where is the crate" crate-place
              "where is pip" pip-place
              "where is pips lead" lead-place
              "what is the next plan" next-plan
              "what happened on the first call" call-result}
    :village v))

(setv common
  #("follow the roll with lee"
    "what happened on the first call"
    "try the first call with iona"
    "what happened on the first call"
    "offer a hand to lee"
    "where is the ball"
    "lift ball clear"
    "where is the ball"
    "show the ball to iona"
    "weigh the two ways with lee"))

(setv patch-route
  #("what is the next plan"
    "choose the open patch with lee"
    "what is the next plan"
    "where is the ball"
    "settle ball on the patch"
    "where is the ball"
    "where is pip"
    "make the patch call with iona"
    "where is pip"
    "give the patch space with lee"
    "finish the patch try with iona"))

(setv verge-route
  #("what is the next plan"
    "choose the grass verge with lee"
    "what is the next plan"
    "where is the crate"
    "where is pip"
    "shift crate to the verge"
    "where is the crate"
    "where is pip"
    "where is the ball"
    "hand the ball to lee"
    "where is the ball"
    "prepare the verge with lee"
    "where is the ball"
    "finish the verge try with iona"))

(setv walkthroughs
  {"patch-end" (+ common patch-route)
   "verge-end" (+ common verge-route)})

(setv optional-walkthroughs
  {"patch-end"
    (+ common
       #("ask lee about the first roll"
         "ask iona about the strap"
         "trace the edge of crate"
         "study the edge of patch"
         "wonder about waiting with lee")
       patch-route)
   "verge-end"
    (+ common
       #("ask lee about the first roll"
         "ask iona about the strap"
         "trace the edge of crate"
         "study the edge of patch"
         "wonder about waiting with lee")
       verge-route)})
