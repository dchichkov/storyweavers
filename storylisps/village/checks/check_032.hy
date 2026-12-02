"The Spare Place, a cafe story about serving two people with one tray."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      cafe (village.fact "bell-green-cafe")
      spike (village.fact "bell-green-cafe-receipt-spike")
      spike-marker (village.fact "bell-green-cafe-receipt-spike-location-marker")
      high-table (village.fact "bell-green-cafe-high-table")
      high-marker (village.fact "bell-green-cafe-high-table-place-marker")
      tray-door (village.fact "bell-green-cafe-tray-door")
      scoop (village.fact "bell-green-cafe-tray-door-sorting-scoop")
      awning (village.fact "bell-green-cafe-side-awning")
      awning-marker (village.fact "bell-green-cafe-side-awning-location-marker")
      tray (village.fact "bell-green-cafe-kit-tray")
      ravi (village.one cafe.id "stewards")
      zaki (village.one cafe.id "workers")
      copper (village.one cafe.id "street")
      selma (village.fact "selma-kaur")
      june (village.fact "june-cope")
      receipt "two-tea-receipt"
      note "meeting-note"
      hook "cafe-tray-hook"
      worktop "keeper-worktop"
      service-counter "tray-door-counter"
      tabletop "high-table-public-counter"
      awning-counter "awning-public-counter"
      note-ledge "awning-note-ledge"
      selma-cup "selma-tea"
      june-cup "june-tea")

