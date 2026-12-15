"Moss helps a paper bag stand while a customer fills it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shop (village.fact "red-sill-grocer") hook (village.fact "red-sill-grocer-paper-bag-hook")
      loop (village.fact "red-sill-grocer-paper-bag-hook-loop") moss (village.fact "moss-dan")
      rin (village.fact "rin-dan") tom (village.fact "tom-soto") street (village.one shop.id "street")
      bag "grocer-test-bag" table "grocer-bag-table" tray "grocer-support-tray" card "grocer-bag-card" foot "grocer-paper-foot")
(assert (= (get shop.fields "access") "public"))
(assert (= (get hook.fields "access") "public"))
(assert (shop.allowed? "manage" moss.id))
(assert (= (loop.one "owner") shop.id))
(assert (loop.allowed? "shift" moss.id))
(assert (in moss.id (rin.targets "parent")))
(setv entry-room street.id anchor-facts #("red-sill-grocer-paper-bag-hook" "red-sill-grocer-paper-bag-hook-loop" "red-sill-grocer" "moss-dan" "rin-dan" "tom-soto" "acorn-row"))
(defn outcome [w]
 (cond (in "fold-finished" w.story) "The paper bag stands on its opened base, with a crease. Moss keeps the tray free."
       (in "tray-finished" w.story) "The paper bag stays flat until it is needed and stands in the tray while being filled."
       True "The group has not yet chosen how to support the bag."))
(defn test-answer [w] (if (in "tested" w.story) "A flat bag fell without help; a wider base or a tray can support it while the customer fills it." "The bag has not yet been tested."))
(setv story-type
 (connected-story "A Bag That Waits Open" street.id
  "At Red Sill Grocer, Moss wants to make it easier for a customer to fill a paper bag without holding it open all the time. Rin wants to help. Tom offers a small tray, while Moss wonders whether opening the bag's folded base will let it stand alone. They will use an empty test bag, not the shop's fixed hook or loop."
  "Try an empty bag, compare a wider base with a separate tray, and choose what the customer can use."
  {"fold-finished" #("open-base" "The bag stands on its own opened base.") "tray-finished" #("tray-support" "The bag stands in a tray when needed.")}
  #((Beat "heard" "ask-bag" moss.id
      "Moss shows you an empty paper bag. ‘A customer asked if it could stay open while they put things in. I do not want to promise it will hold itself up until we try.’ Rin holds the spare tray. Tom says a tray might help, but will take space on the counter. Moss invites you inside the public grocer to test the bag."
      "Moss offered a test bag and invited the group into the public shop." :pattern "ask ?thing about the bag")
    (Beat "enter" "accept-invite" moss.id
      "Moss leads the group to the public Paper Bag Hook. The hook's loop belongs to the shop; Moss can shift it, but this test will leave it in place. Rin puts the empty test bag on a low table and Tom sets the tray beside it. Moss asks everyone to keep the shop path clear."
      "The test uses a separate bag and tray while the shop loop stays in place." :after #("heard") :reveal #(#(moss.id hook.id) #(rin.id hook.id) #(tom.id hook.id) #(table hook.id) #(bag table) #(tray table)) :pattern "accept the invitation from ?thing")
    (Beat "test-flat" "test-flat" bag
      "Rin opens the top of the empty bag but leaves its base flat. When she lets go, it folds over. Moss asks her not to fill it just to make it stand: they want a customer to have a free hand before adding anything. Tom holds the tray beside it, and Rin is ready to try the two supports."
      "The empty bag falls when its base remains flat." :after #("enter") :pattern "test the flat ?thing")
    (Beat "tested" "compare" tom.id
      "Tom stands the bag in the tray; its sides stay up while the tray holds the bottom. Moss opens the bag's folded base and sets it on the table without the tray. The wider bottom stands on its own. Rin asks if it will still fold completely flat. Moss shows the new creases and says it can be pressed down, but the paper will remember the fold."
      "The empty bag can stand in a tray or on its opened, creased base." :after #("test-flat") :pattern "compare the supports with ?thing")
    (Beat "ask-loop-detail" "ask-loop-detail" moss.id
      "Moss points to the loop at the public bag hook. It belongs to the grocer and Moss can shift it, but the test uses a separate bag and does not need the loop moved. Rin asks if she can hang the tray there. Moss says the tray should remain on the table, where a customer can see and return it without changing the fixture."
      "Moss kept the shop loop in place and used a separate tray." :after #("tested") :pattern "ask ?thing about the shop loop")
    (Beat "ask-flat-detail" "ask-flat-detail" tom.id
      "Tom explains that flat bags take little space until a customer needs one. Opening a base can make filling easier, but the paper keeps the fold. Rin asks if that ruins a bag. Moss says no: a customer may prefer either condition, so the shop should explain what was done and keep a fresh flat bag available."
      "A flat bag saves space; an opened base leaves a crease." :after #("tested") :pattern "ask ?thing why the bag stays flat")
    (Beat "ask-base-detail" "ask-base-detail" moss.id
      "Moss points to the bottom folds and shows Rin how to spread them without tearing the top. The empty bag stands when the wider bottom is flat on the table. Tom asks whether all bags stand equally well. Moss says they have tested this bag only; a customer can try another and ask for the tray if it falls."
      "The wider bottom supports this test bag, not necessarily every bag." :after #("tested") :pattern "ask ?thing about opening the base")
    (Beat "ask-tray-detail" "ask-tray-detail" tom.id
      "Tom says the tray gives the bag a firm place while the customer fills it. It must be carried or returned separately, and it takes counter space. Rin asks whether the customer must use it forever. “Only while it helps,” Tom says. Moss agrees to keep the return place clear."
      "The tray is a separate support that needs space and a return place." :after #("tested") :pattern "ask ?thing about the tray")
    (Beat "ask-ball-detail" "ask-ball-detail" rin.id
      "Rin rolls a clean scrap into a small ball. It is large enough to see going into the bag and does not use shop food for a practice. Moss asks her to put it in gently rather than press it against the bottom. The test is about keeping the mouth open, not about measuring how much the bag can carry."
      "A paper ball tests the opening without claiming a carrying capacity." :after #("tested") :pattern "ask ?thing about the paper ball")
    (Beat "ask-path-detail" "ask-path-detail" moss.id
      "Moss walks from the counter to the public door with an empty hand. The table leaves enough room when the tray stays on its near side. Rin moves a loose piece of paper out of the way. Tom points out that a tray used for a customer should not block another person from reaching the counter."
      "The test table and tray leave the public path clear." :after #("tested") :pattern "ask ?thing about the shop path")
    (Beat "ask-customer-detail" "ask-customer-detail" moss.id
      "Moss says the customer asked for a bag that stays open while filling, not for a particular fold. Rin suggests explaining both choices instead of deciding what everyone must use. Tom agrees that a person can ask for help holding a bag too. The group will offer a method and leave the customer free to choose another."
      "The customer can choose a support or ask for a person to help." :after #("tested") :pattern "ask ?thing what the customer needs")
    (Beat "ask-view-detail" "ask-view-detail" rin.id
      "Rin looks into the bag from the height she will use to place the paper ball. Tom sees that his hand hides part of the opening and moves it away. Rin says she can try only if she can reach without someone else holding the bag closed by accident. Moss checks the same reach from Rin’s side of the table."
      "Rin needs a clear reach into the supported bag." :after #("tested") :pattern "ask ?thing about the bag mouth")
    (Beat "ask-return-detail" "ask-return-detail" tom.id
      "Tom points to the clear place beside the counter where the tray can be returned. If it is left there empty, Moss can see it is available for the next customer. Rin asks if a paper card should claim the tray for someone. Tom says a person can borrow it while using it; the card is only a reminder, not a reservation."
      "The tray has a visible return place and is not reserved by a card." :after #("tested") :pattern "ask ?thing about returning the tray")
    (Beat "hear-rin" "ask-rin" rin.id
      "Rin wants to be able to put a small item in the bag without the mouth folding down. Moss suggests a paper ball for the test, so no shop food is handled. Tom asks Rin to say when the bag feels steady rather than having someone decide for her. She agrees to try whichever support the group chooses."
      "Rin will test the chosen support with a paper ball, not shop food." :after #("tested") :pattern "ask ?thing about filling the bag")
    (Beat "choice" "ask-choice" moss.id
      "Moss lays out the choice. An opened base travels with the bag, but makes a crease. The tray leaves the bag flat until needed, but takes counter space and must be returned. Rin wants to try the base; Tom likes keeping the paper flat. Moss asks you to help choose before the customer arrives."
      "The group can crease the base or use a separate tray." :after #("hear-rin") :pattern "ask ?thing about the two supports")
    (Beat "fold-choice" "choose-fold" rin.id
      "Rin chooses the opened base. Moss shows her how to spread the bottom without pulling the top edge. They press the folds flat against the table. Tom moves the tray away, leaving the counter clear. Rin checks that the mouth is open before lifting the paper ball."
      "Rin chose the opened base and Tom freed the tray." :after #("choice") :group "support" :reveal #(#(foot table) #(tray tom.id)) :pattern "choose the opened base with ?thing")
    (Beat "fold-test" "fill-fold" bag
      "Rin puts the paper ball into the open bag. The bottom stays wide and the bag remains standing. She takes the ball out and presses the bag down; the crease is still visible. Moss says the customer should know the bag has been opened, even though it can be flattened again. Rin agrees to explain what she did."
      "The opened bag stood while Rin added a paper ball; its crease remains." :after #("fold-choice") :pattern "fill the opened ?thing")
    (Beat "fold-finished" "finish-fold" moss.id
      "Moss sets the test bag at the counter with its base open. Rin tells the approaching customer, ‘It stands by itself, and the bottom has a fold.’ The customer can choose a fresh flat bag if preferred. Tom takes the unused tray back. The group has not treated the test bag as the only acceptable choice."
      "The opened test bag is ready, with a fresh flat bag still available." :after #("fold-test") :reveal #(#(bag foot) #(card moss.id)) :pattern "finish the opened bag with ?thing")
    (Beat "tray-choice" "choose-tray" tom.id
      "Tom chooses the tray. Moss leaves the bag flat until the test begins, then places it inside the tray. Rin checks that she can reach the mouth without tipping the tray. The tray takes room that another task might use, so Moss leaves a clear path to the counter and plans to take it back afterward."
      "The tray supports the bag but uses counter space." :after #("choice") :group "support" :pattern "choose the tray with ?thing")
    (Beat "tray-test" "fill-tray" bag
      "Rin puts the paper ball into the bag while the tray holds it upright. She removes the ball, lifts the bag out, and flattens it. The tray stays on the counter; the bag does not travel with its support. Tom offers to show the customer where to return the tray when finished."
      "The tray supported the bag during filling and remains separate afterward." :after #("tray-choice") :pattern "fill the bag in the tray with ?thing")
    (Beat "tray-finished" "finish-tray" moss.id
      "Moss leaves the flat test bag beside the tray for the customer and explains that the tray can be borrowed while filling it. Rin points to the clear return place. The bag stays flat until opened, while the tray occupies part of the counter. Tom agrees to return the tray after the customer finishes."
      "The customer has a flat bag and a separate returnable tray." :after #("tray-test") :reveal #(#(bag table) #(card tom.id)) :pattern "finish the tray plan with ?thing"))
  :rooms [street.id shop.id hook.id] :cast {moss.id street.id rin.id street.id tom.id street.id}
  :props {bag None table None tray None card None foot None}
  :local {bag (Entity "item" "the test bag" #("bag") "An empty paper bag for comparing supports.") table (Entity "feature" "the bag table" #("table") "A low table clear of the shop path.") tray (Entity "feature" "the support tray" #("tray") "A separate tray for holding the bag upright.") card (Entity "item" "the support card" #("card") "A reminder of the chosen support.") foot (Entity "feature" "the opened bag base" #("base") "The wider folded base of the test bag.")}
  :fixtures [bag table tray card foot] :open-holders {table "on" tray "in" foot "on"} :aliases {moss.id #("moss") rin.id #("rin") tom.id #("tom") hook.id #("bag hook")}
  :answers {"how is the bag supported" outcome "what did the bag test show" test-answer "where is the bag" (fn [w] (at-item w bag)) "where is the support card" (fn [w] (at-item w card))} :village village))
(defclass BagFoot [story-type]
 (setv import-views {#("maplefold-ray" "ray-fold-guide") (ItemView "borrowed-ray-guide" (Entity "item" "Ray's fold guide" #("fold guide" "guide") "Ray drew a flat strip and a folded foot with an arrow."))}
       beats (+ story-type.beats #((Beat "used-ray-guide" "use-ray-guide" rin.id
         "You show Ray's guide to Rin. She points from the flat strip to its folded foot. ‘That is wider at the bottom,’ she says. Moss opens the test bag's base and Rin compares it to the drawing: the bag's folds differ, but both make a wider place to stand. She makes a small paper foot to show the customer, and returns Ray's guide to you."
         "Rin used Ray's guide to make a paper foot showing a wider base." :after #("tested") :carry #("borrowed-ray-guide") :reveal #(#(foot table) #(card table)) :pattern "show the fold guide to ?thing")))
       answers (| story-type.answers {"how did ray's guide help" (fn [w] (if (in "used-ray-guide" w.story) "Rin compared Ray's folded foot to the bag base and made a paper foot for the customer." "Rin has not used Ray's fold guide."))})))
(setv story-type BagFoot)
(setv walkthroughs {"fold-finished" #("ask moss about the bag" "accept the invitation from moss" "go to red sill grocer" "go to paper bag hook" "test the flat bag" "compare the supports with tom" "ask rin about filling the bag" "ask moss about the two supports" "choose the opened base with rin" "fill the opened bag" "finish the opened bag with moss")
 "tray-finished" #("ask moss about the bag" "accept the invitation from moss" "go to red sill grocer" "go to paper bag hook" "test the flat bag" "compare the supports with tom" "ask rin about filling the bag" "ask moss about the two supports" "choose the tray with tom" "fill the bag in the tray with bag" "finish the tray plan with moss")})
(setv optional-walkthroughs {"tray-finished" #("ask moss about the bag" "accept the invitation from moss" "go to red sill grocer" "go to paper bag hook" "test the flat bag" "compare the supports with tom" "ask moss about the shop loop" "ask tom why the bag stays flat" "ask moss about opening the base" "ask tom about the tray" "ask rin about the paper ball" "ask moss about the shop path" "ask moss what the customer needs" "ask rin about the bag mouth" "ask tom about returning the tray" "ask rin about filling the bag" "ask moss about the two supports" "choose the tray with tom" "fill the bag in the tray with bag" "finish the tray plan with moss")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
