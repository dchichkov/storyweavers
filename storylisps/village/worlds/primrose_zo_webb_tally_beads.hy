"A count on Violet Row, and a word with two meanings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      beads (v.fact "zo-webb-tally-beads")
      zo (v.fact "zo-webb")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row")
      road (v.fact "rose-bend")
      tray "zo-tally-street-tray"
      mat "zo-tally-street-mat"
      card "zo-tally-single-card"
      five "zo-tally-five-cards")

(assert (= (get beads.fields "count") 6))
(assert (and (= (beads.attribute "base") "wood")
             (= (beads.one "owner") zo.id)
             (beads.allowed? "shift" zo.id)
             (beads.allowed? "lend" zo.id)))
(assert (and (= (get zo.fields "pronouns") "they")
             (= (get dian.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("zo-webb-tally-beads" "zo-webb" "dian-webb"
                     "primrose-25-violet-row" "violet-row" "rose-bend"))

(defn beads-place [w]
  (at-item w beads.id))

(defn card-place [w]
  (at-item w card))

(defn five-place [w]
  (at-item w five True))

(defn count-state [w]
  (cond
    (in "reset-for-dian" w.story)
      "Zo reset the beads together. Dian has not yet counted the cards with them."
    (in "count-rest" w.story)
      "Zo slid three beads apart: one for each pair of cards."
    (in "try-bead" w.story)
      "Zo slid one bead apart for the first pair. Four cards still need counting."
    (in "return-card" w.story)
      "The single card is back with the other five. No bead has been slid for this count yet."
    (in "pass-card" w.story)
      "Dian has one card and five remain on the tray. No bead has been slid for this count yet."
    (in "first-pair" w.story)
      "Zo counted the first two cards. No bead has been slid for this count yet."
    True "The six cards are ready to count. No bead has been slid for this count yet."))

(defn meaning-state [w]
  (cond
    (in "hear-meaning" w.story)
      "Dian meant one bead for every two cards. She had not said the word bead."
    (in "try-bead" w.story)
      "Zo has tried sliding a bead for a pair. Dian has not yet explained what she meant."
    (in "pass-card" w.story)
      "One reading sent a card to Dian. She has not yet explained what she meant."
    True "Dian has not yet explained whether one means a card or a bead."))

(defn plan-state [w]
  (cond
    (in "visitor-end" w.story)
      "Zo lent the beads to you. The six cards are on the mat."
    (in "dian-end" w.story)
      "Zo lent the beads to Dian. The six cards remain on the tray."
    (in "arrange-mat" w.story)
      "Zo chose to lend the beads to you. The cards are on the mat; Zo still has the beads."
    (in "reset-for-dian" w.story)
      "Zo chose to lend the beads to Dian and reset them. Zo still has them."
    (in "choose-visitor" w.story)
      "Zo chose to lend the beads to you, but has not handed them over."
    (in "choose-dian" w.story)
      "Zo chose to lend the beads to Dian, but has not handed them over."
    True "Zo has not yet chosen who will borrow the beads."))

(defn first-reading [w]
  (cond
    (in "return-card" w.story)
      "The first reading sent one card to Dian; she returned it to the tray."
    (in "pass-card" w.story)
      "The first reading sent one card to Dian. Five remain on the tray."
    True "The first reading has not yet been tried."))

(setv story-type
  (connected-story
    "Zo's One After Two"
    street.id
    "‘Pass one after every two,’ Dian says, and Zo lifts a paper card. ‘One card?’ they ask. Dian blinks. On a small tray beside them are six cards; Zo has their cream wooden tally beads in their hand. A breeze lifts a card's corner. Dian wants the six cards counted without losing their place, and Zo wants to know exactly what is to be passed."
    "Try both readings of Dian's words, then help Zo decide who will borrow the beads."
    {"visitor-end" #("beads-with-visitor"
                     "Zo's beads are in your hand, with their agreement. The six cards lie on the mat.")
     "dian-end" #("beads-with-dian"
                  "Dian has Zo's beads, with Zo's agreement. The six cards remain on the tray.")}

    #((Beat "hear-zo" "hear-zo" zo.id
       "Zo catches the lifting corner with a finger. ‘I thought she meant a card. But I have beads too, and I don't want to hand over the wrong thing.’ Dian gives a quiet laugh. ‘I heard it one way in my head. That doesn't mean I said it that way.’ She asks you to help them try the words before she tells you what she meant."
       "Zo noticed two possible meanings in Dian's instruction."
       :pattern "answer ?thing about the cards")

      (Beat "first-pair" "first-pair" zo.id
       "You point to the single card and then to the top card of the other five. Zo counts, ‘One, two.’ The cards are still on the tray, and their beads are still in their hand. ‘Now comes the bit where we pass one,’ they say. Dian holds out an empty hand, ready to see what your first reading of her words does."
       "The first two cards were counted without moving them."
       :after #("hear-zo")
       :pattern "count the first pair with ?thing")

      (Beat "pass-card" "pass-card" dian.id
       "You lift the single card from the tray and pass it to Dian. She closes her fingers around it. Zo looks down at the tray and starts to count again, then stops at five. ‘That was one way to do it,’ they say. ‘But the card I gave her is one of the six. Now I can't see it with the others.’"
       "The visitor passed one card to Dian; five remain visible on the tray."
       :after #("first-pair")
       :reveal #(#(card dian.id))
       :pattern "pass a card to ?thing")

      (Beat "notice-gap" "notice-gap" zo.id
       "Zo points at the empty space beside the stack. ‘I counted that card, but if I start over from what I can see, I get five.’ Dian opens her hand just enough to show the missing card. ‘I made that easy to get wrong,’ she says. Zo wants it back with the others before trying the words another way, so the two tries begin alike."
       "Zo noticed that passing a card changed the visible set."
       :after #("pass-card")
       :pattern "spot the gap with ?thing")

      (Beat "return-card" "return-card" dian.id
       "Dian lays the single card back on the tray beside the other five. Its edge lands a little crooked; you straighten it with one finger. Zo counts all six aloud, their voice warm and steady. ‘There. We can see the whole set again.’ Dian folds her empty hand against her coat and waits for the other reading."
       "Dian returned the single card to the tray."
       :after #("notice-gap")
       :reveal #(#(card tray))
       :pattern "return the card with ?thing")

      (Beat "try-bead" "try-bead" zo.id
       "You point to two cards, then to the beads in Zo's hand. ‘One bead after two cards?’ Zo slides one cream bead away from the rest on its string. The six cards stay where they are. Dian leans closer, but lets Zo finish the trial before she answers. The little bead rests apart, a mark for the first pair rather than a card taken away."
       "Zo slid one bead apart for the first pair of cards."
       :after #("return-card")
       :pattern "try a bead with ?thing")

      (Beat "count-rest" "count-rest" zo.id
       "Zo points to the next two cards and slides a second bead, then counts the last two and slides a third. ‘Three beads, six cards,’ they say. A tap of their boot keeps time with the last number. All six cards remain on the tray. Dian can see the count without asking Zo to give up a card at each pair."
       "Zo used three beads to mark three pairs of cards."
       :after #("try-bead")
       :pattern "count the other pairs with ?thing")

      (Beat "hear-meaning" "hear-meaning" dian.id
       "‘I meant slide one bead after every two cards,’ Dian says. ‘I left out bead, and I said pass when I meant slide. You weren't wrong to hear card.’ Zo grins at her. ‘You could have told us sooner.’ ‘I could,’ she says, ‘but then I wouldn't have seen that my words could send a card away.’ She taps the tray beside the six cards."
       "Dian explained that she meant to slide a bead for each pair."
       :after #("count-rest")
       :pattern "ask ?thing what she meant")

      (Beat "compare-readings" "compare-readings" zo.id
       "Zo holds up the string so Dian can see the three beads set apart. ‘Passing a card made a gap. Sliding a bead kept the cards together.’ They lower the string into their hand again. ‘For counting these, I like the bead way.’ Dian nods. Zo now wants someone else to try the count, and asks whether you or Dian would like to borrow their beads."
       "Zo preferred sliding beads because the six cards stayed together."
       :after #("hear-meaning")
       :pattern "compare the readings with ?thing")

      (Beat "choose-visitor" "choose-visitor" zo.id
       "‘You can borrow them,’ Zo tells you. ‘I'd like to see the count from the other side.’ They keep the string in their hand for now and point to a small mat beside the tray. ‘Could we spread the cards there first? Then I can point while you count.’ Dian steps back from the mat, making room for you to arrange the cards."
       "Zo chose to lend the beads to the visitor, without handing them over yet."
       :after #("compare-readings") :group "borrower"
       :pattern "choose to borrow from ?thing")

      (Beat "arrange-mat" "arrange-mat" zo.id
       "You move the single card and then the other five from the tray to the mat. Zo helps spread them in a row, with a little space between each pair. The paper makes a soft sound against the mat. ‘I can point to each pair from here,’ they say. The tray is empty; Zo still holds the beads while you both look at the row."
       "The visitor moved all six cards from the tray to the mat."
       :after #("choose-visitor")
       :reveal #(#(card mat) #(five mat))
       :pattern "spread the cards with ?thing")

      (Beat "visitor-rehearsal" "visitor-rehearsal" zo.id
       "Zo points to the first pair, the middle pair and the last pair. You say, ‘One bead for each pair,’ and touch the air above each space without moving a card. ‘That's the way I want to try it,’ they say. The three beads from Zo's trial are still apart. They gather the string between their fingers, ready to lend the whole thing to you."
       "Zo and the visitor rehearsed the count with the cards on the mat."
       :after #("arrange-mat")
       :pattern "rehearse the pairs with ?thing")

      (Beat "visitor-end" "visitor-end" zo.id
       "Zo places their tally beads in your hand. The little wooden beads are light, and the string lies across your palm. ‘You can borrow them for this count,’ they say. ‘I'll point.’ Dian watches as Zo touches the first pair of cards on the mat. You have the actual string now, and the six cards are spread where both of you can see them."
       "Zo lent the tally beads to the visitor."
       :after #("visitor-rehearsal")
       :reveal #(#(beads.id "pack"))
       :pattern "borrow the beads from ?thing")

      (Beat "choose-dian" "choose-dian" zo.id
       "‘Dian can borrow them,’ Zo says. ‘I want to see if her new words work when she counts.’ Dian smiles. ‘I'll say bead this time.’ Zo keeps the string in their hand; choosing Dian has not moved it. The cards are still together on the tray, and Zo asks for a moment to set the beads ready for a fresh count."
       "Zo chose to lend the beads to Dian, without handing them over yet."
       :after #("compare-readings") :group "borrower"
       :pattern "choose dian to borrow from ?thing")

      (Beat "reset-for-dian" "reset-for-dian" zo.id
       "Zo slides the three counted beads back beside the others. The cream beads meet with a small wooden click. ‘Now none of them stands for a pair yet,’ they say. Dian looks at the six cards on the tray rather than reaching for the string. Zo holds it up for her to see, then keeps it in their hand while she tries her new words."
       "Zo reset the beads together for Dian's fresh count."
       :after #("choose-dian")
       :pattern "reset the beads with ?thing")

      (Beat "dian-rehearsal" "dian-rehearsal" dian.id
       "Dian points to two cards without lifting either one. ‘After every two cards, slide one bead,’ she says. Zo points to the next pair, and you point to the last. ‘Much better,’ Zo says. ‘I know which one you mean now.’ Dian leaves the cards on the tray and holds out her hand, waiting for Zo to decide when to pass the string."
       "Dian rehearsed the clearer instruction before borrowing the beads."
       :after #("reset-for-dian")
       :pattern "rehearse the words with ?thing")

      (Beat "dian-end" "dian-end" zo.id
       "Zo puts the string of tally beads into Dian's waiting hand. ‘You can borrow them for this count,’ they say. Dian curls her fingers around the light wooden beads and looks at the six cards on the tray. ‘Two cards, then one bead,’ she says, ready to begin. Zo stands beside her, free to watch the count instead of holding the string."
       "Zo lent the tally beads to Dian."
       :after #("dian-rehearsal")
       :reveal #(#(beads.id dian.id))
       :pattern "lend the beads to dian with ?thing")

      (Beat "bead-detail" "bead-detail" zo.id
       "‘They're mine,’ Zo says. ‘I use them to count, and I like how they feel in my hand. The wood is smooth and the beads are small.’ They hold up a finger for each word as they add, ‘If you want to borrow them, ask me first.’ Their quick smile takes the edge off the words, but they wait for your answer."
       "Zo described the beads and asked to be consulted about a loan."
       :pattern "ask ?thing about the beads")

      (Beat "card-detail" "card-detail" dian.id
       "Dian points toward the paper. ‘I want to count all six, not just the ones I happen to see at the end.’ She presses her thumb against a corner of the tray. ‘I can keep track of a card in my hand, but it's much easier for Zo and me to check the same set when the cards stay together.’ Her voice is quiet, but her answer is clear."
       "Dian explained why she wants the six cards kept together."
       :pattern "ask ?thing about the six cards")

      (Beat "pair-detail" "pair-detail" zo.id
       "Zo draws three little pairs in the air with a fingertip. ‘Two and two and two make six. I don't need six beads apart if each one stands for two cards.’ They pause, then add, ‘But I do need to remember what one bead means. If it means a pair now, I shouldn't suddenly count it as one card halfway through.’"
       "Zo explained how three beads can mark six cards in pairs."
       :pattern "ask ?thing about pairs")

      (Beat "word-detail" "word-detail" dian.id
       "‘I said pass one after every two,’ Dian recalls. ‘I meant a bead, but I didn't say bead. I can hear why a card came to mind.’ She turns her hand over, as if weighing the two words. ‘Slide is better too. It tells us what to do with the bead, not just that something has to go from one place to another.’"
       "Dian considered the words she used earlier."
       :after #("hear-meaning")
       :pattern "ask ?thing about her words"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {zo.id street.id dian.id street.id}
    :props {beads.id zo.id tray street.id mat street.id card tray five tray}
    :local
    {tray (Entity "feature" "the small tray" #("tray")
            "A small tray for the paper cards.")
     mat (Entity "feature" "the small mat" #("mat")
           "A small mat with room to spread six cards.")
     card (Entity "feature" "the single card" #("single card" "card")
            "One paper card from the set of six.")
     five (Entity "feature" "the five cards" #("five cards" "stack")
            "Five paper cards from the set of six.")}
    :fixtures [beads.id tray mat card five]
    :open-holders {tray "on" mat "on"}
    :aliases {zo.id #("zo") dian.id #("dian")
              beads.id #("beads" "tally beads")}
    :details {street.id "Violet Row has a paved walk and a low curb. The small tray and mat are outside, near Zo and Dian."
              road.id "Rose Bend joins Violet Row."
              beads.id "Zo's tally beads are a light string of small cream wooden beads with gray trim."}
    :answers {"where are zos tally beads" beads-place
              "where is the single card" card-place
              "where are the five cards" five-place
              "what is the count" count-state
              "what did dian mean" meaning-state
              "what is the plan" plan-state
              "what did the first reading do" first-reading}
    :village v))

(setv common
  #("answer zo about the cards"
    "where is the single card"
    "where are zos tally beads"
    "count the first pair with zo"
    "where is the single card"
    "pass a card to dian"
    "where is the single card"
    "what did the first reading do"
    "spot the gap with zo"
    "where is the single card"
    "return the card with dian"
    "where is the single card"
    "where are zos tally beads"
    "try a bead with zo"
    "where are zos tally beads"
    "what is the count"
    "count the other pairs with zo"
    "what is the count"
    "ask dian what she meant"
    "what did dian mean"
    "compare the readings with zo"))

(setv visitor-route
  #("choose to borrow from zo"
    "what is the plan"
    "where is the single card"
    "where are the five cards"
    "spread the cards with zo"
    "where is the single card"
    "where are the five cards"
    "rehearse the pairs with zo"
    "where are zos tally beads"
    "borrow the beads from zo"
    "where are zos tally beads"
    "what is the plan"))

(setv dian-route
  #("choose dian to borrow from zo"
    "what is the plan"
    "where are zos tally beads"
    "reset the beads with zo"
    "where are zos tally beads"
    "what is the count"
    "rehearse the words with dian"
    "where are zos tally beads"
    "lend the beads to dian with zo"
    "where are zos tally beads"
    "what is the plan"))

(setv walkthroughs
  {"visitor-end" (+ common visitor-route)
   "dian-end" (+ common dian-route)})

(setv optional-walkthroughs
  {"visitor-end"
   (+ common
      #("ask zo about the beads"
        "ask dian about the six cards"
        "ask zo about pairs"
        "ask dian about her words"
        "go to rose bend"
        "go to violet row")
      visitor-route)
   "dian-end"
   (+ common
      #("ask zo about the beads"
        "ask dian about the six cards"
        "ask zo about pairs"
        "ask dian about her words"
        "go to rose bend"
        "go to violet row")
      dian-route)})
