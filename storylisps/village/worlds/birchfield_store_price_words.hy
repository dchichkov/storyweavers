"Two cards are left after the stock at Littlefield Store changes."

(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])

(setv village (Village)
      shop (village.fact "littlefield-store")
      street (village.one shop.id "street")
      rack (village.fact "littlefield-store-empty-rack")
      counter (village.fact "littlefield-store-side-counter")
      noel (village.fact "noel-kim")
      anwar (village.fact "anwar-hess")
      edna (village.fact "edna-marsh")
      holder (village.fact "littlefield-store-kit-price-holder")
      token (village.fact "littlefield-store-side-counter-claim-token")
      peg (village.fact "littlefield-store-empty-rack-rack-peg")
      notebook (village.fact "anwar-hess-notebook")
      old "littlefield-flat-bag-card"
      current "littlefield-folded-bag-card"
      cover "littlefield-price-cover"
      bag "littlefield-folded-bag"
      stand "littlefield-price-wait-stand"
      pending "littlefield-price-check-note")

(assert (= "public" (get shop.fields "access") (get rack.fields "access") (get counter.fields "access")))
(assert (shop.allowed? "manage" noel.id))
(assert (in anwar.id (shop.targets "workers")))
(assert (= shop.id (holder.one "owner") (holder.one "kept-at")))
(assert (= "hook" (get holder.fields "slot")))
(assert (holder.allowed? "shift" noel.id))
(assert (not (holder.allowed? "shift" anwar.id)))
(assert (= counter.id (get (village.initial-placement token.id) 0)))
(assert (= rack.id (get (village.initial-placement peg.id) 0)))
(assert (= anwar.id (notebook.one "owner")))
(assert (not (notebook.allowed? "take" edna.id)))

(defn price [world]
  (cond
    (= (.get world.positions current) holder.id) "The holder shows three for a folded bag. Anwar's record confirmed that this card belongs to the bags now on the rack."
    (in "match-record" world.story) "Anwar's record says three for a folded bag. Noel has yet to put up the checked card."
    (= (.get world.positions cover) holder.id) "The holder is covered while the shop checks the price. Edna has not been asked to pay either number."
    True "No price has been confirmed for the folded bags. The two visible cards are not enough to tell."))

(defn last-card [world]
  (cond
    (in "file-old" world.story) "Noel has the card for the old flat bags. It is out of the public holder."
    (in "hold-cards" world.story) "Noel has both cards for a later check. The holder has the waiting sign."
    (= (.get world.positions old) holder.id) "The card for the flat bags is still in the holder."
    True "The group has not looked at the old card yet."))

(defn reason [world]
  (cond
    (in "match-record" world.story) "The name and triangle on the folded bag matched the same line in Anwar's notebook. That line gives three, and the flat bags have their own earlier line."
    (in "seen-fold" world.story) "The rack has folded bags marked with a triangle. That identifies the stock. The shop still needs to check the price."
    (in "check-cards" world.story) "One card says one, the other says three. The fronts do not say which stock either card names."
    True "The group has heard Edna's question and has yet to check what is on the rack."))

(defn plan [world]
  (cond
    (= (.get world.positions pending) stand) "Edna can ask Anwar at the Side Counter, or leave and come back after the price check. The note names who will check."
    (= (.get world.positions pending) anwar.id) "Anwar has the written question and will check the record. The group has yet to agree where Edna can wait."
    (in "post-card" world.story) "Edna can read the checked card from the shop floor."
    True "No waiting plan has been agreed."))

