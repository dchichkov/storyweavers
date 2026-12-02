"The Pantry Table, a Dovecote episode about making an offer easy to accept."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      scoop (village.fact "stone-arch-florist-petal-tray-sorting-scoop")
      holder (village.fact "stone-arch-florist-kit-price-holder")
      pantry (village.fact "dovecote-pantry")
      crate (village.fact "dovecote-pantry-donation-crate")
      tag (village.fact "dovecote-pantry-donation-crate-stock-tag")
      table (village.fact "dovecote-pantry-checking-table")
      marker (village.fact "dovecote-pantry-checking-table-place-marker")
      door (village.fact "dovecote-pantry-service-door")
      door-marker (village.fact "dovecote-pantry-service-door-location-marker")
      board (village.fact "dovecote-pantry-kit-inventory-board")
      florist (village.one holder.id "owner")
      tray (village.one scoop.id "kept-at")
      em (village.one florist.id "stewards")
      anna (village.one pantry.id "stewards")
      cora (village.fact "cora-yu")
      row (village.one florist.id "street")
      arch (village.one pantry.id "street")
      public-shelf "public-pantry-shelf"
      porch "pantry-waiting-bench"
      sign "pantry-plain-card"
      packet "first-pantry-packet"
      arrow "pantry-leaf-arrow")

(assert (in anna.id (cora.targets "parent")))
(assert (in arch.id (row.targets "joins")))
(for [[item owner room slot]
      [[scoop florist tray "shelf"] [holder florist florist "hook"]
       [tag pantry crate "shelf"] [marker pantry table "shelf"]
       [door-marker pantry door "shelf"] [board pantry pantry "hook"]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(room.id slot))))
(for [room [pantry crate table door]]
  (assert (= "staff" (get room.fields "access"))))
(for [item [scoop holder]] (assert (item.allowed? "shift" em.id)))
(for [item [tag marker door-marker board]] (assert (item.allowed? "shift" anna.id)))

(defn offer-answer [world]
  (cond
    (= (.get world.positions packet) public-shelf)
      "The first packet is on the public shelf. The card says anyone can help themselves."
    (= (.get world.positions packet) cora.id)
      "Cora has the first packet by the waiting bench. She will offer it when someone asks."
    True "Anna is still working out how to offer the packets."))

