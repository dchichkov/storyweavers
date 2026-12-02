"The Bench at Gravel Cross. Mel and Nia make a plan to meet someone off the bus."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      stock-tag (village.fact "milk-row-dairy-bottle-crate-stock-tag")
      rail (village.fact "milk-row-dairy-price-rail")
      spring (village.fact "milk-row-dairy-price-rail-spring-clip")
      nook (village.fact "milk-row-dairy-chill-nook")
      nook-tag (village.fact "milk-row-dairy-chill-nook-location-marker")
      holder (village.fact "milk-row-dairy-kit-price-holder")
      shelter (village.fact "gravel-bus-shelter")
      board (village.fact "gravel-bus-shelter-route-board")
      notice (village.fact "gravel-bus-shelter-route-board-notice-card")
      bench (village.fact "gravel-bus-shelter-bench-end")
      dairy (village.one rail.id "building")
      crate (village.one stock-tag.id "kept-at")
      lia (village.one dairy.id "stewards")
      bina (village.one shelter.id "stewards")
      mel (village.fact "mel-kent")
      nia (village.fact "nia-gray")
      meg (village.fact "meg-gray")
      row (village.one dairy.id "street")
      cross (village.one shelter.id "street")
      period "spring-afternoon"
      due "4:20"
      empties "mel-return-bottles"
      milk "lia-wrapped-bottle"
      meet-card "mel-and-nias-meeting-card"
      off-map "bus-before-gravel-cross"
      bag "nias-new-bag"
      sketch "nias-bag-sketch")