(setv story-type
  (connected-story "The Slip in the Price Holder" street.id
    "Edna stops at Littlefield Store for a folded paper bag. From the door she can see a card showing one in the price holder and another showing three on the work shelf. Anwar has just changed the stock at the Empty Rack. ‘I can read both numbers,’ she tells Noel, ‘and neither one says what I am looking at.’ Help the shop decide what to show while Edna is here."
    "Settle what Littlefield Store can tell Edna about the folded paper bags."
    {"open-display" #("the-checked-card" "The holder shows the checked price for folded bags and Noel keeps the old card.")
     "leave-wait" #("the-holder-can-wait" "The price holder tells visitors to ask at the Side Counter while Anwar checks the two cards.")}
    #((Beat "heard-edna" "hear-ednas-question" edna.id
        "‘I came for the sort with the fold along the bottom,’ Edna says. She holds her hands apart as if she were opening one. ‘I can see one on a card as I come in. Three is on the shelf. If the shop has changed the bags, I would like to know before I decide.’ Noel asks if she has touched either notice. She smiles. ‘I have only got this far.’ She waits on Birch Walk for the two workers."
        "Edna wants to know what the store is offering before she decides."
        :pattern "ask ?thing about the two numbers")
      (Beat "ask-worker" "hear-about-the-change" anwar.id
        "Anwar says he put the last of the flat bags away when he brought out the folded bags. He wrote down what Noel agreed for the new stock. Someone then asked him a question at the Side Counter and he left the loose card on the work shelf. ‘I meant to finish the change before anyone came in,’ he says. Edna asks him where she can find out now. He calls Noel out to the door."
        "Anwar says the stock changed and the new price was written down."
        :after #("heard-edna") :pattern "ask ?thing about the stock")
      (Beat "open-shop" "agree-to-look-inside" noel.id
        (+ "Noel brings the group into the public shop at " (get shop.fields "address")
           ". He points to the holder on its hook and the work shelf across from it. ‘This is my part,’ he says, ‘and you may look without moving the holder.’ Anwar sets his notebook down closed, ready to open it if asked. Edna can read from the floor without going behind the Side Counter. The old card is still clipped in place. The new load of bags is at the Empty Rack.")
        "Noel opens the shop for a check and keeps control of the price holder."
        :after #("ask-worker")
        :reveal #(#(noel.id shop.id) #(anwar.id shop.id) #(edna.id shop.id)
                  #(old holder.id) #(current shop.id) #(bag rack.id) #(notebook.id anwar.id))
        :pattern "look inside with ?thing")
      (Beat "check-cards" "read-the-two-fronts" edna.id
        "Edna reads the two card fronts to you. The card in the holder has a large one with a small square below it. The loose card has a three and a small triangle. There is room for a name across each face, but the names have not yet been written there. Anwar can tell the cards apart from his side of the shop. Edna says she could not tell which to trust from the open door. Noel asks her to leave both where they are while the group decides how much they can check today."
        "The two fronts have numbers and different shapes, with no bag names."
        :after #("open-shop") :pattern "read the card fronts with ?thing")
      (Beat "tell-places" "point-out-the-two-places" noel.id
        "Noel takes two steps sideways so Edna can see the Empty Rack and the Side Counter at once. The rack holds what the shop has put out. At the counter a visitor can ask a worker. ‘A notice can save a walk,’ he says. ‘A question is better than a bad notice.’ Edna says she has time to look at a bag or to leave a question, but she would like to know which plan they have chosen."
        "The rack can show the stock, while the Side Counter can take a question."
        :after #("check-cards") :pattern "ask ?thing where to check")
      (Beat "walk-rack" "go-to-the-folded-bags" edna.id
        "Edna chooses to see the bags. She asks Anwar to come to the Empty Rack with her. Noel stays by the open door so that someone can answer another visitor. At the rack Edna points to the first bag and asks Anwar if she can open it far enough to see its bottom. He holds it against the shelf and turns the fold toward her."
        "Edna and Anwar go to the Empty Rack to check the folded bag."
        :after #("check-cards") :group "plan"
        :reveal #(#(edna.id rack.id) #(anwar.id rack.id))
        :pattern "choose to check the rack with ?thing")
      (Beat "seen-fold" "check-the-fold-and-triangle" edna.id
        "Edna lifts the near edge while Anwar holds the far side. The bottom opens into a small flat square; a triangle is marked on the fold. Above it the rest of the stack shows the same fold. Edna lets go, then tells Anwar what she saw so he can hear it before he opens the book. ‘That is a triangle on this bag,’ she says. ‘I still need you to tell me why that would mean three.’"
        "Edna finds the fold and triangle on the bag without using them as a price."
        :after #("walk-rack") :pattern "check the folded bag with ?thing")
      (Beat "match-record" "match-the-bag-and-record" anwar.id
        "Anwar opens his own notebook. On the last line before today's date he finds a square, the words ‘flat bag,’ and one. On the next line are a triangle, ‘folded bag,’ and three. He holds the page beside the rack so Edna can compare the mark with the bag in front of her. Edna reads back the second line, then points out that the old line still belongs to the earlier stock. Together they can tell Noel why the card showing three fits this rack."
        "The record matches the triangle and folded bag to three, and the old flat bag to one."
        :after #("seen-fold") :pattern "match the bag to the record with ?thing")
      (Beat "return-record" "bring-the-check-back" anwar.id
        "Anwar closes his notebook around a loose strip so he can find both lines again. Edna carries the bag she opened back to the shop floor with his leave. ‘The bag helped me ask the second question,’ she tells Noel. Anwar opens the book at the strip and reads the dated line. Noel says he will keep the old card out of the holder and write the name of the stock on the new one."
        "Edna and Anwar bring the bag and the checked record to Noel."
        :after #("match-record")
        :reveal #(#(edna.id shop.id) #(anwar.id shop.id) #(bag edna.id))
        :pattern "bring the bag check back with ?thing")
      (Beat "file-old" "put-the-old-card-by" noel.id
        "Noel unclips the card with the square. He puts it in his hand with the back facing up, so a second visitor cannot read one as the current price. Anwar checks aloud that the square line is the earlier one. Noel marks the card for the flat bags and keeps it with his earlier notes. The hook and holder stay in their original place."
        "Noel removes the flat-bag card and keeps it for the older stock."
        :after #("return-record")
        :reveal #(#(old noel.id))
        :pattern "put away the old price with ?thing")
      (Beat "post-card" "put-up-the-checked-price" noel.id
        "Noel writes ‘folded bag’ beside the triangle on the card with three. He fits it into the holder so the clip covers the bare edge and leaves both words and number clear. Edna opens her bag once more and lets the fold stand beside the words. A reader can now match the card to the stock even when none of the three people is there to tell the story."
        "Noel displays the checked three and the folded bag name together."
        :after #("file-old")
        :reveal #(#(current holder.id))
        :pattern "post the folded bag price with ?thing")
      (Beat "open-display" "read-the-checked-display" edna.id
        "Edna returns to the clear floor by the door and reads the name and price without asking Anwar to stand beside the notice. She takes another look at the triangle on her bag. ‘Now I know which one you mean,’ she tells Noel. She gives the display bag back to Anwar to return to the rack. She will choose her own bag once she is ready. Noel keeps the old card and the checked one stays in the holder."
        "Edna can read the checked folded bag price without a worker explaining it."
        :after #("post-card")
        :reveal #(#(bag rack.id))
        :pattern "finish the checked display with ?thing")
      (Beat "hold-cards" "set-both-cards-aside" noel.id
        "You suggest taking both numbers out of view while the question is open. Edna says she would rather leave a clear question today than wait while the rack is checked. Noel removes the card from the holder and takes the loose one off the work shelf. He keeps the two together and clips up a plain cover marked ‘Ask at the Side Counter.’ The shop is open. The price on those bags is waiting for a check."
        "Noel puts both numbers aside and the holder asks visitors to check at the counter."
        :after #("check-cards") :group "plan"
        :reveal #(#(old noel.id) #(current noel.id) #(cover holder.id))
        :pattern "cover the price while it waits with ?thing")
      (Beat "write-question" "write-ednas-exact-question" anwar.id
        "Anwar asks what to write before he puts his notebook away for the moment. Edna gives him the words she would like left at the counter: ‘What do the folded bags cost today?’ He adds his name as the worker who will check. Noel asks whether he should add either old number to the note. Anwar says that anyone reading it before the check could take a number as the answer. Edna agrees to leave only the question and the name."
        "Anwar records the folded bag question with his name and without either number."
        :after #("hold-cards")
        :reveal #(#(pending anwar.id) #(anwar.id counter.id))
        :pattern "write the waiting question with ?thing")
      (Beat "set-wait" "put-a-note-at-the-counter" anwar.id
        "At the Side Counter, Anwar sets out a small paper stand clear of the store's claim token. The note rests on the stand where a visitor on the shop side can read it. The question is about stock, so the token stays put for people coming to claim things. Anwar reads the note again. He has left room below the question for an answer when he has checked the record and the rack."
        "The waiting question sits at the Side Counter away from the claim token."
        :after #("write-question")
        :reveal #(#(stand counter.id) #(pending stand))
        :pattern "set the question at the counter with ?thing")
      (Beat "leave-wait" "leave-the-question-open" edna.id
        "Edna reads the cover from the door. Noel points from there to the clear way to the Side Counter, and Anwar calls back that he has her question. Edna says there is no need to keep her place while he checks. She steps out to Birch Walk to finish her other stop. The two numbers remain with Noel and the waiting note remains where she can ask next time."
        "Edna leaves with a clear way to ask again and the two unconfirmed cards stay out of view."
        :after #("set-wait")
        :reveal #(#(edna.id street.id))
        :pattern "leave the price question with ?thing")
      (Beat "ask-triangle" "ask-about-the-shapes" anwar.id
        "Anwar says he started drawing the marks because two slips fell together on the work shelf last week. The mark was for him, to match a line in his book to a kind of bag. Edna says a square under a number could mean all sorts of things to someone new to the shop. Anwar looks back at the empty space on both cards. There is room to write the ordinary name there."
        "The shape helps Anwar find the same bag name in the record."
        :after #("check-cards") :pattern "ask ?thing about the shape marks")
      (Beat "ask-token" "check-the-counter-token" anwar.id
        "Anwar shows the claim token without moving it. It belongs to the store, stays at the Side Counter and helps with things people come to claim. He can write a price question on a separate paper. Edna says that is fair. Whoever comes for a claim should find the token where it already belongs."
        "The claim token stays in place while Anwar makes a separate waiting note."
        :after #("write-question") :pattern "ask ?thing about the claim token")
      (Beat "ask-peg" "check-the-rack-peg" anwar.id
        "Anwar points to the rack peg at the side. It stays with the rack and can hold a shop thing in use there. Edna can check the fold from the open floor without moving the peg or reaching to the high shelf. She asks Anwar to bring the open bag down to a place where both can see the mark."
        "The rack peg stays in place and Edna can see the folded bag from the floor."
        :after #("seen-fold") :pattern "ask ?thing about the rack peg"))
    :rooms [street.id shop.id rack.id counter.id]
    :cast {noel.id street.id anwar.id street.id edna.id street.id}
    :props {holder.id None token.id None peg.id None notebook.id anwar.id
            old None current None cover None bag None stand None pending None}
    :local {old (Entity "item" "the flat bag card" #("flat card" "old card") "The card has a square and the number one.")
            current (Entity "item" "the folded bag card" #("folded card" "loose card") "The card has a triangle and the number three.")
            cover (Entity "item" "the price cover" #("ask cover") "A card with no price that says to ask at the Side Counter.")
            bag (Entity "item" "a folded paper bag" #("folded bag") "A folded paper bag with a small triangle at the bottom.")
            stand (Entity "feature" "the question stand" #("stand") "A separate paper stand on the open side of the counter.")
            pending (Entity "item" "Anwar's waiting question" #("waiting question") "A note asking what folded bags cost today and naming Anwar as the worker who will check.")}
    :fixtures [holder.id token.id peg.id notebook.id old current cover bag stand pending]
    :open-holders {holder.id "in" stand "on"}
    :aliases {noel.id #("noel") anwar.id #("anwar") edna.id #("edna")}
    :answers {"what is the folded bag price" price
              "how did they tell which card fits" reason
              "where is the old price card" last-card
              "where should edna ask" plan
              "where is the waiting note" (fn [world] (at-item world pending))}
    :village village))

(defclass PriceHolderStory [story-type]
  (defn description [self item]
    (if (and (= item current) (in "post-card" self.story))
      "The card reads ‘folded bag’ beside the triangle and the number three."
      (.description (super) item))))

(setv story-type PriceHolderStory
      entry-room street.id
      anchor-facts #("littlefield-store-kit-price-holder" "littlefield-store" "littlefield-store-empty-rack"
                     "littlefield-store-side-counter" "littlefield-store-side-counter-claim-token"
                     "littlefield-store-empty-rack-rack-peg" "noel-kim" "anwar-hess" "anwar-hess-notebook" "edna-marsh")
      start #("ask edna about the two numbers" "ask anwar about the stock" "look inside with noel"
              "go to littlefield store" "read the card fronts with edna")
      check #("choose to check the rack with edna" "go to empty rack" "check the folded bag with edna")
      post #("match the bag to the record with anwar" "bring the bag check back with anwar"
             "go to littlefield store" "put away the old price with noel"
             "post the folded bag price with noel" "finish the checked display with edna")
      wait #("cover the price while it waits with noel" "write the waiting question with anwar"
             "go to side counter" "set the question at the counter with anwar"
             "go to littlefield store" "leave the price question with edna")
      walkthroughs {"open-display" (+ start check post)
                    "leave-wait" (+ start wait)}
      optional-walkthroughs {"open-display" (+ start #("ask noel where to check" "ask anwar about the shape marks")
                                              check #("ask anwar about the rack peg") post)
                             "leave-wait" (+ start (cut wait 3) #("ask anwar about the claim token") (cut wait 3 None))})

(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
