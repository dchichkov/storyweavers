"A fruit display changes after a customer sees the hidden side."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shelf (v.fact "red-sill-grocer-fruit-shelf") shop (v.one shelf.id "building") road (v.one shelf.id "street") slip (v.fact "red-sill-grocer-fruit-shelf-stock-slip") moss (v.one shop.id "stewards") rin (v.fact "rin-dan") tom (v.fact "tom-soto") row "fruit-view-row" red "fruit-view-red" green "fruit-view-green" yellow "fruit-view-yellow" tray "fruit-view-tray" front "fruit-view-front" side "fruit-view-side" mark "fruit-view-mark" card "fruit-view-card" shelf-note "fruit-view-shelf-note" tray-note "fruit-view-tray-note" test-note "fruit-view-test-note")
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get shelf.fields "access")))
(assert (shop.allowed? "manage" moss.id))
(assert (= shop.id (slip.one "owner")))
(assert (= shelf.id (slip.one "kept-at")))
(assert (= 3 (get slip.fields "count")))
(assert (slip.allowed? "shift" moss.id))
(assert (not (slip.allowed? "take" rin.id)))
(assert (in moss.id (rin.targets "parent")))
(defn count-answer [w] (cond (in "count-fruit" w.story) "Moss checked three actual pieces of fruit at the shelf; the shop's stock slip also says three." True "The stock slip says three, but Moss has not yet checked the actual fruit in this visit."))
(defn mark-answer [w] (cond (in "turn-fruit" w.story) "The red fruit has a small surface mark on its other side; Rin saw it when Moss turned the fruit." (in "see-front" w.story) "Rin has seen the front of the red fruit; its other side has not yet been checked." True "The group has not yet compared the two sides of the red fruit."))
(defn plan-answer [w] (cond (in "finish-shelf" w.story) "The three fruits remain on the shelf; the marked side of the red fruit faces the customer view." (in "finish-tray" w.story) "The three fruits are in the shallow tray; the marked side of the red fruit faces upward." (in "choose-shelf" w.story) "Moss chose the shelf view, with a final customer check still to do." (in "choose-tray" w.story) "Moss chose the tray view, with a final customer check still to do." True "Moss has not yet chosen the final fruit display."))
(setv story-type (connected-story "The Other Side of the Fruit" road.id
 "At Red Sill Grocer, Rin wants to help Moss show three pieces of fruit clearly to customers. Moss plans a neat front-facing row, but the group discovers a surface mark on the side of one fruit that the first view kept out of sight. They check two honest ways to leave that side visible, then choose where the actual fruit will wait."
 "Check the shop count and both sides of the red fruit, then prepare a shelf or tray view a customer can inspect."
 {"finish-shelf" #("finish-shelf" "The marked side is visible on the shelf with the other fruit.") "finish-tray" #("finish-tray" "The marked side is visible upward in a shallow tray with the other fruit.")}
 #(
 (Beat "ask-moss" "ask-moss" moss.id
 "Moss manages Red Sill Grocer at 44 Acorn Row. Three pieces of fruit are set out for customers, and Rin has offered to help make them easy to see. ‘I was going to make a neat row with the clear sides toward the front,’ Moss says. Tom asks whether a customer will be able to see the other sides too. Moss agrees to check before settling the display."
 "Moss agrees to check what a customer can actually see." :pattern "ask ?thing about the fruit")
 (Beat "ask-rin" "ask-rin" rin.id
 "Rin says a neat row is easy to count, but she does not want a customer to think the front is the whole fruit. She will point from the customer side while Moss handles the shop fruit. Tom says a person may still choose a marked piece if they can see it; the group should not decide for them. Moss invites both into the public shop."
 "Rin wants the display to let a customer see more than the first side." :after #("ask-moss") :pattern "ask ?thing about the view")
 (Beat "ask-slip" "ask-slip" moss.id
 "Moss explains that the Fruit Shelf and the shop are public, but the stock slip belongs to the grocer. It records three items and stays at its shelf. Moss may move or lend it; Rin may not take it. The slip is a count, not a description of the surface of each fruit. Moss will check the actual pieces before making a separate display note."
 "The shop slip records three items and stays at the shelf." :after #("ask-rin") :pattern "ask ?thing about the stock slip")
 (Beat "visit-shelf" "visit-shelf" moss.id
 "Moss leads Rin and Tom into the public shop and to the Fruit Shelf. The shop's stock slip remains where it is. Moss puts the three actual pieces on a clean front row: a red fruit, a green fruit and a yellow fruit. Tom stands on the customer side without blocking the way. A shallow clean tray waits separately if the group needs another view."
 "The three actual fruits are on the shelf; the shop slip remains in place." :after #("ask-slip") :pattern "visit the fruit shelf with ?thing" :reveal #(#(moss.id shelf.id) #(rin.id shelf.id) #(tom.id shelf.id) #(row shelf.id) #(front row) #(tray shelf.id) #(red row) #(green row) #(yellow row)))
 (Beat "count-fruit" "count-fruit" rin.id
 "Rin points to each actual fruit once while Moss watches: red, green, yellow. Three pieces are on the row, matching the three items on the shop's stock slip. Tom says the match is for this moment, not a promise about what will remain after a customer chooses. Moss leaves the slip untouched and puts a separate count note beside the row."
 "Three actual fruits match the count on the slip for this check." :after #("visit-shelf") :pattern "check the three fruits with ?thing" :reveal #(#(card shelf.id)))
 (Beat "see-front" "see-front" tom.id
 "Tom looks from the customer side at the front of the red fruit. That side looks clear, but the fruit is round and the back is not in view. Rin stands beside him and confirms that she cannot see the whole surface from there. Moss asks her not to call the fruit unmarked just because the front looks clear. The other two pieces remain on the row."
 "The front of the red fruit is visible; its other side is still hidden." :after #("count-fruit") :pattern "check the front view with ?thing")
 (Beat "turn-fruit" "turn-fruit" moss.id
 "Moss turns the actual red fruit on the row, keeping it at the shelf. Rin sees a small surface mark on its other side. ‘I would have missed that if I only looked from here,’ she says. Tom asks whether a customer can see it before choosing. Moss says yes: the group can leave that side showing and let each customer decide. No one has taken or cut the fruit."
 "The red fruit has a visible surface mark on its other side." :after #("see-front") :pattern "turn the red fruit with ?thing" :reveal #(#(mark red)))
 (Beat "check-shelf" "check-shelf" rin.id
 "Rin checks the marked side while the red fruit stays on the shelf row. Moss turns the fruit so the mark faces the customer side, and Tom stands at the same front place again. He can see the mark without lifting the fruit; green and yellow remain beside it. Moss says this is a view test, not a claim about the fruit inside or how every customer will judge it."
 "On the shelf, the marked side can face the customer view." :after #("turn-fruit") :pattern "check the shelf view with ?thing" :reveal #(#(red front) #(test-note shelf.id)))
 (Beat "check-tray" "check-tray" moss.id
 "Moss moves the same three fruits into the shallow tray and turns the red fruit so its marked side faces upward. Rin looks from above and can see the mark without moving the fruit. The other two remain separate in the tray, and the shop's stock slip still stays at the shelf. Moss asks Tom to check that the tray does not block the customer route."
 "In the shallow tray, the marked side faces up and all three pieces remain visible." :after #("check-shelf") :pattern "check the tray view with ?thing" :reveal #(#(red tray) #(green tray) #(yellow tray)))
 (Beat "check-path" "check-path" tom.id
 "Tom walks past the tray and confirms that a customer can reach the shelf without stepping around it. Rin points to the red fruit mark from the customer side. The tray supports the three actual pieces at a lower angle; the shelf row lets them stay at the front. Both tests leave the mark visible, but the group has not yet chosen which view to keep."
 "The tray leaves the customer route clear and the mark visible." :after #("check-tray") :pattern "check the customer path with ?thing")
 (Beat "compare" "compare" rin.id
 "Rin compares the two actual views. On the shelf row, the red fruit can face forward beside the other pieces. In the tray, its marked side can face upward while all three stay together. Tom says neither view should hide the mark behind a card. Moss agrees to keep the shop count slip at the shelf and use a separate note to describe the chosen arrangement."
 "Both tested views can show the mark without changing the shop slip." :after #("check-path") :pattern "compare the fruit views with ?thing")
 (Beat "discuss" "discuss" moss.id
 "Moss asks whether Rin and Tom can see and reach the display in either position. They say yes, though the views are different. Moss can return all three pieces to the shelf row with the mark facing forward, or keep all three in the shallow tray with the mark facing upward. A customer remains free to look more closely and choose; the group is arranging a view, not choosing for anyone."
 "Moss can choose a checked shelf view or a checked tray view." :after #("compare") :pattern "discuss the fruit display with ?thing")
 (Beat "choose-shelf" "choose-shelf" moss.id
 "Moss chooses the shelf row and moves the actual red, green and yellow fruits back from the tray. The marked side of the red fruit faces the customer place. Rin puts a separate FRONT VIEW note beside the row, away from the mark. Tom will check the actual view once more before the group finishes; the tray is empty."
 "The fruit is back at the shelf, with the final customer check still to do." :after #("discuss") :group "choice" :pattern "choose the shelf view with ?thing" :reveal #(#(red front) #(green row) #(yellow row) #(shelf-note shelf.id)))
 (Beat "finish-shelf" "finish-shelf" tom.id
 "Tom stands at the customer place and points to the mark on the red fruit without moving it. Moss confirms that green and yellow remain beside it and the three-piece count still matches the shop slip. Rin leaves the separate FRONT VIEW note beside the row. The marked side stays visible; no customer has chosen or bought a piece."
 "The shelf display shows the red mark with all three fruits present." :after #("choose-shelf") :group "ending" :pattern "finish the shelf view with ?thing")
 (Beat "choose-tray" "choose-tray" moss.id
 "Moss chooses the shallow tray. The three actual fruits stay inside it with the marked side of the red fruit facing upward. Rin puts a separate UPWARD VIEW note beside the tray rather than covering any fruit. Tom will check from the customer side once more before the group finishes; the shop's stock slip remains at its shelf."
 "The fruit remains in the tray, with the final customer check still to do." :after #("discuss") :group "choice" :pattern "choose the tray view with ?thing" :reveal #(#(tray-note shelf.id)))
 (Beat "finish-tray" "finish-tray" tom.id
 "Tom looks into the tray from the customer place and points to the mark on the red fruit without moving it. Moss confirms that green and yellow remain in the same tray and the three-piece count still matches the shop slip. Rin leaves the UPWARD VIEW note beside the tray. The marked side stays visible; no customer has chosen or bought a piece."
 "The tray display shows the red mark with all three fruits present." :after #("choose-tray") :group "ending" :pattern "finish the tray view with ?thing")
 (Beat "ask-mark" "ask-mark" rin.id
 "Rin describes what she saw when Moss turned the red fruit: a small surface mark on the side that had faced away. She does not say what the fruit looks like inside or whether someone should buy it. Her concern is that a customer should have a fair view before deciding. Moss agrees that showing the mark does not make the decision for them."
 "The observed mark is on the red fruit surface." :after #("turn-fruit") :pattern "ask ?thing about the mark")
 (Beat "ask-count" "ask-count" moss.id
 "Moss points to the grocer's stock slip, which records three items and stays at the Fruit Shelf. Rin counted the actual red, green and yellow pieces during this visit. The slip does not record the surface mark or make a promise about stock after a customer takes fruit. Moss keeps the shop slip separate from the display note."
 "The stock slip and the actual count both concern three pieces at this check." :after #("count-fruit") :pattern "ask ?thing about the count")
 (Beat "ask-views" "ask-views" tom.id
 "Tom recalls trying the shelf view from the front and the tray view from above. In each short test he could see the mark without moving the red fruit. He says the group should keep the chosen note beside the display, not on the fruit. Rin agrees to check the actual final position rather than trust a drawing of it."
 "The two tested views show the same surface mark from different positions." :after #("compare") :pattern "ask ?thing about the tested views")
 ) :rooms [road.id shop.id shelf.id] :cast {moss.id road.id rin.id road.id tom.id road.id} :props {slip.id shelf.id row None red None green None yellow None tray None front None side None mark None card None shelf-note None tray-note None test-note None}
 :local {row (Entity "feature" "fruit shelf row" #("shelf row") "A clean row for the three fruits at the public Fruit Shelf.") red (Entity "feature" "red fruit" #("red fruit") "The red fruit in the checked group of three.") green (Entity "feature" "green fruit" #("green fruit") "The green fruit in the checked group of three.") yellow (Entity "feature" "yellow fruit" #("yellow fruit") "The yellow fruit in the checked group of three.") tray (Entity "feature" "shallow fruit tray" #("fruit tray") "A clean shallow tray for viewing the fruit from above.") front (Entity "feature" "front fruit place" #("front place") "The shelf place where the red fruit can show its marked side to customers.") side (Entity "feature" "customer fruit place" #("customer place") "A place from which a customer can inspect the display.") mark (Entity "item" "red fruit surface mark" #("surface mark") "A small surface mark on the other side of the red fruit.") card (Entity "item" "fruit count note" #("count note") "Three actual pieces were checked against the shop slip.") shelf-note (Entity "item" "front view note" #("front note") "FRONT VIEW: the marked side of the red fruit faces the customer place.") tray-note (Entity "item" "upward view note" #("upward note") "UPWARD VIEW: the marked side of the red fruit faces up in the tray.") test-note (Entity "item" "shelf view test note" #("test note") "The mark could be seen from the front during the shelf test.")}
 :fixtures [slip.id row red green yellow tray front side mark card shelf-note tray-note test-note] :open-holders {row "on" front "on" tray "in" red "on"} :aliases {moss.id #("moss") rin.id #("rin") tom.id #("tom") slip.id #("stock slip")} :answers {"count" count-answer "mark" mark-answer "plan" plan-answer "where is red" (fn [w] (at-item w red)) "where is green" (fn [w] (at-item w green)) "where is yellow" (fn [w] (at-item w yellow))} :village v))
(setv entry-room road.id anchor-facts #("red-sill-grocer-fruit-shelf" "red-sill-grocer-fruit-shelf-stock-slip" "red-sill-grocer" "acorn-row" "moss-dan" "rin-dan" "tom-soto"))
(setv common #("ask moss about the fruit" "ask rin about the view" "ask moss about the stock slip" "visit the fruit shelf with moss" "go to red sill grocer" "go to fruit shelf" "check the three fruits with rin" "check the front view with tom" "turn the red fruit with moss" "check the shelf view with rin" "check the tray view with moss" "check the customer path with tom" "compare the fruit views with rin" "discuss the fruit display with moss"))
(setv walkthroughs {"finish-shelf" (+ common #("choose the shelf view with moss" "finish the shelf view with tom")) "finish-tray" (+ common #("choose the tray view with moss" "finish the tray view with tom"))})
(setv optional-walkthroughs {"finish-shelf" (+ common #("ask rin about the mark" "ask moss about the count" "ask tom about the tested views" "choose the shelf view with moss" "finish the shelf view with tom"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
