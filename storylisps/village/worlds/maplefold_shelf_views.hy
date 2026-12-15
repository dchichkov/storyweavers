"Erin and Tao compare two ways to show cards from a shelf."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) shelf (v.fact "little-acorn-gallery-stacking-shelf") slip (v.fact "little-acorn-gallery-stacking-shelf-stock-slip") gallery (v.one shelf.id "building") road (v.one gallery.id "street") erin (v.fact "erin-muir") tao (v.fact "tao-park") sami (v.fact "sami-park") table "shelf-view-table" lower "shelf-view-lower" upper "shelf-view-upper" left "shelf-view-left" right "shelf-view-right" a "shelf-tree-card" b "shelf-bird-card" c "shelf-third-card" d "shelf-fourth-card" e "shelf-fifth-card" card "shelf-view-note" strip "shelf-count-strip")
(assert (= (get shelf.fields "access") "public"))
(assert (= (get gallery.fields "access") "public"))
(assert (= (slip.one "owner") gallery.id))
(assert (= (slip.one "kept-at") shelf.id))
(assert (= (get slip.fields "count") 5))
(assert (slip.allowed? "shift" erin.id))
(assert (gallery.allowed? "manage" erin.id))
(assert (in tao.id (sami.targets "child")))
(setv entry-room road.id anchor-facts #("little-acorn-gallery-stacking-shelf" "little-acorn-gallery-stacking-shelf-stock-slip" "little-acorn-gallery" "red-sill" "erin-muir" "tao-park" "sami-park"))
(defn test-answer [w] (cond (in "looked" w.story) "From the front, Tao saw the bird card on top; the tree card below was covered." (in "stacked" w.story) "The tree card is below the bird card in the test stack; Tao has not yet checked the front view." (in "counted" w.story) "Erin and Sami counted five cards at the shelf, matching the room's five-count slip." True "The group has not yet counted the shelf cards."))
(defn plan-answer [w] (cond (in "side-choice" w.story) "Erin chose to show the tree and bird cards in separate table places." (in "swap-choice" w.story) "Erin chose one stack and swapped the tree card to the top; the bird card is below." True "Erin has not yet chosen how to show the two cards."))
(defn front-answer [w]
 (setv tree (.get w.positions a) bird (.get w.positions b))
 (cond
  (= tree upper) "The tree picture is visible from the front. The bird card is covered below it."
  (= bird upper) "The bird picture is visible from the front. The tree card is covered below it."
  (= #(tree bird) #(left right)) "The tree and bird pictures are both visible from the front."
  True "Neither card is on the viewing table yet."))
(setv story-type (connected-story "What the Top Card Hides" road.id
 "At the public Little Acorn Gallery, Erin checks five cards at the Stacking Shelf. Tao wants to see both a tree card and a bird card. Erin stacks the two for a test and Tao finds that the top card covers the one below. They can show both in separate places or keep one stack and swap which card is on top. The other three cards remain on the shelf."
 "Count the shelf cards, inspect a two-card stack, and choose how to show the two pictures."
 {"side-end" #("two-cards-visible" "Both chosen cards are in separate places.") "swap-end" #("tree-card-on-top" "One stack shows the tree card on top.")}
 #((Beat "heard" "ask-cards" erin.id
 "On Red Sill, Tao asks Erin whether he can see a tree card and a bird card from the Gallery shelf. Erin says the public Stacking Shelf has a stock slip showing five items. She invites Tao and Sami inside to count the actual cards and check how a stack looks before arranging a display."
 "Erin invited the group to check the shelf cards." :reveal #(#(erin.id gallery.id) #(tao.id gallery.id) #(sami.id gallery.id) #(shelf.id gallery.id) #(table gallery.id) #(lower table) #(upper lower) #(left table) #(right table) #(a shelf.id) #(b shelf.id) #(c shelf.id) #(d shelf.id) #(e shelf.id)) :pattern "ask ?thing about the shelf cards")
 (Beat "counted" "count-cards" erin.id
 "Erin and Sami count the five separate cards at the shelf: tree, bird, and three others. The count matches the room's stock slip, which stays at the shelf. Sami writes a separate count strip for this check. Tao asks to see the tree and bird, not to take all five away."
 "Erin and Sami counted five cards at the shelf." :after #("heard") :reveal #(#(strip table)) :pattern "count the shelf cards with ?thing")
 (Beat "stacked" "stack-cards" erin.id
 "With Erin's agreement, Tao puts the tree card at the lower place on the table and the bird card above it at the upper place. The three other cards stay at the shelf. Sami can inspect the two positions before checking the view from the front. The stack has been placed but not yet checked."
 "Tao placed the tree card below the bird card." :after #("counted") :reveal #(#(a lower) #(b upper)) :pattern "stack the two cards with ?thing")
 (Beat "looked" "check-view" tao.id
 "Tao looks from the front of the stack. The bird card is on top and covers the tree card below. Sami checks from the same place and sees the bird. Erin says the tree is still present in the lower place, even though this view does not show it."
 "Tao checked that the bird card covers the tree card." :after #("stacked") :pattern "check the front view with ?thing")
 (Beat "ask-plans" "ask-plans" sami.id
 "Sami says Erin could put the tree and bird in separate table places so both can be seen at once. Or she could keep one stack and swap them, showing the tree on top while the bird remains below. Tao says either plan can work; Erin will ask before shifting the Gallery's cards."
 "Sami compared separate views and a swapped stack." :after #("looked") :pattern "ask ?thing about the display plans")
 (Beat "side-choice" "choose-sides" erin.id
 "Erin chooses separate places. With her permission Tao puts the tree card at the left and the bird card at the right of the table. The two stack places are empty. The other three cards and the room's five-count slip remain on the shelf."
 "The tree and bird cards are in separate table places." :after #("ask-plans") :group "plan" :reveal #(#(a left) #(b right)) :pattern "show the cards separately with ?thing")
 (Beat "side-check" "check-sides" tao.id
 "Tao looks from the front and sees the tree on one side and the bird on the other without moving either card. Sami checks too. Erin says both pictures are visible from this checked position; she does not claim every person in the room has the same view."
 "Tao saw both cards at the checked position." :after #("side-choice") :pattern "check the separate cards with ?thing")
 (Beat "side-end" "finish-sides" sami.id
 "Sami writes that the tree and bird are shown separately after the top card covered the tree. The two cards stay at the table and the other three stay at the shelf. Erin leaves the room's stock slip in place; the five items have been arranged, not given away."
 "The two chosen cards remain visible separately." :after #("side-check") :reveal #(#(card table)) :pattern "finish the separate display with ?thing")
 (Beat "swap-choice" "choose-swap" erin.id
 "Erin chooses one stack and asks Tao to swap the two cards. With Erin's permission, Tao puts the bird in the lower place and the tree at the upper place. The three other cards remain on the shelf. The choice makes the tree visible from the front while the bird is underneath."
 "Tao swapped the tree card to the top of the stack." :after #("ask-plans") :group "plan" :reveal #(#(a upper) #(b lower)) :pattern "swap the stacked cards with ?thing")
 (Beat "swap-check" "check-swap" tao.id
 "Tao looks from the front again and sees the tree card on top. The bird card is still below, covered from this position. Sami says they can ask Erin to swap the cards another time; the hidden picture has not disappeared or been taken away."
 "Tao saw the tree after the swap and knew where the bird remained." :after #("swap-choice") :pattern "check the swapped stack with ?thing")
 (Beat "swap-end" "finish-swap" sami.id
 "Sami writes that the tree is on top and the bird below, after Tao tested the view and swapped them with Erin's agreement. The two cards stay stacked on the table and the other three stay on the shelf. Showing one picture uses one place, but the bird is not visible from the front."
 "The tree remains on top of the single stack." :after #("swap-check") :reveal #(#(card table)) :pattern "finish the stacked display with ?thing")
 (Beat "detail-shelf" "detail-shelf" erin.id "Erin tends the public Little Acorn Gallery and its Stacking Shelf. The room's stock slip is kept at the shelf and records five items. Erin and Sami counted five separate cards during this scene. The tree and bird are being arranged with Erin's agreement; the other three remain at the shelf." "Erin described the shelf." :after #("ask-plans") :pattern "ask ?thing about the stacking shelf")
 (Beat "detail-slip" "detail-slip" erin.id "The Stacking Shelf stock slip belongs to the Gallery and records five items. Erin may shift or lend it but has not offered it to the visitor. It stays at the shelf while the group uses a separate count strip at the table. Moving two cards for a display does not give them away." "Erin explained the stock slip." :after #("ask-plans") :pattern "ask ?thing about the stock slip")
 (Beat "detail-count" "detail-count" sami.id "Sami says he counted five separate cards with Erin before Tao made the test stack. Three are left at the shelf while the tree and bird are on the table. The five-count slip stayed at the shelf. The count describes this scene, not every possible later arrangement at the Gallery." "Sami described the count." :after #("ask-plans") :pattern "ask ?thing about the count")
 (Beat "detail-tree" "detail-tree" tao.id "Tao asked to see the tree card. In the first test Erin agreed that he could set it below the bird card; from the front the bird covered it. Tao knows the tree did not disappear. He can choose with Erin whether to show it beside the bird or swap it to the top." "Tao described the tree card." :after #("ask-plans") :pattern "ask ?thing about the tree card")
 (Beat "detail-bird" "detail-bird" tao.id "Tao also asked to see the bird card. It was on top in the first stack and could be seen from the checked front place. If the group swaps the cards, the bird will be below; if they separate them, both can be seen at once. Erin remains responsible for the Gallery cards." "Tao described the bird card." :after #("ask-plans") :pattern "ask ?thing about the bird card")
 (Beat "detail-stack" "detail-stack" sami.id "Sami describes the first stack: tree below, bird above. Tao looked from the front and saw the top card cover the lower one. Sami says a covered card is still present. A different viewing place might give another view, so the group names the front place they actually checked." "Sami described the stacked test." :after #("ask-plans") :pattern "ask ?thing about the first stack")
 (Beat "detail-sides" "detail-sides" tao.id "Tao shows the left and right table places for a possible separate display. The two cards can occupy one place each so he can look at both from the front. That uses more table space than one stack. He will still ask Erin before moving the Gallery's cards." "Tao described separate places." :after #("ask-plans") :pattern "ask ?thing about separate places")
 (Beat "detail-swap" "detail-swap" erin.id "Erin says she can ask Tao to swap the two cards in the test stack. Putting the tree above the bird would show the tree from the front but cover the bird. The cards remain in one stack and can be swapped again later with permission; both remain here." "Erin described the swap." :after #("ask-plans") :pattern "ask ?thing about swapping")
 (Beat "detail-table" "detail-table" sami.id "Sami points to the table where the two selected cards can be tested. The other three cards stay at the shelf. The table has room for one stack or two separate places, while the group leaves the Gallery path clear. The count strip and later note are separate from the picture cards." "Sami described the table." :after #("ask-plans") :pattern "ask ?thing about the table")
 (Beat "detail-visitor" "detail-visitor" erin.id "Erin says the Gallery is public, but the cards belong to the room. She agreed to this test and will say which cards Tao may move. A visitor can ask before touching. Finding a card on a public shelf does not mean it can be taken away or changed without permission." "Erin described the Gallery permission." :after #("ask-plans") :pattern "ask ?thing about visiting")
 (Beat "detail-note" "detail-note" sami.id "Sami can write a note after the group chooses. It can say both cards are separately visible, or name which card is on top and which below. The note should not say a card has gone missing merely because the stack covers it. The other three remain at the shelf." "Sami described the display note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" erin.id "Erin compares the plans. Two places let Tao see the tree and bird from the front at the same time, but use more table space. A swapped stack uses one place and shows the tree while the bird is covered below. Both keep all five Gallery cards accounted for." "Erin compared the display plans." :after #("ask-plans") :pattern "ask ?thing what the display plans change")
 ) :rooms [road.id gallery.id] :cast {erin.id road.id tao.id road.id sami.id road.id}
 :props {shelf.id gallery.id slip.id shelf.id table None lower None upper None left None right None a None b None c None d None e None card None strip None}
 :local {shelf.id (Entity "feature" "the Stacking Shelf" #("stacking shelf" "shelf") "The public Gallery shelf where the five cards were counted.") table (Entity "feature" "the card viewing table" #("viewing table" "table") "A table for the two selected cards.") lower (Entity "feature" "the lower stack place" #("lower place") "The lower place in the two-card stack.") upper (Entity "feature" "the upper stack place" #("upper place") "The upper place above the lower card.") left (Entity "feature" "the left display place" #("left place") "One table place for a separate card.") right (Entity "feature" "the right display place" #("right place") "The other table place for a separate card.") a (Entity "item" "the tree picture card" #("tree card") "A Gallery card showing a tree.") b (Entity "item" "the bird picture card" #("bird card") "A Gallery card showing a bird.") c (Entity "item" "the third shelf card" #("third card") "One of the three other cards.") d (Entity "item" "the fourth shelf card" #("fourth card") "One of the three other cards.") e (Entity "item" "the fifth shelf card" #("fifth card") "One of the three other cards.") card (Entity "item" "the display note" #("display note" "note") "Sami's note of the chosen arrangement.") strip (Entity "item" "the five-card count strip" #("count strip" "strip") "A separate strip recording the five-card count.")}
 :fixtures [shelf.id slip.id table lower upper left right a b c d e card strip] :open-holders {shelf.id "on" table "on" lower "on" upper "on" left "on" right "on"} :aliases {erin.id #("erin") tao.id #("tao") sami.id #("sami")}
 :answers {"what did tao see in the first stack" test-answer "what can you see from the front" front-answer "how did erin arrange the two cards" plan-answer "where is the tree card" (fn [w] (at-item w a)) "where is the bird card" (fn [w] (at-item w b)) "where is the stock slip" (fn [w] (at-item w slip.id))} :village v))
(defclass ShelfViews [story-type]
 (defn description [self item]
  (cond
   (and (in item #(a b)) (= (.get self.positions item) lower))
    "You can see the edge of the lower card. The top card covers its picture from here."
   (and (= item card) (in "side-end" self.story)) "The tree and bird are in separate places after the stack covered the tree."
   (and (= item card) (in "swap-end" self.story)) "The tree is on top; the bird is below."
   True (.description (super) item))))
(setv story-type ShelfViews)
(setv walkthroughs {"side-end" #("ask erin about the shelf cards" "go to little acorn gallery" "count the shelf cards with erin" "stack the two cards with erin" "check the front view with tao" "ask sami about the display plans" "show the cards separately with erin" "check the separate cards with tao" "finish the separate display with sami") "swap-end" #("ask erin about the shelf cards" "go to little acorn gallery" "count the shelf cards with erin" "stack the two cards with erin" "check the front view with tao" "ask sami about the display plans" "swap the stacked cards with erin" "check the swapped stack with tao" "finish the stacked display with sami")})
(setv optional-walkthroughs {"swap-end" #("ask erin about the shelf cards" "go to little acorn gallery" "count the shelf cards with erin" "stack the two cards with erin" "check the front view with tao" "ask sami about the display plans" "ask erin about the stacking shelf" "ask erin about the stock slip" "ask sami about the count" "ask tao about the tree card" "ask tao about the bird card" "ask sami about the first stack" "ask tao about separate places" "ask erin about swapping" "ask sami about the table" "ask erin about visiting" "ask sami about the note" "ask erin what the display plans change" "swap the stacked cards with erin" "check the swapped stack with tao" "finish the stacked display with sami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
