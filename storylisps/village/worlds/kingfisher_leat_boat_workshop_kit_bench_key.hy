"A loose rail and a bench key on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "leat-boat-workshop-kit-bench-key")
      workshop (v.fact "leat-boat-workshop")
      street (v.fact "kingfisher-way")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab"))

(assert (= (key.one "owner") workshop.id))
(assert (and (= (key.attribute "base") "steel")
             (key.allowed? "shift" beni.id)
             (key.allowed? "lend" beni.id)))
(assert (= (get workshop.fields "access") "staff"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (in beni.id (fia.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("leat-boat-workshop-kit-bench-key"
                     "leat-boat-workshop"
                     "kingfisher-way"
                     "beni-saab"
                     "fia-saab")
      bench "rail-pause-bench"
      rail "rail-pause-rail"
      strip "rail-pause-strip"
      block "rail-pause-block"
      patch "rail-pause-patch"
      curb "rail-pause-curb"
      slip "rail-pause-slip")

(defn key-place [w]
  (at-item w key.id))

(defn strip-place [w]
  (at-item w strip))

(defn rail-place [w]
  (at-item w rail))

(defn slip-place [w]
  (at-item w slip))

(defn arrow-state [w]
  (cond
    (.get w.story "read-arrow")
      "You read Fia's arrow while the slip was open. It points left."
    (.get w.story "fold-arrow")
      "Beni saw that the arrow pointed left before he folded the slip. You did not read it yourself."
    (.get w.story "show-arrow")
      "The open slip is on the bench. Fia's arrow is there to read."
    True
      "Fia has a folded slip. She has not shown you what is on it."))

(defn plan-state [w]
  (cond
    (.get w.story "support-end")
      "The strip remains on the block, with one end of the rail on it."
    (.get w.story "turns-end")
      "The rail and the strip remain on the bench."
    (.get w.story "try-support")
      "Fia has tried the support. The strip is on the block and one end of the rail rests on it."
    (.get w.story "set-support")
      "The strip is on the block and one end of the rail rests on it. Fia has not tried it yet."
    (.get w.story "release-rail")
      "Fia has released the rail onto the bench. The strip is also on the bench."
    (.get w.story "steady-rail")
      "Fia is holding the rail for Beni. The strip is on the bench."
    (.get w.story "choose-support")
      "You chose to make a support. The strip has not been moved for it yet."
    (.get w.story "choose-turns")
      "You chose to take turns holding the rail. Nobody has moved it for that plan yet."
    (.get w.story "weigh-plans")
      "Fia has offered two plans. You have not chosen one."
    True
      "There is no chosen plan for the rail yet."))

(defn mistake-state [w]
  (cond
    (.get w.story "lift-strip")
      "Fia pushed the strip, and it slid to the curb. You have since lifted it onto the bench."
    (.get w.story "push-strip")
      "Fia pushed the strip, and it slid to the curb. It is still there."
    True
      "Fia has not tried pushing the strip."))

(setv story-type
  (connected-story
    "Fia's Arrow and the Loose Rail"
    street.id
    "A wooden rail gives a sharp clack outside the Leat Boat Workshop. Beni catches one end; Fia reaches for the other as their folding kit bench tips. A narrow strip begins to slide across its top. ‘Could you help us?’ Beni calls. The workshop is behind them, but the work is out here on Kingfisher Way."
    "Help Beni and Fia hold the rail while Beni adjusts the bench joint."
    {"turns-end" #("rail-held-in-turns"
                    "The rail rests on the bench, and the strip is beside it. Beni has returned the key to the workshop.")
     "support-end" #("rail-on-strip-support"
                      "One end of the rail rests on the strip and block. Beni has returned the key to the workshop.")}
    #(
      (Beat "catch-edge" "catch-edge" beni.id
        "You catch the edge of the bench before it tips any farther. The strip slides off with a dry tap and lands on the clear patch at your feet. Fia gets both hands on the bench top. ‘I thought it would stay there,’ she says. Beni keeps the loose rail from falling, then lowers it onto the bench."
        "You caught the bench; the strip fell onto the patch."
        :reveal #(#(strip patch))
        :pattern "catch the edge with ?thing")

      (Beat "fetch-key" "fetch-key" beni.id
        "Beni points to the joint at the end of the bench. ‘I need the workshop's bench key to adjust that. I won't be long.’ He goes inside, takes the key from its hook, and comes back out with it in his hand. The steel key is neither large nor small and has a plain face. Fia makes room for him by the bench."
        "Beni brought the workshop key outside and holds it."
        :after #("catch-edge")
        :reveal #(#(key.id beni.id))
        :pattern "fetch the bench key with ?thing")

      (Beat "show-arrow" "show-arrow" fia.id
        "Fia takes a folded slip from her pocket and opens it on the bench. ‘I drew this so we'd know which way we meant to turn,’ she says. A pencil arrow stands alone on the paper. She keeps one fingertip on a corner while Beni studies the joint. The breeze lifts the other corner, then lets it fall."
        "Fia opened her arrow slip on the bench."
        :after #("catch-edge")
        :reveal #(#(slip bench))
        :pattern "unfold the reminder with ?thing")

      (Beat "read-arrow" "read-arrow" slip
        "You lean close enough to read the pencil arrow before the breeze catches the paper again. It points left. There are no words on the slip, only that one clear mark. Fia smiles. ‘I can draw an arrow faster than I can write a whole note,’ she says, and keeps her fingertip on the corner."
        "You read Fia's left-pointing arrow."
        :after #("show-arrow")
        :pattern "read ?thing closely")

      (Beat "fold-arrow" "fold-arrow" beni.id
        "Beni looks from the slip to the joint. ‘Left. I see it,’ he says. The paper lifts again, and he folds it before it can blow away. He keeps it in his pocket. Fia pulls a face at the empty place on the bench. ‘Next time I'll hold down two corners,’ she says. Beni gives her a quick smile."
        "Beni saw the arrow and put the slip in his pocket."
        :after #("show-arrow" "fetch-key")
        :reveal #(#(slip beni.id))
        :pattern "compare the arrow with ?thing")

      (Beat "push-strip" "push-strip" fia.id
        "Fia tries to draw the fallen strip closer with the side of her boot. It slides much farther than she meant it to, across the patch and up against the curb. ‘Oh! I thought the rough ground would stop it,’ she says. Beni lets her see where it went rather than reaching across the loose rail."
        "Fia pushed the strip to the curb by mistake."
        :after #("fold-arrow")
        :reveal #(#(strip curb))
        :pattern "try the strip with ?thing")

      (Beat "lift-strip" "lift-strip" strip
        "You pick the strip up from the curb and lay it across the bench top. It is narrow, but its flat face sits steadily on the wood. Fia runs a finger along one end. ‘That's better than trying with my boot,’ she says. Beni keeps his key in hand while he looks at the rail."
        "You lifted the strip from the curb to the bench."
        :after #("push-strip")
        :reveal #(#(strip bench))
        :pattern "lift ?thing to the bench")

      (Beat "weigh-plans" "weigh-plans" fia.id
        "Fia looks at the rail, then at the block beside the bench. ‘I could hold the rail while Dad turns the key. Or we could set the strip on that block and let it hold one end.’ Beni wants the joint adjusted; Fia wants to try an idea as well. Both look to you to choose how to help."
        "Fia offered a holding plan and a support plan."
        :after #("lift-strip")
        :pattern "weigh the plans with ?thing")

      (Beat "choose-turns" "choose-turns" fia.id
        "‘Let's take turns,’ you say. Fia nods and puts her hands near the rail without lifting it yet. Beni says he can turn the key once she has a firm hold, and afterward she can let the rail rest on the bench. The strip stays where you laid it. The choice itself has not moved the rail."
        "You chose the holding plan; the rail is still on the bench."
        :after #("weigh-plans")
        :group "rail-plan"
        :pattern "choose the holding plan with ?thing")

      (Beat "steady-rail" "steady-rail" fia.id
        "Fia lifts the rail from the bench and holds it across both palms. You stand at its other end and help her keep it level. ‘Tell me when,’ she says. Beni brings the key to the joint, but waits until she has found a comfortable grip. The strip stays on the bench, clear of her hands."
        "Fia holds the rail with your help."
        :after #("choose-turns")
        :reveal #(#(rail fia.id))
        :pattern "steady the rail with ?thing")

      (Beat "turn-key" "turn-key" beni.id
        "Beni fits the key to the joint and turns it left. The metal gives a small click. Fia keeps holding the rail while you watch its far end; it no longer pulls sideways as the joint moves. ‘One more little turn,’ Beni says. He makes it, then draws the key back into his hand."
        "Beni adjusted the joint while Fia held the rail."
        :after #("steady-rail")
        :pattern "turn the key with ?thing")

      (Beat "release-rail" "release-rail" fia.id
        "Beni takes the far end for a moment while you and Fia lower the rail onto the bench. Fia opens her hands and shakes them once. ‘I could feel it trying to move before the click,’ she says. Now the rail lies beside the strip. Beni gives the joint a gentle touch and it stays where he set it."
        "Fia released the rail onto the bench beside the strip."
        :after #("turn-key")
        :reveal #(#(rail bench))
        :pattern "release the rail with ?thing")

      (Beat "turns-end" "end-turns" beni.id
        "Beni takes the key back inside and returns it to its hook, then comes out to the others. Fia taps the rail lightly. ‘My hands are free now,’ she says. ‘And we didn't need the block.’ Beni grins at her. The strip remains on the bench beside the rail, ready for another job."
        "Beni returned the key; the rail and strip remain on the bench."
        :after #("release-rail")
        :reveal #(#(key.id workshop.id))
        :pattern "finish the holding job with ?thing")

      (Beat "choose-support" "choose-support" fia.id
        "‘Let's make the support,’ you say. Fia crouches beside the block and holds her hands out to show where the strip could cross it. Beni studies the height and says the rail should reach that far. Nothing has been set on the block yet; the strip and the rail are still on the bench."
        "You chose the support plan; the pieces have not moved yet."
        :after #("weigh-plans")
        :group "rail-plan"
        :pattern "choose the support plan with ?thing")

      (Beat "set-support" "set-support" fia.id
        "You lift the strip from the bench and lay it flat across the block. Fia helps you bring one end of the rail onto the strip; the other end still reaches the bench. She lets go slowly, keeping her hands close. ‘It stays!’ she says. Beni looks along the rail, key ready in his hand."
        "You and Fia set the strip on the block and the rail on the strip."
        :after #("choose-support")
        :reveal #(#(strip block) #(rail strip))
        :pattern "set the support with ?thing")

      (Beat "adjust-joint" "adjust-joint" beni.id
        "Beni fits the key to the joint and turns it left. A small click comes from the metal. Fia watches the end of the rail resting on the strip, ready to catch it if it shifts. It stays in place while Beni makes one more little turn. He draws the key back into his hand."
        "Beni adjusted the joint while the strip supported the rail."
        :after #("set-support")
        :pattern "adjust the joint with ?thing")

      (Beat "try-support" "try-support" fia.id
        "Fia presses the rail gently, first near the bench and then over the strip. The block stays flat and the rail settles back each time. She takes her hands away. ‘That held it while Dad used the key,’ she says, pleased. Beni asks her to leave the pieces as they are while he returns the key."
        "Fia tried the support and left the pieces in place."
        :after #("adjust-joint")
        :pattern "try the support with ?thing")

      (Beat "support-end" "end-support" beni.id
        "Beni takes the key back inside and returns it to its hook, then comes out to the others. Fia points to the end of the rail still resting on the strip. ‘That little block did a job for us,’ she says. Beni smiles. The support remains beside the bench, with the strip across the block."
        "Beni returned the key; the rail remains on the strip support."
        :after #("try-support")
        :reveal #(#(key.id workshop.id))
        :pattern "finish the support job with ?thing")

      (Beat "key-detail" "key-detail" beni.id
        "Beni opens his hand just enough to show you the key. Its plain steel face catches the soft light, and its edge is round. ‘It belongs to the workshop,’ he says. ‘I brought it out for this joint, and I'll take it back when we're done.’ He closes his fingers around it again."
        "Beni showed the key and explained where it belongs."
        :after #("fetch-key")
        :pattern "ask ?thing about the bench key")

      (Beat "mistake-detail" "mistake-detail" fia.id
        "Fia looks toward the curb where the strip went. ‘I only meant to bring it a little closer,’ she says. ‘My boot sent it all the way over there instead.’ She puts one boot beside the other and tries the little motion again in the air. ‘Next time I'll use my hands for that.’"
        "Fia described how her boot sent the strip to the curb."
        :after #("push-strip")
        :pattern "ask ?thing about her boot")

      (Beat "bench-detail" "bench-detail" beni.id
        "Beni pats the folding bench. ‘It's a kit bench, not one fixed to the workshop floor. We brought it out here to work on the joint.’ He points to the loose rail and then to the block nearby. ‘I can turn the key, but I need another pair of hands, or something to hold an end.’"
        "Beni explained the folding bench and the loose rail."
        :after #("catch-edge")
        :pattern "ask ?thing about the folding bench")

      (Beat "arrow-detail" "arrow-detail" fia.id
        "Fia draws an arrow in the air with her finger. ‘I made the paper one before we started. I wanted a quick way to show Dad which way we'd meant to turn.’ She looks toward Beni's pocket. ‘He saw it before he folded it. I wish I'd held both corners down from the start.’"
        "Fia explained why she drew the arrow."
        :after #("fold-arrow")
        :pattern "ask ?thing about her arrow")
      )
    :rooms [street.id workshop.id]
    :closed [workshop.id]
    :cast {beni.id street.id
           fia.id street.id}
    :props {key.id workshop.id
            bench street.id
            rail bench
            strip bench
            block street.id
            patch street.id
            curb street.id
            slip fia.id}
    :local {bench (Entity "feature" "folding kit bench" #("bench" "kit bench")
                    "A wooden kit bench with a joint at one end.")
            rail (Entity "feature" "loose rail" #("rail")
                   "A wooden rail long enough to reach from the bench to the block.")
            strip (Entity "feature" "wooden strip" #("strip")
                    "A narrow strip of wood with a flat face.")
            block (Entity "feature" "wooden block" #("block")
                    "A low, flat wooden block beside the bench.")
            patch (Entity "feature" "clear patch" #("patch")
                    "A clear patch on the paved street.")
            curb (Entity "feature" "low curb" #("curb")
                   "The low curb at the edge of Kingfisher Way.")
            slip (Entity "feature" "arrow slip" #("slip" "paper")
                   "A small paper slip. A pencil arrow points left.")}
    :fixtures [key.id bench rail strip block patch curb slip]
    :open-holders {bench "on" strip "on" block "on" patch "on" curb "on"}
    :aliases {beni.id #("beni")
              fia.id #("fia")
              key.id #("bench key" "key")}
    :answers {"where is the key" key-place
              "where is the strip" strip-place
              "where is the rail" rail-place
              "where is the arrow slip" slip-place
              "what does the arrow show" arrow-state
              "what is the plan" plan-state
              "what happened to the strip" mistake-state}
    :village v))

(setv common
  #("catch the edge with beni"
    "where is the strip"
    "where is the key"
    "fetch the bench key with beni"
    "where is the key"
    "where is the arrow slip"
    "unfold the reminder with fia"
    "where is the arrow slip"
    "what does the arrow show"
    "compare the arrow with beni"
    "where is the arrow slip"
    "what does the arrow show"
    "where is the strip"
    "try the strip with fia"
    "where is the strip"
    "what happened to the strip"
    "lift strip to the bench"
    "where is the strip"
    "what happened to the strip"
    "weigh the plans with fia"
    "what is the plan"))

