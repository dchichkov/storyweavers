"An extra line nearly wins the last round."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "maplefold-twill-lead")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      moss (v.fact "moss-dan")
      twill (v.fact "maplefold-twill")
      home (v.fact "maplefold-21-maple-drive")
      street (v.fact "maple-drive")
      board "twill-round-board"
      ray-card "twill-round-ray-card"
      moss-card-one "twill-round-moss-card-one"
      moss-card-two "twill-round-moss-card-two"
      counter "twill-round-counter"
      tray "twill-round-tray")

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") tom.id)
             (= (lead.one "used-with") twill.id)))
(assert (and (lead.allowed? "shift" tom.id)
             (lead.allowed? "take" tom.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get ray.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")
             (in moss.id (tom.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (= (get twill.fields "pronouns") "it")))

(setv entry-room street.id
      anchor-facts #("maplefold-twill-lead" "tom-soto" "ray-soto"
                     "moss-dan" "maplefold-twill"
                     "maplefold-21-maple-drive" "maple-drive"))

(defn counter-place [w]
  (at-item w counter))

(defn card-place [w]
  (at-item w ray-card))

(defn lead-place [w]
  (at-item w lead.id))

(defn old-score [w]
  (if (in "correct-score" w.story)
    "The earlier rule counted cards inside the boundary. Ray had one card and Moss had two. Ray had counted the three lines on his one card instead."
    "Ray called the earlier score three to two. His three came from lines; the cards have not yet been checked together."))

(defn final-rule [w]
  (cond
    (in "choose-match" w.story)
      "The final is a shared matching challenge: place the counter with three dots on the card with three lines. Choosing the challenge did not move it."
    (in "choose-slide" w.story)
      "The final is a shared sliding challenge: slide the counter from the board into the tray. Choosing the challenge did not move it."
    (in "agree-final" w.story)
      "Ray and Moss offer a shared final: match dots to lines, or slide the counter into the tray. You can choose either."
    (in "offer-match" w.story)
      "Ray has offered a matching challenge. Moss has not yet agreed on the final."
    True
      "The earlier round counted cards, not the lines on them. The players have not yet agreed on a final."))

(defn final-result [w]
  (cond
    (in "slide-end" w.story)
      "The sliding final is finished. The counter remains in the tray."
    (in "match-end" w.story)
      "The matching final is finished. The counter remains on Ray's card."
    (in "slide-counter" w.story)
      "The counter reached the tray. The players have not finished the final yet."
    (in "match-counter" w.story)
      "The counter is on Ray's card. The players have not finished the final yet."
    (in "choose-slide" w.story)
      "The players chose the sliding final; the counter has not yet been slid."
    (in "choose-match" w.story)
      "The players chose the matching final; the counter has not yet been placed on the card."
    True
      "The final has not been chosen."))

(setv story-type
  (connected-story
    "Ray's Three Lines"
    street.id
    "‘Three to two! I win!’ Ray calls. Moss looks at the cards in their hand, then at his, and says, ‘That's a lot of points for one card.’ On Maple Drive, a low board, a blue counter and a tray wait for the last round. Tom stands beside Twill with its brown lead in his hand. Ray wants his win; Moss wants the players to count the same thing."
    "Help the players check the earlier score, agree on a final and play it."
    {"match-end" #("matched-final" "The blue counter stays on Ray's card, with its three dots beside the three lines.")
     "slide-end" #("sliding-final" "The blue counter stays in the tray, clear of the cards.")}
    #(
      (Beat "hear-score" "hear-score" ray.id
        "Ray holds up three fingers. ‘I had three. Moss had two. That's more, isn't it?’ His voice is low, but he keeps the fingers up where everyone can see them. Moss says, ‘More of what?’ Ray looks from his hand to his card. Tom gives the lead a little slack while Twill sniffs the pavement. ‘Let's see the cards,’ he says."
        "Ray called the score without saying what he counted."
        :pattern "hear the score from ?thing")

      (Beat "show-ray-card" "show-ray-card" ray.id
        "At your request, Ray lays his card on the low board. Three dark lines run across it. He taps each one: ‘One, two, three.’ The card makes a small sound against the wood. ‘They were inside the boundary when we stopped.’ Moss bends closer. Ray has shown three lines, but there is only one card under his fingers."
        "Ray placed his three-line card on the board."
        :after #("hear-score")
        :reveal #(#(ray-card board))
        :pattern "show the first card with ?thing")

      (Beat "show-moss-cards" "show-moss-cards" moss.id
        "Moss sets their two cards beside Ray's. Each has one line. ‘Both of mine were inside too,’ they say. ‘I counted cards. You counted lines.’ Ray puts a finger on each of their cards, then on each line of his own. He starts to say three again, stops, and turns his card a little so he can see its edges."
        "Moss placed two one-line cards beside Ray's card."
        :after #("show-ray-card")
        :reveal #(#(moss-card-one board) #(moss-card-two board))
        :pattern "compare the cards with ?thing")

      (Beat "correct-score" "correct-score" ray.id
        "You ask Ray to count whole cards inside the boundary, as the players had agreed. He touches his card once and Moss's cards once each. ‘One for me. Two for Moss.’ His ears go red. ‘I saw three lines and forgot they were all on the same card.’ Moss nods. ‘That explains it. I thought you'd changed the rule without telling me.’"
        "Ray found that the earlier score was one card to two."
        :after #("show-moss-cards")
        :pattern "count whole cards with ?thing")

      (Beat "offer-match" "offer-match" ray.id
        "Ray doesn't want the game to end on his mistake. He points at the blue counter. ‘It has three dots. What if the last round is matching, and we have to find a card with the same number of lines?’ He looks at Moss rather than moving the counter. ‘We could do it together. One shared star if we get it right.’"
        "Ray offered a shared matching final."
        :after #("correct-score")
        :pattern "hear the matching idea from ?thing")

      (Beat "agree-final" "agree-final" moss.id
        "Moss considers the counter, then the empty tray. ‘Or we could slide it into the tray. That's a different sort of round.’ They like a test of aim; Ray likes matching. Tom asks what would count as a win. They agree on one shared star for a match or a counter in the tray, whichever game you choose. Nothing has moved."
        "Ray and Moss agreed to offer two different shared final rounds."
        :after #("offer-match")
        :pattern "settle the final rules with ?thing")

      (Beat "choose-match" "choose-match" ray.id
        "You choose Ray's matching idea. He grins and points from the dots to his card, then pulls his finger back before it touches either. ‘You do the placing. I'll count with you, not for you.’ Moss agrees to check the match from the other side of the board. The blue counter is still where it was."
        "The players chose matching; the counter has not moved."
        :after #("agree-final") :group "final-choice"
        :pattern "choose matching with ?thing")

      (Beat "ready-match" "ready-match" moss.id
        "Moss crouches beside the board. ‘We need the dots on the counter and the lines on one card to be the same number,’ they say. They point to each of the two one-line cards, then leave room for you to see Ray's card. Ray counts the dots quietly to himself. No one has placed the counter on a card yet."
        "Moss made the matching test clear."
        :after #("choose-match")
        :pattern "ready the match with ?thing")

      (Beat "match-counter" "match-counter" ray.id
        "You set the blue counter on Ray's card. Its three dots sit beside the three dark lines, with enough of each line showing to count. Ray follows them with a finger held just above the card. ‘Three and three,’ he says. Moss leans over the board to see. The counter is no longer in its starting place."
        "The visitor placed the counter on Ray's card."
        :after #("ready-match")
        :reveal #(#(counter ray-card))
        :pattern "match the counter with ?thing")

      (Beat "check-match" "check-match" moss.id
        "Moss counts the dots, then the lines, without counting the card itself as an extra mark. ‘Three of each. That fits our new rule.’ Ray laughs. ‘I nearly counted the blue edge as another one.’ Tom smiles, and Twill lifts its head at the sound. Moss leaves the counter on the card so everyone can see the match."
        "Moss checked the three dots against the three lines."
        :after #("match-counter")
        :pattern "check the match with ?thing")

      (Beat "match-end" "match-end" ray.id
        "Ray draws a small star in the air over the board. ‘That's ours, not just mine,’ he says. Moss gives him a quick nod and asks him to keep his hand clear of the counter. He does, and the three dots remain beside the three lines. Tom says, ‘A good last round,’ in his bright voice. Ray gives him a big smile."
        "Ray and Moss completed the matching final."
        :after #("check-match")
        :pattern "finish the matching round with ?thing")

      (Beat "choose-slide" "choose-slide" moss.id
        "You choose Moss's sliding idea. ‘Aim, then,’ they say, with a small smile. Ray wants to know whether the counter has to land flat. Moss says it only has to come to rest inside the tray; Ray agrees that is clear enough. You will make the slide. The counter remains on the board while they settle the words."
        "The players chose sliding; the counter has not moved."
        :after #("agree-final") :group "final-choice"
        :pattern "choose sliding with ?thing")

      (Beat "ready-slide" "ready-slide" ray.id
        "Ray crouches by the tray and peers across its rim. ‘I can see the bottom from here,’ he says. ‘If the counter stops inside, that's our star. If it stops outside, it isn't.’ Moss asks him to leave the tray where it is. He takes his hand away and gives you a clear view from the board to the tray."
        "Ray identified the tray as the sliding target."
        :after #("choose-slide")
        :pattern "sight the tray with ?thing")

      (Beat "slide-counter" "slide-counter" moss.id
        "You give the blue counter a low push across the board and toward the tray. It slides lightly over the pavement, taps the near rim and tips over it. For a moment Ray holds his breath. The counter comes to rest inside the tray, its dots facing up. Moss lets out a quiet laugh. ‘I thought it might stop at the edge.’"
        "The visitor slid the counter into the tray."
        :after #("ready-slide")
        :reveal #(#(counter tray))
        :pattern "slide the counter with ?thing")

      (Beat "check-slide" "check-slide" ray.id
        "Ray looks over the rim without touching the tray. ‘It's inside. All of it!’ He turns to Moss, who checks from the other side and agrees. The three dots are still visible, but this time neither player needs to count them. Tom shifts his feet beside Twill and watches the counter stay where it landed."
        "Ray and Moss checked that the counter rested inside the tray."
        :after #("slide-counter")
        :pattern "check the landing with ?thing")

      (Beat "slide-end" "slide-end" moss.id
        "Moss holds out a hand, and Ray gives it a quick clap. ‘A shared star,’ they say. Ray asks whether he can try the slide another day. ‘You can ask me,’ Moss replies. The counter remains in the tray, and the cards remain on the board. Tom laughs when Twill looks up at the clap."
        "Ray and Moss completed the sliding final."
        :after #("check-slide")
        :pattern "finish the sliding round with ?thing")

      (Beat "lead-story" "lead-story" tom.id
        "Tom shows you the brown nylon lead in his hand without passing it over. ‘It's Twill's walking lead. I brought it out for our walk, and I'll keep hold of it.’ Twill stands close to his boots, its long tail moving slowly. Tom watches Ray and Moss over the dog's head. ‘I'm rather glad the cards aren't the lead,’ he adds."
        "Tom described the lead he holds for Twill."
        :pattern "ask ?thing about twills lead")

      (Beat "ray-mistake" "ray-mistake" ray.id
        "Ray rubs a finger along the edge of his card. ‘When I saw the three lines, I just said three. I didn't stop to think about what we were counting.’ He gives Moss a quick glance. ‘I wasn't trying to take their point.’ Moss says they know that now. Ray looks less worried and takes his finger away from the card."
        "Ray explained how he made the earlier mistake."
        :after #("correct-score")
        :pattern "ask ?thing about his count")

      (Beat "moss-wish" "moss-wish" moss.id
        "‘I do like to win,’ Moss says, ‘but I also like knowing what won.’ They point to the edges of their two cards, not the lines drawn on them. ‘I thought Ray had heard the same rule I had. When he called three, I couldn't see how he'd got there.’ Their low voice is easy now, and Ray nods."
        "Moss explained why the earlier score confused them."
        :after #("correct-score")
        :pattern "ask ?thing about the earlier rule")

      (Beat "tom-view" "tom-view" tom.id
        "Tom says he saw Ray touch the lines when he first called the score. ‘I thought he was counting the cards at first. Then Moss asked him what he meant, and I wasn't so sure.’ He gives a shy smile. ‘I'm glad you asked to see them side by side. I could see the edges once they were on the board.’"
        "Tom described what he saw during the earlier count."
        :after #("correct-score")
        :pattern "ask ?thing what he saw")

      (Beat "ray-star" "ray-star" ray.id
        "‘A shared star can still be a real star,’ Ray says. He traces its shape in the air with one finger. ‘I wanted to win by myself, but I don't want Moss to go home cross with me.’ Moss says they weren't cross for long. ‘I was confused. There's a difference.’ Ray tries the star again, making the last point rather long."
        "Ray explained why he offered a shared star."
        :after #("offer-match")
        :pattern "ask ?thing about the shared star")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id ray.id street.id moss.id street.id twill.id street.id}
    :props {lead.id tom.id
            board street.id
            ray-card ray.id
            moss-card-one moss.id
            moss-card-two moss.id
            counter board
            tray street.id}
    :local {
      board (Entity "feature" "the low board" #("board")
        "A low wooden board beside the public path.")
      ray-card (Entity "feature" "Ray's card" #("ray card" "three line card")
        "One card with three dark lines across it.")
      moss-card-one (Entity "feature" "Moss's first card" #("first moss card")
        "One card with a single dark line.")
      moss-card-two (Entity "feature" "Moss's second card" #("second moss card")
        "Another card with a single dark line.")
      counter (Entity "feature" "the blue counter" #("blue counter" "counter")
        "A blue counter with three dots on one face.")
      tray (Entity "feature" "the shallow tray" #("tray")
        "A shallow tray with a visible bottom and a low rim.")}
    :details {
      street.id "Maple Drive has a paved path and a low curb. The game is beside the path."
      home.id "21 Maple Drive is a family home."
      tom.id "Tom has brown waves and a quick smile."
      ray.id "Ray has a braid of brown hair with a red shade, and gray eyes."
      moss.id "Moss has a bob of brown hair with a red shade, and blue eyes."
      twill.id "Twill is a small dog with a short tan and black coat."
      lead.id "Twill's lead is a brown nylon strap."}
    :aliases {tom.id #("tom")
              ray.id #("ray")
              moss.id #("moss")
              twill.id #("twill")
              lead.id #("lead")}
    :fixtures [lead.id board ray-card moss-card-one moss-card-two counter tray]
    :open-holders {board "on" ray-card "on" tray "in"}
    :answers {"where is the blue counter" counter-place
              "where is rays card" card-place
              "who holds twills lead" lead-place
              "what was counted" old-score
              "what is the final rule" final-rule
              "what happened in the final" final-result}
    :village v))

(setv common
  #("hear the score from ray"
    "where is rays card?"
    "show the first card with ray"
    "where is rays card?"
    "compare the cards with moss"
    "what was counted?"
    "count whole cards with ray"
    "what was counted?"
    "hear the matching idea from ray"
    "settle the final rules with moss"
    "what is the final rule?"
    "where is the blue counter?"))

(setv match-route
  #("choose matching with ray"
    "what is the final rule?"
    "where is the blue counter?"
    "ready the match with moss"
    "where is the blue counter?"
    "match the counter with ray"
    "where is the blue counter?"
    "what happened in the final?"
    "check the match with moss"
    "finish the matching round with ray"))

(setv slide-route
  #("choose sliding with moss"
    "what is the final rule?"
    "where is the blue counter?"
    "sight the tray with ray"
    "where is the blue counter?"
    "slide the counter with moss"
    "where is the blue counter?"
    "what happened in the final?"
    "check the landing with ray"
    "finish the sliding round with moss"))

(setv walkthroughs
  {"match-end" (+ common match-route)
   "slide-end" (+ common slide-route)}
  optional-walkthroughs
  {"match-end" (+ common
     #("ask tom about twills lead"
       "who holds twills lead?"
       "ask ray about his count"
       "ask moss about the earlier rule"
       "ask tom what he saw"
       "ask ray about the shared star")
     match-route)
   "slide-end" (+ common
     #("ask tom about twills lead"
       "ask moss about the earlier rule"
       "ask ray about his count"
       "ask tom what he saw"
       "ask ray about the shared star")
     slide-route)})
