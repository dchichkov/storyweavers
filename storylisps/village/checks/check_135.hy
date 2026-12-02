"The Bag in the Wind. Tao tests how much fruit to carry away from a windy step."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      slip (village.fact "red-sill-grocer-fruit-shelf-stock-slip")
      bag-hook (village.fact "red-sill-grocer-paper-bag-hook")
      loop (village.fact "red-sill-grocer-paper-bag-hook-loop")
      step (village.fact "red-sill-grocer-step-dispenser")
      mat (village.fact "red-sill-grocer-step-dispenser-grip-mat")
      holder (village.fact "red-sill-grocer-kit-price-holder")
      shelter (village.fact "elm-turn-shelter")
      bench (village.fact "elm-turn-shelter-corner-bench")
      brush (village.fact "elm-turn-shelter-corner-bench-bench-brush")
      screen (village.fact "elm-turn-shelter-wind-screen")
      fruit (village.one slip.id "kept-at")
      grocer (village.one holder.id "kept-at")
      moss (village.one grocer.id "stewards")
      lise (village.one shelter.id "stewards")
      tao (village.fact "tao-park")
      sami (village.one tao.id "parent")
      acorn (village.one grocer.id "street")
      elm (village.one shelter.id "street")
      count (get slip.fields "count")
      period "autumn-afternoon"
      stone "grocer-windy-step-stone"
      all-bag "taos-full-fruit-bag"
      sleeve "taos-one-fruit-sleeve"
      apple "grocer-apple"
      pear "grocer-pear"
      plum "grocer-plum"
      fold "grocer-folded-bag-cuff"
      held "taos-fruit-reservation"
      counterweight "grocer-bag-test-block"
      open-strip "elm-open-wind-reading"
      sheltered-strip "elm-sheltered-wind-reading")

(assert (grocer.allowed? "manage" moss.id))
(assert (shelter.allowed? "manage" lise.id))
(assert (in elm.id (acorn.targets "joins")))
(assert (= (get step.fields "setting") "outside"))
(assert (= (get screen.fields "setting") "inside"))
(assert (= count 3))
(for [[place building] [[fruit grocer] [bag-hook grocer] [step grocer] [bench shelter] [screen shelter]]]
  (assert (= (place.one "building") building.id))
  (assert (= (get place.fields "access") "public")))
