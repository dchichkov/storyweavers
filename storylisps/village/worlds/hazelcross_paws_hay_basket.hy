"A strip found beside Paws's basket has two possible owners."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "hazelcross-paws-hay-basket")
      lena (v.fact "lena-vega")
      inez (v.fact "inez-vega")
      rosa (v.fact "rosa-dale")
      paws (v.fact "hazelcross-paws")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      strip "paws-strip-cloth"
      patch "paws-strip-patch"
      stand "paws-strip-stand"
      board "paws-strip-board")

(assert (and (= (basket.one "owner") lena.id)
             (= (basket.one "used-with") paws.id)
             (= (basket.attribute "base") "reed")
             (basket.allowed? "shift" lena.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")
             (= (get rosa.fields "pronouns") "she")
             (= (get paws.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (basket.one "kept-at") home.id)
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (paws.one "owner") lena.id)
             (= (get paws.fields "species") "rabbit")
             (= (get basket.fields "use") "feed")))

(setv entry-room street.id
      anchor-facts #("hazelcross-paws-hay-basket" "lena-vega" "inez-vega"
                     "rosa-dale" "hazelcross-paws" "hazelcross-21-hazel-crescent"
                     "hazel-crescent"))

(defn strip-place [w] (at-item w strip))
(defn basket-place [w] (at-item w basket.id))

(defn claims [w]
  (cond
    (in "admit" w.story)
      "Inez and Rosa each recognize the strip. Inez is now unsure of her memory of its knot; Rosa's answer fits, but neither woman is certain."
    (in "rosa-claim" w.story)
      "Inez and Rosa each think the strip might be hers. They have not tested what they remember."
    (in "inez-claim" w.story)
      "Inez thinks the strip might be hers. Rosa has not yet said what she remembers."
    True "No one has made a claim about the strip yet."))

(defn test-state [w]
  (cond
    (in "test-fold" w.story)
      "The end was unfolded. The knot is blue, not green; that fits Rosa's memory, but a blue knot alone cannot settle who owns the strip."
    (in "compare" w.story)
      "Inez remembers a green knot and Rosa remembers a blue one. The folded end has not been opened."
    True "The end is still folded. No one has compared memories of the knot yet."))

(defn plan-state [w]
  (cond
    (in "hand-end" w.story)
      "Rosa has the strip and will ask Inez if she finds she was wrong."
    (in "give-strip" w.story)
      "Rosa has the strip, though she has not yet made her plan for it."
    (in "hand-lift" w.story)
      "You are carrying the strip to Rosa; you have not handed it to her."
    (in "choose-hand" w.story)
      "You chose to give the strip to Rosa. It has not moved from the patch."
    (in "board-end" w.story)
      "The strip is on the board, where Inez and Rosa can both see it while they ask about it."
    (in "show-strip" w.story)
      "The strip is on the board. Inez and Rosa have not yet agreed when to look again."
    (in "board-lift" w.story)
      "You are carrying the strip to the board; it is not on the board yet."
    (in "choose-board" w.story)
      "You chose to leave the strip on the board. It has not moved from the patch."
    (in "plans" w.story)
      "You can give the strip to Rosa or leave it visible on the board. It is still on the patch."
    True "No plan for the strip has been chosen."))

(defn sight-state [w]
  (cond
    (in "witness" w.story)
      "Lena saw the strip beside the basket when she came out. She did not see either woman drop it."
    (in "point" w.story)
      "Lena has noticed the strip, but has not yet said what she saw earlier."
    True "Lena has not yet been asked what she saw."))

