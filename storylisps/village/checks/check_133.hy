"The Two Lengths at the Rail. Ray helps Lise order something she can use from the stool."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tab (village.fact "maplefold-menswear-button-drawer-index-tab")
      rail (village.fact "maplefold-menswear-measure-rail")
      clip (village.fact "maplefold-menswear-measure-rail-spring-clip")
      orders (village.fact "maplefold-menswear-order-hook")
      loop (village.fact "maplefold-menswear-order-hook-loop")
      step (village.fact "maplefold-menswear-fitting-step")
      mat (village.fact "maplefold-menswear-fitting-step-grip-mat")
      holder (village.fact "maplefold-menswear-kit-price-holder")
      shop (village.fact "acorn-woodshop")
      stool (village.fact "acorn-woodshop-sanding-stool")
      drawer (village.one tab.id "kept-at")
      menswear (village.one rail.id "building")
      tom (village.one menswear.id "workers")
      lise (village.one shop.id "workers")
      mina (village.one shop.id "stewards")
      ray (village.fact "ray-soto")
      maple (village.one menswear.id "street")
      red (village.one shop.id "street")
      period "autumn-afternoon"
      stone "menswear-dry-fitting-stone"
      panel "lises-apron-panel"
      standing "lises-standing-measure"
      sitting "lises-seated-measure"
      apron-seam "lises-short-apron-seam"
      tool-fold "lises-folded-tool-pockets"
      test-tool "lises-pencil-for-the-apron")

