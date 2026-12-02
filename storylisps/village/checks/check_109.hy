"The Fastener in the Cold. Inez tries a bag fastening without taking off her gloves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      stand-marker (village.fact "clock-lane-fitting-shop-grip-stand-location-marker")
      price-holder (village.fact "clock-lane-fitting-shop-kit-price-holder")
      handel (village.fact "hazelcross-handel")
      lead (village.fact "hazelcross-handel-lead")
      paws (village.fact "hazelcross-paws")
      hay (village.fact "hazelcross-paws-hay-basket")
      mat (village.fact "hazelcross-21-hazel-crescent-doormat")
      needles (village.fact "inez-vega-needle-case")
      pencil (village.fact "inez-vega-pencil")
      bag (village.fact "inez-vega-cloth-bag")
      stand (village.one stand-marker.id "kept-at")
      shop (village.one price-holder.id "owner")
      rosa (village.one shop.id "stewards")
      lena (village.one lead.id "owner")
      inez (village.one bag.id "owner")
      home (village.one mat.id "kept-at")
      crescent (village.one home.id "street")
      lane (village.one shop.id "street")
      hooks "vega-lead-hook"
      shelf "vega-feeding-shelf"
      hutch "paws-hay-corner"
      dog-bed "handel-basket"
      stand-end "fitting-stand-plain-end"
      test-flap "stand-test-flap"
      toggle "large-smooth-toggle"
      old-button "inez-original-button"
      cloth-pull "stitched-demo-pull"
      outline "inez-size-card")