(setv story-type
  (connected-story
    "The Blue Knot Beside Paws's Basket"
    street.id
    "A narrow strip of cloth lies on a dry patch of Hazel Crescent. Lena nearly steps on it as she comes out carrying Paws's small blue hay basket. Inez reaches for the strip, then stops. Rosa, coming along the path, says, ‘That looks like mine.’ A little board stands beside the path. The basket is empty; Paws is at home."
    "Find out what Inez and Rosa remember, then decide where the strip should go."
    {"hand-end" #("strip-with-rosa" "Rosa has the strip and a way to ask Inez again.")
     "board-end" #("strip-on-board" "The strip stays visible on the board while its owner remains uncertain.")}
    #(
      (Beat "point" "point-strip" lena.id
        "You point to the strip before anyone picks it up. Lena stops, her basket against her coat. ‘I thought that was Inez's,’ she says. Inez bends closer, while Rosa waits at the edge of the patch. The cloth is narrow, with one end folded under. A breeze lifts that end and lets it fall again."
        "Lena noticed the strip and thought it might be Inez's."
        :pattern "point out the strip to ?thing")

      (Beat "set-basket" "settle-basket" lena.id
        "Lena sets Paws's basket on the small stand beside the path. Its blue reed base makes a soft sound against the wood. ‘I brought it out to wipe it,’ she says. ‘Paws uses it for hay at home.’ With her hands free, she can look at the strip without letting the basket cover it."
        "Lena set her basket on the stand."
        :after #("point")
        :reveal #(#(basket.id stand))
        :pattern "make room for the basket with ?thing")

      (Beat "inez-claim" "hear-inez" inez.id
        "‘I had a strip like that,’ Inez says softly. ‘I used it to tie a little bundle. There's a green stitch near one end.’ She points without touching it. The fold hides that end now. Lena nods at once. ‘Then it must be yours.’ Inez smiles, but Rosa is still looking at the cloth."
        "Inez recognized the strip and remembered a green stitch."
        :after #("set-basket")
        :pattern "hear the first claim from ?thing")

      (Beat "rosa-claim" "hear-rosa" rosa.id
        "Rosa shakes her head. ‘I had one like it too, for tying stems. Mine had a green stitch where I mended it.’ She draws the size in the air between her hands. Inez looks again. ‘Oh. I didn't know yours had that.’ Neither can see the stitch while the end is folded."
        "Rosa also recognized the strip and remembered a green stitch."
        :after #("inez-claim")
        :pattern "hear the other claim from ?thing")

      (Beat "witness" "trace-sighting" lena.id
        "Lena looks from the strip to the front path. ‘It was already here when I came out. I saw it beside my basket after I stopped; I didn't see it fall.’ She gives Inez a quick, sorry smile. ‘I said it must be yours too soon.’ Rosa thanks her for saying what she actually saw."
        "Lena saw the strip but not who dropped it."
        :after #("rosa-claim")
        :pattern "trace the sighting with ?thing")

      (Beat "compare" "compare-knots" inez.id
        "You ask about the folded end instead of the stitch. Inez presses a finger to her chin. ‘A green knot, I think.’ Rosa says, ‘Mine had a blue knot. I tied it after the mending.’ Inez nods, then pauses. ‘I could be mixing up two strips.’ The end remains folded on the patch."
        "Inez and Rosa remembered knots of different colors."
        :after #("witness")
        :pattern "compare the knot with ?thing")

      (Beat "test-fold" "unfold-end" lena.id
        "You lift the folded end without taking the strip off the patch. A small green stitch shows, and beyond it a tight blue knot. ‘Blue,’ says Lena. Rosa lets out a breath. Inez leans down for a better look. You lay the end open again, so all three can see what the fold had hidden."
        "The fold was opened, showing a green stitch and a blue knot."
        :after #("compare")
        :pattern "open the folded end with ?thing")

      (Beat "admit" "rethink-claim" inez.id
        "Inez rubs her thumb across her palm. ‘I was so sure about green. Perhaps that was the other strip.’ She looks at Rosa. ‘You remembered blue, but I may have tied a blue knot too. I don't remember every one.’ Rosa nods. ‘I can't swear it is mine just because I got the color right.’"
        "Inez is unsure of her knot memory; the test supports Rosa without proving ownership."
        :after #("test-fold")
        :pattern "reconsider the claim with ?thing")

      (Beat "plans" "weigh-plans" lena.id
        "Lena points to the little board by the path. Its lower bar will hold the strip where Inez and Rosa can both see it. Rosa could instead take the strip now and ask Inez again if she finds another at home. ‘I'd rather have it for the garden,’ Rosa says. Inez likes the board: ‘Then neither of us has to guess today.’"
        "The visitor can give the strip to Rosa or leave it visible on the board."
        :after #("admit")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-hand" "choose-rosa" rosa.id
        "You tell Rosa you will give her the strip. Her face lights up, though she glances at Inez before reaching out. ‘I won't tie anything with it until I've had another look at home,’ she says. Inez accepts that, but asks Rosa to tell her if she finds the other strip. This choice has not moved the cloth."
        "The visitor chose Rosa; the strip remains on the patch."
        :after #("plans") :group "strip-choice"
        :pattern "choose rosa for the strip with ?thing")

      (Beat "hand-lift" "lift-for-rosa" rosa.id
        "You lift the strip from the dry patch. It is light, and the blue knot catches for a moment against your finger. Rosa holds out her hand but waits for you to pass it. Inez watches the empty patch. ‘I can still ask about it,’ she says. Rosa answers, ‘Please do.’"
        "The visitor picked up the strip for Rosa."
        :after #("choose-hand")
        :reveal #(#(strip "pack"))
        :pattern "lift the strip for rosa with ?thing")

      (Beat "give-strip" "hand-to-rosa" rosa.id
        "You place the strip in Rosa's hand. She folds it loosely, leaving the blue knot at the top. ‘I'll take a look at my things before I use it,’ she says. Inez cannot see the strip once Rosa closes her fingers around it, but Rosa opens her hand once to show her the knot again."
        "The visitor handed the strip to Rosa."
        :after #("hand-lift") :carry #(strip)
        :reveal #(#(strip rosa.id))
        :pattern "hand the strip to ?thing")

      (Beat "rosa-plan" "make-rosa-plan" rosa.id
        "Rosa says she'll look for her other tying strip when she gets home. ‘If I find one with the same mend, I'll bring this one back to show Inez.’ Inez gives a little laugh. ‘And I'll look for the green knot I was so sure of.’ Rosa keeps the strip in her closed hand."
        "Rosa will compare the strip with her things at home."
        :after #("give-strip")
        :pattern "make a home plan with ?thing")

      (Beat "hand-end" "finish-rosa" inez.id
        "Inez offers Rosa a hand, and Rosa takes it with her free one. ‘It may be yours,’ Inez says. ‘It may be mine. Tell me what you find.’ Rosa agrees. She can take the strip with her now, though Inez cannot look at it again without asking. Lena lifts a corner of her cloth, ready to wipe the basket."
        "Rosa keeps the strip for now and will tell Inez what she finds."
        :after #("rosa-plan")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-board" "choose-board" inez.id
        "You choose the board. Rosa looks disappointed. ‘I could have used a strip today,’ she says. Then she looks at the knot again. ‘But I can find another tie, and I can come back to this one.’ Inez makes space beside the bar. The strip is still on the patch; choosing has not put it anywhere."
        "The visitor chose the board; the strip remains on the patch."
        :after #("plans") :group "strip-choice"
        :pattern "choose the board with ?thing")

      (Beat "board-lift" "lift-for-board" inez.id
        "You lift the strip from the patch. The open end falls over your hand, with the blue knot against your thumb. Inez points out the gap beneath the board's lower bar. Rosa holds the board steady so it will not tip while you cross the short space. The patch is empty now."
        "The visitor picked up the strip for the board."
        :after #("choose-board")
        :reveal #(#(strip "pack"))
        :pattern "lift the strip for the board with ?thing")

      (Beat "show-strip" "place-on-board" inez.id
        "You tuck one end beneath the lower bar, leaving the green stitch and blue knot in view. Rosa lets go of the board. A breeze moves the free end, but the bar holds it. ‘There,’ Inez says. She steps back, and Rosa can see it too. Neither woman has to carry it away yet."
        "The visitor placed the strip visibly on the board."
        :after #("board-lift") :carry #(strip)
        :reveal #(#(strip board))
        :pattern "show the strip on the board with ?thing")

      (Beat "board-plan" "make-board-plan" rosa.id
        "Rosa touches the edge of the bar, not the strip. ‘I'll look among my things and come back this afternoon,’ she says. Inez plans to look for her own strip too. ‘If one of us finds it, we can look at the knot together.’ Rosa still needs a tie for her stems; she says she has string at home."
        "Rosa and Inez plan to look at their things and return."
        :after #("show-strip")
        :pattern "make a return plan with ?thing")

      (Beat "board-end" "finish-board" lena.id
        "Lena stands where she can see the strip against the board. ‘The blue knot shows from here,’ she says. Inez and Rosa each check from the path. Rosa has lost the use of this strip for now, but both can return to the same visible clue. Lena reaches for her cloth and begins to wipe the basket."
        "The strip remains visible while Inez and Rosa look for more evidence."
        :after #("board-plan")
        :pattern "finish the board plan with ?thing")

      (Beat "basket-detail" "talk-basket" lena.id
        "Lena touches the round edge of the blue basket on its stand. ‘It's Paws's hay basket, but I'm the one who looks after it,’ she says. The reed is light, and the plain sides have no tag. ‘I brought it out empty to wipe it. The strip isn't a label from the basket.’"
        "Lena explained why the basket is outside."
        :after #("set-basket")
        :pattern "ask ?thing about the basket")

      (Beat "earlier-detail" "remember-sighting" lena.id
        "‘I saw the strip after I stopped beside the path,’ Lena says. ‘I didn't see it come out of anyone's hand.’ She remembers how quickly she agreed with Inez's first thought. ‘I was trying to help. I should have asked what she'd seen before I spoke for her.’ Inez gives her a small smile."
        "Lena distinguishes her sighting from her first guess."
        :after #("witness")
        :pattern "ask ?thing about the earlier sighting")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lena.id street.id inez.id street.id rosa.id street.id}
    :props {basket.id lena.id strip patch patch street.id stand street.id board street.id}
    :local {strip (Entity "item" "the cloth strip" #("strip" "cloth strip")
                    "A narrow strip of cloth.")
            patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch beside the public path.")
            stand (Entity "feature" "the small stand" #("stand")
                    "A low wooden stand beside the path.")
            board (Entity "feature" "the little board" #("board")
                    "A little board with a narrow lower bar.")}
    :details {basket.id "A small, plain blue reed basket with a round edge."
              lena.id "Lena has a low voice and a quick smile."
              inez.id "Inez speaks softly and looks closely."
              rosa.id "Rosa watches the strip with care."
              street.id "The paved street curves past the front paths. A little board stands beside the path."}
    :aliases {lena.id #("lena") inez.id #("inez") rosa.id #("rosa")
              basket.id #("basket" "hay basket")}
    :fixtures [basket.id strip patch stand board]
    :open-holders {patch "on" stand "on" board "on"}
    :answers {"where is the strip" strip-place
              "where is paws basket" basket-place
              "who claims the strip" claims
              "what did the knot show" test-state
              "what is the plan for the strip" plan-state
              "what did lena see" sight-state}
    :village v))

(setv common
  #("point out the strip to lena"
    "where is paws basket"
    "make room for the basket with lena"
    "where is paws basket"
    "hear the first claim from inez"
    "hear the other claim from rosa"
    "who claims the strip"
    "trace the sighting with lena"
    "compare the knot with inez"
    "what did the knot show"
    "open the folded end with lena"
    "what did the knot show"
    "reconsider the claim with inez"
    "weigh the two places with lena"))

