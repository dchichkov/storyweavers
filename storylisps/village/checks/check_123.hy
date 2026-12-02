"The Blank Nameplate, a Kingfisher Museum Store exhibit that starts with an observation."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      peg (village.fact "kingfisher-museum-store-nameplate-rack-rack-peg")
      sorting (village.fact "kingfisher-museum-store-sorting-table")
      marker (village.fact "kingfisher-museum-store-sorting-table-place-marker")
      drawer (village.fact "kingfisher-museum-store-loan-drawer")
      tab (village.fact "kingfisher-museum-store-loan-drawer-index-tab")
      board (village.fact "kingfisher-museum-store-kit-inventory-board")
      nettle (village.fact "kingfisher-nettle")
      lead (village.fact "kingfisher-nettle-lead")
      barge (village.fact "kingfisher-barge")
      basket (village.fact "kingfisher-barge-hay-basket")
      store (village.one board.id "kept-at")
      rack (village.one peg.id "kept-at")
      niall (village.one store.id "stewards")
      beni (village.one nettle.id "owner")
      home (village.one nettle.id "home")
      fia (village.fact "fia-saab")
      way (village.one home.id "street")
      leat (village.one store.id "street")
      hay "barge-hay-corner"
      original "museum-blank-brass-plate"
      outline "museum-plate-copy"
      text-card "museum-observed-details"
      thread "museum-plate-practice-cord"
      table "museum-visitor-step-tray"
      board-outside "museum-public-notice-rail")

