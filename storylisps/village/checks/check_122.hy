"The Practice Line, a dry equipment check-in game on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      shed (village.fact "leat-road-lifeguard-shed")
      hook (village.fact "leat-road-lifeguard-shed-towel-hook")
      loop (village.fact "leat-road-lifeguard-shed-towel-hook-loop")
      box (village.fact "leat-road-lifeguard-shed-throw-line-box")
      box-marker (village.fact "leat-road-lifeguard-shed-throw-line-box-location-marker")
      step (village.fact "leat-road-lifeguard-shed-practice-step")
      mat (village.fact "leat-road-lifeguard-shed-practice-step-grip-mat")
      board (village.fact "leat-road-lifeguard-shed-kit-inventory-board")
      store (village.fact "kingfisher-museum-store")
      rack (village.fact "kingfisher-museum-store-nameplate-rack")
      zora (village.one shed.id "stewards")
      niall (village.one store.id "stewards")
      eli (village.one zora.id "child")
      tara (village.fact "tara-crow")
      way (village.one shed.id "street")
      leat (village.one store.id "street")
      towel "zora-dry-practice-towel"
      sign "niall-practice-plate-copy"
      away "step-out-tray"
      rack-side "step-label-slot")

(assert (= "eli-fay" eli.id))
(assert (= "student" (get tara.fields "role")))
(assert (in niall.id (zora.targets "neighbor")))
(assert (in leat.id (way.targets "joins")))
(assert (and (shed.allowed? "manage" zora.id) (store.allowed? "manage" niall.id)))
(for [room [hook box step]] (assert (= shed.id (room.one "building"))))
(assert (= store.id (rack.one "building")))
(for [room [shed hook box store rack]] (assert (= "staff" (get room.fields "access"))))
(assert (= "public" (get step.fields "access")))
(assert (= "outside" (get step.fields "setting")))
(for [[thing room slot] [[loop hook "shelf"] [box-marker box "shelf"] [mat step "shelf"] [board shed "hook"]]]
  (assert (= shed.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" zora.id)))

(defn practice-answer [world]
  (cond
    (in "finish-carry" world.story)
      "Eli carried and returned the practice towel. Tara checked both moves against the nameplate copy."
    (in "finish-check" world.story)
      "Eli ran the return check. Tara left the towel out for the second demonstration, so he marked it still out."
    True "Eli and Tara are deciding who will carry the practice towel and who will record its return."))

(setv PracticeLine
  (connected-story
    "The Practice Line" way.id
    "You are Eli Fay. Zora is sorting the kit at the Leat Road Lifeguard Shed. She says you and Tara can play a dry return game at the step before she puts the spare towel away. You want to be the one who says when something has been brought back. Tara thinks you have to carry it once to know which part is easy to get wrong."
    "Find out what a location label says. Choose a part in the game and test how you know when the towel is back."
    {"finish-carry" #("the-towel-came-back" "Tara waits one whole breath before turning the label. It says BACK only when she can see the towel home.")
     "finish-check" #("still-out-for-practice" "You keep your finger on OUT. When someone else asks to try, Tara shows them where the towel is and why you left the label there.")}
    #((Beat "hung-dry-towel" "ask-for-dry-prop" zora.id
         "Zora hangs a folded dry towel on the Towel Hook loop while she checks her list. You watch from outside. “That one can go in the game,” she says. “It has its own place. If it goes out, I'd like to know where it went.” She leaves the rest of the kit inside."
         "Zora identified one dry practice towel and hung it on the Towel Hook loop."
         :reveal #(#(towel loop.id)) :pattern "ask ?thing what can be practiced with")
      (Beat "read-real-marker" "look-up-box" zora.id
         "Zora checks the location marker in the Throw Line Box and points to the matching row on the inventory board. “The marker tells me where the box belongs. The board tells me whether it's been checked. You'll need both bits of information if you're inventing your return game.” She keeps the box and the board inside."
         "Zora distinguished a location marker from an outstanding inventory check."
         :after #("hung-dry-towel") :pattern "ask ?thing what the marker tells you")
      (Beat "found-mat-space" "check-where-to-stand" step.id
         "Zora sets the grip mat down at the Practice Step when you get there. You and Tara can stand at the side without crowding the door. Zora puts a shallow tray next to the mat. “OUT can mean in this tray. Decide who waits and who walks before the towel leaves its hook.”"
         "Zora set a stable place to stand and a clear OUT tray for the dry game."
         :after #("read-real-marker") :pattern "try the dry standing space at ?thing")
      (Beat "borrowed-example" "ask-label-copy" niall.id
         "At 50 Leat Road, Niall tells you how he hangs a nameplate on the Nameplate Rack in the Museum Store. He brings a cardboard example to the step, with a tab that slides between OUT and BACK. “The bit that names the towel can stay put,” he says. “Change the tab only after you see where the towel went.”"
         "Niall lent a cardboard label copied from the rack's labeling idea. The real rack stayed inside."
         :after #("found-mat-space") :reveal #(#(sign "pack")) :pattern "ask ?thing for a movable label")
      (Beat "agreed-jobs" "plan-turns" tara.id
         "At the Practice Step, Tara holds one finger over OUT. “If I do the checking, you can take the towel and bring it back. If you do it, I can put the towel out for the next group, and you can tell them why the card still says OUT. Which one do you want to prove?”"
         "Eli can take the carrier's turn and return the towel, or check while Tara leaves it ready for one more round."
         :after #("borrowed-example") :carry #(sign) :pattern "ask ?thing which job she wants")
      (Beat "issued-for-carry" "choose-carrier" zora.id
         "You ask to carry. Zora lifts the towel from the loop and hands it to you at the Practice Step. Tara props the label up in the slot and says OUT after she sees the towel in the tray. She keeps her hand off the tab when you say, too early, that you're about to bring it back."
         "Eli placed the towel in the OUT tray. Tara will check the return before moving the tab."
         :after #("agreed-jobs") :group "practice-job" :carry #(sign)
         :reveal #(#(sign rack-side) #(towel away)) :pattern "ask ?thing to let you carry the towel")
      (Beat "finish-carry" "return-towel" away
         "You lift the folded towel and hand it back to Zora at the edge of the mat. She hangs it on the loop inside and leaves the door just wide enough for Tara to see from the step. Only then does Tara slide the tab to BACK. You show the next child how long there was between saying you were coming and seeing the towel hung up."
         "Zora rehung the towel. Tara marked the completed return and Eli showed the wait."
         :after #("issued-for-carry") :reveal #(#(towel loop.id)) :pattern "check the real return from ?thing")
      (Beat "issued-for-check" "choose-checker" zora.id
         "You put the label in its slot and ask to do the checking. Tara takes the towel from Zora, lays it in the tray, and steps back. She offers to put it away if you're done. You see the next group coming and ask her to leave it ready for them."
         "Tara put the towel in the OUT tray. Eli asked her to leave it ready for another group."
         :after #("agreed-jobs") :group "practice-job" :carry #(sign)
         :reveal #(#(sign rack-side) #(towel away)) :pattern "ask ?thing to let you check the towel")
      (Beat "finish-check" "record-outstanding" rack-side
         "You look at the tray before you touch the label. The towel is still there. You put the tab all the way to OUT and tell the people beside Tara which place you'd have checked if it had gone back. Tara says they can be the carriers and you can keep the same job."
         "Eli marked the towel OUT for the next group. Tara could use the same setup to teach them."
         :after #("issued-for-check") :pattern "show the unfinished return at ?thing"))
    :rooms [way.id leat.id shed.id hook.id box.id step.id store.id rack.id]
    :cast {zora.id way.id tara.id step.id niall.id leat.id}
    :props {loop.id None box-marker.id None mat.id None board.id None towel None sign None
            away step.id rack-side step.id}
    :local {towel (Entity "item" "the folded practice towel" #("towel") "A dry towel set aside for the return game.")
            sign (Entity "item" "the practice nameplate" #("nameplate") "A cardboard nameplate with a sliding OUT and BACK tab.")
            away (Entity "feature" "the out tray" #("tray") "The waiting place for something in use.")
            rack-side (Entity "feature" "the label slot" #("slot") "The place to post the return status from the step.")}
    :aliases {zora.id #("zora") tara.id #("tara") niall.id #("niall")}
    :fixtures [loop.id box-marker.id mat.id board.id towel]
    :closed [shed.id hook.id box.id store.id rack.id]
    :open-holders {away "in" rack-side "in" loop.id "on"}
    :answers {"what did you do in the return game" practice-answer
              "where is the towel" (fn [world] (at-item world towel))
              "where is the practice nameplate" (fn [world] (at-item world sign))
              "what does the tab say" (fn [world]
                (cond
                  (and (= (.get world.positions sign) rack-side) (= (.get world.positions towel) loop.id))
                    "BACK. Tara saw the towel hang on the loop."
                  (and (= (.get world.positions sign) rack-side) (= (.get world.positions towel) away))
                    "OUT. The towel is still in the tray."
                  True "The return check is still in progress."))
              "where is the grip mat" (fn [world] (at-item world mat.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PracticeLine
    {"finish-carry" [["What did you do in the return game?" "Eli carried and returned"]
                     ["Where is the towel?" "on Towel Hook loop"]
                     ["Where is the practice nameplate?" "in the label slot"]
                     ["What does the tab say?" "BACK"]
                     ["Where is the grip mat?" "at Practice Step"]]
     "finish-check" [["What did you do in the return game?" "Eli ran the return check"]
                     ["Where is the towel?" "in the out tray"]
                     ["Where is the practice nameplate?" "in the label slot"]
                     ["What does the tab say?" "OUT"]
                     ["Where is the grip mat?" "at Practice Step"]]}))