(assert (= (mel.one "parent") lia.id))
(assert (<= #{bina.id meg.id} (set (nia.targets "parent"))))
(assert (in cross.id (row.targets "joins")))
(for [[spot building] [[rail dairy] [nook dairy] [crate dairy] [board shelter] [bench shelter]]]
  (assert (= (spot.one "building") building.id))
  (assert (= (get spot.fields "access") "public")))
(for [[item place keeper slot] [[stock-tag crate lia "shelf"] [spring rail lia "shelf"]
                                [nook-tag nook lia "shelf"] [holder dairy lia "hook"]
                                [notice board bina "shelf"]]]
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" mel.id))))

(defn meeting-answer [world]
  (setv here (.get world.positions meg.id))
  (cond
    (= here bench.id) "Meg met you at the bench at Gravel Cross. Nia spotted her from inside the shelter."
    (= here nook.id) "Bina brought Meg to the chill nook at the dairy. Nia was waiting there."
    True "You haven't met Meg yet."))

(defn times-answer [world]
  (if (in "read-the-board" world.story)
    f"The notice says {due} at Gravel Cross."
    "You haven't checked the notice at the shelter yet."))

(setv BenchAtGravelCross
  (connected-story
    "The Bench at Gravel Cross" dairy.id
    "You're Mel Kent. Nia has drawn the new bag Meg promised to bring home on the bus. She's put three pockets on one side, with arrows showing what Meg should keep in them. While you carry yesterday's bottles back to the dairy, she asks if you'll come along to meet the bus. She has waited for buses before. This is the first time she wants to be the person someone gets off to find."
    "Return the bottles and help Nia pick a place where Meg will know to look for her."
    {"meet-at-the-bench" #("by-the-window-of-the-bus" "Nia waves with both hands. Meg sets the bag between you. It has two pockets on the outside. When Nia turns it round, she finds the third on the inside and slips her sketch into it.")
     "meet-by-the-milk" #("a-bag-under-the-dairy-window" "Meg takes the bag off her shoulder and tries to guess which pocket Nia meant for a pencil. Nia shows her with the pencil she carried all the way over. It fits. Meg folds the paper sketch into the same pocket.")}
    #((Beat "count-the-empties" "return-yesterdays-bottles" stock-tag.id
        (+ "You set the three bottles on the side beneath the " (stock-tag.attribute "hue" period) " stock tag. "
           "Mum waits for you to take your hands away before she counts aloud. Nia counts under her breath with her. "
           "“I'm picking two things up today,” Nia tells her. “Meg and her bag.”")
        "Mel returned three bottles to the dairy crate."
        :carry #(empties) :reveal #(#(empties crate.id)) :pattern "return the bottles beneath ?thing")
      (Beat "keep-the-fresh-bottle" "hold-the-milk-cold" nook-tag.id
        (+ "Mum wraps a fresh bottle in paper and brings it into the nook beneath the " (nook-tag.attribute "hue" period) " marker. "
           "She leaves it where the counter's shade reaches. “You can collect it with Meg if you come back here first,” she says, "
           "“or bring it home after she's shown you the bag.”")
        "Lia wrapped one fresh bottle and left it in the chill nook."
        :after #("count-the-empties") :reveal #(#(milk nook.id)) :pattern "leave the fresh bottle below ?thing")
      (Beat "lay-out-two-places" "draw-two-meeting-spots" spring.id
        (+ "The " (spring.attribute "hue" period) " spring clip holds your slip of paper while you draw the dairy window and the bus shelter. "
           "Nia adds a plain seat inside the second drawing. “There,” she says. “Then I can see the door, and nobody will think I'm trying to get on.” "
           "You fold over the other half of the card so there's room to put a time on it.")
        "Mel and Nia drew two possible places for the meeting and took the card."
        :after #("keep-the-fresh-bottle") :reveal #(#(meet-card "pack") #(nia.id bench.id))
        :pattern "hold the drawing under ?thing")
      (Beat "read-the-board" "check-the-arrival" notice.id
        (+ "Bina holds a finger next to the little " (notice.attribute "hue" period) f" notice. “{due}, coming back into Gravel Cross. "
           "You've got enough time to see from the bench before you choose.” Nia says the time first as she says it at school and then the way the clock at home says it.")
        "Mel read the posted arrival with Bina and checked they had time to try the bench."
        :after #("lay-out-two-places") :pattern "compare our time with ?thing")
      (Beat "try-the-view" "try-waiting-inside" nia.id
        "From the bench end Nia can see the bus doors without putting her feet in the aisle. She leans sideways to try it, then sits up. “Can we tell her to look here?” she asks. Bina comes over from the board as a bus goes the other way, loud against the glass. “If you go back for the milk I don't have to wait here by myself, do I?”"
        "Nia found a good view and asked Mel to stay with her wherever they chose to wait."
        :after #("read-the-board") :reveal #(#(bina.id bench.id)) :pattern "try the view from the bench with ?thing")
      (Beat "meet-at-the-bench" "stay-and-watch" bench.id
        "You underline the shelter drawing and slide it into the groove above the bench. “I'll go for the milk after we show her the pockets,” you say. Nia reads the little time again, with her legs tucked under her. When the bus stops, you see one hand come up against the window and then the face that goes with it."
        "Mel and Nia waited together at Gravel Cross, and Meg met them at the bench."
        :after #("try-the-view") :carry #(meet-card) :group "meeting-place"
        :reveal #(#(meet-card bench.id) #(meg.id bench.id) #(bag nia.id) #(sketch bag)) :pattern "wait for the bus together at ?thing")
      (Beat "ask-for-the-dairy" "arrange-the-other-meeting" bina.id
        "You say you'll wait with Nia at the dairy instead. Bina reads the picture under the time. “Dairy window. Good. I'll stand on the shelter side till Meg sees me and walk down with her.” Nia checks that the window she'd drawn is really the one you mean. You point to the smaller square beside it where Mum keeps the milk."
        "Bina agreed to meet Meg off the bus and walk with her to the dairy."
        :after #("try-the-view") :carry #(meet-card) :group "meeting-place"
        :reveal #(#(nia.id nook.id)) :pattern "ask ?thing to bring meg to the dairy")
      (Beat "post-the-other-plan" "show-mum-the-drawing" holder.id
        (+ "Mum turns the main " (holder.attribute "hue" period) " price holder around and slips the drawing under its edge where it won't cover a price. "
           "“I'll send them across when they come in,” she says, and smooths the picture down with a knuckle.")
        "Lia displayed the meeting card at the dairy counter."
        :after #("ask-for-the-dairy") :carry #(meet-card)
        :reveal #(#(meet-card holder.id)) :pattern "show mum the plan by ?thing")
      (Beat "meet-by-the-milk" "meet-and-collect" nia.id
        "Nia sits with the folded bag drawing on one knee. You hear Bina order something at the counter. Then you hear a zip being pulled all the way round. Meg has come in with her, and the zip is on the side of the bag Nia drew. Mum passes you the cold bottle while all three of them lean over to look."
        "Meg and Bina joined Nia in the chill nook. Mel collected the fresh bottle."
        :after #("post-the-other-plan") :reveal #(#(meg.id nook.id) #(bina.id nook.id) #(milk "pack") #(bag nia.id) #(sketch bag))
        :pattern "wait at the dairy with ?thing"))
    :rooms [dairy.id crate.id rail.id nook.id row.id cross.id shelter.id board.id bench.id]
    :cast {lia.id dairy.id bina.id board.id nia.id dairy.id meg.id off-map}
    :props {stock-tag.id None spring.id None nook-tag.id None holder.id None notice.id None
            empties "pack" milk None meet-card None off-map None bag meg.id sketch nia.id}
    :local {empties (Entity "item" "the three empty bottles" #("empties") "They make a hollow clink when the tops touch.")
            milk (Entity "item" "the fresh milk" #("milk") "The paper around one bottle feels cool from the nook.")
            meet-card (Entity "item" "the meeting card" #("card") "Two windows and a seat, with room for an arrival time.")
            off-map (Entity "feature" "the approaching bus" #() "Meg hasn't arrived on this bus yet.")
            bag (Entity "item" "the new bag" #("bag") "Two outer pockets and a third inside.")
            sketch (Entity "item" "the bag sketch" #("sketch") "Arrows show where Meg should keep her things.")}
    :aliases {lia.id #("mum" "lia") bina.id #("bina") nia.id #("nia")
              notice.id #("green notice") holder.id #("price holder") spring.id #("spring clip")
              nook-tag.id #("chill nook marker") stock-tag.id #("stock tag") bench.id #("bench")}
    :details {dairy.id "You're at 44 Milk Row. Lia is at the dairy counter and Nia is near the window."
              rail.id "The price rail is inside the dairy, under the counter's wide light."
              nook.id "This side of the dairy window is in shade before the rest of the shop."
              board.id "The route board is fixed inside the shelter where you can step in to read."
              bench.id "The end of the bench gives you a clear view of a bus's front door."}
    :fixtures [stock-tag.id spring.id nook-tag.id holder.id notice.id empties milk meet-card bag sketch]
    :open-holders {holder.id "in" bag "in"}
    :answers {"where did we meet meg" meeting-answer
              "what time was the bus due" times-answer
              "where are the empties" (fn [world] (at-item world empties True))
              "where is the fresh milk" (fn [world] (at-item world milk))
              "where is the meeting card" (fn [world] (at-item world meet-card))
              "who has the new bag" (fn [world] (at-item world bag))
              "where is the bag sketch" (fn [world] (at-item world sketch))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BenchAtGravelCross
    {"meet-at-the-bench" [["Where did we meet Meg?" "at the bench at Gravel Cross"]
                          ["What time was the bus due?" due]
                          ["Where are the empties?" "at Bottle Crate"]
                          ["Where is the fresh milk?" "at Chill Nook"]
                          ["Where is the meeting card?" "at Bench End"]
                          ["Who has the new bag?" "Nia Gray has"]
                          ["Where is the bag sketch?" "in the new bag"]]
     "meet-by-the-milk" [["Where did we meet Meg?" "to the chill nook"]
                         ["What time was the bus due?" due]
                         ["Where are the empties?" "at Bottle Crate"]
                         ["Where is the fresh milk?" "You're carrying"]
                         ["Where is the meeting card?" "in Milk Row Dairy price holder"]
                         ["Who has the new bag?" "Nia Gray has"]
                         ["Where is the bag sketch?" "in the new bag"]]}))