(for [[item place keeper slot] [[slip fruit moss "shelf"] [loop bag-hook moss "shelf"] [mat step moss "shelf"]
                                 [holder grocer moss "hook"] [brush bench lise "shelf"]]]
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" tao.id))))

(defn fruit-answer [world]
  (cond
    (and (= (.get world.positions apple) (.get world.positions pear) (.get world.positions plum) all-bag)
         (= (.get world.positions all-bag) bench.id) (= (.get world.positions fold) all-bag))
      "All three fruits came to the Corner Bench in the folded bag."
    (and (= (.get world.positions apple) sleeve)
         (= (.get world.positions pear) (.get world.positions plum) fruit.id)
         (= (.get world.positions held) holder.id))
      "Tao took one apple. Moss is holding the pear and plum at the shop for later."
    True "The fruit order hasn't been handed over yet."))

(defn wind-answer [world]
  (cond
    (= (.get world.positions sheltered-strip) screen.id)
      "The paper stopped rattling on the inside of the wind screen."
    (= (.get world.positions open-strip) stone)
      "At the grocer's step the wind opened the mouth of an empty bag."
    True "You haven't tried the paper in the wind yet."))

(setv BagInTheWind
  (connected-story
    "The Bag in the Wind" grocer.id
    "You're Tao Park. You said you'd bring something to share with Dad and Lise while they wait at the shelter. Moss has three fruit left. You want to take all three, then you see what the wind does to an open paper bag at the step. For a second it looks like somebody's already walking away with it."
    "Find out what the wind catches. Decide what to collect now and get it to the shelter."
    {"share-the-folded-bag" #("three-fruit-behind-the-screen" "Dad reaches for the bag by habit, then sees you have opened it yourself. He takes his hand away and waits while you name what came through the wind.")
     "wait-with-one-fruit" #("one-now-and-two-waiting" "Lise asks when you'll fetch the other two. You look at the quiet paper by the screen. “When Dad's ready to walk back with me,” you say. He gets the first turn with the apple.")}
    #((Beat "check-the-fruit-count" "read-whats-left" slip.id
        f"Moss holds the stock slip down with one finger. It says {count}, and you can see the apple, pear and plum on the shelf. “I can hold some back if you only want to carry one,” they say. You try to picture all three in one hand."
        "Moss confirmed the three pieces of fruit and offered to hold some for later."
        :pattern "check the last fruit against ?thing")
      (Beat "watch-the-empty-bag" "try-the-paper-loop" loop.id
        (+ "Moss takes an empty bag from the " (loop.attribute "base" period) " loop. "
           "You hold its bottom while the mouth faces the door. The paper starts to crackle before you move your hand. Moss catches one corner and puts the loop back."
           " “It's taking the wind inside it,” you say.")
        "Tao observed how the wind opened the empty paper bag on its hook."
        :after #("check-the-fruit-count")
        :reveal #(#(all-bag bag-hook.id)) :pattern "hold a paper bag at ?thing")
      (Beat "test-the-step" "watch-the-paper-by-the-stone" mat.id
        (+ "Moss lays the " (mat.attribute "base" period) " mat on the step so you can stand still. "
           "They set the empty bag on the dry edge with a little block on the bottom. The top lifts even with the block holding it. "
           "You fold the top down against the stone, and the noise stops while you hold the fold.")
        "Moss and Tao tested an open bag and a closed fold at the windy step."
        :after #("watch-the-empty-bag")
        :reveal #(#(mat.id stone) #(all-bag stone) #(counterweight all-bag) #(open-strip stone))
        :pattern "test the fold beside ?thing")
      (Beat "compare-both-orders" "compare-what-to-carry" holder.id
        (+ "At the " (holder.attribute "hue" period) " price holder Moss compares two ways to fill the order. "
           "The same bag could carry all three if you keep its mouth folded. One apple would fit a sleeve, and Moss could keep the other two for your return. "
           "You ask them to show you which slip they'd clip up if you leave fruit behind.")
        "Tao and Moss discussed a folded full bag and a partial pickup with a reservation."
        :after #("test-the-step") :pattern "compare both orders by ?thing")
      (Beat "pack-all-with-a-fold" "fill-and-close-the-bag" moss.id
        "You take the little block out and ask for all three. Moss keeps the apple low while you turn the mouth down twice. You test the fold by pinching it where you'll hold it on the way to the shelter. Three shapes still show through the paper, but nothing flaps."
        "Moss put all three fruits in the folded bag for Tao."
        :after #("compare-both-orders") :group "size-of-pickup"
        :reveal #(#(counterweight stone) #(all-bag "pack") #(apple all-bag) #(pear all-bag) #(plum all-bag) #(fold all-bag))
        :pattern "ask ?thing to fill and fold the whole bag")
      (Beat "bring-the-fold-through" "test-the-sheltered-side" screen.id
        "Across on Elm Turn you feel the folded bag pulling at your fingers. As soon as you step to the inside of the wind screen it goes quiet. You set it on the shelf beside you and loosen your grip, just enough to make sure the mouth won't open by itself there."
        "Tao carried the full bag to the shelter and checked the quiet side of its wind screen."
        :after #("pack-all-with-a-fold") :carry #(all-bag)
        :reveal #(#(sheltered-strip screen.id) #(all-bag screen.id))
        :pattern "try the folded bag inside ?thing")
      (Beat "share-the-folded-bag" "open-all-three-on-the-clean-bench" brush.id
        "Lise sweeps the far end of the Corner Bench and puts her brush back. She takes the bag from the screen without tipping it and sets it on the clean end. You hold the three shapes down with one hand and undo the fold with the other. Dad waits to hear what you brought."
        "Lise cleared the bench and Tao brought the full order out to share."
        :after #("bring-the-fold-through")
        :reveal #(#(all-bag bench.id) #(sami.id bench.id)) :pattern "share the folded bag beside ?thing")
      (Beat "reserve-the-other-two" "collect-only-an-apple" moss.id
        "“Hold the pear and plum,” you say. Moss slips the apple into a paper sleeve and writes your name on the other slip. They clip it in the holder before you let go of it. The pear and plum are still side by side on the shelf. You can carry the apple below your hand without a bag opening around it."
        "Moss handed over one apple and reserved the pear and plum for later."
        :after #("compare-both-orders") :group "size-of-pickup"
        :reveal #(#(sleeve "pack") #(apple sleeve) #(held holder.id))
        :pattern "ask ?thing to hold two fruits for later")
      (Beat "sit-on-the-clean-side" "make-a-place-to-wait" brush.id
        "Lise sweeps two seats' worth of the Corner Bench and puts the brush back. You show Dad the apple and tell him what Moss is keeping. He asks if you want to go back straight away. You say you want to see how much the paper moves inside the screen before the two of you go."
        "Lise made room for Tao and Sami while they decided when to collect the reserved fruit."
        :after #("reserve-the-other-two") :carry #(sleeve)
        :pattern "make a waiting space beside ?thing")
      (Beat "wait-with-one-fruit" "stay-on-the-quiet-side" screen.id
        "You let the top of the sleeve lift once on the open side. Behind the screen it lies down against the apple. Dad stays there with you while you set the apple, still in its sleeve, on the ledge. The rest of the order can wait with Moss while you share this one."
        "Tao and Sami shared the first apple in the sheltered area, leaving two reserved at the grocer."
        :after #("sit-on-the-clean-side") :carry #(sleeve)
        :reveal #(#(sleeve screen.id) #(sheltered-strip screen.id) #(sami.id screen.id))
        :pattern "wait with the apple behind ?thing"))
    :rooms [grocer.id fruit.id bag-hook.id step.id acorn.id elm.id shelter.id bench.id screen.id]
    :cast {moss.id grocer.id lise.id bench.id sami.id bench.id}
    :props {slip.id None loop.id None mat.id None holder.id None brush.id None stone step.id
            all-bag None sleeve None apple fruit.id pear fruit.id plum fruit.id fold None held None
            counterweight stone open-strip None sheltered-strip None}
    :local {stone (Entity "feature" "the dry edge of the grocer's step" #("stone") "A place to see what the wind catches in an empty bag.")
            all-bag (Entity "item" "the paper fruit bag" #("bag") "The mouth can open in the wind.")
            sleeve (Entity "item" "the apple sleeve" #("sleeve") "It folds tightly around one apple.")
            apple (Entity "item" "the apple" #() "One of the last three pieces of fruit.")
            pear (Entity "item" "the pear" #() "One of the last three pieces of fruit.")
            plum (Entity "item" "the plum" #() "One of the last three pieces of fruit.")
            fold (Entity "feature" "the folded cuff" #() "The paper still has the creases where Tao pinched it shut.")
            held (Entity "item" "Tao's reservation slip" #("reservation") "Hold the pear and the plum.")
            counterweight (Entity "item" "the little weight block" #() "It holds the bag bottom still for the wind test.")
            open-strip (Entity "feature" "the wind test at the step" #() "The bag opened until Tao held it folded.")
            sheltered-strip (Entity "feature" "the wind test at the screen" #() "The open edge of the paper settled behind the screen.")}
    :aliases {moss.id #("moss") lise.id #("lise") mat.id #("grip mat") holder.id #("price holder")}
    :details {grocer.id "At 44 Acorn Row, the grocer has an outside step where the wind can reach a loose bag."
              shelter.id "The public shelter at 46 Elm Turn has a screen and a bench out of the weather."}
    :fixtures [slip.id loop.id mat.id holder.id brush.id all-bag sleeve apple pear plum held counterweight]
    :open-holders {all-bag "in" sleeve "in" stone "on" holder.id "in"}
    :answers {"how much fruit did we collect" fruit-answer
              "where did the wind stop moving the paper" wind-answer
              "where is the shelter brush" (fn [world] (at-item world brush.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BagInTheWind
    {"share-the-folded-bag" [["How much fruit did we collect?" "All three fruits"]
                              ["Where did the wind stop moving the paper?" "inside of the wind screen"]
                              ["Where is the shelter brush?" "at Corner Bench"]]
     "wait-with-one-fruit" [["How much fruit did we collect?" "Moss is holding the pear and plum"]
                            ["Where did the wind stop moving the paper?" "inside of the wind screen"]
                            ["Where is the shelter brush?" "at Corner Bench"]]}))