(setv walkthroughs
  {"hand-end"
    (+ common
       #("where is the strip"
         "choose rosa for the strip with rosa"
         "what is the plan for the strip"
         "where is the strip"
         "lift the strip for rosa with rosa"
         "where is the strip"
         "hand the strip to rosa"
         "where is the strip"
         "make a home plan with rosa"
         "finish the hand plan with inez"))
   "board-end"
    (+ common
       #("where is the strip"
         "choose the board with inez"
         "what is the plan for the strip"
         "where is the strip"
         "lift the strip for the board with inez"
         "where is the strip"
         "show the strip on the board with inez"
         "where is the strip"
         "make a return plan with rosa"
         "finish the board plan with lena"))})

(setv optional-walkthroughs
  {"board-end"
    (+ #("point out the strip to lena"
         "what did lena see"
         "where is paws basket"
         "make room for the basket with lena"
         "where is paws basket"
         "ask lena about the basket"
         "hear the first claim from inez"
         "hear the other claim from rosa"
         "trace the sighting with lena"
         "ask lena about the earlier sighting"
         "compare the knot with inez"
         "what did the knot show"
         "open the folded end with lena"
         "what did the knot show"
         "reconsider the claim with inez"
         "who claims the strip"
         "weigh the two places with lena"
         "where is the strip"
         "choose the board with inez"
         "where is the strip"
         "lift the strip for the board with inez"
         "where is the strip"
         "show the strip on the board with inez"
         "where is the strip"
         "make a return plan with rosa"
         "what is the plan for the strip"
         "finish the board plan with lena")
       #())})
