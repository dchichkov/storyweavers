"An interrupted answer outside the barber shop."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shelf (v.fact "northmere-barber-shop-clippers-shelf")
      lane (v.fact "northmere-lane")
      shop (v.fact "northmere-barber-shop")
      aled (v.fact "aled-pond")
      orla (v.fact "orla-finn")
      greenhouse (v.fact "northmere-greenhouse"))

(assert (and (= (get shelf.fields "use") "count")
             (= (get shelf.fields "setting") "inside")))
(assert (= (shelf.one "building") shop.id))
(assert (= (lane.attribute "access") "open"))
(assert (shop.allowed? "manage" aled.id))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get orla.fields "pronouns") "she")
             (= (get greenhouse.fields "access") "staff")))

(setv entry-room lane.id
      anchor-facts #("northmere-barber-shop-clippers-shelf"
                     "northmere-lane"
                     "northmere-barber-shop"
                     "aled-pond"
                     "orla-finn"
                     "northmere-greenhouse")
      card "clippers-call-card"
      patch "clippers-call-patch"
      stone "clippers-call-stone"
      sign "clippers-call-sign")

(defn card-place [w]
  (at-item w card))

(defn heard [w]
  (cond
    (in "missed-words" w.story)
    "Aled heard Orla say she would leave the card. Orla actually offered to carry it."
    (in "road-reply" w.story)
    "Aled says he heard that Orla would leave the card. The noise covered part of her reply."
    (in "asked-question" w.story)
    "Aled has asked Orla a question, but he has not heard her reply yet."
    True
    "Aled has not yet asked Orla his question."))

(defn offer [w]
  (if (in "road-reply" w.story)
    "Orla offered to carry the card until Aled comes back to the shop."
    "Orla has not yet given her answer across the lane."))

(defn plan [w]
  (cond
    (in "orla-ending" w.story)
    "Orla has the card and will bring it when Aled comes back to the shop."
    (in "aled-ending" w.story)
    "Aled has the card and will keep it for his next visit."
    (in "choose-errand" w.story)
    "Aled has agreed that Orla can carry the card. Choosing did not move it."
    (in "choose-return" w.story)
    "Aled has chosen to keep the card himself. Choosing did not move it."
    (in "weigh-choices" w.story)
    "Orla can carry the card, or the visitor can give it back to Aled. They have not chosen."
    True
    "No plan for the card has been chosen."))

(defn count-meaning [w]
  (if (in "make-sign" w.story)
    "The four on the card is Aled's earlier count, not a new count. Orla has also written that reminder on her little sign."
    "The four on the card is Aled's earlier count, not a new count of the shelf."))

(defn sign-place [w]
  (if (in "make-sign" w.story)
    (at-item w sign)
    "Orla has not made a sign."))