(assert (= home.id (fia.one "home") (beni.one "home") (barge.one "home")))
(assert (in beni.id (fia.targets "parent")))
(assert (= beni.id (barge.one "owner")))
(assert (= "wait" (nettle.attribute "trick" "baseline")))
(for [[thing pet slot] [[lead nettle "hook"] [basket barge "shelf"]]]
  (assert (= beni.id (thing.one "owner")))
  (assert (= pet.id (thing.one "used-with")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" beni.id)))
(assert (store.allowed? "manage" niall.id))
(assert (in leat.id (way.targets "joins")))
(for [room [rack sorting drawer]]
  (assert (= store.id (room.one "building")))
  (assert (= "staff" (get room.fields "access"))))
(for [[thing room slot] [[peg rack "shelf"] [marker sorting "shelf"] [tab drawer "shelf"] [board store "hook"]]]
  (assert (= store.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" niall.id)))

(defn display-answer [world]
  (cond
    (= (.get world.positions text-card) outline)
      "Visitors can look for the rounded holes and lift the flap to see what the Museum Store knows."
    (= (.get world.positions thread) outline)
      "Visitors can thread the holes on the copy to try one way the plate might have hung."
    True "Fia is still deciding how to invite people to look at the blank plate."))

(setv BlankNameplate
  (connected-story
    "The Blank Nameplate" home.id
    "You are Fia Saab. Niall sent a sketch of a little plate from the Museum Store. It has two holes and no letters. You wrote 'BARGE' under your sketch before you noticed the name was also the name of your rabbit. Beni asks how someone meeting Barge for the first time would know what to look for."
    "Find out what the two holes tell you. Make an exhibit that leaves room for what you don't know."
    {"finish-flap" #("look-then-lift" "The next visitor starts to tell you what the plate was called, stops halfway, and begins again with the holes.")
     "finish-thread" #("try-the-holes-first" "The visitor pulls one end a little higher. “It would wear here,” they say, and tap the spot you hoped they'd notice.")}
    #((Beat "saw-two-pets" "ask-about-names" beni.id
         "Beni clips Nettle's lead on and waits till the dog stops dancing at his knee. Barge noses the hay basket until Beni refills the corner by the hutch and puts the basket back. “If I told you both were white and black, could you tell which one I was calling?” He lets you watch Barge tuck into the hay while Nettle waits at the door."
         "Beni put Nettle on its lead and fed Barge. Both animals have features and habits their names don't give away."
         :reveal #(#(lead.id beni.id) #(nettle.id beni.id) #(barge.id hay) #(basket.id home.id))
         :pattern "ask ?thing what their names tell you")
      (Beat "checked-rack-place" "see-blank-plate" niall.id
         "Niall meets you outside at 50 Leat Road. You can see him lift the brass plate off its rack peg before he carries it to the Sorting Table. He sets the place marker by the tray. From the step, he holds the plate where you can see the edges. There are two holes of different shapes, and the brass between them has no letters you can make out."
         "Niall brought the plate from its peg to the marked tray for examination. Fia saw that the holes differ."
         :after #("saw-two-pets") :reveal #(#(original sorting.id)) :pattern "ask ?thing to show the blank plate")
      (Beat "looked-up-origin" "read-record" niall.id
         "Niall finds the entry using the Loan Drawer tab and checks its number against the inventory board. “It came from a store cupboard. The person who brought it in didn't know what it belonged to.” He takes a cardboard outline and marks the two holes. “We can show the shapes. That's more useful than naming the first boat we think of.”"
         "The record establishes the cupboard and the object number. It doesn't identify a named boat."
         :after #("checked-rack-place")
         :reveal #(#(outline "pack") #(text-card "pack") #(thread "pack"))
         :pattern "ask ?thing what the record actually says")
      (Beat "noticed-wear" "compare-hole-edges" table
         "You lay the copy on the outside tray. One of the real holes is worn upward. The other still looks round. From the doorway Niall turns the real plate, then takes it back inside. “You can write that down after people look. Or we can let them put a cord through your copy and see which way it would pull.”"
         "One hole is worn at its upper edge. A trial on the copy could show one possible cause."
         :after #("looked-up-origin") :carry #(outline) :reveal #(#(original peg.id))
         :pattern "compare the shape of the holes at ?thing")
      (Beat "made-flap" "choose-observation-label" niall.id
         "You fold the observation card over one end of the outline. On top you write 'What is different about the holes?' Under the flap you put 'One is worn at the top' and 'Found in a cupboard'. Niall checks the words against his record. He leaves the real plate back on its peg."
         "Fia separated what visitors can see from the short history the museum can confirm."
         :after #("noticed-wear") :group "kind-of-exhibit" :carry #(outline text-card)
         :reveal #(#(text-card outline)) :pattern "make a looking flap with ?thing")
      (Beat "finish-flap" "post-observation-label" board-outside
         "You hang the outline where the flap opens toward the path. Someone points to the empty middle and asks which name should go there. You tell them to follow the top of each hole first. When they lift the flap, they know which hole you were writing about."
         "The public outline offers observation before the known facts. The cord was unused."
         :after #("made-flap") :carry #(outline)
         :reveal #(#(outline board-outside)) :pattern "hang the looking flap on ?thing")
      (Beat "made-thread-copy" "choose-hanging-trial" niall.id
         "You ask Niall to punch the holes in the cardboard. You feed the soft cord through one and let the plate hang. When the cord pulls, it goes straight to the top edge of the cutout. You turn it over and try the other one. “Somebody can feel what moves,” you say. “Then I can tell them which part I really saw.”"
         "The copy now has a cord visitors can pull. The original stayed in the rack."
         :after #("noticed-wear") :group "kind-of-exhibit" :carry #(outline thread)
         :reveal #(#(thread outline)) :pattern "make the hanging trial with ?thing")
      (Beat "finish-thread" "show-hanging-trial" table
         "You set the copy on the tray and let the next person thread the other hole. Their cord pulls where yours did. You tell them that a cord could make a mark there, and that the plate might have been fixed some other way. They lift it by the cord again instead of asking what to write in the middle."
         "The hands-on copy lets visitors test a possible explanation while the actual plate stays unaltered."
         :after #("made-thread-copy") :carry #(outline)
         :reveal #(#(outline table)) :pattern "show the hanging trial at ?thing"))
    :rooms [home.id way.id leat.id store.id rack.id sorting.id drawer.id]
    :cast {beni.id home.id niall.id leat.id}
    :props {peg.id None marker.id None tab.id None board.id None nettle.id home.id lead.id None barge.id home.id
            basket.id None hay home.id original peg.id outline None text-card None thread None table leat.id board-outside leat.id}
    :local {hay (Entity "feature" "the hay corner" #("hay") "Barge can reach this from its familiar hutch.")
            original (Entity "item" "the blank brass plate" #("original") "Its two holes are different shapes. There is no visible name.")
            outline (Entity "item" "the cardboard plate copy" #("copy") "The shape and holes of the original are copied here.")
            text-card (Entity "item" "the looking flap" #("flap") "A question outside and observations on the inside.")
            thread (Entity "item" "the piece of soft cord" #("cord") "It shows where the edge takes the pull.")
            table (Entity "feature" "the outside looking tray" #("tray") "Niall uses it to show copies without taking visitors inside.")
            board-outside (Entity "feature" "the public notice rail" #("rail") "A place for visitors to stop and look.")}
    :aliases {beni.id #("beni") niall.id #("niall")}
    :fixtures [peg.id marker.id tab.id board.id lead.id basket.id original]
    :closed [store.id rack.id sorting.id drawer.id]
    :open-holders {hay "in" table "on" board-outside "on" outline "on" peg.id "on"}
    :answers {"how can people look at the plate" display-answer
              "where is the original plate" (fn [world] (at-item world original))
              "where is the copy" (fn [world] (at-item world outline))
              "where is the cord" (fn [world] (at-item world thread))
              "where is the hay basket" (fn [world] (at-item world basket.id))
              "who has the dog lead" (fn [world] (at-item world lead.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BlankNameplate
    {"finish-flap" [["How can people look at the plate?" "lift the flap"]
                    ["Where is the original plate?" "on Nameplate Rack rack peg"]
                    ["Where is the copy?" "on the public notice rail"]
                    ["Where is the cord?" "You're carrying"]
                    ["Where is the hay basket?" "at 21 Kingfisher Way"]
                    ["Who has the dog lead?" "Beni Saab has"]]
     "finish-thread" [["How can people look at the plate?" "thread the holes on the copy"]
                      ["Where is the original plate?" "on Nameplate Rack rack peg"]
                      ["Where is the copy?" "on the outside looking tray"]
                      ["Where is the cord?" "on the cardboard plate copy"]
                      ["Where is the hay basket?" "at 21 Kingfisher Way"]
                      ["Who has the dog lead?" "Beni Saab has"]]}))