(setv turns-route
  #("choose the holding plan with fia"
    "what is the plan"
    "where is the rail"
    "steady the rail with fia"
    "where is the rail"
    "what is the plan"
    "turn the key with beni"
    "where is the rail"
    "release the rail with fia"
    "where is the rail"
    "what is the plan"
    "where is the key"
    "finish the holding job with beni"))

(setv support-route
  #("choose the support plan with fia"
    "what is the plan"
    "where is the strip"
    "where is the rail"
    "set the support with fia"
    "where is the strip"
    "where is the rail"
    "what is the plan"
    "adjust the joint with beni"
    "where is the rail"
    "try the support with fia"
    "what is the plan"
    "where is the key"
    "finish the support job with beni"))

(setv walkthroughs
  {"turns-end" (+ common turns-route)
   "support-end" (+ common support-route)})

(setv optional-common
  #("catch the edge with beni"
    "ask beni about the folding bench"
    "where is the key"
    "fetch the bench key with beni"
    "ask beni about the bench key"
    "where is the key"
    "unfold the reminder with fia"
    "where is the arrow slip"
    "read arrow slip closely"
    "what does the arrow show"
    "compare the arrow with beni"
    "where is the arrow slip"
    "what does the arrow show"
    "ask fia about her arrow"
    "where is the strip"
    "try the strip with fia"
    "ask fia about her boot"
    "what happened to the strip"
    "lift strip to the bench"
    "where is the strip"
    "weigh the plans with fia"
    "what is the plan"))

(setv optional-walkthroughs
  {"turns-end" (+ optional-common turns-route)
   "support-end" (+ optional-common support-route)})