(assert (= (get handel.fields "species") "dog"))
(assert (= (get paws.fields "species") "rabbit"))
(assert (= (handel.one "home") (paws.one "home") (inez.one "home") (lena.one "home") home.id))
(assert (= (handel.one "owner") (paws.one "owner") lena.id))
(assert (= (lead.one "used-with") handel.id))
(assert (= (hay.one "used-with") paws.id))
(assert (= (lena.one "parent") inez.id))
(assert (= (stand.one "building") shop.id))
(assert (= (get shop.fields "access") "public"))
(assert (in rosa.id (inez.targets "neighbor")))
(assert (in lane.id (crescent.targets "joins")))
(for [[item owner place slot use] [[stand-marker shop stand "shelf" "mark"] [price-holder shop shop "hook" "mark"]
                                   [lead lena home "hook" "walk"] [hay lena home "shelf" "feed"]
                                   [mat home home "floor" "wipe"] [needles inez home "shelf" "store"]
                                   [pencil inez home "desk" "write"] [bag inez home "hook" "shop"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))
(for [item [stand-marker price-holder]]
  (assert (in rosa.id (get item.permissions "shift"))))

(defn grip-answer [world]
  (cond
    (and (= (.get world.positions toggle) bag.id)
         (= (.get world.positions old-button) needles.id))
      "Inez bought the big toggle and fitted it to her own bag. Lena can borrow the bag for errands if she asks."
    (and (= (.get world.positions cloth-pull) test-flap)
         (= (.get world.positions toggle) price-holder.id)
         (= (.get world.positions old-button) bag.id))
      "The cloth pull works on Rosa's public test flap. The toggle is still for sale and Inez's bag keeps its old button."
    True "Inez hasn't chosen which fastening to make yet."))

(defn pets-answer [world]
  (if (and (= (.get world.positions handel.id) dog-bed)
           (= (.get world.positions paws.id) hutch)
           (= (.get world.positions lead.id) hooks)
           (= (.get world.positions hay.id) shelf)
           (= (.get world.positions mat.id) home.id))
    "Lena settled Handel after the walk and fed Paws. The lead is on its hook, the hay basket is on its shelf, and the mat is clear."
    "Lena is still getting the animals settled at the door."))

(setv FastenerInTheCold
  (connected-story
    "The Fastener in the Cold" home.id
    "You're Inez Vega. You can undo the little button on your shopping bag in the kitchen. Outside, in gloves, you lose it under your own thumb. This morning you held the bag open with one hand all the way from the shop. Now Lena is coming down the path with Handel, and the tools you laid out are exactly where she needs to wipe her boots."
    "Find a fastening you can work with your gloves on and leave Lena room to settle Handel and feed Paws."
    {"fit-the-big-toggle" #("a-bag-you-can-open" "You do the bag up and open it one last time, without looking. Rosa starts to say where the toggle is, then sees your thumb find it first.")
     "leave-the-cloth-test" #("a-pull-to-try" "The next person reaches for their glove cuff. Rosa says, “Leave it on and try this bit of cloth.” You still have to search for your own button with your thumb. Now you know how much cloth you'd need.")}
    #((Beat "clear-the-vega-mat" "ask-about-the-doorway" lena.id
        "You clear your sewing things off the door mat before Lena gets back. She brings Handel in on its lead, wipes her boots, and unclips the lead by the basket. Then she takes the hay basket to Paws's usual corner, puts the hay down, and returns the basket to the shelf. “We need the floor till they've both settled. Could you try it down at Rosa's?”"
        "Inez cleared the step, and Lena put both animals and their equipment in their usual places."
        :reveal #(#(handel.id dog-bed) #(paws.id hutch) #(lead.id hooks) #(hay.id shelf))
        :pattern "ask ?thing how much room is needed")
      (Beat "pack-the-bag-test" "measure-the-button-grip" bag.id
        "You use your pencil to draw the size of the old button on a card. You check that the needle is tucked into its felt before you close the case. You put the case, the pencil and the size card into the bag. You can take the whole thing to the shop without leaving anything across the mat."
        "Inez packed her own sewing and marking things for the fitting."
        :after #("clear-the-vega-mat")
        :reveal #(#(outline bag.id) #(needles.id bag.id) #(pencil.id bag.id) #(bag.id "pack"))
        :pattern "pack the fastening test in ?thing")
      (Beat "set-up-the-stand" "ask-about-the-test-flap" rosa.id
        "Rosa takes the Grip Stand marker down from its shelf and sets it where you can find the plain end. She brings the price holder over and pins the display toggle beside its tag. “This is the last big one today. You can buy it after you try it, or leave it here and make a pull from this cloth instead.”"
        "Rosa set up the public trial and the sale tag on her price holder."
        :after #("pack-the-bag-test") :carry #(bag.id)
        :reveal #(#(stand-marker.id stand-end) #(price-holder.id stand-end) #(toggle price-holder.id)
                   #(outline test-flap))
        :pattern "ask ?thing to show the glove test")
      (Beat "test-with-gloves" "feel-the-two-grips" rosa.id
        "You press your gloves around the little outline on your card. Your thumb covers all of it. The toggle sticks out between two fingers. Rosa folds a strip of cloth long enough for you to catch at its end. You can pull it with a closed hand. “The flap here can stay out for other people to try,” she says."
        "Inez compared the old button with the big toggle and a broad cloth pull."
        :after #("set-up-the-stand") :carry #(bag.id)
        :reveal #(#(cloth-pull stand-end)) :pattern "compare the two grips with ?thing")
      (Beat "fit-the-big-toggle" "buy-and-fit-the-toggle" rosa.id
        "“I'll take the big one. Lena asked if she could borrow the bag on Friday.” Rosa crosses the sample off the tag and gives you the toggle. She holds the bag flat while you take your old button off and slip it into the closed needle case. You stitch the new toggle in place, put the case back, and open the bag in your gloves before you pay."
        "Inez bought and fitted a new toggle to the bag she shares by permission with Lena."
        :after #("test-with-gloves") :carry #(bag.id) :group "grip-choice"
        :reveal #(#(toggle bag.id) #(old-button needles.id) #(outline bag.id))
        :pattern "buy the large toggle from ?thing")
      (Beat "leave-the-cloth-test" "make-the-public-pull" rosa.id
        "“Keep that one for the next person. I'll make a cloth pull they can try while they wait.” You take the needle case out of the bag and stitch the broad strip to the test flap. Then you draw how far it sticks out and put the drawing back in your bag. You close the needle case again. Your own bag can keep its little button until you make another pull at home."
        "Inez added a cloth pull to Rosa's public test flap and kept the old button on her own bag."
        :after #("test-with-gloves") :carry #(bag.id) :group "grip-choice"
        :reveal #(#(cloth-pull test-flap) #(outline bag.id))
        :pattern "make a public cloth pull with ?thing"))
    :rooms [home.id crescent.id lane.id shop.id stand.id]
    :cast {lena.id home.id handel.id home.id paws.id home.id rosa.id stand.id}
    :props {stand-marker.id None price-holder.id None lead.id None hay.id None mat.id None needles.id None
            pencil.id None bag.id None hooks home.id shelf home.id hutch home.id dog-bed home.id
            stand-end stand.id test-flap stand.id toggle None old-button bag.id cloth-pull None outline None}
    :local {hooks (Entity "feature" "the lead hook" #("hook") "Handel's lead has its own place.")
            shelf (Entity "feature" "the hay shelf" #("shelf") "The rabbit basket stays off the floor here.")
            hutch (Entity "feature" "Paws's hay corner" #("corner") "A sheltered place where Paws can pull hay out.")
            dog-bed (Entity "feature" "Handel's sleeping basket" #("basket") "The dog can settle here with the lead off.")
            stand-end (Entity "feature" "the plain end of the Grip Stand" #("end") "Rosa leaves space here to try a fastening.")
            test-flap (Entity "feature" "the public test flap" #("flap") "It can hold a sample while customers try it.")
            toggle (Entity "item" "the large toggle" #("toggle") "There is enough of it to hold with thick gloves.")
            old-button (Entity "item" "Inez's old button" #("button") "It sits flush against the cloth.")
            cloth-pull (Entity "item" "the broad cloth pull" #("pull") "A gloved hand can catch the loose end.")
            outline (Entity "item" "Inez's size card" #("card") "There is room to draw a button and a cloth pull.")}
    :open-holders {hooks "on" shelf "on" hutch "in" dog-bed "in" stand-end "on" test-flap "on"
                   price-holder.id "on" needles.id "in" bag.id "in"}
    :fixtures [stand-marker.id price-holder.id lead.id hay.id mat.id needles.id pencil.id bag.id
               toggle old-button cloth-pull outline]
    :details {home.id "Lena needs the mat clear at 21 Hazel Crescent when she comes in with Handel."
              shop.id "The Clock Lane Fitting Shop is open at number 50."
              stand.id "Rosa can help you try small fastenings at the Grip Stand."}
    :answers {"who can use the new fastening" grip-answer
              "are handel and paws settled" pets-answer
              "where is the old button" (fn [world] (at-item world old-button))
              "where is the price holder" (fn [world] (at-item world price-holder.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FastenerInTheCold
    {"fit-the-big-toggle" [["Who can use the new fastening?" "Lena can borrow the bag"]
                           ["Are Handel and Paws settled?" "Lena settled Handel after the walk and fed Paws"]
                           ["Where is the old button?" "in Inez's needle case"]
                           ["Where is the price holder?" "on the plain end of the Grip Stand"]]
     "leave-the-cloth-test" [["Who can use the new fastening?" "Rosa's public test flap"]
                             ["Are Handel and Paws settled?" "the hay basket is on its shelf"]
                             ["Where is the old button?" "in Inez's cloth bag"]
                             ["Where is the price holder?" "on the plain end of the Grip Stand"]]}))