(setv story-type
  (connected-story
    "Aled's Four in the Road"
    lane.id
    "A card flies from Aled's hand and slides over the paving. He catches one corner under his boot just as a rattling cart comes along Northmere Lane. Across the lane, Orla raises a hand. Aled wants to ask her something about the card, but the cart is making a great deal of noise. The card lies face up beside his boot."
    "Find out what Orla said, then see the count card into the hands of the person chosen to keep it."
    {"orla-ending" #("orla-carries" "Orla has the count card. Aled knows what she offered.")
     "aled-ending" #("aled-keeps" "Aled has the count card. Orla knows he will keep it.")}
    #(
      (Beat "notice-scrape" "notice-scrape" orla.id
        "Orla points across the lane. ‘Your card nearly went under the cart!’ Aled lifts his other foot and stands still, keeping one corner of the card under his boot. The cart wheels clatter over the paving between them. Orla waits where he can see her, her hand still raised. The card has stopped moving, but Aled cannot pick it up without letting the corner go."
        "Orla noticed the card and Aled held its corner."
        :pattern "ask ?thing about the scrape")

      (Beat "asked-question" "asked-question" aled.id
        "Aled bends a little, then thinks better of reaching down while the wheels are so close. ‘Orla, can you carry my count card until I come back to the shop?’ His quiet voice almost disappears under the clatter. He raises a hand to show her the card at his feet. Orla leans forward to listen, then calls something back across the lane."
        "Aled asked Orla to carry the card until his return."
        :after #("notice-scrape")
        :pattern "ask ?thing what he needs")

      (Beat "road-reply" "road-reply" orla.id
        "‘I can carry it!’ Orla calls. A loose board on the cart gives a sharp clack over the middle of her words. Aled nods, but his face falls. ‘All right. You'll leave it, then,’ he says. Orla opens her mouth to answer again. The cart is still between them, and she cannot tell whether Aled can hear her this time."
        "Orla offered to carry the card; Aled heard a different answer."
        :after #("asked-question")
        :pattern "listen for ?thing across the lane")

      (Beat "missed-words" "missed-words" aled.id
        "You wait for the last wheel to pass and tell Aled what Orla actually said. He blinks. ‘Carry it? I heard leave it. I was going to keep it because I thought she couldn't help.’ Orla gives him a quick nod from the other side. Aled laughs at his mistake, then looks down at the corner under his boot. The card hasn't moved."
        "Aled learned that he got Orla's offer wrong."
        :after #("road-reply")
        :pattern "show ?thing the missed words")

      (Beat "weigh-choices" "weigh-choices" orla.id
        "Orla comes closer now that the cart has passed. ‘I can carry it to you when you come back to the shop,’ she says. ‘Or you can have it back now, Aled. I won't mind.’ Aled wants the little count to stay with someone who will remember what it means. He asks you to help get the card off the paving once they have decided."
        "Orla offered to carry the card or see it returned to Aled."
        :after #("missed-words")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-errand" "choose-errand" orla.id
        "You suggest letting Orla carry the card. ‘I'd be glad to,’ she says. ‘I'll bring it to you at the shop, not leave it on a doorstep.’ Aled agrees, and his quick smile returns. He keeps his boot on the corner for another moment. The choice has settled who should receive the card, but it is still on the paving beside him."
        "Aled and Orla chose for Orla to carry the card."
        :after #("weigh-choices") :group "card-choice"
        :pattern "choose the errand with ?thing")

      (Beat "lift-for-orla" "lift-for-orla" aled.id
        "Aled lifts his boot when your fingers are ready. You pick up the actual card by its dry edge and hold it clear of the paving. There is a small mark where his boot rested, but the four can still be read. Orla holds out her hand, then waits. Aled wants to be sure she heard when he will need it."
        "The visitor picked up the card for Orla."
        :after #("choose-errand") :reveal #(#(card "pack"))
        :pattern "lift the card for ?thing")

      (Beat "repeat-offer" "repeat-offer" aled.id
        "You tell Aled once more: Orla can carry the card until he comes back to the shop. He turns to her. ‘Until I come back, not until you pass the door?’ ‘That's right,’ she says. He gives her a small nod. You still hold the card; neither of them reaches for it while the last words are being settled."
        "Aled confirmed when Orla would bring the card."
        :after #("lift-for-orla") :carry #(card)
        :pattern "repeat the offer to ?thing")

      (Beat "orla-ending" "deliver-to-orla" orla.id
        "You pass the card into Orla's waiting hand. She reads the four, folds the card once without covering the number, and keeps it with her. ‘When you come back to the shop,’ she says. ‘That's what I said.’ Aled hears her this time and answers, ‘And that's what I heard.’ The patch where the card fell is clear."
        "The visitor handed the card to Orla."
        :after #("repeat-offer") :carry #(card)
        :reveal #(#(card orla.id))
        :pattern "hand the card to ?thing")

      (Beat "choose-return" "choose-return" aled.id
        "You suggest giving the card back to Aled instead. He considers Orla's offer, then pats his pocket. ‘I'll keep it today. Thank you for offering, Orla.’ She smiles and says that suits her. Aled keeps his boot on the corner for the moment. Nobody has picked the card up; the decision only says whose hand it should reach."
        "Aled chose to keep his own card."
        :after #("weigh-choices") :group "card-choice"
        :pattern "choose the return with ?thing")

      (Beat "lift-for-aled" "lift-for-aled" aled.id
        "You crouch beside Aled and tell him when you have hold of the dry edge. He lifts his boot, and you pick up the card before the breeze can turn it over. The little four is still readable, though one corner has a mark from his boot. Aled waits with an open hand while you tell Orla what he decided."
        "The visitor picked up the card for Aled."
        :after #("choose-return") :reveal #(#(card "pack"))
        :pattern "raise the card for ?thing")

      (Beat "tell-orla" "tell-orla" orla.id
        "You tell Orla that Aled heard her offer and has decided to keep the card himself. ‘Good,’ she says. ‘I didn't want him thinking I'd said no.’ Aled raises his hand in answer. Orla steps aside so you can reach him, and you keep hold of the card as you turn. He has not received it yet."
        "Orla learned that Aled understood and chose to keep the card."
        :after #("lift-for-aled") :carry #(card)
        :pattern "tell ?thing about the return")

      (Beat "aled-ending" "deliver-to-aled" aled.id
        "You place the card in Aled's open hand. He runs a thumb over the marked corner and folds the card for his pocket. ‘Four, earlier today,’ he says. Orla hears him and calls, ‘Earlier, not now!’ He laughs and holds up the folded card before putting it away. The patch where it fell is clear."
        "The visitor handed the card back to Aled."
        :after #("tell-orla") :carry #(card)
        :reveal #(#(card aled.id))
        :pattern "return the card to ?thing")

      (Beat "earlier-count" "earlier-count" aled.id
        "Aled tells you why the small number matters. Earlier, he counted four clippers at the shop and wrote the number on his own card. He wants it for his next visit, not as a claim about what is on the shelf now. ‘A number needs its time with it,’ he says. He taps his own forehead rather than reaching for the card."
        "Aled explained that four was an earlier count."
        :pattern "ask ?thing about the four")

      (Beat "high-shelf" "high-shelf" aled.id
        "‘The clippers shelf is inside,’ Aled says. ‘The high shelf is for the keeper, so I did the count myself.’ He manages the shop, though today he has come out onto the lane. He describes looking up at the shelf and counting carefully from one end to the other. ‘The card is only my note of that count,’ he adds."
        "Aled described his earlier count at the high shelf."
        :pattern "ask ?thing about the high shelf")

      (Beat "shop-door" "shop-door" orla.id
        "Orla glances toward the barber shop. Its wooden door is shut, and the wide window catches the pale light. ‘Aled said he would come back to the shop,’ she says. ‘If I carry anything for him, I can meet him outside. I don't need to go in and guess where he wants it.’ She turns back toward the lane."
        "Orla described meeting Aled outside the shop."
        :pattern "ask ?thing about the shop door")

      (Beat "cart-sound" "cart-sound" orla.id
        "‘That board made the worst noise just as I said carry,’ Orla says. She gives the word a long middle, then laughs. ‘I saw Aled nod, so for a moment I thought he had heard every bit.’ She had seen his nod across the lane; she does not claim that a nod told her what he heard."
        "Orla recalled the cart covering part of her answer."
        :after #("road-reply")
        :pattern "ask ?thing about the clatter")

      (Beat "boot-mark" "boot-mark" aled.id
        "Aled shows you the edge of his boot. A little pale dust has gathered there from the paving. ‘I meant to catch the card with my hand,’ he says. ‘The cart made me jump, and my foot got there first.’ He smiles at the awkward move. The boot mark is a reminder of what happened, not a mark he meant to make."
        "Aled recalled catching the card with his boot."
        :after #("notice-scrape")
        :pattern "ask ?thing about his boot")

      (Beat "repeat-idea" "repeat-idea" orla.id
        "Orla says she likes hearing an answer come back in different words. ‘Then I can tell if I made sense,’ she says. She tries it with the earlier question: Aled wanted someone to carry his card until he came back. ‘That much I heard even with the cart.’ Aled says she has it right and gives her a quick smile."
        "Orla repeated the question she heard from Aled."
        :after #("missed-words")
        :pattern "ask ?thing to repeat the question")

      (Beat "make-sign" "make-sign" orla.id
        "Orla takes a little piece of paper from her pocket and writes, ‘Four was then.’ She sets it on the flat stone beside the path. ‘There. I can read that without making the number sound like a new count.’ Aled leans over to see and nods. Her paper is a separate reminder; she has not touched his count card."
        "Orla made a separate reminder on the stone."
        :after #("weigh-choices") :reveal #(#(sign stone))
        :pattern "invite ?thing to make a reminder")

      (Beat "next-visit" "next-visit" aled.id
        "Aled says he plans to count again when he next visits the shop. ‘If there are more or fewer, I'll write a new number. I won't rub out the old one and pretend it was always the new one.’ Orla says she prefers that too. Aled grins. ‘You can hold me to it when we meet again.’"
        "Aled explained how he plans to use the earlier number."
        :after #("weigh-choices")
        :pattern "ask ?thing about the next count")
     )
    :rooms [lane.id]
    :cast {aled.id lane.id orla.id lane.id}
    :props {card patch patch lane.id stone lane.id sign None}
    :local {
      card (Entity "item" "the count card" #("card" "count card")
        "Aled's small card has the number four from his earlier count.")
      patch (Entity "feature" "the paving patch" #("patch" "paving")
        "A dry patch of paving beside the path.")
      stone (Entity "feature" "the flat stone" #("stone" "flat stone")
        "A small flat stone beside the path.")
      sign (Entity "feature" "the reminder sign" #("sign" "reminder")
        "Orla's little paper says: Four was then.")}
    :fixtures [card patch stone sign]
    :open-holders {patch "on" stone "on"}
    :aliases {aled.id #("aled") orla.id #("orla")}
    :answers {"where is the count card" card-place
              "what did aled hear" heard
              "what did orla offer" offer
              "what is the plan" plan
              "what does the four mean" count-meaning
              "where is the reminder sign" sign-place}
    :village v))

(setv common
  #("ask orla about the scrape"
    "where is the count card"
    "ask aled what he needs"
    "listen for orla across the lane"
    "show aled the missed words"
    "weigh the choices with orla"
    "where is the count card"))