(assert (<= #{tom.id mina.id} (set (ray.targets "parent"))))
(assert (= (tom.one "works-at") menswear.id))
(assert (= (lise.one "works-at") shop.id))
(assert (menswear.allowed? "manage" tom.id))
(assert (shop.allowed? "manage" mina.id))
(assert (= (stool.one "building") shop.id))
(assert (= (get stool.fields "access") "staff"))
(assert (in red.id (maple.targets "joins")))
(for [[item place slot] [[tab drawer "shelf"] [clip rail "shelf"] [loop orders "shelf"]
                         [mat step "shelf"] [holder menswear "hook"]]]
  (assert (= (item.one "owner") menswear.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" tom.id))
  (assert (not (item.allowed? "take" ray.id))))

(defn measure-answer [world]
  (if (and (= (.get world.positions standing) rail.id) (= (.get world.positions sitting) holder.id))
    "The standing mark was longer. Sitting with bent knees gave Lise a shorter clear length."
    "The two lengths are still being checked."))

(defn result-answer [world]
  (cond
    (and (= (.get world.positions panel) lise.id) (= (.get world.positions apron-seam) panel)
         (= (.get world.positions test-tool) panel) (in "try-the-seated-apron" world.story))
      "Lise wore the short apron and reached her pencil from the sanding stool."
    (and (= (.get world.positions panel) stool.id) (= (.get world.positions tool-fold) panel)
         (= (.get world.positions test-tool) panel) (in "use-the-stationary-roll" world.story))
      "Lise used the cloth as a stationary tool roll on the empty stool."
    True "Lise hasn't tried the finished piece yet."))

(setv TwoLengthsAtTheRail
  (connected-story
    "The Two Lengths at the Rail" menswear.id
    "You're Ray Soto. Lise has brought a square of cloth in to Dad. It used to be the front of an apron. She wants something for the sanding stool, where she's always putting a pencil down and looking for it later. The cloth looks long enough to you. Dad asks Lise to sit before you say where it ought to end."
    "Measure the cloth for sitting and standing. Help Lise try the finished piece at the woodshop."
    {"try-the-seated-apron" #("a-pencil-at-lises-hand" "Lise takes the pencil out without looking down. She puts it back and then looks, as if it might have gone somewhere else while she wasn't watching.")
     "use-the-stationary-roll" #("the-empty-stool-has-a-job" "Lise folds the cloth once with the pencil still in it. “Somebody could use the seat first and put this back after,” she says. You let her show you which side comes up.")}
    #((Beat "find-the-old-order" "check-the-drawer-index" tab.id
        (+ "Dad takes the little order card he filed behind the " (tab.attribute "hue" period) " index tab. "
           "You had written apron because that's what it was before. He leaves it open at the blank line below. "
           "“Ask her what she wants to do with it, then put that here,” he says.")
        "Tom retrieved Lise's old order and asked Ray to record its intended use."
        :pattern "find the old order behind ?thing")
      (Beat "measure-while-standing" "mark-the-standing-length" clip.id
        (+ "Lise holds the cloth against her waist while Dad fixes the strip with the "
           (clip.attribute "hue" period) " clip. Standing up, she can reach the pencil exactly where you thought the pocket could go. "
           "Dad makes a mark on the hanging strip so the first length won't get lost.")
        "Tom and Lise recorded the cloth length while she stood at the rail."
        :after #("find-the-old-order") :reveal #(#(standing rail.id) #(lise.id step.id))
        :pattern "mark the standing length beside ?thing")
      (Beat "measure-while-sitting" "mark-the-seated-clearance" mat.id
        (+ "Dad sets the " (mat.attribute "base" period) " grip mat on the fitting stone and puts the low fitting seat beside it. "
           "Lise sits with both feet still. Now the end of the cloth folds against her knees. "
           "You ask Dad to mark the shorter part that stays clear. Lise tries it twice before she says you've got it.")
        "Tom used the fitting mat and recorded a shorter clear length with Lise's knees bent."
        :after #("measure-while-standing") :reveal #(#(mat.id stone) #(sitting menswear.id) #(lise.id menswear.id))
        :pattern "try the seated length on ?thing")
      (Beat "put-the-two-notes-apart" "make-room-for-two-measures" holder.id
        (+ "Dad clips the seated strip below the " (holder.attribute "hue" period) " price holder. The standing one stays at the rail. "
           "Lise says the short measure is right if she wears the cloth. The full length could still be useful if she folds it into pockets and keeps it on the empty stool.")
        "Tom separated the two measurements, and Lise explained when either would be useful."
        :after #("measure-while-sitting") :reveal #(#(sitting holder.id)) :pattern "compare the lengths by ?thing")
      (Beat "mark-the-short-apron" "order-the-seated-fit" loop.id
        "You take the shorter length down for Dad to see and read it back to Lise. Dad pairs it with the cloth at the order loop. He folds the hem up and moves the pencil pocket nearer the side that her hand reaches. Lise picks the pencil up after he holds the fold there."
        "Tom fitted the short seated apron and let Lise try the new pocket position."
        :after #("put-the-two-notes-apart") :group "use-of-cloth"
        :reveal #(#(sitting holder.id) #(apron-seam panel) #(panel lise.id) #(test-tool panel) #(lise.id red.id))
        :pattern "order the short fit by ?thing")
      (Beat "try-the-seated-apron" "check-the-apron-from-the-stool" lise.id
        "You meet Lise on Red Sill. Mum keeps you on the public side of the woodshop door. Lise sits on the sanding stool inside and puts one hand down where the pencil used to be. Then she reaches into the new pocket. The hem stays clear when she stands to show Mum."
        "Lise checked the seated hem and retrieved the pencil while Ray waited outside."
        :after #("mark-the-short-apron") :reveal #(#(lise.id stool.id))
        :pattern "ask ?thing to test the apron from the stool")
      (Beat "mark-the-full-tool-roll" "order-pockets-for-the-stool" loop.id
        "“Use the whole length,” you tell Dad. He takes the standing strip as the long edge, folds one part back, and stitches pockets for the things Lise usually leaves loose. He checks the order loop once before giving it back. Lise slips her pencil into the first pocket."
        "Tom used the long cloth to make a separate tool roll without shortening it."
        :after #("put-the-two-notes-apart") :group "use-of-cloth"
        :reveal #(#(tool-fold panel) #(panel lise.id) #(test-tool panel) #(lise.id red.id))
        :pattern "order the full tool roll by ?thing")
      (Beat "use-the-stationary-roll" "try-the-roll-on-the-empty-stool" lise.id
        "From the public doorway you watch Lise open the cloth on the empty sanding stool. She lifts the pencil out and finds its slot again without moving the cloth. Mum asks where somebody puts it when they want to sit. Lise rolls it once and says, “On the bench until the stool's free.”"
        "Lise tested the full-length tool roll on the empty stool."
        :after #("mark-the-full-tool-roll")
        :reveal #(#(panel stool.id) #(lise.id shop.id)) :pattern "ask ?thing to test the roll on the stool"))
    :rooms [menswear.id drawer.id rail.id orders.id step.id maple.id red.id shop.id stool.id]
    :cast {tom.id menswear.id lise.id rail.id mina.id red.id}
    :props {tab.id None clip.id None loop.id None mat.id None holder.id None stone step.id
            panel rail.id standing None sitting None apron-seam None tool-fold None test-tool rail.id}
    :local {stone (Entity "feature" "the dry fitting stone" #("stone") "The grip mat sits here while someone tries a seated fit.")
            panel (Entity "item" "Lise's apron cloth" #("cloth") "There is enough cloth to wear or to fold into pockets.")
            standing (Entity "item" "the standing strip" #() "The longer length.")
            sitting (Entity "item" "the seated strip" #() "The shorter length that clears bent knees.")
            apron-seam (Entity "feature" "the raised hem and pocket" #() "The pocket sits nearer Lise's side.")
            tool-fold (Entity "feature" "the folded tool pockets" #() "The cloth opens flat, without a strap around a person.")
            test-tool (Entity "item" "Lise's test pencil" #("pencil") "Lise reaches for this from the stool.")}
    :aliases {lise.id #("lise") mat.id #("grip mat") loop.id #("order loop") holder.id #("price holder")}
    :details {menswear.id "At 40 Maple Drive, Tom has room for both a hanging measurement strip and a fitting seat."
              red.id "The public pavement outside 42 Red Sill has a view through the woodshop doorway."}
    :fixtures [tab.id clip.id loop.id mat.id holder.id panel standing sitting test-tool]
    :closed [shop.id stool.id]
    :open-holders {stone "on" holder.id "in" panel "in"}
    :answers {"why did the two lengths differ" measure-answer
              "what did lise make from the cloth" result-answer
              "where is the fitting mat" (fn [world] (at-item world mat.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TwoLengthsAtTheRail
    {"try-the-seated-apron" [["Why did the two lengths differ?" "Sitting with bent knees"]
                             ["What did Lise make from the cloth?" "Lise wore the short apron"]
                             ["Where is the fitting mat?" "on the dry fitting stone"]]
     "use-the-stationary-roll" [["Why did the two lengths differ?" "The standing mark was longer"]
                                ["What did Lise make from the cloth?" "stationary tool roll on the empty stool"]
                                ["Where is the fitting mat?" "on the dry fitting stone"]]}))