(setv PantryTable
  (connected-story
    "The Pantry Table" florist.id
    "You are Jo Reed. Outside the florist, Cora tries to rub a price off a blank card with her thumb. There is no price. The card only looks as if there should be one because it fits the shop's holder. Across at the pantry her mother Anna has made up a few small packets for people on the way home. Cora wants people to know they can take one without having to explain themselves."
    "Help Cora and Anna offer the packets in a way that works for someone stopping by."
    {"open-shelf" #("a-shelf-anyone-can-use" "Cora moves out of the way. A passerby reads just the first line and lifts a hand in thanks.")
     "quiet-offer" #("an-offer-from-the-bench" "Cora sits with the packet level on her knees. When a pair of shoes stops in front of her, she looks up with the card already turned out.")}
    #((Beat "compared-sign" "read-price-frame" em.id
         (+ "Em lifts the " (holder.attribute "base" "autumn-afternoon") " holder off its hook and slips in Cora's card. It makes even a blank look like a price. “It isn't the card's fault,” they say. “People have learned what shape of message this is.” They return the holder to the hook. Cora steps after you to the Petal Tray.")
         "Em showed what the empty card would mean in the florist's frame and put the holder back."
         :reveal #(#(cora.id tray.id)) :pattern "show the empty card to ?thing")
      (Beat "made-arrow" "choose-leaf" scoop.id
         "Em tips three paper leaves out of the sorting scoop and wipes it with their sleeve. Cora picks the one with the broad point. “Leave the shop things here. I'll take the leaf,” she says, and presses it into your palm. Em goes back to the counter while Cora heads outside to see Anna."
         "Cora made a simple arrow without borrowing the florist's fixtures."
         :after #("compared-sign") :reveal #(#(arrow "pack") #(cora.id arch.id) #(em.id florist.id))
         :pattern "ask about ?thing")
      (Beat "checked-stock" "ask-stock" anna.id
         "Anna comes out onto Stone Arch. “I checked the tag at the Donation Crate and made one tick on the inventory board for every packet I put on the Checking Table. That's all I need to write down. I can carry the first one out myself.” She says the tag and the table marker stay where the next volunteer can find them."
         "Anna counted the packets inside the pantry and brought out the first one herself."
         :after #("made-arrow") :reveal #(#(packet anna.id)) :pattern "ask ?thing what is ready")
      (Beat "noticed-door" "check-entry" arch.id
         "The Service Door marker points into the building. A volunteer disappears through it with both arms full. Cora takes one step after them, then stops. “If our arrow points that way, people will follow it. Can we make it point where they're allowed to be?” She leaves space for the volunteer to come back."
         "The Service Door stayed free. Any public directions would point to the outside shelf or waiting bench."
         :after #("checked-stock") :pattern "check the approach at ?thing")
      (Beat "agreed-words" "choose-words" cora.id
         "“Take one if you'd use it,” Cora says, and writes it small. She reads it at arm's length and writes it larger. “I can leave this by the shelf so people can stop when they like. Or I could sit on the bench if they'd rather check what's in the packet first.” She gives you the card while she waits to hear."
         "Cora wrote the same open offer for either arrangement."
         :after #("noticed-door") :reveal #(#(sign "pack")) :pattern "make up the words with ?thing")
      (Beat "open-shelf" "open-the-shelf" public-shelf
         "You put the card beside the packet and turn the paper leaf toward the shelf. Anna checks the service path is clear before setting the packet down. Cora tries coming past as a stranger might. “I can read it without having to turn and look at anybody,” she says. She steps back to leave the shelf free."
         "The packet and card are on the public shelf without a greeter."
         :after #("agreed-words") :carry #(sign arrow) :group "offer"
         :reveal #(#(packet public-shelf) #(sign public-shelf) #(arrow public-shelf))
         :pattern "set out the offer at ?thing")
      (Beat "quiet-offer" "stay-to-greet" cora.id
         "You ask Cora to stay at the bench with the first packet. She takes the card and brushes a little grit off the seat with the back of her hand. Anna gives her the packet. “I'll only ask if they want to know what's in it,” Cora says. You turn the leaf toward the bench and leave the space beside her empty."
         "Cora took charge of the first packet on the waiting bench."
         :after #("agreed-words") :carry #(sign arrow) :group "offer"
         :reveal #(#(packet cora.id) #(sign cora.id) #(arrow porch) #(cora.id porch))
         :pattern "ask ?thing to greet"))
    :rooms [florist.id tray.id row.id arch.id pantry.id crate.id table.id door.id]
    :cast {em.id tray.id anna.id arch.id cora.id florist.id}
    :props {scoop.id None holder.id None tag.id None marker.id None door-marker.id None board.id None
            public-shelf arch.id porch arch.id sign None packet None arrow None}
    :local {public-shelf (Entity "feature" "the public shelf" #("shelf") "A low shelf faces the street. There is room for a packet and a sign.")
            porch (Entity "feature" "the waiting bench" #("bench") "The outside bench is well clear of the service path.")
            sign (Entity "item" "Cora's card" #("card") "Cora wrote, ‘Take one if you'd use it.’")
            packet (Entity "item" "the first packet" #("packet") "Anna checked this small paper packet herself.")
            arrow (Entity "item" "the paper leaf" #("leaf") "A broad leaf cut from stiff paper makes a good arrow.")}
    :details {florist.id "From inside the florist you can see how the blank card would look to anyone getting change."
              tray.id "The last few paper leaves are mixed in with short strips of ribbon. The scoop is within Em's reach."
              row.id "Pear Tree Row runs on to Stone Arch between two low walls."
              arch.id "Outside the pantry, a public shelf faces the path. The waiting bench is farther from the Service Door."}
    :aliases {em.id #("em") anna.id #("anna") cora.id #("cora") scoop.id #("scoop")}
    :closed [pantry.id crate.id table.id door.id]
    :fixtures [scoop.id holder.id tag.id marker.id door-marker.id board.id]
    :open-holders {public-shelf "on" porch "on"}
    :answers {"how are the packets being offered" offer-answer
              "where is the card" (fn [world] (at-item world sign))
              "where does the leaf point" (fn [world] (at-item world arrow))
              "where is the inventory board" (fn [world] (at-item world board.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PantryTable
    {"open-shelf" [["How are the packets being offered?" "anyone can help themselves"]
                   ["Where is the card?" "on the public shelf"]
                   ["Where does the leaf point?" "on the public shelf"]
                   ["Where is the inventory board?" "at Dovecote Pantry"]]
     "quiet-offer" [["How are the packets being offered?" "when someone asks"]
                    ["Where is the card?" "Cora Yu has"]
                    ["Where does the leaf point?" "on the waiting bench"]
                    ["Where is the inventory board?" "at Dovecote Pantry"]]}))