(setv walkthroughs
  {"orla-ending"
   (+ common
      #("choose the errand with orla"
        "where is the count card"
        "lift the card for aled"
        "where is the count card"
        "repeat the offer to aled"
        "where is the count card"
        "hand the card to orla"
        "where is the count card"))
   "aled-ending"
   (+ common
      #("choose the return with aled"
        "where is the count card"
        "raise the card for aled"
        "where is the count card"
        "tell orla about the return"
        "where is the count card"
        "return the card to aled"
        "where is the count card"))})

(setv optional-walkthroughs
  {"orla-ending"
   (+ common
      #("ask aled about the four"
        "ask aled about the high shelf"
        "ask orla about the shop door"
        "ask orla about the clatter"
        "ask aled about his boot"
        "ask orla to repeat the question"
        "invite orla to make a reminder"
        "where is the reminder sign"
        "ask aled about the next count"
        "choose the errand with orla"
        "where is the count card"
        "lift the card for aled"
        "where is the count card"
        "repeat the offer to aled"
        "where is the count card"
        "hand the card to orla"
        "where is the count card"))
   "aled-ending"
   (+ common
      #("ask aled about the four"
        "ask aled about the high shelf"
        "ask orla about the shop door"
        "ask orla about the clatter"
        "ask aled about his boot"
        "ask orla to repeat the question"
        "invite orla to make a reminder"
        "where is the reminder sign"
        "ask aled about the next count"
        "choose the return with aled"
        "where is the count card"
        "raise the card for aled"
        "where is the count card"
        "tell orla about the return"
        "where is the count card"
        "return the card to aled"
        "where is the count card"))})