(assert (= (get cafe.fields "use") "cafe"))
(assert (= (cafe.one "street") copper.id))
(assert (in cafe.id (zaki.targets "works-at")))
(assert (cafe.allowed? "manage" ravi.id))
(assert (tray.allowed? "lend" ravi.id))
(assert (= (village.initial-placement tray.id) #(cafe.id "hook")))
(assert (= (get tray.fields "use") "serve"))
(assert (not (tray.allowed? "take" ravi.id)))
(assert (= (get scoop.fields "use") "sort"))
(assert (= (get awning.fields "setting") "outside"))
(for [[place object] [[spike spike-marker] [high-table high-marker] [tray-door scoop] [awning awning-marker]]]
  (assert (= (village.initial-placement object.id) #(place.id "shelf")))
  (assert (= (object.one "owner") (place.one "building") cafe.id))
  (assert (in place.id (cafe.targets "places")))
  (assert (in object.id (place.targets "objects")))
  (assert (= (get place.slots "shelf" "access") "keeper"))
  (assert (= (get place.slots "counter" "access") "public")))

(defn tray-answer [world]
  (setv holder (.get world.positions tray.id))
  (if (= holder "pack") "You're carrying the cafe tray."
    (+ "The cafe tray is on " (world.name holder) ".")))

(defn tea-answer [world]
  (if (= (.get world.positions selma-cup) (.get world.positions june-cup) tabletop)
    "Both cups are on the high table. The one with milk is Selma's."
    (+ (at-item world selma-cup) " "
       (if (= (.get world.positions june-cup) tray.id)
         (+ "June's tea is on the cafe tray. " (tray-answer world))
         (at-item world june-cup)))))

(defn june-answer [world]
  (+ june.name " is waiting at " (world.name (get world.positions june.id)) "."))

(setv SparePlace
  (connected-story
    "The Spare Place" spike.id
    (+ "The Bell Green Cafe is at " (get cafe.fields "address")
       ". A square of sunlight makes the stone by the awning look warm before it is. "
       "At the receipt spike, Zaki taps a slip with two teas on it. Only the first has a table number. "
       "“Selma said she'd sit inside. June said she'd wait where Lew can see her. I wrote them on one slip because they came in together.” "
       "He sets the slip back under the blue marker. “That was the easy part.”")
    "Find out what Selma and June need, then serve both teas. Leave Lew a clear way to find June."
    {"tea-together" #("shared-table"
       "June touches two fingers to the window when Lew comes past. Once he waves back, she turns to hear the rest of what Selma was saying.")
     "tea-outside" #("tea-in-two-places"
       "June lays her palm on the table until the tray stops rattling. When Lew comes round the corner he lifts a hand, and June lifts her cup by way of reply.")}
    #((Beat "orders-checked" "ask-tea" zaki.id
        (+ "“Are they the same tea?” you ask. Zaki slides the receipt out from under the "
           (spike-marker.attribute "hue" period) " marker. “Milk for Selma. June takes hers plain. "
           "You can keep them apart as long as you keep that slip.” He folds it just below the order. "
           "“Ask them where they want to be. I can put the cups on the same tray even if they come off it at different places.”")
        "Zaki identified the two teas and gave you the receipt to keep them straight."
        :reveal #(#(receipt "pack")) :pattern "ask ?thing about the two teas")
      (Beat "selma-asked" "ask-seat" selma.id
        (+ "Selma rests her forearm next to the " (high-marker.attribute "base" period) " place marker. "
           "“It's the one table where I can put my cup down and let go of it straight away,” she says. "
           "Her shopping bag is already under her own chair. “I was saving the other place, but if June wants to wait outside, "
           "leave me here. I'll come and see her after my tea.”")
        "Selma wants to stay at the high table and has left the spare chair for June."
        :after #("orders-checked") :pattern "ask ?thing about the spare chair")
      (Beat "june-asked" "ask-wait" june.id
        (+ "June looks up the road from under the awning. “Lew's old enough to find me,” she says. "
           "“I just told him outside. If we change it, I want him to know I changed it, without having to walk in and ask anybody.” "
           "She folds a short note along its middle. It reads 'I'm at the high table with Selma. June.' "
           "“Put it below the red marker if we sit together. If you bring my tea here, give it back to me. "
           "I'll save the bit of paper for something else.”")
        "June gave you a note for Lew and agreed to sit inside if you put the directions where he can see them."
        :after #("selma-asked") :reveal #(#(note "pack"))
        :pattern "ask ?thing about waiting outside")
      (Beat "labels-sorted" "sort-labels" scoop.id
        (+ "The small " (scoop.attribute "hue" period) " sorting scoop stands beside a pile of old cafe clips. "
           "You tip a milk clip and a plain clip apart, then read Zaki's slip once more. "
           "Zaki and Ravi bring the tray over from its hook behind the counter. On the worktop, Zaki sets both cups straight on the tray "
           "and clips each label to the saucer before the cups can swap places. “Now I can let you go in whichever order you want,” he says.")
        "The sorting scoop helped keep the milk and plain tea labels apart. Both cups are on the tray."
        :after #("june-asked") :carry #(receipt)
        :reveal #(#(tray.id worktop) #(ravi.id tray-door.id) #(zaki.id tray-door.id)
                   #(selma-cup tray.id) #(june-cup tray.id))
        :pattern "sort the two labels with ?thing")
      (Beat "tray-lent" "borrow-tray" ravi.id
        "Ravi lifts the tray from the worktop. He waits for you to get both hands under it before he lets go. “Keep it level until you find a counter,” he says. “I'll come and get it from whichever stop is last. Don't bring it back while somebody's still drinking off it.”"
        "Ravi lent you the loaded cafe tray for the last part of the service."
        :after #("labels-sorted") :reveal #(#(tray.id "pack"))
        :pattern "ask ?thing for the tray")
      (Beat "note-posted" "post-note" awning-marker.id
        (+ "The red marker faces up " copper.name ". You slide June's note under the lip of the ledge just below it. "
           "The written side is still out where someone coming round the corner can read it. "
           "June leans back far enough to check the words. “That does it. I wanted him to know where I was, "
           "not to keep standing where I said I would be.”")
        "June's note is below the red awning marker, where Lew can read it from outside."
        :after #("tray-lent") :carry #(note tray.id) :group "places-decided"
        :reveal #(#(note note-ledge))
        :pattern "post the meeting note below ?thing")
      (Beat "tea-together" "serve-together" tabletop
        "You put the tray down and slide the cup with milk toward Selma's waiting hand. June follows you in a moment later. “Someone has been keeping that chair warm,” she says. “Only on one side,” Selma tells her. June sits at the spare place and turns her cup so both handles point the same way."
        "Both cups and the tray are at the high table. June joined Selma after the note went up."
        :after #("note-posted") :carry #(tray.id)
        :reveal #(#(tray.id tabletop) #(selma-cup tabletop) #(june-cup tabletop) #(june.id high-table.id))
        :pattern "serve both teas at ?thing")
      (Beat "selma-served" "serve-selma" tabletop
        "You rest the tray at the edge of the counter and slide the milk tea off it. Selma holds the saucer a little farther back until she can see the cup is level. “That's the one. Tell June I'll look up from time to time. We can still wave.” You lift the tray again with June's tea and her note still to deliver."
        "Selma has the milk tea at the high table. June's tea is still on the tray."
        :after #("tray-lent") :carry #(tray.id) :group "places-decided"
        :reveal #(#(selma-cup tabletop)) :pattern "serve the milk tea at ?thing")
      (Beat "tea-outside" "serve-outside" awning-counter
        "You set the tray where the wall keeps it out of the way of shoes and put June's note back in her hand. She touches the plain clip once with her finger. “Mine. And it's still hot.” With the slip folded in her pocket she can keep watching without holding anything down with her elbow."
        "June stayed outside with her note and her plain tea. The cafe tray stayed on the awning counter."
        :after #("selma-served") :carry #(tray.id note) :reveal #(#(tray.id awning-counter) #(note june.id))
        :pattern "serve the plain tea at ?thing"))
    :rooms [copper.id cafe.id spike.id high-table.id tray-door.id awning.id]
    :cast {zaki.id spike.id ravi.id cafe.id selma.id high-table.id june.id awning.id}
    :props {spike-marker.id None high-marker.id None scoop.id None awning-marker.id None
            tray.id hook receipt None note None hook cafe.id worktop tray-door.id service-counter tray-door.id
            tabletop high-table.id awning-counter awning.id note-ledge awning.id
            selma-cup service-counter june-cup service-counter}
    :fixtures [spike-marker.id high-marker.id scoop.id awning-marker.id selma-cup june-cup]
    :open-holders {tray.id "on" service-counter "on" tabletop "on" awning-counter "on" note-ledge "on"}
    :local {hook (Entity "feature" "the keeper's tray hook" #("tray hook")
                   "The tray starts tucked on the shop's hook until Ravi gets it down.")
            worktop (Entity "feature" "the keeper's worktop" #("worktop")
                      "A narrow worktop sits just beyond the public counter.")
            service-counter (Entity "feature" "the tray door counter" #()
                              "Zaki can set down a saucer here while checking the order.")
            tabletop (Entity "feature" "the high table counter" #("table counter")
                       "The counter is level, and one chair can be left spare.")
            awning-counter (Entity "feature" "the awning counter" #("outside counter")
                             "At its wall end a tray can sit out of the line of shoes.")
            note-ledge (Entity "feature" "the ledge below the red marker" #("ledge")
                         "The lip catches paper just where someone approaching can read it.")
            receipt (Entity "item" "the two-tea receipt" #("receipt")
                      "The two lines read milk for Selma and plain for June.")
            note (Entity "item" "the meeting note" #("note")
                   "June's pencil note tells Lew where to look for her.")
            selma-cup (Entity "feature" "Selma's tea" #("milk tea")
                        "The saucer has a milk clip.")
            june-cup (Entity "feature" "June's tea" #("plain tea")
                       "The saucer has a plain clip.")}
    :aliases {zaki.id #("zaki") ravi.id #("ravi") june.id #("june") selma.id #("selma")
              awning-marker.id #("red marker") scoop.id #("sorting scoop")
              cafe.id #("cafe") tray.id #("tray")}
    :details {cafe.id (+ "Light comes in past the " (cafe.attribute "wall" period)
                        " doorway. Ravi watches the passage from the back of the counter.")
              copper.id "On Copper Way the awning projects just far enough to mark the cafe from the corner."
              spike.id "The blue location marker holds the latest receipts above the edge of the spike."
              spike-marker.id "A blue wooden block marks where to stand for the receipt spike."
              high-table.id "The tan marker is on the little shelf. Selma's shopping bag is under one of the chairs."
              high-marker.id "A clay tag marks the high table, with a thumbprint in one edge of the glaze."
              tray-door.id "There is space at the public counter. The little scoop is on its usual shelf."
              scoop.id "The wooden scoop is used for sorting the cafe's order clips."
              awning.id (+ "The awning looks out across the " (awning.attribute "ground" period)
                            " paving. The wall gives one end of the mid-height counter a little shelter.")
              awning-marker.id "This red wooden marker faces the road. Its ledge can hold a note."
              tray.id (+ "The serving tray shows bare " (tray.attribute "base" period)
                         " where the " (tray.attribute "hue" period) " varnish is worn.")}
    :answers {"where are the teas" tea-answer
              "where is june waiting" june-answer
              "where is the meeting note" (fn [world] (at-item world note))
              "where is the cafe tray" tray-answer}
    :village village))

(setv questions
  {"tea-together" [["Where are the teas?" "Both cups are on the high table."]
                   ["Where is June waiting?" "High Table"]
                   ["Where is the meeting note?" "on the ledge below the red marker"]
                   ["Where is the cafe tray?" "on the high table counter"]]
   "tea-outside" [["Where are the teas?" "Selma's tea is on the high table counter. June's tea is on the cafe tray."]
                  ["Where is June waiting?" "Side Awning"]
                  ["Where is the meeting note?" "June Cope has the meeting note."]
                  ["Where is the cafe tray?" "on the awning counter"]]})

(when (= __name__ "__main__") (run-story-check SparePlace questions))
